// JSON schema for beautifyrc
package mypackage

import "strings"

#Jsbeautifyrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jsbeautifyrc")
	matchN(5, [#CHJProperties & {
		...
	}, #HJProperties & {
		...
	}, #CProperties & {
		...
	}, #HProperties & {
		...
	}, #JProperties & {
		...
	}])

	#CHJProperties: {
		// Indent size. [JS,CSS,HTML]
		indent_size?: int

		// Indentation character. [JS,CSS,HTML]
		indent_char?: strings.MaxRunes(1)

		// Character(s) to use as line terminators. [JS,CSS,HTML]
		eol?: string

		// Indent with tabs, overrides 'indent_size' and 'indent_char'
		// [JS,CSS,HTML]
		indent_with_tabs?: bool

		// Ensure newline at end of file. [JS,CSS,HTML]
		end_with_newline?: bool

		// Preserve line-breaks. [JS,CSS,HTML]
		preserve_newlines?: bool
		...
	}

	#CProperties: {
		// Add a newline between multiple selectors. [CSS]
		selector_separator_newline?: bool

		// Add a newline between CSS rules. [CSS]
		newline_between_rules?: bool

		// (Deprecated: use space_around_combinator) [CSS]
		space_around_selector_separator?: bool

		// Ensure space around selector separators (>+~). [CSS]
		space_around_combinator?: bool
		...
	}

	#HJProperties: {
		// Number of line-breaks to be preserved in one chunk. [JS,HTML]
		max_preserve_newlines?: int

		// [collapse|expand|end-expand|none][,preserve-inline] [JS,HTML]
		brace_style?: "collapse" | "expand" | "end-expand" | "none" | "collapse,preserve-inline" | "expand,preserve-inline" | "end-expand,preserve-inline" | "none,preserve-inline"

		// Wrap lines at next opportunity after N characters. [JS,HTML]
		wrap_line_length?: int
		...
	}

	#HProperties: {
		// HTLM void elements - aka self-closing tags. [HTML]
		void_elements?: [...string]

		// Wrap attributes to new lines. [HTML]
		wrap_attributes?: "auto" | "force" | "force-aligned" | "force-expand-multiline"

		// Indent wrapped attributes to after N characters. Defaults to
		// 'indent_size'. [HTML]
		wrap_attributes_indent_size?: number

		// Indent <head> and <body> sections. [HTML]
		indent_inner_html?: bool

		// [keep|separate|normal] [HTML]
		indent_scripts?: "keep" | "separate" | "normal"

		// List of tags that should not be reformatted. [HTML]
		unformatted?: [...string]

		// List of tags whose content should not be reformatted. [HTML]
		content_unformatted?: [...string]

		// List of tags that should have an extra newline before them.
		// [HTML]
		extra_liners?: [...string]

		// Indent elements within html <body> element. [HTML]
		indent_body_inner_html?: bool

		// Indent elements within html <head> element. [HTML]
		indent_head_inner_html?: bool

		// format and indent {{#foo}} and {{/foo}}. [HTML]
		indent_handlebars?: bool
		...
	}

	#JProperties: {
		// Initial indentation level. [JS]
		indent_level?: int

		// Add padding spaces within parentheses, ie. f( a, b ). [JS]
		space_in_paren?: bool

		// Leave space in empty parentheses, ie. f( ). [JS]
		space_in_empty_paren?: bool

		// Enable jslint-stricter mode. (Forces
		// 'space_after_anon_function') [JS]
		jslint_happy?: bool

		// Add a space before an anonymous function's parens, ie. function
		// (). [JS]
		space_after_anon_function?: bool

		// Break chained method calls across subsequent lines. [JS]
		break_chained_methods?: bool

		// Preserve array indentation. [JS]
		keep_array_indentation?: bool

		// Preserve function indentation. [JS]
		keep_function_indentation?: bool

		// Ensure a space before conditional statement. [JS]
		space_before_conditional?: bool

		// Decode printable characters encoded in xNN notation. [JS]
		unescape_strings?: bool

		// Put commas at the beginning of new line instead of end. [JS]
		comma_first?: bool

		// Move operators to before or after a new line, or keep as is.
		// [JS]
		operator_position?: "before-newline" | "after-newline" | "preserve-newline"

		// Pass E4X xml literals through untouched. [JS]
		e4x?: bool

		// Unindent chained methods. [JS]
		unindent_chained_methods?: bool
		...
	}
}
