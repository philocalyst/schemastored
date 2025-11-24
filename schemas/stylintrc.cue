// JSON schema for Stylint configuration files
package mypackage

#Stylintrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/stylintrc.json")

	// @block keyword preference
	//
	// Expect the @block keyword when defining block variables.
	blocks?: false | "never" | "always"

	// Brackets preference
	//
	// Expect {} when declaring a selector.
	brackets?: false | "never" | "always"

	// Colon preference
	//
	// Expect : when declaring a property.
	colons?: false | "never" | "always"

	// Colors preference
	//
	// Enforce variables when defining hex values
	colors?: false | "always"

	// CommaSpace preference
	//
	// Enforce or disallow spaces after commas.
	commaSpace?: false | "never" | "always"

	// CommentSpace preference
	//
	// Enforce or disallow spaces after line comments ('// comment' vs
	// '//comment').
	commentSpace?: false | "never" | "always"

	// CssLiteral preference
	//
	// By default Stylint ignores @css blocks. If set to true however,
	// it will throw a warning if @css is used.
	cssLiteral?: false | "never"

	// Custom Properties array.
	//
	// In Stylus you have the option of using mixins transparently,
	// like css properties. Because of how Stylus' syntax works, this
	// rule also allows you to add adhoc support for custom
	// properties as needed by just added the name of the property to
	// this array.
	customProperties?: [...]

	// Max selector depth preference
	//
	// Sets the max selector depth. If set to 4, max selector depth
	// will be 4 indents. Pseudo selectors like &:first-child or
	// &:hover won't count towards the limit. Set to false if you
	// don't want to check for this
	depthLimit?: bool | int

	// Duplicates preference
	//
	// Checks if selector or property duplicated unnecessarily.
	duplicates?: bool

	// Property efficiency preference
	//
	// Check for places where properties can be written more
	// efficiently. (Example: prefer margin 0 over margin 0 0)
	efficient?: false | "never" | "always"

	// Exclude files preference
	//
	// Exclude certain file patterns from linting. (Example:
	// ['vendor/**/*', 'node_modules/**/*'])
	exclude?: [...]

	// Extend(s) preference
	//
	// Pass in either @extend or @extends to enforce one, or false to
	// enforce neither.
	extendPref?: false | "@extend" | "@extends"

	// Global Duplicate rules preference
	//
	// Works in conjunction with duplicates. Does nothing on its own.
	// If false, duplicates will check for dupes within individual
	// files only. If true, duplicates will check for dupes across
	// all files.
	globalDupe?: bool

	// GroupOutputByFile schema.
	//
	// Stylint's default setting groups errors and warnings by file
	// when outputting. You can disable this if you want.
	groupOutputByFile?: bool

	// IndentPref preference.
	//
	// Number of spaces to indent.
	indentPref?: bool | int

	// LeadingZero preference
	//
	// Enforce or disallow unnecessary leading zeroes on decimal
	// points.
	leadingZero?: false | "never" | "always"

	// Max number of errors preference
	//
	// Set 'max' number of Errors.
	maxErrors?: bool | int

	// Max number of warnings preference
	//
	// Set 'max' number of Warnings.
	maxWarnings?: bool | int

	// Allow mixed hard & soft tabs
	//
	// Returns true if mixed spaces and tabs are found. If a number is
	// passed to indentPref, it assumes soft tabs (ie, spaces), and
	// if false is passed to indentPref it assumes hard tabs. If soft
	// tabs, outputs warning/error if hard tabs used. If hard tabs,
	// outputs warning/error if unnecessary extra spaces found.
	mixed?: bool

	// Mixins
	//
	// In Stylus you have the option of using mixins transparently,
	// like css properties. Because of how Stylus' syntax works, this
	// rule also allows you to add adhoc support for custom mixins as
	// needed by just added the name of the mixin to this array.
	mixins?: [...]

	// Naming Convention
	//
	// Enforce a particular naming convention when declaring classes,
	// ids, and variables. Throws a warning if you don't follow the
	// convention.
	namingConvention?: false | "lowercase-dash" | "lowercase_underscore" | "camelCase" | "BEM"

	// NamingConventionStrict schema.
	//
	// By default, namingConvention only looks at variable names. If
	// namingConventionStrict is set to true, namingConvention will
	// also look at class and id names. If you have a lot of 3rd
	// party css you can't change you might want to leave this off.
	namingConventionStrict?: bool

	// None preference.
	//
	// If 'always' check for places where none used instead of 0. If
	// 'never' check for places where 0 could be used instead of
	// none.
	none?: false | "always" | "never"

	// NoImportant preference.
	//
	// If true, show warning when !important is found.
	noImportant?: bool

	// ParenSpace preference.
	//
	// Enforce or disallow use of extra spaces inside parens.
	parenSpace?: false | "always" | "never"

	// Placeholders preference
	//
	// Enforce extending placeholder vars when using @extend(s)
	// (prefer @extends $placeholder over $extends .some-class)
	placeholders?: false | "always" | "never"

	// PrefixVarsWithDollar preference
	//
	// Enforce use of $ when defining a variable. In Stylus using a $
	// when defining a variable is optional, but is a good idea if
	// you want to prevent ambiguity. Not including the $ sets up
	// situations where you wonder: 'Is this a variable or a value?'
	// For instance: padding $default is easier to understand than
	// padding default.
	prefixVarsWithDollar?: false | "always" | "never"

	// Quote style preference
	//
	// Enforce consistent quotation style.
	quotePref?: false | "single" | "double"

	// ReporterOptions schema.
	//
	// Customize reporter output.
	reporterOptions?: {
		// Columns schema.
		columns?: [...string]

		// ColumnSplitter schema.
		columnSplitter?: bool | string

		// ShowHeaders schema.
		showHeaders?: _

		// Truncate schema.
		truncate?: bool
		...
	}

	// Semicolon preference
	//
	// Enforce or disallow semicolons
	semicolons?: false | "always" | "never"

	// Property sorting order preference
	//
	// Enforce a particular sort order when declaring properties.
	// Throws a warning if you don't follow the order.
	sortOrder?: bool | string | [...]

	// One-liners preference
	//
	// Enforce putting properties on new lines.
	stackedProperties?: false | "always" | "never"

	// TrailingWhitespace preference
	//
	// An explanation about the purpose of this instance.
	trailingWhitespace?: false | "never"

	// Universal preference
	//
	// Looks for instances of the inefficient * selector. Lots of
	// resets use this, for good reason (resetting box model), but
	// past that you really don't need this selector, and you should
	// avoid it if possible.
	universal?: false | "never"

	// Valid preference
	//
	// Check that a property is valid CSS or HTML.
	valid?: bool

	// ZeroUnits preference
	//
	// Looks for instances of 0px. You don't need the px. Checks all
	// units, not just px.
	zeroUnits?: false | "never"

	// ZIndexNormalize preference
	//
	// Enforce some (very) basic z-index sanity. Any number passed in
	// will be used as the base for your z-index values. Throws an
	// error if your value is not normalized.
	zIndexNormalize?: bool | int
	...
}
