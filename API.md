# format_base32 API

Import as `format_base32`.

```k
fn base32_diagnostic(rc: i64) -> const u8[:]
fn alphabet(hex: bool) -> const u8[:]
fn encoded_len(src_len: i64, padded: bool) -> i64
fn decoded_max_len(b32_len: i64) -> i64
fn encode_base32(src: const u8[:], hex: bool, padded: bool, out: u8[>..]&)
fn decode_base32(src: const u8[:], hex: bool, padded: bool, fold: bool, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64
fn encode_std(src: const u8[:], out: u8[>..]&)
fn decode_std(src: const u8[:], out: u8[>..]&) -> bool
fn is_valid_base32(src: const u8[:], hex: bool, padded: bool, fold: bool, wrapped: bool) -> bool
```
