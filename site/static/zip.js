"use strict";
/* Builds an uncompressed .zip in the browser. files: [[name, Uint8Array], ...] */
const CRC_TABLE = Uint32Array.from({ length: 256 }, (_, n) => {
  for (let i = 0; i < 8; i++) n = n & 1 ? 0xedb88320 ^ (n >>> 1) : n >>> 1;
  return n;
});

function crc32(bytes) {
  let crc = 0xffffffff;
  for (const byte of bytes) crc = CRC_TABLE[(crc ^ byte) & 255] ^ (crc >>> 8);
  return (crc ^ 0xffffffff) >>> 0;
}

function makeZip(files, date = new Date()) {
  const time = date.getHours() << 11 | date.getMinutes() << 5 | date.getSeconds() >> 1;
  const day = Math.max(0, date.getFullYear() - 1980) << 9 | (date.getMonth() + 1) << 5 | date.getDate();
  /* each number is [bytes, value], stored lowest byte first */
  const pack = numbers => {
    const out = [];
    for (const [size, value] of numbers) for (let i = 0; i < size; i++) out.push((value >>> (8 * i)) & 255);
    return Uint8Array.from(out);
  };
  const body = [], index = [];
  let offset = 0, indexSize = 0;
  for (const [path, bytes] of files) {
    const name = new TextEncoder().encode(path);
    /* version 2.0, UTF-8 names, not compressed */
    const shared = [[2, 20], [2, 0x800], [2, 0], [2, time], [2, day], [4, crc32(bytes)],
      [4, bytes.length], [4, bytes.length], [2, name.length], [2, 0]];
    const head = pack([[4, 0x04034b50], ...shared]);
    const entry = pack([[4, 0x02014b50], [2, 20], ...shared, [2, 0], [2, 0], [2, 0], [4, 0], [4, offset]]);
    body.push(head, name, bytes);
    index.push(entry, name);
    offset += head.length + name.length + bytes.length;
    indexSize += entry.length + name.length;
  }
  const end = pack([[4, 0x06054b50], [2, 0], [2, 0], [2, files.length], [2, files.length],
    [4, indexSize], [4, offset], [2, 0]]);
  return new Blob([...body, ...index, end], { type: "application/zip" });
}
