// JSON schema for HTMLHint configuration files
package mypackage

#Htmlhint: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/htmlhint.json")

	// Alt of img must be present and alt of area[href] and
	// input[type=image] must be set value.
	"alt-require"?: bool

	// Attribute name must be lowercase.
	"attr-lowercase"?: bool

	// The same attribute can't be specified twice.
	"attr-no-duplication"?: bool

	// Attributes should be sorted in an order.
	"attr-sorted"?: bool

	// Attribute value can't not use unsafe chars.
	"attr-unsafe-chars"?: bool

	// Attribute value must closed by double quotes.
	"attr-value-double-quotes"?: bool

	// Class attributes should not contain duplicate values. Other
	// attributes can be checked via configuration.
	"attr-value-no-duplication"?: bool

	// Attribute must set value.
	"attr-value-not-empty"?: bool

	// Attribute value must closed by single quotes.
	"attr-value-single-quotes"?: bool

	// No leading or trailing spaces inside attribute values.
	"attr-whitespace"?: bool

	// The type attribute of a button element must be present with a
	// valid value: button, submit, or reset.
	"button-type-require"?: bool

	// Doctype must be first.
	"doctype-first"?: bool

	// Doctype must be HTML5.
	"doctype-html5"?: bool

	// A frame or iframe element must have an accessible name.
	"frame-title-require"?: bool

	// A H1 heading element is required in HTML documents.
	"h1-require"?: bool

	// The script tag can not be used in head.
	"head-script-disabled"?: bool

	// Href must be absolute or relative.
	"href-abs-or-rel"?: false | "abs" | "rel"

	// The lang attribute of an <html> element must be present and
	// should be valid.
	"html-lang-require"?: bool

	// Id and class can not use ad keyword, it will blocked by adblock
	// software.
	"id-class-ad-disabled"?: bool

	// Id and class value must meet some rules: underline, dash, hump.
	"id-class-value"?: false | "underline" | "dash" | "hump"

	// ID attributes must be unique in the document.
	"id-unique"?: bool

	// Inline script cannot be used.
	"inline-script-disabled"?: bool

	// Inline style cannot be used.
	"inline-style-disabled"?: bool

	// A main element is required within the <body> tag.
	"main-require"?: bool

	// A meta charset is required within the <head> tag.
	"meta-charset-require"?: bool

	// A meta description is required within the <head> tag.
	"meta-description-require"?: bool

	// A meta viewport is required within the <head> tag.
	"meta-viewport-require"?: bool

	// Spaces and tabs can not mixed in front of line.
	"space-tab-mixed-disabled"?: false | "space" | "tab"

	// Special characters must be escaped.
	"spec-char-escape"?: bool

	// Src of img(script,link) must set value. Empty of src will visit
	// current page twice.
	"src-not-empty"?: bool

	// Style tag can not be used.
	"style-disabled"?: bool

	// Disallows the use of obsolete HTML tags.
	"tag-no-obsolete"?: bool

	// Tag must be paired.
	"tag-pair"?: bool

	// The empty tag must closed by self.
	"tag-self-close"?: bool

	// Tagname must be lowercase.
	"tagname-lowercase"?: bool

	// Tagname must not contain any characters beside letters,
	// numbers, ”-”, ”:” or ”_”.
	"tagname-specialchars"?: bool

	// Check if particular tags are self-closing or must include or
	// exclude particular tags.
	"tags-check"?: bool

	// title must be present in head tag.
	"title-require"?: bool
	...
}
