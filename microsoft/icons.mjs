// Builds the two Microsoft 365 app icons from the one plugin logo (plugins/rismax-claude/.claude-plugin/icon.png), so no second
// image lives in this repo: color = the logo at 192x192; outline = its light glyph (the §) in white on a transparent
// background at 32x32, as the app manifest asks for. Node only (zlib), no packages.
// Usage: node microsoft/icons.mjs <logo.png> <out dir>
import { readFileSync, writeFileSync } from 'node:fs'
import { inflateSync, deflateSync } from 'node:zlib'

function decode(buf) {
  if (buf.readUInt32BE(0) !== 0x89504e47) throw new Error('not a PNG')
  let p = 8, w, h, type, depth, idat = []
  while (p < buf.length) {
    const len = buf.readUInt32BE(p), kind = buf.toString('ascii', p + 4, p + 8), d = buf.subarray(p + 8, p + 8 + len)
    if (kind === 'IHDR') {
      w = d.readUInt32BE(0); h = d.readUInt32BE(4); depth = d[8]; type = d[9]
      if (depth !== 8 || ![2, 6].includes(type) || d[12] !== 0) throw new Error('only 8-bit RGB/RGBA, not interlaced')
    }
    if (kind === 'IDAT') idat.push(d)
    p += 12 + len
  }
  const bpp = type === 6 ? 4 : 3, stride = w * bpp, raw = inflateSync(Buffer.concat(idat)), px = Buffer.alloc(h * stride)
  for (let y = 0; y < h; y++) {
    const f = raw[y * (stride + 1)], line = raw.subarray(y * (stride + 1) + 1, (y + 1) * (stride + 1))
    for (let x = 0; x < stride; x++) {
      const a = x >= bpp ? px[y * stride + x - bpp] : 0, b = y > 0 ? px[(y - 1) * stride + x] : 0
      const c = x >= bpp && y > 0 ? px[(y - 1) * stride + x - bpp] : 0
      const pa = Math.abs(b - c), pb = Math.abs(a - c), pc = Math.abs(a + b - 2 * c)
      const pred = [0, a, b, (a + b) >> 1, pa <= pb && pa <= pc ? a : pb <= pc ? b : c][f]
      px[y * stride + x] = (line[x] + pred) & 255
    }
  }
  // as RGBA
  const out = Buffer.alloc(w * h * 4)
  for (let i = 0; i < w * h; i++) {
    out[i * 4] = px[i * bpp]; out[i * 4 + 1] = px[i * bpp + 1]; out[i * 4 + 2] = px[i * bpp + 2]
    out[i * 4 + 3] = bpp === 4 ? px[i * bpp + 3] : 255
  }
  return { w, h, px: out }
}

const crcTable = Array.from({ length: 256 }, (_, n) => {
  let c = n
  for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1
  return c >>> 0
})
const crc = b => { let c = 0xffffffff; for (const x of b) c = crcTable[(c ^ x) & 255] ^ (c >>> 8); return (c ^ 0xffffffff) >>> 0 }
function chunk(kind, data) {
  const len = Buffer.alloc(4), body = Buffer.concat([Buffer.from(kind, 'ascii'), data]), sum = Buffer.alloc(4)
  len.writeUInt32BE(data.length); sum.writeUInt32BE(crc(body))
  return Buffer.concat([len, body, sum])
}
function encode({ w, h, px }) {
  const ihdr = Buffer.alloc(13)
  ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 6
  const raw = Buffer.alloc(h * (w * 4 + 1))
  for (let y = 0; y < h; y++) px.copy(raw, y * (w * 4 + 1) + 1, y * w * 4, (y + 1) * w * 4)
  return Buffer.concat([Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]), chunk('IHDR', ihdr),
    chunk('IDAT', deflateSync(raw, { level: 9 })), chunk('IEND', Buffer.alloc(0))])
}

// area average: every source pixel counts with the share of it that falls into the target pixel
function resize(img, size, map = (r, g, b, a) => [r, g, b, a]) {
  const { w, h, px } = img, out = Buffer.alloc(size * size * 4), sx = w / size, sy = h / size
  for (let ty = 0; ty < size; ty++) for (let tx = 0; tx < size; tx++) {
    const acc = [0, 0, 0, 0]; let tw = 0
    for (let y = Math.floor(ty * sy); y < Math.ceil((ty + 1) * sy); y++) {
      const wy = Math.min(y + 1, (ty + 1) * sy) - Math.max(y, ty * sy)
      for (let x = Math.floor(tx * sx); x < Math.ceil((tx + 1) * sx); x++) {
        const wx = Math.min(x + 1, (tx + 1) * sx) - Math.max(x, tx * sx), i = (y * w + x) * 4
        const v = map(px[i], px[i + 1], px[i + 2], px[i + 3])
        for (let k = 0; k < 4; k++) acc[k] += v[k] * wx * wy
        tw += wx * wy
      }
    }
    for (let k = 0; k < 4; k++) out[(ty * size + tx) * 4 + k] = Math.round(acc[k] / tw)
  }
  return { w: size, h: size, px: out }
}

const [logo, dir] = process.argv.slice(2)
const img = decode(readFileSync(logo))
writeFileSync(`${dir}/color.png`, encode(resize(img, 192)))
// the glyph is the light part of the logo: luminance above the midpoint between background and glyph = white
const lum = (r, g, b) => 0.2126 * r + 0.7152 * g + 0.0722 * b
// crop to the glyph (light pixels) plus a margin, as a square, so the § fills the small icon
function cropToGlyph({ w, h, px }, margin = 0.12) {
  let x0 = w, y0 = h, x1 = 0, y1 = 0
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
    const i = (y * w + x) * 4
    if (lum(px[i], px[i + 1], px[i + 2]) > 150) { x0 = Math.min(x0, x); x1 = Math.max(x1, x); y0 = Math.min(y0, y); y1 = Math.max(y1, y) }
  }
  const side = Math.min(w, h, Math.round(Math.max(x1 - x0, y1 - y0) * (1 + 2 * margin)))
  const cx = Math.round((x0 + x1) / 2 - side / 2), cy = Math.round((y0 + y1) / 2 - side / 2)
  const sx = Math.max(0, Math.min(w - side, cx)), sy = Math.max(0, Math.min(h - side, cy)), out = Buffer.alloc(side * side * 4)
  for (let y = 0; y < side; y++) px.copy(out, y * side * 4, ((sy + y) * w + sx) * 4, ((sy + y) * w + sx + side) * 4)
  return { w: side, h: side, px: out }
}
const outline = resize(cropToGlyph(img), 32, (r, g, b) => {
  const t = Math.min(1, Math.max(0, (lum(r, g, b) - 90) / (200 - 90)))
  return [255, 255, 255, 255 * t]
})
// colour of a transparent pixel stays white, so edges blend to white, not to black
for (let i = 0; i < 32 * 32; i++) outline.px.fill(255, i * 4, i * 4 + 3)
writeFileSync(`${dir}/outline.png`, encode(outline))
