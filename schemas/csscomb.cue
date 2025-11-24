// A CSS Comb config schema
package mypackage

import (
	"list"
	"strings"
)

#Csscomb: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/csscomb.json")

	// A list of files to ignore in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	exclude?: list.UniqueItems() & [...strings.MinRunes(1)]
	verbose?: bool

	// Whether to add missing semicolon in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"always-semicolon"?: bool

	// A block indent style in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"block-indent"?: string

	// A hexadecimal color style in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"color-case"?: "lower" | "upper"

	// Whether to expand hexadecimal color or use shorthand in the
	// current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"color-shorthand"?: bool

	// Whether to unify case of element selector in the current
	// project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"element-case"?: "lower" | "upper"

	// Whether to add a trailing line break in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"eof-newline"?: bool

	// Whether to add leading zero in a dimension in the current
	// project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"leading-zero"?: bool

	// A quote style in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	quotes?: "single" | "double"

	// Whether to remove empty rulesets
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"remove-empty-rulesets"?: bool

	// A space style after a colon in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-after-colon"?: string

	// A space style after a combinator in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-after-combinator"?: string

	// A space style after an opening brace in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-after-opening-brace"?: string

	// A space style after a selector delimiter in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-after-selector-delimiter"?: string

	// A space style after a closing brace in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-after-closing-brace"?: string

	// A space style before a colon in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-before-colon"?: string

	// A space style before a combinator in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-before-combinator"?: string

	// A space style before an opening brace in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-before-opening-brace"?: string

	// A space style before a selector delimiter in the current
	// project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-before-selector-delimiter"?: string

	// A space style between declarations in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"space-between-declarations"?: string

	// Whether to trim trailing space in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"strip-spaces"?: bool

	// Whether to remove unit in zero-valued dimension in the current
	// project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"unitless-zero"?: bool

	// Whether to align prefix in property and value in the current
	// project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"vendor-prefix-align"?: bool

	// A sort order in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"sort-order"?: [...[...string]]
	"tab-size"?: bool

	// A sort style of unknown properties in the current project
	// https://github.com/csscomb/csscomb.js/blob/dev/doc/configuration.md#create-custom-config
	"sort-order-fallback"?: string
	...
}
