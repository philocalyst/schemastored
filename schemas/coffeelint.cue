// JSON schema for coffeelint.json files
package mypackage

#Coffeelint: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/coffeelint.json")

	// This rule checks to see that there is spacing before and after
	// the arrow operator that declares a function. [default level:
	// ignore]
	arrow_spacing?: #base

	// This rule checks to see that there is the proper spacing inside
	// curly braces. The spacing amount is specified by `spaces`. The
	// spacing amount for empty objects is specified by
	// `empty_object_spaces`. [default level: ignore]
	braces_spacing?: #base & (null | bool | number | string | [...] | {
		empty_object_spaces?: (0 | 1) & int
		spaces?:              (0 | 1) & int
		...
	})

	// This rule mandates that all class names are CamelCased. Camel
	// casing class names is a generally accepted way of
	// distinguishing constructor functions - which require the `new`
	// prefix to behave properly - from plain old functions. [default
	// level: error]
	camel_case_classes?: #base

	// [default level: error]
	coffeescript_error?: #base

	// This rule checks to see that there is spacing before and after
	// the colon in a colon assignment (i.e., classes, objects).
	// [default level: ignore]
	colon_assignment_spacing?: #base & (null | bool | number | string | [...] | {
		spacing?: {
			left?:  (0 | 1) & int
			right?: (0 | 1) & int
			...
		}
		...
	})

	// Examine the complexity of your application. [default level:
	// ignore]
	cyclomatic_complexity?: #base & (null | bool | number | string | [...] | {
		value?: int
		...
	})

	// Prevents defining duplicate keys in object literals and
	// classes. [default level: error]
	duplicate_key?: #base

	// Requires constructors with no parameters to include the parens.
	// [default level: ignore]
	empty_constructor_needs_parens?: #base

	// This rule makes sure that parentheses are around
	// comprehensions. [default level: warn]
	ensure_comprehensions?: #base

	// Checks that the file ends with a single newline. [default
	// level: ignore]
	eol_last?: #base

	// This rule imposes a standard number of spaces to be used for
	// indentation. Since whitespace is significant in CoffeeScript,
	// it's critical that a project chooses a standard indentation
	// format and stays consistent. Other roads lead to darkness.
	// [default level: error]
	indentation?: #base & (null | bool | number | string | [...] | {
		value?: int
		...
	})

	// This rule ensures your project uses only windows or unix line
	// endings. [default level: ignore]
	line_endings?: #base & (null | bool | number | string | [...] | {
		value?: "unix" | "windows"
		...
	})

	// This rule imposes a maximum line length on your code. [default
	// level: error]
	max_line_length?: #base & (null | bool | number | string | [...] | {
		value?:         int
		limitComments?: bool
		...
	})

	// Warns when you use `this` inside a function that wasn't defined
	// with a fat arrow. This rule does not apply to methods defined
	// in a class, since they have `this` bound to the class instance
	// (or the class itself, for class methods). [default level:
	// ignore]
	missing_fat_arrows?: #base

	// Checks the number of newlines between classes and other code.
	// [default level: ignore]
	newlines_after_classes?: #base & (null | bool | number | string | [...] | {
		value?: int
		...
	})

	// Backticks allow snippets of JavaScript to be embedded in
	// CoffeeScript. While some folks consider backticks useful in a
	// few niche circumstances, they should be avoided because so
	// none of JavaScript's 'bad parts', like with and eval, sneak
	// into CoffeeScript. [default level: error]
	no_backticks?: #base

	// This rule detects the `debugger` statement. [default level:
	// warn]
	no_debugger?: #base

	// Disallows declaring empty functions. The goal of this rule is
	// that unintentional empty callbacks can be detected. [default
	// level: ignore]
	no_empty_functions?: #base

	// This rule prohibits empty parameter lists in function
	// definitions. [default level: ignore]
	no_empty_param_list?: #base

	// This rule prohibits implicit braces when declaring object
	// literals. Implicit braces can make code more difficult to
	// understand, especially when used in combination with optional
	// parenthesis. [default level: ignore]
	no_implicit_braces?: #base & (null | bool | number | string | [...] | {
		strict?: bool
		...
	})

	// This rule prohibits implicit parens on function calls. [default
	// level: ignore]
	no_implicit_parens?: #base

	// This rule prohibits string interpolation in a single quoted
	// string. [default level: ignore]
	no_interpolation_in_single_quotes?: #base

	// This rule warns about nested string interpolation, as it tends
	// to make code harder to read and understand. [default level:
	// warn]
	no_nested_string_interpolation?: #base

	// This rule forbids the increment and decrement arithmetic
	// operators. Some people believe the `++` and `--` to be cryptic
	// and the cause of bugs due to misunderstandings of their
	// precedence rules. [default level: ignore]
	no_plusplus?: #base

	// Warns when you use the fat arrow for a private function inside
	// a class definition scope. It is not necessary and it does not
	// do anything. [default level: warn]
	no_private_function_fat_arrows?: #base

	// This rule checks that no stand alone `@` are in use, they are
	// discouraged. [default level: ignore]
	no_stand_alone_at?: #base & {
		...
	}

	// This rule forbids tabs in indentation. Enough said. [default
	// level: error]
	no_tabs?: #base & {
		...
	}

	// This rule prohibits `this`. Use `@` instead. [default level:
	// ignore]
	no_this?: #base

	// This rule forbids throwing string literals or interpolations.
	// While JavaScript (and CoffeeScript by extension) allow any
	// expression to be thrown, it is best to only throw `Error`
	// objects, because they contain valuable debugging information
	// like the stack trace. [default level: error]
	no_throwing_strings?: #base

	// This rule prohibits trailing semicolons, since they are
	// needless cruft in CoffeeScript. [default level: error]
	no_trailing_semicolons?: #base

	// This rule forbids trailing whitespace in your code, since it is
	// needless cruft. [default level: error]
	no_trailing_whitespace?: #base & (null | bool | number | string | [...] | {
		allowed_in_comments?:    bool
		allowed_in_empty_lines?: bool
		...
	})

	// This rule prohibits double quotes unless string interpolation
	// is used or the string contains single quotes. [default level:
	// ignore]
	no_unnecessary_double_quotes?: #base

	// Disallows defining functions with fat arrows when `this` is not
	// used within the function. [default level: warn]
	no_unnecessary_fat_arrows?: #base

	// Requires constructors with parameters to include the parens.
	// [default level: ignore]
	non_empty_constructor_needs_parens?: #base

	// This rule prohibits `&&`, `||`, `==`, `!=` and `!`. Use `and`,
	// `or`, `is`, `isnt`, and `not` instead. `!!` (for converting to
	// a boolean) is ignored. [default level: ignore]
	prefer_english_operator?: #base

	// This rule enforces that operators have space around them.
	// [default level: ignore]
	space_operators?: #base

	// This rule checks to make sure you have a space after commas.
	// [default level: ignore]
	spacing_after_comma?: #base

	// This rule detects when changes are made by transform function,
	// and warns that line numbers are probably incorrect. [default
	// level: warn]
	transform_messes_up_line_numbers?: #base

	#base: {
		// Determines the error level
		level?: "error" | "warn" | "ignore"
		...
	}
	...
}
