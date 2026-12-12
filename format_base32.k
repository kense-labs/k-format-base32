namespace format_base32;
import std;
import .internal.radix;
fn base32_diagnostic(rc: i64) -> const u8[:] { return radix::message(rc); }
fn alphabet(hex: bool) -> const u8[:] { return if hex { "0123456789ABCDEFGHIJKLMNOPQRSTUV" } else { "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567" }; }
fn encode_base32(src: const u8[:], hex: bool, padded: bool, out: u8[>..]&) {
    radix::encode(src, alphabet(hex), 5, 8, padded, out);
}
fn decode_base32(src: const u8[:], hex: bool, padded: bool, fold: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    return radix::decode(src, alphabet(hex), 5, 8, padded, fold, wrapped, out, line, col);
}
