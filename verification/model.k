import std;
import format_base32 from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let vectors = ["", "74======", "777A====", "777P2===", "777P37A=", "777P37H3", "777P37H37I======", "777P37H37L4Q====", "777P37H37L47Q===", "777P37H37L47R5Y=", "777P37H37L47R57W", "777P37H37L47R57W6U======", "777P37H37L47R57W6X2A====", "777P37H37L47R57W6X2PG===", "777P37H37L47R57W6X2PH4Q=", "777P37H37L47R57W6X2PH4XR", "777P37H37L47R57W6X2PH4XR6A======", "", "74", "777A", "777P2", "777P37A", "777P37H3", "777P37H37I", "777P37H37L4Q", "777P37H37L47Q", "777P37H37L47R5Y", "777P37H37L47R57W", "777P37H37L47R57W6U", "777P37H37L47R57W6X2A", "777P37H37L47R57W6X2PG", "777P37H37L47R57W6X2PH4Q", "777P37H37L47R57W6X2PH4XR", "777P37H37L47R57W6X2PH4XR6A", "", "VS======", "VVV0====", "VVVFQ===", "VVVFRV0=", "VVVFRV7R", "VVVFRV7RV8======", "VVVFRV7RVBSG====", "VVVFRV7RVBSVG===", "VVVFRV7RVBSVHTO=", "VVVFRV7RVBSVHTVM", "VVVFRV7RVBSVHTVMUK======", "VVVFRV7RVBSVHTVMUNQ0====", "VVVFRV7RVBSVHTVMUNQF6===", "VVVFRV7RVBSVHTVMUNQF7SG=", "VVVFRV7RVBSVHTVMUNQF7SNH", "VVVFRV7RVBSVHTVMUNQF7SNHU0======", "", "VS", "VVV0", "VVVFQ", "VVVFRV0", "VVVFRV7R", "VVVFRV7RV8", "VVVFRV7RVBSG", "VVVFRV7RVBSVG", "VVVFRV7RVBSVHTO", "VVVFRV7RVBSVHTVM", "VVVFRV7RVBSVHTVMUK", "VVVFRV7RVBSVHTVMUNQ0", "VVVFRV7RVBSVHTVMUNQF6", "VVVFRV7RVBSVHTVMUNQF7SG", "VVVFRV7RVBSVHTVMUNQF7SNH", "VVVFRV7RVBSVHTVMUNQF7SNHU0"]; var k = 0; var j = 0; var data = str(""); for i in 16 { data.push((255 - i) as u8); }
    for hex in [false, true] { for padded in [true, false] { for n in 17 {
        var encoded = str(""); format_base32::encode_base32(data[0..n], hex, padded, encoded);
        for mode in 4 {
            var input = str(vectors[j]); if mode == 1 { input.append("\r\n!"); } if mode == 2 { input.push(61); } if mode == 3 { input.append("\n\r"); }
            var row = 0; var col = 0; var out = str("!"); let rc = format_base32::decode_base32(input, hex, padded, false, true, out, row, col);
            let valid = mode == 0 || mode == 3;
            let ok = encoded[..] == vectors[j] && (if valid { out[1..] == data[0..n] } else { out[..] == "!" && (mode != 1 || (row == 2 && col == 1)) });
            law(k, valid, rc == 0, ok); k += 1;
        } j += 1;
    } } }
    var se: u8[>..] = []; format_base32::encode_std("foobar", se);
    var sd: u8[>..] = []; let dok = format_base32::decode_std(se[..], sd);
    law(k, true, dok, sd[..] == "foobar" && format_base32::encoded_len(6, true) == 16 && format_base32::decoded_max_len(16) == 10 && format_base32::is_valid_base32(se[..], false, true, false, false));
}
