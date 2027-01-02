/// Keeps a Latin address or an email in its own reading order inside Arabic
/// text. Without it, a leading street number jumps to the other end.
String isolateText(String value) => '\u2068$value\u2069';

/// The same for a value that always reads left to right, such as a phone
/// number. Without it, "+216…" shows as "216…+" in Arabic.
String isolateNumber(String value) => '\u2066$value\u2069';
