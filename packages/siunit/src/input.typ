/// The text of a string or of raw content such as `` `\meter` ``.
#let text-of(value, what) = {
  if type(value) == str { return value }
  if type(value) == content and value.func() == raw { return value.text }
  panic(what + " must be a string or raw text, not " + repr(value))
}
