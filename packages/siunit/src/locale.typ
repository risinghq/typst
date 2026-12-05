// Decimal markers follow CLDR 48 for each language and region. The words join
// ranges and lists.

#let _languages = (
  en: (
    marker: ".",
    comma: "AT BE CZ DE DK EE ES FI FR GE HU ID IT LT LV NL NO PL PT RO SE SI SK UA ZA",
    to: "to",
    last: "and",
  ),
  es: (marker: ",", point: "BR BZ CU DO GT HN MX NI PA PE PR SV US", to: "a", last: "y"),
  pt: (marker: ",", to: "a", last: "e"),
  fr: (marker: ",", to: "à", last: "et"),
  de: (marker: ",", point: "CH LI", to: "bis", last: "und"),
  it: (marker: ",", point: "CH", to: "a", last: "e"),
)

#let _language(lang, option) = {
  assert(
    lang in _languages,
    message: "no defaults for the language `" + lang + "`: set " + option,
  )
  _languages.at(lang)
}

#let decimal-marker(lang, region) = {
  let language = _language(lang, "output-decimal-marker")
  if region != none {
    if region in language.at("comma", default: "").split(" ") { return "," }
    if region in language.at("point", default: "").split(" ") { return "." }
  }
  language.marker
}

#let range-phrase(lang) = " " + _language(lang, "range-phrase").to + " "

/// The word between the last two items of a list.
#let list-word(lang, option) = " " + _language(lang, option).last + " "
