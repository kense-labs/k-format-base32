namespace radix;
import std;
inline fn message(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid character"; } if rc == 2 { return "invalid length or padding"; } if rc == 3 { return "nonzero tail bits"; } return "invalid options"; }
fn encode(src: const u8[:], alphabet: const u8[:], width: i64, quantum: i64, padded: bool, out: u8[>..]&) {
    let a = alphabet[0..32];
    let start = out.len; var bits = 0; var v = 0;
    var buf: u8[64] = [0; 64]; var bi: i64 = 0;
    for c in src {
        v = (v << 8) | (c as i64); bits += 8;
        while bits >= 5 {
            bits -= 5; buf[bi & 63] = a[(v >> bits) & 31]; bi += 1;
            if bi == 64 { out.append(buf[..]); bi = 0; }
            v &= (1 << bits) - 1;
        }
    }
    if bits > 0 { buf[bi & 63] = a[(v << (5 - bits)) & 31]; bi += 1; }
    if bi > 0 { out.append(buf[0..bi]); }
    if padded { while ((out.len - start) & 7) != 0 { out.push(61); } }
}
fn decode(src: const u8[:], alphabet: const u8[:], width: i64, quantum: i64, padded: bool, fold: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    var lookup: i8[256] = [-1; 256];
    for c, j in alphabet {
        let ci = c as i64; lookup[ci] = j as! i8;
        if fold && ci >= 65 && ci <= 90 { lookup[ci + 32] = j as! i8; }
    }
    var bits = 0; var v = 0; var temp: u8[>..] = []; var count = 0; var padding = 0; var p = 0; var row = 1; var column = 1;
    var last_row = 1; var last_col = 1;
    let n = src.len;
    while p >= 0 && p < n {
        line = row; col = column; let c = src[p]; p += 1;
        if wrapped && (c == 10 || c == 13) {
            if c == 13 && p < n && src[p] == 10 { p += 1; } row += 1; column = 1; continue;
        }
        column += 1;
        if c == 61 {
            if !padded || (count & 7) == 0 || padding >= 8 - (count & 7) { return 2; }
            padding += 1; continue;
        }
        if padding != 0 { return 2; }
        let x = lookup[c as i64] as i64; if x < 0 { return 1; }
        last_row = row; last_col = column - 1; count += 1; v = (v << 5) | x; bits += 5;
        if bits >= 8 { bits -= 8; temp.push((v >> bits) as! u8); v &= (1 << bits) - 1; }
    }
    line = row; col = column;
    if bits >= 5 || (padded && ((count + padding) & 7) != 0) { return 2; }
    if v != 0 { line = last_row; col = last_col; return 3; }
    out.append(temp); return 0;
}
