import std;
import format_base32 from "..";
fn main() {
    var out = str(""); var row = 0; var col = 0;
    assert(format_base32::decode_base32("MZXW6\r\nYTBOI======", false, true, false, true, out, row, col) == 0 && out[..] == "foobar");
    assert(format_base32::decode_base32("CPNMUOJ1E8======", true, true, false, false, out, row, col) == 0 && out[..] == "foobarfoobar");
    assert(format_base32::base32_diagnostic(format_base32::decode_base32("MZ======", false, true, false, false, out, row, col)) == "nonzero tail bits" && col == 2);
    assert(format_base32::decode_base32("MY\r\n0", false, false, false, true, out, row, col) == 1 && row == 2 && col == 1 && out.len == 12);
    assert(format_base32::decode_base32("my", false, false, true, false, out, row, col) == 0 && out[12] == 102);
    assert(format_base32::encoded_len(6, true) == 16 && format_base32::encoded_len(6, false) == 10);
    assert(format_base32::decoded_max_len(16) == 10);
    assert(format_base32::is_valid_base32("MZXW6YTBOI======", false, true, false, false));
    assert(!format_base32::is_valid_base32("MZXW6YTBOI!", false, true, false, false));
    var se: u8[>..] = []; format_base32::encode_std("foobar", se);
    assert(se[..] == "MZXW6YTBOI======");
    var sd: u8[>..] = []; assert(format_base32::decode_std(se[..], sd) && sd[..] == "foobar");
    var encoded = str(""); format_base32::encode_base32(",\r\n|\x00", false, false, encoded);
    var back = str(""); assert(format_base32::decode_base32(encoded, false, false, false, false, back, row, col) == 0 && back[..] == ",\r\n|\x00");
    var big32: u8[50] = [97; 50]; var b32e: u8[>..] = []; var b32d: u8[>..] = []; var bl = 0; var bc = 0;
    format_base32::encode_base32(big32[..], false, true, b32e);
    assert(format_base32::decode_base32(b32e[..], false, true, true, true, b32d, bl, bc) == 0 && b32d[..] == big32[..]);
    print("E2E OK");
}
