// JSON schema for the TSLint configuration files.
package mypackage

import (
	"list"
	"struct"
	"strings"
)

#Tslint: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/tslint.json")

	// The name of a built-in configuration preset, or a path or array
	// of paths to other configuration files which are extended by
	// this configuration. These values are handled using node module
	// resolution semantics.
	extends?: string | [...string]

	// A path to a directory or an array of paths to directories of
	// custom rules. These values are handled using node module
	// resolution semantics, if an `index.js` is placed in your rules
	// directory.
	rulesDirectory?: string | [...string]

	// A map of rules that will be used to lint TypeScript files.
	// These rules apply to `.ts` and `.tsx` files.
	rules?: matchN(2, [#tsRules, #rules])
	jsRules?: #rules

	// The severity level used when a rule specifies "default" as its
	// severity level. If undefined, "error" is used.
	defaultSeverity?: "error" | "warning" | "warn" | "off" | "none"

	// Additional linter options.
	linterOptions?: {
		// An array of globs. Any file matching these globs will not be
		// linted. All exclude patterns are relative to the configuration
		// file they were specified in.
		exclude?: [...string]
		...
	}

	#rule: bool | [_, ...] | {
		// Severity level. Level "error" will cause exit code 2.
		severity?: "default" | "error" | "warning" | "warn" | "off" | "none"
		...
	}

	#rules: null | bool | number | string | [...] | {
		// Enforces vertical alignment.
		align?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(6) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/align/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/align/definitions/options", _#defs."/definitions/rules/properties/align/definitions/options/items"])
			severity?: _
		})])

		// Requires parentheses around the parameters of arrow function
		// definitions.
		"arrow-parens"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/arrow-parens/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/arrow-parens/definitions/options", _#defs."/definitions/rules/properties/arrow-parens/definitions/options/items"])
			severity?: _
		})])

		// Suggests to convert `() => { return x; }` to `() => x`.
		"arrow-return-shorthand"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/arrow-return-shorthand/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/arrow-return-shorthand/definitions/options", _#defs."/definitions/rules/properties/arrow-return-shorthand/definitions/options/items"])
			severity?: _
		})])

		// Bans the use of specific functions or global methods.
		ban?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/ban/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/ban/definitions/options", _#defs."/definitions/rules/properties/ban/definitions/options/items"])
			severity?: _
		})])

		// Bans the comma operator.
		"ban-comma-operator"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// In a binary expression, a literal should always be on the
		// right-hand side if possible.
		// For example, prefer 'x + 1' over '1 + x'.
		"binary-expression-operand-order"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces PascalCased class and interface names.
		"class-name"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces formatting rules for single-line comments.
		"comment-format"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(5) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/comment-format/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/comment-format/definitions/options", _#defs."/definitions/rules/properties/comment-format/definitions/options/items"])
			severity?: _
		})])

		// Enforces documentation for important items be filled out.
		"completed-docs"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(11) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/completed-docs/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/completed-docs/definitions/options", _#defs."/definitions/rules/properties/completed-docs/definitions/options/items"])
			severity?: _
		})])

		// Enforces braces for `if`/`for`/`do`/`while` statements.
		curly?: matchN(2, [#rule, null | bool | number | string | [bool, ..._#defs."/definitions/rules/properties/curly/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/curly/definitions/options", _#defs."/definitions/rules/properties/curly/definitions/options/items"])
			severity?: _
		})])

		// Enforces a threshold of cyclomatic complexity.
		"cyclomatic-complexity"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/cyclomatic-complexity/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/cyclomatic-complexity/definitions/options", _#defs."/definitions/rules/properties/cyclomatic-complexity/definitions/options/items"])
			severity?: _
		})])

		// Warns when deprecated APIs are used.
		deprecation?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces UTF-8 file encoding.
		encoding?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Ensures the file ends with a newline.
		eofline?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces a certain header comment for all files, matched by a
		// regular expression.
		"file-header"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, ..._#defs."/definitions/rules/properties/file-header/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/file-header/definitions/options", _#defs."/definitions/rules/properties/file-header/definitions/options/items"])
			severity?: _
		})])

		// Enforces a consistent file naming convention.
		"file-name-casing"?: [_, _, ...] & [bool, matchN(1, [_#defs."/definitions/rules/properties/file-name-casing/definitions/file-name-cases", struct.MinFields(1) & {
			[string]: _#defs."/definitions/rules/properties/file-name-casing/definitions/file-name-cases"
		}]), ...]

		// Requires a `for ... in` statement to be filtered with an `if`
		// statement.
		forin?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows importing the specified modules directly via `import`
		// and `require`.
		// Instead only sub modules may be imported from that module.
		"import-blacklist"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/import-blacklist/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/import-blacklist/definitions/options", _#defs."/definitions/rules/properties/import-blacklist/definitions/options/items"])
			severity?: _
		})])

		// Ensures proper spacing between import statement keywords
		"import-spacing"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces indentation with tabs or spaces.
		indent?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, _#defs."/definitions/rules/properties/indent/definitions/options/items/0", _#defs."/definitions/rules/properties/indent/definitions/options/items/1", ...] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/indent/definitions/options", _#defs."/definitions/rules/properties/indent/definitions/options/items/0"])
			severity?: _
		})])

		// Enforces basic format rules for JSDoc comments.
		"jsdoc-format"?: matchN(2, [#rule, null | bool | number | string | [bool, ..._#defs."/definitions/rules/properties/jsdoc-format/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/jsdoc-format/definitions/options", _#defs."/definitions/rules/properties/jsdoc-format/definitions/options/items"])
			severity?: _
		})])

		// Only allows labels in sensible locations.
		"label-position"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces a consistent linebreak style.
		"linebreak-style"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/linebreak-style/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/linebreak-style/definitions/options", _#defs."/definitions/rules/properties/linebreak-style/definitions/options/items"])
			severity?: _
		})])

		// A file may not contain more than the specified number of
		// classes
		"max-classes-per-file"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, _#defs."/definitions/rules/properties/max-classes-per-file/definitions/options/items/0", _#defs."/definitions/rules/properties/max-classes-per-file/definitions/options/items/1"] & [_, _, ...] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/max-classes-per-file/definitions/options", _#defs."/definitions/rules/properties/max-classes-per-file/definitions/options/items/0"])
			severity?: _
		})])

		// Requires files to remain under a certain number of lines
		"max-file-line-count"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/max-file-line-count/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/max-file-line-count/definitions/options", _#defs."/definitions/rules/properties/max-file-line-count/definitions/options/items"])
			severity?: _
		})])

		// Requires lines to be under a certain max length.
		"max-line-length"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/max-line-length/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/max-line-length/definitions/options", _#defs."/definitions/rules/properties/max-line-length/definitions/options/items"])
			severity?: _
		})])

		// Enforces member ordering.
		"member-ordering"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/member-ordering/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/member-ordering/definitions/options", _#defs."/definitions/rules/properties/member-ordering/definitions/options/items"])
			severity?: _
		})])

		// Enforces blank line before return when not the only line in the
		// block.
		"newline-before-return"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires that chained method calls be broken apart onto
		// separate lines.
		"newline-per-chained-call"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires parentheses when invoking a constructor via the `new`
		// keyword.
		"new-parens"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows use of `arguments.callee`.
		"no-arg"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows bitwise operators.
		"no-bitwise"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows any type of assignment in conditionals.
		"no-conditional-assignment"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows one or more blank lines in a row.
		"no-consecutive-blank-lines"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-consecutive-blank-lines/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-consecutive-blank-lines/definitions/options", _#defs."/definitions/rules/properties/no-consecutive-blank-lines/definitions/options/items"])
			severity?: _
		})])

		// Bans the use of specified `console` methods.
		"no-console"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-console/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-console/definitions/options", _#defs."/definitions/rules/properties/no-console/definitions/options/items"])
			severity?: _
		})])

		// Disallows access to the constructors of `String`, `Number`, and
		// `Boolean`.
		"no-construct"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows `debugger` statements.
		"no-debugger"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows default exports in ES6-style modules.
		"no-default-export"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows multiple import statements from the same module.
		"no-duplicate-imports"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, _#defs."/definitions/rules/properties/no-duplicate-imports/definitions/options", ...] | close({
			// An option value or an array of multiple option values.
			options?:  _#defs."/definitions/rules/properties/no-duplicate-imports/definitions/options"
			severity?: _
		})])

		// Warns if 'super()' appears twice in a constructor.
		"no-duplicate-super"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Prevents duplicate cases in switch statements.
		"no-duplicate-switch-case"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows duplicate variable declarations in the same block
		// scope.
		"no-duplicate-variable"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-duplicate-variable/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-duplicate-variable/definitions/options", _#defs."/definitions/rules/properties/no-duplicate-variable/definitions/options/items"])
			severity?: _
		})])

		// Bans usage of the delete operator with computed key
		// expressions.
		"no-dynamic-delete"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows empty blocks.
		"no-empty"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-empty/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-empty/definitions/options", _#defs."/definitions/rules/properties/no-empty/definitions/options/items"])
			severity?: _
		})])

		// Disallows `eval` function invocations.
		"no-eval"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Forbid for…in statements
		// https://palantir.github.io/tslint/rules/no-for-in/
		"no-for-in"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])

		// Disallows iterating over an array with a for-in loop.
		"no-for-in-array"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows importing modules that are not listed as dependency
		// in the project's package.json.
		"no-implicit-dependencies"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, ...matchN(2, [_#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/0", _#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/1"])] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options", _#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/0", _#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/1"])
			severity?: _
		})])

		// Avoid import statements with side-effect.
		"no-import-side-effect"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-import-side-effect/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-import-side-effect/definitions/options", _#defs."/definitions/rules/properties/no-import-side-effect/definitions/options/items"])
			severity?: _
		})])

		// Warns on use of `${` in non-template strings.
		"no-invalid-template-strings"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows using the `this` keyword outside of classes.
		"no-invalid-this"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-invalid-this/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-invalid-this/definitions/options", _#defs."/definitions/rules/properties/no-invalid-this/definitions/options/items"])
			severity?: _
		})])

		// Disallow irregular whitespace outside of strings and comments
		"no-irregular-whitespace"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows the use constant number values outside of variable
		// assignments.
		// When no list of allowed values is specified, -1, 0 and 1 are
		// allowed by default.
		"no-magic-numbers"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-magic-numbers/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-magic-numbers/definitions/options", _#defs."/definitions/rules/properties/no-magic-numbers/definitions/options/items"])
			severity?: _
		})])

		// Forbid explicitly declared or implicitly returned union types
		// with both null and undefined as members
		// https://palantir.github.io/tslint/rules/no-null-undefined-union/
		"no-null-undefined-union"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])

		// Disallows use of the `null` keyword literal.
		"no-null-keyword"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows reassigning parameters.
		"no-parameter-reassignment"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows `/// <reference path=>` imports (use ES6-style
		// imports instead).
		"no-reference"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows unnecessary `return await`.
		"no-return-await"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows invocation of `require()`.
		"no-require-imports"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows shadowing variable declarations.
		"no-shadowed-variable"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-shadowed-variable/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-shadowed-variable/definitions/options", _#defs."/definitions/rules/properties/no-shadowed-variable/definitions/options/items"])
			severity?: _
		})])

		// Forbids array literals to contain missing elements.
		"no-sparse-arrays"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Forbids unnecessary string literal property access.
		// Allows `obj["prop-erty"]` (can't be a regular property access).
		// Disallows `obj["property"]` (should be `obj.property`).
		"no-string-literal"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Flags throwing plain strings or concatenations of strings
		// because only Errors produce proper stack traces.
		"no-string-throw"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows importing any submodule.
		"no-submodule-imports"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-submodule-imports/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-submodule-imports/definitions/options", _#defs."/definitions/rules/properties/no-submodule-imports/definitions/options/items"])
			severity?: _
		})])

		// Disallows falling through case statements.
		"no-switch-case-fall-through"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows unnecessary references to `this`.
		"no-this-assignment"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-this-assignment/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-this-assignment/definitions/options", _#defs."/definitions/rules/properties/no-this-assignment/definitions/options/items"])
			severity?: _
		})])

		// Disallows trailing whitespace at the end of a line.
		"no-trailing-whitespace"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(5) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-trailing-whitespace/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-trailing-whitespace/definitions/options", _#defs."/definitions/rules/properties/no-trailing-whitespace/definitions/options/items"])
			severity?: _
		})])

		// Replaces `x => f(x)` with just `f`.
		// To catch more cases, enable `only-arrow-functions` and
		// `arrow-return-shorthand` too.
		"no-unnecessary-callback-wrapper"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows classes that are not strictly necessary.
		"no-unnecessary-class"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(4) & [bool, ..._#defs."/definitions/rules/properties/no-unnecessary-class/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-unnecessary-class/definitions/options", _#defs."/definitions/rules/properties/no-unnecessary-class/definitions/options/items"])
			severity?: _
		})])

		// Forbids a 'var'/'let' statement or destructuring initializer to
		// be initialized to 'undefined'.
		"no-unnecessary-initializer"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows control flow statements, such as `return`, `continue`
		// `break` and `throws` in finally blocks.
		"no-unsafe-finally"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows unused expression statements.
		"no-unused-expression"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(4) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/no-unused-expression/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-unused-expression/definitions/options", _#defs."/definitions/rules/properties/no-unused-expression/definitions/options/items"])
			severity?: _
		})])

		// Disallows usage of variables before their declaration.
		"no-use-before-declare"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows usage of the `var` keyword.
		"no-var-keyword"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires expressions of type `void` to appear in statement
		// position.
		"no-void-expression"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/no-void-expression/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/no-void-expression/definitions/options", _#defs."/definitions/rules/properties/no-void-expression/definitions/options/items"])
			severity?: _
		})])

		// Checks that decimal literals should begin with '0.' instead of
		// just '.', and should not end with a trailing '0'.
		"number-literal-format"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces consistent object literal property quote style.
		"object-literal-key-quotes"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/object-literal-key-quotes/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/object-literal-key-quotes/definitions/options", _#defs."/definitions/rules/properties/object-literal-key-quotes/definitions/options/items"])
			severity?: _
		})])

		// Enforces use of ES6 object literal shorthand when possible.
		"object-literal-shorthand"?: matchN(2, [#rule, null | bool | number | string | [bool, ..._#defs."/definitions/rules/properties/object-literal-shorthand/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/object-literal-shorthand/definitions/options", _#defs."/definitions/rules/properties/object-literal-shorthand/definitions/options/items"])
			severity?: _
		})])

		// Checks ordering of keys in object literals.
		"object-literal-sort-keys"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(5) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/object-literal-sort-keys/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/object-literal-sort-keys/definitions/options", _#defs."/definitions/rules/properties/object-literal-sort-keys/definitions/options/items"])
			severity?: _
		})])

		// Requires the specified tokens to be on the same line as the
		// expression preceding them.
		"one-line"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(6) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/one-line/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/one-line/definitions/options", _#defs."/definitions/rules/properties/one-line/definitions/options/items"])
			severity?: _
		})])

		// Disallows multiple variable definitions in the same declaration
		// statement.
		"one-variable-per-declaration"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/one-variable-per-declaration/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/one-variable-per-declaration/definitions/options", _#defs."/definitions/rules/properties/one-variable-per-declaration/definitions/options/items"])
			severity?: _
		})])

		// Disallows traditional (non-arrow) function expressions.
		"only-arrow-functions"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/only-arrow-functions/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/only-arrow-functions/definitions/options", _#defs."/definitions/rules/properties/only-arrow-functions/definitions/options/items"])
			severity?: _
		})])

		// Requires that import statements be alphabetized.
		"ordered-imports"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/ordered-imports/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/ordered-imports/definitions/options", _#defs."/definitions/rules/properties/ordered-imports/definitions/options/items"])
			severity?: _
		})])

		// Recommends to use a conditional expression instead of assigning
		// to the same thing in each branch of an if statement.
		"prefer-conditional-expression"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/prefer-conditional-expression/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/prefer-conditional-expression/definitions/options", _#defs."/definitions/rules/properties/prefer-conditional-expression/definitions/options/items"])
			severity?: _
		})])

		// Requires that variable declarations use `const` instead of
		// `let` and `var` if possible.
		"prefer-const"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/prefer-const/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/prefer-const/definitions/options", _#defs."/definitions/rules/properties/prefer-const/definitions/options/items"])
			severity?: _
		})])

		// Recommends a 'for-of' loop over a standard 'for' loop if the
		// index is only used to access the array being iterated.
		"prefer-for-of"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Warns for class methods that do not use 'this'.
		"prefer-function-over-method"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/prefer-function-over-method/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/prefer-function-over-method/definitions/options", _#defs."/definitions/rules/properties/prefer-function-over-method/definitions/options/items"])
			severity?: _
		})])

		// Prefer `foo(): void` over `foo: () => void` in interfaces and
		// types.
		"prefer-method-signature"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces the use of the ES2015 object spread operator over
		// `Object.assign()` where appropriate.
		"prefer-object-spread"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Prefer a `switch` statement to an `if` statement with simple
		// `===` comparisons.
		"prefer-switch"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/prefer-switch/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/prefer-switch/definitions/options", _#defs."/definitions/rules/properties/prefer-switch/definitions/options/items"])
			severity?: _
		})])

		// Prefer a template expression over string literal concatenation.
		"prefer-template"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/prefer-template/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/prefer-template/definitions/options", _#defs."/definitions/rules/properties/prefer-template/definitions/options/items"])
			severity?: _
		})])

		// Prefer while loops instead of for loops without an initializer
		// and incrementor.
		"prefer-while"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])

		// Force functions marked async contain an await or return
		// statement
		// https://palantir.github.io/tslint/rules/no-async-without-await/
		"no-async-without-await"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])

		// Requires any function or method that returns a promise to be
		// marked async.
		"promise-function-async"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires single or double quotes for string literals.
		quotemark?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(5) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/quotemark/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/quotemark/definitions/options", _#defs."/definitions/rules/properties/quotemark/definitions/options/items"])
			severity?: _
		})])

		// Requires the radix parameter to be specified when calling
		// `parseInt`.
		radix?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// When adding two variables, operands must both be of type number
		// or of type string.
		"restrict-plus-operands"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Prefer `return;` in void functions and `return undefined;` in
		// value-returning functions.
		"return-undefined"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces consistent semicolon usage at the end of every
		// statement.
		semicolon?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, _#defs."/definitions/rules/properties/semicolon/definitions/options/items/0", _#defs."/definitions/rules/properties/semicolon/definitions/options/items/1", ...] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/semicolon/definitions/options", _#defs."/definitions/rules/properties/semicolon/definitions/options/items/0"])
			severity?: _
		})])

		// Require or disallow a space before function parenthesis
		"space-before-function-paren"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/space-before-function-paren/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/space-before-function-paren/definitions/options", _#defs."/definitions/rules/properties/space-before-function-paren/definitions/options/items"])
			severity?: _
		})])

		// Enforces spaces within parentheses or disallow them.
		"space-within-parens"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/space-within-parens/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/space-within-parens/definitions/options", _#defs."/definitions/rules/properties/space-within-parens/definitions/options/items"])
			severity?: _
		})])

		// Require a `default` case in all `switch` statements.
		"switch-default"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Checks whether the final clause of a switch statement ends in
		// `break;`.
		"switch-final-break"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/switch-final-break/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/switch-final-break/definitions/options", _#defs."/definitions/rules/properties/switch-final-break/definitions/options/items"])
			severity?: _
		})])

		// Requires or disallows trailing commas in array and object
		// literals, destructuring assignments, function typings, named
		// imports and exports and function parameters.
		"trailing-comma"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/rules/properties/trailing-comma/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/trailing-comma/definitions/options", _#defs."/definitions/rules/properties/trailing-comma/definitions/options/items"])
			severity?: _
		})])

		// Requires `===` and `!==` in place of `==` and `!=`.
		"triple-equals"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/triple-equals/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/triple-equals/definitions/options", _#defs."/definitions/rules/properties/triple-equals/definitions/options/items"])
			severity?: _
		})])

		// Makes sure result of `typeof` is compared to correct string
		// values
		"typeof-compare"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Enforces use of the `isNaN()` function to check for NaN
		// references instead of a comparison to the `NaN` constant.
		"use-isnan"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Checks variable names for various errors.
		"variable-name"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(7) & list.UniqueItems() & [bool, ..._#defs."/definitions/rules/properties/variable-name/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/variable-name/definitions/options", _#defs."/definitions/rules/properties/variable-name/definitions/options/items"])
			severity?: _
		})])

		// Enforces whitespace style conventions.
		whitespace?: matchN(2, [#rule, null | bool | number | string | [bool, ..._#defs."/definitions/rules/properties/whitespace/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/rules/properties/whitespace/definitions/options", _#defs."/definitions/rules/properties/whitespace/definitions/options/items"])
			severity?: _
		})])
		...
	}

	#tsRules: null | bool | number | string | [...] | {
		// Enforces function overloads to be consecutive.
		"adjacent-overload-signatures"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Bans "// @ts-ignore" comments from being used.
		"ban-ts-ignore"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])

		// Requires using either 'T[]' or 'Array<T>' for arrays.
		"array-type"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/tsRules/properties/array-type/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/array-type/definitions/options", _#defs."/definitions/tsRules/properties/array-type/definitions/options/items"])
			severity?: _
		})])

		// Warns for an awaited value that is not a Promise.
		"await-promise"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/await-promise/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/await-promise/definitions/options", _#defs."/definitions/tsRules/properties/await-promise/definitions/options/items"])
			severity?: _
		})])

		// Bans specific types from being used. Does not ban the
		// corresponding runtime objects from being used.
		"ban-types"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/ban-types/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/ban-types/definitions/options", _#defs."/definitions/tsRules/properties/ban-types/definitions/options/items"])
			severity?: _
		})])

		// An interface or literal type with just a call signature can be
		// written as a function type.
		"callable-types"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires interface names to begin with a capital 'I'
		"interface-name"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/tsRules/properties/interface-name/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/interface-name/definitions/options", _#defs."/definitions/tsRules/properties/interface-name/definitions/options/items"])
			severity?: _
		})])

		// Prefer an interface declaration over a type literal (`type T =
		// { ... }`)
		"interface-over-type-literal"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires that a default import have the same name as the
		// declaration it imports.
		// Does nothing for anonymous default exports.
		"match-default-export-name"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires explicit visibility declarations for class members.
		"member-access"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(4) & list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/member-access/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/member-access/definitions/options", _#defs."/definitions/tsRules/properties/member-access/definitions/options/items"])
			severity?: _
		})])

		// Requires the use of `as Type` for type assertions instead of
		// `<Type>`.
		"no-angle-bracket-type-assertion"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows usages of `any` as a type declaration.
		"no-any"?: matchN(2, [#rule, null | bool | number | string | [bool, {
			"ignore-rest-args"?: bool
			...
		}] | close({
			severity?: _
		})])

		// Warns on comparison to a boolean literal, as in `x === true`.
		"no-boolean-literal-compare"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Forbids empty interfaces.
		"no-empty-interface"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Promises returned by functions must be handled appropriately.
		"no-floating-promises"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/no-floating-promises/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-floating-promises/definitions/options", _#defs."/definitions/tsRules/properties/no-floating-promises/definitions/options/items"])
			severity?: _
		})])

		// Disallows explicit type declarations for variables or
		// parameters initialized to a number, string, or boolean.
		"no-inferrable-types"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/no-inferrable-types/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-inferrable-types/definitions/options", _#defs."/definitions/tsRules/properties/no-inferrable-types/definitions/options/items"])
			severity?: _
		})])

		// Disallow type inference of {} (empty object type) at function
		// and constructor call sites
		"no-inferred-empty-object-type"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows internal `module`
		"no-internal-module"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows mergeable namespaces in the same file.
		"no-mergeable-namespace"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Warns on apparent attempts to define constructors for
		// interfaces or `new` for classes.
		"no-misused-new"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows use of internal `module`s and `namespace`s.
		"no-namespace"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/tsRules/properties/no-namespace/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-namespace/definitions/options", _#defs."/definitions/tsRules/properties/no-namespace/definitions/options/items"])
			severity?: _
		})])

		// Disallows non-null assertions.
		"no-non-null-assertion"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Forbids an object literal to appear in a type assertion
		// expression.
		// Casting to `any` is still allowed.
		"no-object-literal-type-assertion"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows parameter properties in class constructors.
		"no-parameter-properties"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Forbids JSDoc which duplicates TypeScript functionality.
		"no-redundant-jsdoc"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Don't `<reference types="foo" />` if you import `foo` anyway.
		"no-reference-import"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Warns when a method is used as outside of a method call.
		"no-unbound-method"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/tsRules/properties/no-unbound-method/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-unbound-method/definitions/options", _#defs."/definitions/tsRules/properties/no-unbound-method/definitions/options/items"])
			severity?: _
		})])

		// Warns when a namespace qualifier (`A.x`) is unnecessary.
		"no-unnecessary-qualifier"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Warns if a type assertion does not change the type of an
		// expression.
		"no-unnecessary-type-assertion"?: matchN(2, [#rule, null | bool | number | string | list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options", _#defs."/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options/items"])
			severity?: _
		})])

		// Warns when using an expression of type 'any' in a dynamic way.
		// Uses are only allowed if they would work for `{} | null |
		// undefined`.
		// Type casts and tests are allowed.
		// Expressions that work on all values (such as `"" + x`) are
		// allowed.
		"no-unsafe-any"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Disallows unused imports, variables, functions and private
		// class members. Similar to tsc's --noUnusedParameters and
		// --noUnusedLocals options, but does not interrupt code
		// compilation.
		"no-unused-variable"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/no-unused-variable/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/no-unused-variable/definitions/options", _#defs."/definitions/tsRules/properties/no-unused-variable/definitions/options/items"])
			severity?: _
		})])

		// Disallows the use of require statements except in import
		// statements.
		"no-var-requires"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires that private variables are marked as `readonly` if
		// they're never modified outside of the constructor.
		"prefer-readonly"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(2) & [bool, ..._#defs."/definitions/tsRules/properties/prefer-readonly/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/prefer-readonly/definitions/options", _#defs."/definitions/tsRules/properties/prefer-readonly/definitions/options/items"])
			severity?: _
		})])

		// Restricts the types allowed in boolean expressions. By default
		// only booleans are allowed.
		//
		// The following nodes are checked:
		// * Arguments to the `!`, `&&`, and `||` operators
		// * The condition in a conditional expression (`cond ? x : y`)
		// * Conditions for `if`, `for`, `while`, and `do-while`
		// statements.
		"strict-boolean-expressions"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(6) & list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/strict-boolean-expressions/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/strict-boolean-expressions/definitions/options", _#defs."/definitions/tsRules/properties/strict-boolean-expressions/definitions/options/items"])
			severity?: _
		})])

		// Warns for type predicates that are always true or always false.
		// Works for 'typeof' comparisons to constants (e.g. 'typeof foo
		// === "string"'), and equality comparison to 'null'/'undefined'.
		// (TypeScript won't let you compare '1 === 2', but it has an
		// exception for '1 === undefined'.)
		// Does not yet work for 'instanceof'.
		// Does *not* warn for 'if (x.y)' where 'x.y' is always truthy.
		// For that, see strict-boolean-expressions.
		//
		// This rule requires `strictNullChecks` to work properly.
		"strict-type-predicates"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Requires type definitions to exist.
		typedef?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(10) & list.UniqueItems() & [bool, ..._#defs."/definitions/tsRules/properties/typedef/definitions/options/items"] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/typedef/definitions/options", _#defs."/definitions/tsRules/properties/typedef/definitions/options/items"])
			severity?: _
		})])

		// Requires or disallows whitespace for type definitions.
		"typedef-whitespace"?: matchN(2, [#rule, null | bool | number | string | list.MaxItems(3) & [bool, _#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/0", _#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/1", ...] | close({
			// An option value or an array of multiple option values.
			options?: matchN(1, [_#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options", _#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/0"])
			severity?: _
		})])

		// Checks that type literal members are separated by semicolons.
		// Enforces a trailing semicolon for multiline type literals.
		"type-literal-delimiter"?: matchN(2, [#rule, null | bool | number | string | [bool, {
			singleLine?: "always" | "never"
			...
		}] | close({
			severity?: _
		})])

		// Warns for any two overloads that could be unified into one by
		// using a union or an optional/rest parameter.
		"unified-signatures"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Warns if an explicitly specified type argument is the default
		// for that type parameter.
		"use-default-type-parameter"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({
			severity?: _
		})])

		// Prevents using the built-in Function constructor.
		"function-constructor"?: matchN(2, [#rule, null | bool | number | string | [bool] | close({})])
		...
	}

	_#defs: "/definitions/rules/properties/align/definitions/options": list.MaxItems(5) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/align/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/align/definitions/options/items": "arguments" | "elements" | "members" | "parameters" | "statements"

	_#defs: "/definitions/rules/properties/arrow-parens/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/arrow-parens/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/arrow-parens/definitions/options/items": "ban-single-arg-parens"

	_#defs: "/definitions/rules/properties/arrow-return-shorthand/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/arrow-return-shorthand/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/arrow-return-shorthand/definitions/options/items": "multiline"

	_#defs: "/definitions/rules/properties/ban/definitions/options": list.UniqueItems() & [..._#defs."/definitions/rules/properties/ban/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/ban/definitions/options/items": matchN(>=1, [string, list.MaxItems(3) & [...string] & [_, ...], close({
		name!: matchN(>=1, [string, list.MaxItems(3) & [...string] & [_, ...]])
		message?: string
	})])

	_#defs: "/definitions/rules/properties/comment-format/definitions/options": list.MaxItems(4) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/comment-format/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/comment-format/definitions/options/items": matchN(>=1, ["check-space" | "check-lowercase" | "check-uppercase", struct.MinFields(1) & struct.MaxFields(1) & {
		"ignore-words"?: list.UniqueItems() & [...string]
		"ignore-pattern"?: string
		...
	}])

	_#defs: "/definitions/rules/properties/completed-docs/definitions/options": list.MaxItems(10) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/completed-docs/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/completed-docs/definitions/options/items": matchN(1, ["classes" | "enums" | "enum-members" | "functions" | "interfaces" | "methods" | "namespaces" | "properties" | "types" | "variables", {
		classes?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		enums?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		"enum-members"?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		functions?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		interfaces?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		methods?: close({
			locations?: "all" | "instance" | "static"
			privacies?: "all" | "private" | "protected" | "public"
		})
		namespaces?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		properties?: close({
			locations?: "all" | "instance" | "static"
			privacies?: "all" | "private" | "protected" | "public"
		})
		types?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		variables?: close({
			visibilities?: "all" | "exported" | "internal"
		})
		...
	}])

	_#defs: "/definitions/rules/properties/curly/definitions/options": [..._#defs."/definitions/rules/properties/curly/definitions/options/items"]

	_#defs: "/definitions/rules/properties/curly/definitions/options/items": "as-needed" | "ignore-same-line"

	_#defs: "/definitions/rules/properties/cyclomatic-complexity/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/cyclomatic-complexity/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/cyclomatic-complexity/definitions/options/items": >=2

	_#defs: "/definitions/rules/properties/file-header/definitions/options": list.MaxItems(2) & [..._#defs."/definitions/rules/properties/file-header/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/file-header/definitions/options/items": string

	_#defs: "/definitions/rules/properties/file-name-casing/definitions/file-name-cases": "camel-case" | "pascal-case" | "kebab-case" | "snake-case"

	_#defs: "/definitions/rules/properties/import-blacklist/definitions/options": list.UniqueItems() & [..._#defs."/definitions/rules/properties/import-blacklist/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/import-blacklist/definitions/options/items": matchN(1, [strings.MinRunes(1), {
		[string]: [_, ...] & [...strings.MinRunes(1)]
	}, [...string]])

	_#defs: "/definitions/rules/properties/indent/definitions/options": list.MaxItems(2) & [_#defs."/definitions/rules/properties/indent/definitions/options/items/0", _#defs."/definitions/rules/properties/indent/definitions/options/items/1", ...] & [_, ...]

	_#defs: "/definitions/rules/properties/indent/definitions/options/items/0": "tabs" | "spaces"

	_#defs: "/definitions/rules/properties/indent/definitions/options/items/1": 2 | 4

	_#defs: "/definitions/rules/properties/jsdoc-format/definitions/options": list.MaxItems(1) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/jsdoc-format/definitions/options/items"] & [...]

	_#defs: "/definitions/rules/properties/jsdoc-format/definitions/options/items": "check-multiline-start"

	_#defs: "/definitions/rules/properties/linebreak-style/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/linebreak-style/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/linebreak-style/definitions/options/items": "LF" | "CRLF"

	_#defs: "/definitions/rules/properties/max-classes-per-file/definitions/options": list.MaxItems(2) & [_#defs."/definitions/rules/properties/max-classes-per-file/definitions/options/items/0", _#defs."/definitions/rules/properties/max-classes-per-file/definitions/options/items/1", ...] & [_, ...]

	_#defs: "/definitions/rules/properties/max-classes-per-file/definitions/options/items/0": >=1

	_#defs: "/definitions/rules/properties/max-classes-per-file/definitions/options/items/1": "exclude-class-expressions"

	_#defs: "/definitions/rules/properties/max-file-line-count/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/max-file-line-count/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/max-file-line-count/definitions/options/items": >=1

	_#defs: "/definitions/rules/properties/max-line-length/definitions/options": [..._#defs."/definitions/rules/properties/max-line-length/definitions/options/items"]

	_#defs: "/definitions/rules/properties/max-line-length/definitions/options/items": matchN(1, [number, close({
		limit?:            number
		"ignore-pattern"?: string
		"check-strings"?:  bool
		"check-regex"?:    bool
	})])

	_#defs: "/definitions/rules/properties/member-ordering/definitions/kinds": list.MaxItems(15) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/member-ordering/definitions/kinds/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/member-ordering/definitions/kinds/items": "static-field" | "instance-field" | "static-method" | "instance-method" | "constructor" | "public-static-field" | "public-static-method" | "protected-static-field" | "protected-static-method" | "private-static-field" | "private-static-method" | "public-instance-field" | "protected-instance-field" | "private-instance-field" | "public-constructor" | "protected-constructor" | "private-constructor" | "public-instance-method" | "protected-instance-method" | "private-instance-method" | "public-static-accessor" | "protected-static-accessor" | "private-static-accessor" | "public-instance-accessor" | "protected-instance-accessor" | "private-instance-accessor"

	_#defs: "/definitions/rules/properties/member-ordering/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/member-ordering/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/member-ordering/definitions/options/items": close({
		order?: matchN(1, ["fields-first" | "instance-sandwich" | "statics-first", list.MaxItems(15) & list.UniqueItems() & [...matchN(>=1, [_#defs."/definitions/rules/properties/member-ordering/definitions/kinds/items", close({
			name?:  string
			kinds?: _#defs."/definitions/rules/properties/member-ordering/definitions/kinds"
		})])] & [_, ...]])
		alphabetize?: bool
	})

	_#defs: "/definitions/rules/properties/no-consecutive-blank-lines/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-consecutive-blank-lines/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-consecutive-blank-lines/definitions/options/items": >=1

	_#defs: "/definitions/rules/properties/no-console/definitions/options": list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-console/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-console/definitions/options/items": string

	_#defs: "/definitions/rules/properties/no-duplicate-imports/definitions/options": close({
		"allow-namespace-imports"?: bool
	})

	_#defs: "/definitions/rules/properties/no-duplicate-variable/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-duplicate-variable/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-duplicate-variable/definitions/options/items": "check-parameters"

	_#defs: "/definitions/rules/properties/no-empty/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-empty/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-empty/definitions/options/items": "allow-empty-catch" | "allow-empty-functions"

	_#defs: "/definitions/rules/properties/no-implicit-dependencies/definitions/options": list.MaxItems(3) & [_#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/0", _#defs."/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/1", ...] & [...]

	_#defs: "/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/0": "dev" | "optional"

	_#defs: "/definitions/rules/properties/no-implicit-dependencies/definitions/options/items/1": [...]

	_#defs: "/definitions/rules/properties/no-import-side-effect/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-import-side-effect/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-import-side-effect/definitions/options/items": close({
		"ignore-module"?: string
	})

	_#defs: "/definitions/rules/properties/no-invalid-this/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-invalid-this/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-invalid-this/definitions/options/items": "check-function-in-method"

	_#defs: "/definitions/rules/properties/no-magic-numbers/definitions/options": list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-magic-numbers/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-magic-numbers/definitions/options/items": number

	_#defs: "/definitions/rules/properties/no-shadowed-variable/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-shadowed-variable/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-shadowed-variable/definitions/options/items": close({
		class?:         bool
		enum?:          bool
		function?:      bool
		import?:        bool
		interface?:     bool
		namespace?:     bool
		typeAlias?:     bool
		typeParameter?: bool
	})

	_#defs: "/definitions/rules/properties/no-submodule-imports/definitions/options": list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-submodule-imports/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-submodule-imports/definitions/options/items": string

	_#defs: "/definitions/rules/properties/no-this-assignment/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-this-assignment/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-this-assignment/definitions/options/items": close({
		"allow-destructuring"?: bool
		"allowed-names"?: list.UniqueItems() & [...string] & [_, ...]
	})

	_#defs: "/definitions/rules/properties/no-trailing-whitespace/definitions/options": list.MaxItems(4) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-trailing-whitespace/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-trailing-whitespace/definitions/options/items": "ignore-comments" | "ignore-jsdoc" | "ignore-template-strings" | "ignore-blank-lines"

	_#defs: "/definitions/rules/properties/no-unnecessary-class/definitions/options": [..._#defs."/definitions/rules/properties/no-unnecessary-class/definitions/options/items"]

	_#defs: "/definitions/rules/properties/no-unnecessary-class/definitions/options/items": "allow-constructor-only" | "allow-empty-class" | "allow-static-only"

	_#defs: "/definitions/rules/properties/no-unused-expression/definitions/options": list.MaxItems(3) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/no-unused-expression/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-unused-expression/definitions/options/items": "allow-fast-null-checks" | "allow-new" | "allow-tagged-template"

	_#defs: "/definitions/rules/properties/no-void-expression/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/no-void-expression/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/no-void-expression/definitions/options/items": "ignore-arrow-function-shorthand"

	_#defs: "/definitions/rules/properties/object-literal-key-quotes/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/object-literal-key-quotes/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/object-literal-key-quotes/definitions/options/items": "always" | "as-needed" | "consistent" | "consistent-as-needed"

	_#defs: "/definitions/rules/properties/object-literal-shorthand/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/object-literal-shorthand/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/object-literal-shorthand/definitions/options/items": "always" | "never"

	_#defs: "/definitions/rules/properties/object-literal-sort-keys/definitions/options": list.MaxItems(4) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/object-literal-sort-keys/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/object-literal-sort-keys/definitions/options/items": "ignore-case" | "locale-compare" | "match-declaration-order" | "shorthand-first"

	_#defs: "/definitions/rules/properties/one-line/definitions/options": list.MaxItems(5) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/one-line/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/one-line/definitions/options/items": "check-catch" | "check-finally" | "check-else" | "check-open-brace" | "check-whitespace"

	_#defs: "/definitions/rules/properties/one-variable-per-declaration/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/one-variable-per-declaration/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/one-variable-per-declaration/definitions/options/items": "ignore-for-loop"

	_#defs: "/definitions/rules/properties/only-arrow-functions/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/only-arrow-functions/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/only-arrow-functions/definitions/options/items": "allow-declarations" | "allow-named-functions"

	_#defs: "/definitions/rules/properties/ordered-imports/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/ordered-imports/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/ordered-imports/definitions/options/items": close({
		"grouped-imports"?: bool
		groups?: [...matchN(1, [string, {
			name?:  string
			match!: string
			order!: number
			...
		}])]
		"import-sources-order"?: "case-insensitive" | "case-insensitive-legacy" | "lowercase-first" | "lowercase-last" | "any"
		"named-imports-order"?:  "case-insensitive" | "case-insensitive-legacy" | "lowercase-first" | "lowercase-last" | "any"
		"module-source-path"?:   "full" | "basename"
	})

	_#defs: "/definitions/rules/properties/prefer-conditional-expression/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/prefer-conditional-expression/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/prefer-conditional-expression/definitions/options/items": "check-else-if"

	_#defs: "/definitions/rules/properties/prefer-const/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/prefer-const/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/prefer-const/definitions/options/items": close({
		destructuring?: "all" | "any"
	})

	_#defs: "/definitions/rules/properties/prefer-function-over-method/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/prefer-function-over-method/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/prefer-function-over-method/definitions/options/items": "allow-public" | "allow-protected"

	_#defs: "/definitions/rules/properties/prefer-switch/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/prefer-switch/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/prefer-switch/definitions/options/items": close({
		"min-cases"?: >=0
	})

	_#defs: "/definitions/rules/properties/prefer-template/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/prefer-template/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/prefer-template/definitions/options/items": "allow-single-concat"

	_#defs: "/definitions/rules/properties/quotemark/definitions/options": list.MaxItems(4) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/quotemark/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/quotemark/definitions/options/items": "single" | "double" | "jsx-single" | "jsx-double" | "avoid-escape" | "avoid-template"

	_#defs: "/definitions/rules/properties/semicolon/definitions/options": list.MaxItems(3) & [_#defs."/definitions/rules/properties/semicolon/definitions/options/items/0", _#defs."/definitions/rules/properties/semicolon/definitions/options/items/1", ...] & [_, ...]

	_#defs: "/definitions/rules/properties/semicolon/definitions/options/items/0": "always" | "never"

	_#defs: "/definitions/rules/properties/semicolon/definitions/options/items/1": "ignore-interfaces" | "ignore-bound-class-methods" | "strict-bound-class-methods"

	_#defs: "/definitions/rules/properties/space-before-function-paren/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/space-before-function-paren/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/space-before-function-paren/definitions/options/items": close({
		anonymous?:   "always" | "never"
		asyncArrow?:  "always" | "never"
		constructor?: "always" | "never"
		method?:      "always" | "never"
		named?:       "always" | "never"
	})

	_#defs: "/definitions/rules/properties/space-within-parens/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/space-within-parens/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/space-within-parens/definitions/options/items": >=0

	_#defs: "/definitions/rules/properties/switch-final-break/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/switch-final-break/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/switch-final-break/definitions/options/items": "always"

	_#defs: "/definitions/rules/properties/trailing-comma/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/rules/properties/trailing-comma/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/trailing-comma/definitions/options/items": close({
		multiline?: matchN(>=1, ["always" | "never", close({
			arrays?:       "always" | "never" | "ignore"
			exports?:      "always" | "never" | "ignore"
			functions?:    "always" | "never" | "ignore"
			imports?:      "always" | "never" | "ignore"
			objects?:      "always" | "never" | "ignore"
			typeLiterals?: "always" | "never" | "ignore"
		})])
		singleline?: matchN(>=1, ["always" | "never", close({
			arrays?:       "always" | "never" | "ignore"
			exports?:      "always" | "never" | "ignore"
			functions?:    "always" | "never" | "ignore"
			imports?:      "always" | "never" | "ignore"
			objects?:      "always" | "never" | "ignore"
			typeLiterals?: "always" | "never" | "ignore"
		})])

		// Option to forbid trailing comma after rest
		esSpecCompliant?: bool
	})

	_#defs: "/definitions/rules/properties/triple-equals/definitions/options": list.MaxItems(3) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/triple-equals/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/triple-equals/definitions/options/items": "allow-null-check" | "allow-undefined-check"

	_#defs: "/definitions/rules/properties/variable-name/definitions/options": list.MaxItems(7) & list.UniqueItems() & [..._#defs."/definitions/rules/properties/variable-name/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/rules/properties/variable-name/definitions/options/items": "check-format" | "require-const-for-all-caps" | "allow-leading-underscore" | "allow-trailing-underscore" | "allow-pascal-case" | "allow-snake-case" | "ban-keywords"

	_#defs: "/definitions/rules/properties/whitespace/definitions/options": [..._#defs."/definitions/rules/properties/whitespace/definitions/options/items"]

	_#defs: "/definitions/rules/properties/whitespace/definitions/options/items": "check-branch" | "check-decl" | "check-operator" | "check-module" | "check-separator" | "check-rest-spread" | "check-type" | "check-typecast" | "check-type-operator" | "check-preblock" | "check-postbrace"

	_#defs: "/definitions/tsRules/properties/array-type/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/tsRules/properties/array-type/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/array-type/definitions/options/items": "array" | "generic" | "array-simple"

	_#defs: "/definitions/tsRules/properties/await-promise/definitions/options": list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/await-promise/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/await-promise/definitions/options/items": string

	_#defs: "/definitions/tsRules/properties/ban-types/definitions/options": list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/ban-types/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/ban-types/definitions/options/items": list.MaxItems(2) & [...string] & [_, ...]

	_#defs: "/definitions/tsRules/properties/interface-name/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/tsRules/properties/interface-name/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/interface-name/definitions/options/items": "always-prefix" | "never-prefix"

	_#defs: "/definitions/tsRules/properties/member-access/definitions/options": list.MaxItems(4) & list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/member-access/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/member-access/definitions/options/items": "no-public" | "check-accessor" | "check-constructor" | "check-parameter-property"

	_#defs: "/definitions/tsRules/properties/no-floating-promises/definitions/options": list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/no-floating-promises/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-floating-promises/definitions/options/items": string

	_#defs: "/definitions/tsRules/properties/no-inferrable-types/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/no-inferrable-types/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-inferrable-types/definitions/options/items": "ignore-params" | "ignore-properties"

	_#defs: "/definitions/tsRules/properties/no-namespace/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/tsRules/properties/no-namespace/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-namespace/definitions/options/items": "allow-declarations"

	_#defs: "/definitions/tsRules/properties/no-unbound-method/definitions/options": list.MaxItems(1) & [..._#defs."/definitions/tsRules/properties/no-unbound-method/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-unbound-method/definitions/options/items": "ignore-static"

	_#defs: "/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options": list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-unnecessary-type-assertion/definitions/options/items": string

	_#defs: "/definitions/tsRules/properties/no-unused-variable/definitions/options": list.MaxItems(2) & list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/no-unused-variable/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/no-unused-variable/definitions/options/items": matchN(1, ["check-parameters", close({
		"ignore-pattern"?: string
	})])

	_#defs: "/definitions/tsRules/properties/prefer-readonly/definitions/options": [..._#defs."/definitions/tsRules/properties/prefer-readonly/definitions/options/items"]

	_#defs: "/definitions/tsRules/properties/prefer-readonly/definitions/options/items": "only-inline-lambdas"

	_#defs: "/definitions/tsRules/properties/strict-boolean-expressions/definitions/options": list.MaxItems(8) & list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/strict-boolean-expressions/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/strict-boolean-expressions/definitions/options/items": "allow-null-union" | "allow-undefined-union" | "allow-string" | "allow-enum" | "allow-number" | "allow-mix" | "allow-boolean-or-undefined" | "ignore-rhs"

	_#defs: "/definitions/tsRules/properties/typedef-whitespace/definitions/options": list.MaxItems(2) & [_#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/0", _#defs."/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/1", ...] & [_, ...]

	_#defs: "/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/0": close({
		"call-signature"?:       "nospace" | "onespace" | "space"
		"index-signature"?:      "nospace" | "onespace" | "space"
		parameter?:              "nospace" | "onespace" | "space"
		"property-declaration"?: "nospace" | "onespace" | "space"
		"variable-declaration"?: "nospace" | "onespace" | "space"
	})

	_#defs: "/definitions/tsRules/properties/typedef-whitespace/definitions/options/items/1": close({
		"call-signature"?:       "nospace" | "onespace" | "space"
		"index-signature"?:      "nospace" | "onespace" | "space"
		parameter?:              "nospace" | "onespace" | "space"
		"property-declaration"?: "nospace" | "onespace" | "space"
		"variable-declaration"?: "nospace" | "onespace" | "space"
	})

	_#defs: "/definitions/tsRules/properties/typedef/definitions/options": list.MaxItems(9) & list.UniqueItems() & [..._#defs."/definitions/tsRules/properties/typedef/definitions/options/items"] & [_, ...]

	_#defs: "/definitions/tsRules/properties/typedef/definitions/options/items": "call-signature" | "arrow-call-signature" | "parameter" | "arrow-parameter" | "property-declaration" | "variable-declaration" | "member-variable-declaration" | "object-destructuring" | "array-destructuring"
	...
}
