namespace format_base32;
import std;
import .internal.radix;

inline fn base32_diagnostic(rc: i64) -> const u8[:] { return radix::message(rc); }

inline fn alphabet(hex: bool) -> const u8[:] {
    return if hex { "0123456789ABCDEFGHIJKLMNOPQRSTUV" } else { "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567" };
}

inline fn encoded_len(src_len: i64, padded: bool) -> i64 {
    if src_len <= 0 { return 0; }
    if padded { return ((src_len + 4) / 5) * 8; }
    return (src_len * 8 + 4) / 5;
}

inline fn decoded_max_len(b32_len: i64) -> i64 {
    if b32_len <= 0 { return 0; }
    return (b32_len * 5) / 8;
}

inline fn encode_base32(src: const u8[:], hex: bool, padded: bool, out: u8[>..]&) {
    radix::encode(src, alphabet(hex), 5, 8, padded, out);
}

inline fn decode_base32(src: const u8[:], hex: bool, padded: bool, fold: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    return radix::decode(src, alphabet(hex), 5, 8, padded, fold, wrapped, out, line, col);
}

inline fn encode_std(src: const u8[:], out: u8[>..]&) {
    radix::encode(src, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567", 5, 8, true, out);
}

inline fn decode_std(src: const u8[:], out: u8[>..]&) -> bool {
    var line: i64 = 0;
    var col: i64 = 0;
    return radix::decode(src, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567", 5, 8, true, false, false, out, line, col) == 0;
}

fn is_valid_base32(src: const u8[:], hex: bool, padded: bool, fold: bool, wrapped: bool) -> bool {
    var tmp: u8[>..] = [];
    var line: i64 = 0;
    var col: i64 = 0;
    return radix::decode(src, alphabet(hex), 5, 8, padded, fold, wrapped, tmp, line, col) == 0;
}
