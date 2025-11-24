// JSON schema for JSCS configuration files
package mypackage

import (
	"list"
	"strings"
)

#Jscsrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jscsrc.json")

	// Path to load additional rules
	additionalRules?: list.UniqueItems() & [...string]

	// Requires that a function expression be named. Named functions
	// provide more information in the error stack trace than
	// anonymous functions. This option does not help if you use
	// Arrow functions (ES6) which are always anonymous.
	disallowAnonymousFunctions?: null | bool

	// Disallows arrow functions.
	disallowArrowFunctions?: null | bool

	// Requires the first alphabetical character of a comment to be
	// lowercase.
	disallowCapitalizedComments?: null | bool

	// Disallows commas as last token on a line in lists.
	disallowCommaBeforeLineBreak?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."function"]
		...
	}])

	// Disallows curly braces after statements.
	disallowCurlyBraces?: #keywords2 & (null | bool | [...])

	// Disallows identifiers that start or end in _. Some popular
	// identifiers are automatically listed as exceptions: __proto__
	// (javascript), _ (underscore.js), __filename (node.js global),
	// __dirname (node.js global), super_ (node.js, used by
	// util.inherits).
	disallowDanglingUnderscores?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Disallows empty blocks (except for catch blocks).
	disallowEmptyBlocks?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt. Blocks containing only
		// comments would not be considered empty.
		allExcept?: list.UniqueItems() & [...] & [..."comments"]
		...
	}])

	// Disallows function declarations.
	disallowFunctionDeclarations?: null | bool

	// Disallows identical destructuring names for the key and value
	// in favor of using shorthand destructuring.
	disallowIdenticalDestructuringNames?: null | bool

	// Disallows a specified set of identifier names.
	disallowIdentifierNames?: matchN(1, [list.UniqueItems() & [...] & [...string], #nullRule & (null | [...])])

	// Disallows implicit type conversion.
	disallowImplicitTypeConversion?: null | list.UniqueItems() & [..."numeric" | "boolean" | "binary" | "string"]

	// Disallows one or more keywords in comments.
	disallowKeywordsInComments?: matchN(1, [list.UniqueItems() & [...] & [...string], bool, #nullRule & (null | bool | string | [...]), string])

	// Disallows placing the specified keywords on a new line.
	disallowKeywordsOnNewLine?: #keywords & (null | [...])

	// Disallows usage of the specified keywords.
	disallowKeywords?: #keywords & (null | [...])

	// Requires lines to not contain both spaces and tabs
	// consecutively, or spaces after tabs only for alignment if
	// "smart
	disallowMixedSpacesAndTabs?: true | false | null | "smart"

	// Disallows the test, consequent and alternate to be on separate
	// lines when using the ternary operator.
	disallowMultiLineTernary?: null | bool

	// Disallows multiple blank lines in a row.
	disallowMultipleLineBreaks?: null | bool

	// Disallows strings that span multiple lines without using
	// concatenation.
	disallowMultipleLineStrings?: null | bool

	// Disallows multiple indentation characters (tabs or spaces)
	// between identifiers, keywords, and any other token.
	disallowMultipleSpaces?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		allowEOLComments?: null | bool
		...
	}])

	// Disallows multiple `var` declaration (except for-loop).
	disallowMultipleVarDecl?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		strict?: null | bool

		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["require", "undefined"])]
		...
	}])

	// Disallows unassigned functions to be named inline.
	disallowNamedUnassignedFunctions?: null | bool

	// Disallows nested ternaries.
	disallowNestedTernaries?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// The maximum levels of ternary nesting to be allowed.
		maxLevel?: int & >=1
		...
	}])

	// Disallows newline before opening curly brace of all block
	// statements.
	disallowNewlineBeforeBlockStatements?: matchN(1, [#blockKeywords & (null | bool | [...] | {
		...
	}), bool, #nullRule & (null | bool | [...] | {
		...
	}), {
		value?: bool | [...]

		// Array of quoted keywords to exempt. If `multiline` is
		// specified, when the conditions span on multiple lines, require
		// a new line before the curly brace.
		allExcept?: list.UniqueItems() & [...] & [...matchN(>=1, [string, "multiline"])]
		...
	}])

	// Disallow use of certain node types (from Esprima/ESTree). Value
	// equals an array of parser node types to be disallowed.
	disallowNodeTypes?: #esprimaNodeTypes & (null | [...])

	// Disallows the not, not equals, and strict not equals operators
	// in conditionals.
	disallowNotOperatorsInConditionals?: null | bool

	// Disallows placing object keys on new line.
	disallowObjectKeysOnNewLine?: null | bool

	// Requires putting certain operators on the next line rather than
	// on the current line before a line break.
	disallowOperatorBeforeLineBreak?: #operators & (null | bool | [...])

	// Disallow a newline after blocks.
	disallowPaddingNewLinesAfterBlocks?: null | bool

	// Disallow a blank line after 'use strict'; statements.
	disallowPaddingNewLinesAfterUseStrict?: null | bool

	// Disallows newline before module.exports.
	disallowPaddingNewLinesBeforeExport?: null | bool

	// Disallow an empty line above the specified keywords.
	disallowPaddingNewlinesBeforeKeywords?: #keywords2 & (null | bool | [...])

	// Disallows newline before line comments.
	disallowPaddingNewLinesBeforeLineComments?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows blocks from beginning or ending with 2 newlines.
	disallowPaddingNewlinesInBlocks?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// A value of true validates that there is a newline before the
		// closing brace in a block. A value of false ignores the newline
		// validation before the closing brace in a block.
		close?: bool

		// A value of true validates that there is a newline after the
		// opening brace in a block. A value of false ignores the newline
		// validation after the opening brace in a block.
		open?: bool

		// Array of quoted keywords to exempt. If `conditionals` is
		// specified, conditionals (if, else if, else) blocks are
		// ignored. If `functions` is specified, function blocks are
		// ignored.
		allExcept?: list.UniqueItems() & [...] & [..."conditionals" | "functions"]
		...
	}])

	// Disallows newlines adjacent to curly braces in all object
	// literals.
	disallowPaddingNewLinesInObjects?: null | bool

	// Disallows parentheses around arrow function expressions that
	// contain a single parameter.
	disallowParenthesesAroundArrowParam?: null | bool

	// Disallows quoted keys in object if possible.
	disallowQuotedKeysInObjects?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(>=1, [string, "reserved"])]
		...
	}, "allButReserved"])

	// Disallows lines from ending in a semicolon.
	disallowSemicolons?: null | bool

	// Require arrow functions to use a block statement (explicit
	// return).
	disallowShorthandArrowFunctions?: null | bool

	// Requires sticking binary operators to the right.
	disallowSpaceAfterBinaryOperators?: #operators & (null | bool | [...])

	// Disallows spaces after commas.
	disallowSpaceAfterComma?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."sparseArrays"]
		...
	}])

	// Disallows space after the specified keywords. A value of true
	// will require spaces after all possible keywords.
	disallowSpaceAfterKeywords?: #keywords2 & (null | bool | [...])

	// Requires that a line comment (//) not be followed by a space.
	disallowSpaceAfterLineComment?: null | bool

	// Disallows space after object keys.
	disallowSpaceAfterObjectKeys?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["singleline", "multiline", "aligned", "method"])]
		...
	}, matchN(1, ["ignoreSingleLine", "ignoreMultiLine"])])

	// Requires sticking unary operators to the right.
	disallowSpaceAfterPrefixUnaryOperators?: #unaryOperators & (null | bool | [...])

	// Requires sticking binary operators to the left.
	disallowSpaceBeforeBinaryOperators?: #operators & (null | bool | [...])

	// Disallows space before block statements (for loops, control
	// structures).
	disallowSpaceBeforeBlockStatements?: null | bool

	// Disallows spaces before commas.
	disallowSpaceBeforeComma?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."sparseArrays"]
		...
	}, "exceptExports"])

	// Disallows space before keyword.
	disallowSpaceBeforeKeywords?: #keywords2 & (null | bool | [...])

	// Disallows space before object values.
	disallowSpaceBeforeObjectValues?: null | bool

	// Requires sticking unary operators to the left.
	disallowSpaceBeforePostfixUnaryOperators?: #unaryOperators & (null | bool | [...])

	// Disallows spaces before semicolons.
	disallowSpaceBeforeSemicolon?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted tokens to exempt (allows whitespace before
		// semicolon if preceded by the specified token).
		allExcept?: list.UniqueItems() & [...] & [...matchN(>=1, ["(", strings.MaxRunes(1)])]
		...
	}])

	// Ensure there are no spaces after argument separators in call
	// expressions.
	disallowSpaceBetweenArguments?: null | bool

	// Disallows space before () or {} in anonymous function
	// expressions.
	disallowSpacesInAnonymousFunctionExpression?: #braceRules & (null | {
		...
	})

	// Disallows space before () in call expressions.
	disallowSpacesInCallExpression?: null | bool

	// Disallows space before and/or after ? or : in conditional
	// expressions.
	disallowSpacesInConditionalExpression?: matchN(>=1, [bool, #nullRule & (null | bool | {
		...
	}), null | bool | {
		afterConsequent?:  bool
		afterTest?:        bool
		beforeAlternate?:  bool
		beforeConsequent?: bool
		...
	}])

	// Disallow spaces in between for statement.
	disallowSpacesInForStatement?: null | bool

	// Disallows space before `()` or `{}` in function expressions
	// (both named and anonymous) and function declarations.
	disallowSpacesInFunction?: #braceRules & (null | {
		...
	})

	// Disallows space before () or {} in function declarations.
	disallowSpacesInFunctionDeclaration?: #braceRules & (null | {
		...
	})

	// Disallows space before `()` or `{}` in function expressions
	// (both named and anonymous).
	disallowSpacesInFunctionExpression?: #braceRules & (null | {
		...
	})

	// Disallow space before or after * in generator functions.
	disallowSpacesInGenerator?: matchN(1, [#nullRule & (null | {
		...
	}), {
		// A value of true disallows space before *.
		beforeStar?: bool

		// A value of true disallows space after *.
		afterStar?: bool
		...
	}])

	// Disallows space before () or {} in named function expressions
	disallowSpacesInNamedFunctionExpression?: #braceRules & (null | {
		...
	})

	// Disallows space after opening array square bracket and before
	// closing. Reports only on arrays, not on property accessors.
	// Use disallowSpacesInsideBrackets to report on all brackets.
	disallowSpacesInsideArrayBrackets?: matchN(1, [true | false | "all", #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted tokens to exempt. Tokens should consist of an
		// opener with a matching closer () {} [] etc.
		allExcept?: list.UniqueItems() & [...] & [..."(" | ")" | "{" | "}" | "[" | "]"]
		...
	}, "nested"])

	// Disallows space after opening square bracket and before
	// closing. Reports on all on brackets, even on property
	// accessors. Use disallowSpacesInsideArrayBrackets to exclude
	// property accessors.
	disallowSpacesInsideBrackets?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted tokens to exempt. Tokens should consist of an
		// opener with a matching closer () {} [] etc.
		allExcept?: list.UniqueItems() & [...] & [..."(" | ")" | "{" | "}" | "[" | "]"]
		...
	}])

	// Disallows space after opening object curly brace and before
	// closing.
	disallowSpacesInsideObjectBrackets?: matchN(1, [true | false | "all", #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted tokens to exempt. Applies only to closer
		// tokens: e.g. ) } ]. If a (closer) token is specified, the rule
		// ignores contiguous (closer) tokens.
		allExcept?: list.UniqueItems() & [...] & [...")" | "}" | "]"]
		...
	}, "nested"])

	// Disallows space after opening round bracket and before closing.
	disallowSpacesInsideParentheses?: matchN(1, [true | false | "all", #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted values to target.
		only?: list.UniqueItems() & [...] & [...matchN(>=1, ["(" | ")" | "{" | "}" | "[" | "]" | "function", strings.MinRunes(1)])]
		...
	}])

	// Disallows space after opening and before closing grouping
	// parentheses.
	disallowSpacesInsideParenthesizedExpression?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted tokens or items to exempt. Tokens should
		// consist of an opener with a matching closer () {} [] or
		// `function`.
		allExcept?: list.UniqueItems() & [...] & [..."(" | ")" | "{" | "}" | "[" | "]" | "function"]
		...
	}])

	// Disallows spaces before and after curly brace inside template
	// string placeholders.
	disallowSpacesInsideTemplateStringPlaceholders?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows tabs everywhere.
	disallowTabs?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows an extra comma following the final element of an
	// array or object literal.
	disallowTrailingComma?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires all lines to end on a non-whitespace character.
	disallowTrailingWhitespace?: matchN(1, [true | false | "ignoreEmptyLines", #nullRule & (null | bool | string)])

	// Disallows unused params in function expression and function
	// declaration.
	disallowUnusedParams?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows declaring variables with var.
	disallowVar?: matchN(1, [bool, #nullRule])

	// Requires the variable to be the left hand operator when doing a
	// boolean comparison. Array of quoted operators or true to
	// disallow yoda conditions for most possible comparison
	// operators.
	disallowYodaConditions?: #equalityOperators & (null | bool | [...])

	// Disables style checking for specified paths.
	excludeFiles?: list.UniqueItems() & [...string]
	jsDoc?: #jsDoc

	// Requires all lines to be at most the number of characters
	// specified.
	maximumLineLength?: matchN(1, [int & >=1, #nullRule & (null | number | {
		...
	}), {
		// Array of conditions that will exempt a line.
		allExcept?: list.UniqueItems() & [...] & [...matchN(>=1, ["comments", "functionSignature", "regex", "require", "urlComments"])]

		// Considered the tab character as number of specified spaces.
		tabSize?: int & >=1

		// Lines should be at most the number of characters specified.
		value!: int & >=1
		...
	}]) & (null | int | {
		...
	})

	// Requires the file to be at most the number of lines specified.
	maximumNumberOfLines?: matchN(1, [int & >=1, #nullRule & (null | number | {
		...
	}), {
		// Array of conditions that will exempt a line.
		allExcept?: list.UniqueItems() & [...] & [..."comments"]

		// Lines should be at most the number of characters specified.
		value!: int & >=1
		...
	}]) & (null | int | {
		...
	})

	// Extends defined rules with preset rules.
	preset?: "airbnb" | "crockford" | "google" | "grunt" | "idiomatic" | "jquery" | "mdcs" | "node-style-guide" | "wikimedia" | "wordpress" | "yandex"

	// Enforces indentation of parameters in multiline functions.
	requireAlignedMultilineParams?: matchN(1, [bool, int, #nullRule & (null | bool | number | string), "firstParam"]) & (null | bool | int | string)

	// Requires proper alignment in object literals.
	requireAlignedObjectValues?: matchN(1, [#nullRule & (null | string), matchN(1, ["all", "ignoreFunction", "ignoreLineBreak"])])

	// Requires that a function expression be anonymous.
	requireAnonymousFunctions?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."declarations"]
		...
	}])

	// Requires that variable assignment from array values are *
	// destructured.
	requireArrayDestructuring?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires that arrow functions are used instead of anonymous
	// function expressions in callbacks.
	requireArrowFunctions?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires blocks to begin and end with a newline.
	requireBlocksOnNewline?: matchN(1, [bool, int, #nullRule & (null | bool | number | {
		...
	}), {
		// If true, includes comments as part of the validation.
		includeComments?: bool

		// Specifies a minimum number of lines containing elements in the
		// block before validating.
		minLines?: int
		...
	}]) & (null | bool | int | {
		...
	})

	// Requires identifiers to be camelCased or
	// UPPERCASE_WITH_UNDERSCORES.
	requireCamelCaseOrUpperCaseIdentifiers?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of String, RegExp, or ESTree RegExpLiteral values
		// permitted as exceptions.
		allExcept?: list.UniqueItems() & [...] & [...string]

		// Array of String, RegExp, or ESTree RegExpLiteral values
		// permitted as prefixes.
		allowedPrefixes?: list.UniqueItems() & [...] & [...string]

		// Array of String, RegExp, or ESTree RegExpLiteral values
		// permitted as suffixes.
		allowedSuffixes?: list.UniqueItems() & [...] & [...string]

		// If true, allows an exception for object property names.
		ignoreProperties?: bool

		// If true, forces the first character to not be capitalized.
		strict?: bool
		...
	}, "ignoreProperties"])

	// Requires the first alphabetical character of a comment to be
	// uppercase, unless it is part of a multi-line textblock. This
	// rule automatically ignores jscs, jshint, eslint, and istanbul
	// specific comments.
	requireCapitalizedComments?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...string]

		// If true, ignore comments in the middle of the code line.
		inlined?: bool
		...
	}])

	// Requires capitalized constructors to to use the new keyword.
	requireCapitalizedConstructorsNew?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Requires constructors to be capitalized (except for "this")
	requireCapitalizedConstructors?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Requires commas as last token on a line in lists.
	requireCommaBeforeLineBreak?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires curly braces after statements. A value of true will
	// require curly braces for all the necessary keywords: if, else,
	// for, while do, try, catch, case, and default.
	requireCurlyBraces?: matchN(1, [#keywords2 & (null | bool | [...] | {
		...
	}), {
		// Array of quoted keywords that would require curly braces.
		keywords?: list.UniqueItems() & [...] & [...string]

		// Array of quoted keywords to exempt. Allows not using braces in
		// some instances; ex. /*allowed:*/ if (x) return; /* not
		// allowed*/ if (x) i++; given "allExcept": ["return",
		// "continue", "break", ...],
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Require a $ before variable names that are jquery assignments.
	requireDollarBeforejQueryAssignment?: matchN(1, [true | false | "ignoreProperties", #nullRule & (null | bool | string)])

	// Requires member expressions to use dot notation when possible.
	requireDotNotation?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["keywords", "snake_case"])]
		...
	}, "except_snake_case"])

	// Requires early return in a function.
	requireEarlyReturn?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires declaring objects via ES6 enhanced object literals.
	requireEnhancedObjectLiterals?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires function declarations by disallowing assignment of
	// functions expressions to variables. Function expressions are
	// allowed in all other contexts, including when passed as
	// function arguments or immediately invoked. Assignment of
	// function expressions to object members is also permitted,
	// since these can't be declared.
	requireFunctionDeclarations?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires imports to be alphabetized (A-Z).
	requireImportAlphabetized?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires placing the specified keywords on a new line.
	requireKeywordsOnNewLine?: #keywords & (null | [...])

	// Requires placing line feed after assigning a variable.
	requireLineBreakAfterVariableAssignment?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires placing line feed at file end.
	requireLineFeedAtFileEnd?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires function names to match member and property names. It
	// doesn't affect anonymous functions nor functions assigned to
	// members or properties named with a reserved word. Assigning to
	// module.exports is also ignored, unless includeModuleExports:
	// true is configured.
	requireMatchingFunctionName?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		includeModuleExports?: bool
		...
	}])

	// Requires the test, consequent and alternate to be on separate
	// lines when using the ternary operator.
	requireMultiLineTernary?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires multiple `var` declaration.
	requireMultipleVarDecl?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."require"]
		...
	}, "onevar"])

	// Require unassigned functions to be named inline.
	requireNamedUnassignedFunctions?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Requires newline before opening curly brace of all block
	// statements. If true, always requires newline before curly
	// brace of block statements. Array specifies block-type keywords
	// after which newlines are required before curly brace.
	requireNewlineBeforeBlockStatements?: #keywords2 & (null | bool | [...])

	// Requires use of binary, hexadecimal, and octal literals instead
	// of parseInt.
	requireNumericLiterals?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires variable declarations from objects via destructuring.
	requireObjectDestructuring?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires placing object keys on new line.
	requireObjectKeysOnNewLine?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."sameLine"]
		...
	}])

	// Requires operators to appear before line breaks and not after.
	requireOperatorBeforeLineBreak?: #operators & (null | bool | [...])

	// Requires an extra blank newline after var declarations, as long
	// as it is not the last expression in the current block.
	requirePaddingNewLineAfterVariableDeclaration?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires newline after blocks.
	requirePaddingNewLinesAfterBlocks?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["inCallExpressions", "inNewExpressions", "inArrayExpressions", "inProperties"])]
		...
	}])

	// Requires a blank line after 'use strict'; statements.
	requirePaddingNewLinesAfterUseStrict?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."require"]
		...
	}])

	// Requires newline before module.exports.
	requirePaddingNewLinesBeforeExport?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires an empty line above the specified keywords unless the
	// keyword is the first expression in a block. If true, specifies
	// that the spacedKeywords found in the utils module require an
	// empty line above it. Array values indicate keywords that
	// require an empty line above it.
	requirePaddingNewlinesBeforeKeywords?: #keywords2 & (null | bool | [...])

	// Requires newline before line comments.
	requirePaddingNewLinesBeforeLineComments?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."firstAfterCurly"]
		...
	}])

	// Requires blocks to begin and end with 2 newlines.
	requirePaddingNewlinesInBlocks?: matchN(1, [bool, int, #nullRule & (null | bool | number | {
		...
	}), {
		// If true, validates that there is a newline after the opening
		// brace in a block.
		open?: bool

		// If true, validates that there is a newline before the closing
		// brace in a block.
		close?: bool

		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["conditionals", "functions"])]
		...
	}]) & (null | bool | int | {
		...
	})

	// Requires newline inside curly braces of all objects.
	requirePaddingNewLinesInObjects?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires parentheses around arrow function expressions with a
	// single parameter.
	requireParenthesesAroundArrowParam?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires parentheses around immediately invoked function
	// expressions.
	requireParenthesesAroundIIFE?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires quoted keys in objects.
	requireQuotedKeysInObjects?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires semicolon after: var declaration, expression
	// statement, return, throw, break, continue, do-while.
	requireSemicolons?: matchN(1, [bool, #nullRule & (null | bool)])

	// Require arrow functions to use an expression body when
	// returning a single statement (no block statement, implicit
	// return).
	requireShorthandArrowFunctions?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows sticking binary operators to the right.
	requireSpaceAfterBinaryOperators?: #operators & (null | bool | [...])

	// Requires space after comma.
	requireSpaceAfterComma?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."trailing"]
		...
	}])

	// Requires space after the specified keywords. A value of true
	// will disallow spaces after all possible keywords.
	requireSpaceAfterKeywords?: #keywords2 & (null | bool | [...])

	// Requires that a line comment (`//`) be followed by a space.
	requireSpaceAfterLineComment?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Array of allowed strings before space.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}, "allowSlash"])

	// Requires space after object keys.
	requireSpaceAfterObjectKeys?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows sticking unary operators to the right.
	requireSpaceAfterPrefixUnaryOperators?: #unaryOperators & (null | bool | [...])

	// Disallows sticking binary operators to the left.
	requireSpaceBeforeBinaryOperators?: #operators & (null | bool | [...])

	// Requires space before block statements (for loops, control
	// structures).
	requireSpaceBeforeBlockStatements?: matchN(1, [bool, #nullRule & (null | bool | number), int & >=1]) & (null | bool | int)

	// Requires a space before a comma.
	requireSpaceBeforeComma?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires a space before a keyword.
	requireSpaceBeforeKeywords?: matchN(1, [#blockKeywords & (null | bool | [...] | {
		...
	}), bool, #nullRule & (null | bool | [...] | {
		...
	}), {
		// Array of allowed strings before space.
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Requires space after object keys.
	requireSpaceBeforeObjectValues?: matchN(1, [bool, #nullRule & (null | bool)])

	// Disallows sticking unary operators to the left.
	requireSpaceBeforePostfixUnaryOperators?: #unaryOperators & (null | bool | [...])

	// Ensure there are spaces after argument separators in call
	// expressions.
	requireSpaceBetweenArguments?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires space before `()` or `{}` in function expressions
	// (both named and anonymous).
	requireSpacesInAnonymousFunctionExpression?: {
		beforeOpeningRoundBrace?: null | bool
		beforeOpeningCurlyBrace?: null | bool

		// A boolean or an array of quoted exceptions.
		allExcept?: matchN(1, [bool, #nullRule & (null | bool | [...]), list.UniqueItems() & [...] & [..."shorthand"]])
		...
	}

	// Requires space before `()` in call expressions.
	requireSpacesInCallExpression?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires space before and/or after `?` or `:` in conditional
	// expressions.
	requireSpacesInConditionalExpression?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		afterTest?:        bool
		beforeConsequent?: bool
		afterConsequent?:  bool
		beforeAlternate?:  bool
		...
	}])

	// Requires spaces in between `for` statement.
	requireSpacesInForStatement?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires space before `()` or `{}` in function expressions
	// (both named and anonymous) and function declarations.
	requireSpacesInFunction?: #braceRules & (null | {
		...
	})

	// Requires space before `()` or `{}` in function declarations.
	requireSpacesInFunctionDeclaration?: #braceRules & (null | {
		...
	})

	// Requires space before `()` or `{}` in function expressions
	// (both named and anonymous).
	requireSpacesInFunctionExpression?: #braceRules & (null | {
		...
	})

	// Requires space before and after `*` in generator functions.
	requireSpacesInGenerator?: matchN(1, [#nullRule & (null | {
		...
	}), {
		// If true, validates that there is a space before `*`.
		beforeStar?: bool

		// If true, validates that there is a space after `*`.
		afterStar?: bool
		...
	}])

	// Requires space before `()` or `{}` in named function
	// expressions.
	requireSpacesInNamedFunctionExpression?: #braceRules & (null | {
		...
	})

	// Requires space after opening array square bracket and before
	// closing. Reports only on arrays, not on property accessors.
	// Use requireSpacesInsideBrackets to report on all brackets.
	requireSpacesInsideArrayBrackets?: matchN(1, [#nullRule & (null | string | {
		...
	}), {
		// Array of quoted tokens that can occur after an opening square
		// bracket or before a closing square bracket without a space.
		allExcept?: list.UniqueItems() & [...] & [..."{" | "}" | "[" | "]"]
		...
	}, matchN(1, ["all", "allButNested"])])

	// Requires space after opening square bracket and before closing.
	// Reports on all on brackets, even on property accessors. Use
	// requireSpacesInsideArrayBrackets to exclude property
	// accessors.
	requireSpacesInsideBrackets?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted tokens that can occur after an opening square
		// bracket or before a closing square bracket without a space.
		allExcept?: list.UniqueItems() & [...] & [..."{" | "}" | "[" | "]"]
		...
	}])

	// Requires space after opening object curly brace and before
	// closing.
	requireSpacesInsideObjectBrackets?: matchN(1, [#nullRule & (null | string | {
		...
	}), {
		// Array of quoted tokens that can occur after an opening object
		// brace or before a closing object brace without a space.
		allExcept?: list.UniqueItems() & [...] & [..."(" | ")" | "{" | "}" | "[" | "]"]
		...
	}, matchN(1, ["all", "allButNested"])])

	// Requires space after opening round bracket and before closing.
	requireSpacesInsideParentheses?: matchN(1, [#nullRule & (null | string | {
		...
	}), {
		all?:                           bool
		ignoreParenthesizedExpression?: bool

		// Array of quoted tokens that can occur after an opening bracket
		// or before a closing bracket without a space.
		except?: list.UniqueItems() & [...] & [...matchN(>=1, ["(" | ")" | "{" | "}" | "[" | "]", strings.MaxRunes(1)])]
		...
	}, matchN(1, ["all", "allButNested"])])

	// Requires space after opening and before closing grouping
	// parentheses.
	requireSpacesInsideParenthesizedExpression?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."{" | "}" | "function"]
		...
	}])

	// Disallows using `.apply` in favor of the spread operator.
	requireSpread?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires the use of template strings instead of string
	// concatenation.
	requireTemplateStrings?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// Array of quoted keywords to exempt.
		allExcept?: list.UniqueItems() & [...] & [..."stringConcatenation"]
		...
	}])

	// Requires an extra comma following the final element of an array
	// or object literal.
	requireTrailingComma?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// If true, allows single property objects and single element
		// arrays to not require a trailing comma.
		ignoreSingleValue?: bool

		// If true, allows objects and arrays on a single line to not
		// require a trailing comma.
		ignoreSingleLine?: bool
		...
	}])

	// Requires `var` declaration to be on the top of an enclosing
	// scope.
	requireVarDeclFirst?: matchN(1, [bool, #nullRule & (null | bool)])

	// Requires the variable to be the right hand operator when doing
	// a boolean comparison. An array of quoted operators can be
	// supplied to indicate which operators requires yoda conditions.
	requireYodaConditions?: matchN(1, [#equalityOperators & (null | bool | [...]), bool, #nullRule & (null | bool | [...])])

	// Option to check `var that = this` expressions.
	safeContextKeyword?: matchN(1, [list.UniqueItems() & [...] & [...strings.MinRunes(1)], #nullRule & (null | string | [...]), strings.MinRunes(1)])

	// Validates proper alignment of function parameters.
	validateAlignedFunctionParameters?: matchN(1, [bool, #nullRule & (null | bool | {
		...
	}), {
		// If true, specifies that the first function parameter must not
		// be on the same line as the opening parenthesis `(` of the
		// function parameters list.
		lineBreakAfterOpeningBrace?: bool

		// If true, specifies that the last function parameter must not be
		// on the same line as the closing parenthesis `)` of the
		// function parameters list.
		lineBreakBeforeClosingBrace?: bool
		...
	}])

	// This rule is for validating the positioning of line comments.
	// Block comments are ignored. Comments that start with the
	// following keywords are also ignored: `eslint`, `jshint`,
	// `jslint`, `istanbul`, `global`, `exported`, `jscs`, `falls
	// through` eg. // jshint strict: true
	validateCommentPosition?: matchN(1, [#nullRule & (null | {
		...
	}), {
		position?: "above" | "beside"

		// Array of quoted exceptions (comments that start with these
		// values will be excepted).
		allExcept?: list.UniqueItems() & [...] & [...string]
		...
	}])

	// Validates indentation for switch statements and block
	// statements.
	validateIndentation?: matchN(1, [int & >=0, #nullRule & (null | number | string | {
		...
	}), {
		value!: matchN(1, [int & >=0, string]) & (int | string)

		// Deprecated. Require empty lines to be indented.
		includeEmptyLines?: bool

		// Array of quoted exceptions.
		allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["comments", "emptyLines"])]
		...
	}]) & (null | int | string | {
		...
	})

	// Option to check line break characters.
	validateLineBreaks?: matchN(1, [#nullRule & (null | string | {
		...
	}), {
		character?: "CR" | "LF" | "CRLF"

		// If true, specifies that validation for the file should stop
		// running upon encountering the first rule violation and return
		// the details of that violation in the report.
		reportOncePerFile?: bool
		...
	}, "CR" | "LF" | "CRLF"])

	// Requires each element in array on a single line when array
	// length is more than passed maximum number or array fills more
	// than one line.
	validateNewlineAfterArrayElements?: matchN(1, [bool, int & >=0, #nullRule & (null | bool | number | {
		...
	}), {
		maximum?: int & >=0

		// If true, specifies that the `[` and `]` brackets can be placed
		// on the same line as the array elements.
		ignoreBrackets?: bool
		...
	}]) & (null | bool | int | {
		...
	})

	// Validates the order in object keys.
	validateOrderInObjectKeys?: matchN(1, [bool, #nullRule & (null | bool | string), matchN(1, ["asc", "asc-insensitive", "asc-natural", "desc", "desc-insensitive", "desc-natural"])])

	// Enable validation of separators between function parameters.
	// Will ignore newlines.
	validateParameterSeparator?: matchN(1, [#nullRule & (null | string), matchN(1, [",", ", ", " ,", " , "])])

	// Requires all quote marks to be either the supplied value, or
	// consistent if `true`.
	validateQuoteMarks?: matchN(1, [bool, #nullRule & (null | bool | string | {
		...
	}), {
		// Allow the "other" quote mark to be used, but only to avoid
		// having to escape.
		escape?: bool

		// The same effect as the non-object values.
		mark?: matchN(1, ["", ""])

		// Ignore JSX nodes.
		ignoreJSX?: bool
		value!:     _
		...
	}, matchN(1, ["\"", "'"])])

	#blockKeywords: null | list.UniqueItems() & [..."catch" | "do" | "else" | "finally" | "for" | "function" | "if" | "try" | "while"]

	#braceRules: null | {
		beforeOpeningRoundBrace?: null | bool
		beforeOpeningCurlyBrace?: null | bool
		...
	}

	#equalityOperators: null | bool | list.UniqueItems() & [..."==" | "===" | "!=" | "!==" | null]

	#esprimaNodeTypes: null | list.UniqueItems() & [..."ArrayExpression" | "ArrayPattern" | "ArrowFunctionExpression" | "AssignmentExpression" | "AssignmentPattern" | "BinaryExpression" | "BlockStatement" | "BreakStatement" | "CallExpression" | "CatchClause" | "ClassBody" | "ClassDeclaration" | "ClassExpression" | "ConditionalExpression" | "ContinueStatement" | "DebuggerStatement" | "DoWhileStatement" | "EmptyStatement" | "ExportAllDeclaration" | "ExportDefaultDeclaration" | "ExportNamedDeclaration" | "ExportSpecifier" | "ExpressionStatement" | "ForInStatement" | "ForStatement" | "FunctionDeclaration" | "FunctionExpression" | "Identifier" | "IfStatement" | "ImportDeclaration" | "ImportDefaultSpecifier" | "ImportNamespaceSpecifier" | "ImportSpecifier" | "LabeledStatement" | "Literal" | "LogicalExpression" | "MemberExpression" | "MethodDefinition" | "NewExpression" | "ObjectExpression" | "ObjectPattern" | "Program" | "Property" | "RestElement" | "ReturnStatement" | "SequenceExpression" | "SpreadElement" | "Super" | "SwitchCase" | "SwitchStatement" | "TaggedTemplateExpression" | "TemplateElement" | "TemplateLiteral" | "ThisExpression" | "ThrowStatement" | "TryStatement" | "UnaryExpression" | "UpdateExpression" | "VariableDeclaration" | "VariableDeclarator" | "WhileStatement" | "WithStatement"]

	// Validate jsdoc comments.
	#jsDoc: {
		// Checks whether tag names are valid.
		checkAnnotations?: matchN(1, [bool, #nullRule & (null | bool | string | {
			...
		}), {
			preset?: matchN(1, ["closurecompiler", "jsdoc3", "jsduck5"])

			// Add custom tags with the extra field. The extra field should
			// contain tags in keys with true, false, or "some" for the
			// values.
			extra?: [string]: true | false | "some"
			...
		}, matchN(1, ["closurecompiler", "jsdoc3", "jsduck5"])])

		// Checks whether all parameters are documented.
		checkParamExistence?: null | bool

		// Checks whether param names in jsdoc and in function declaration
		// are equal.
		checkParamNames?: null | bool

		// Checks whether params in jsdoc contains type.
		requireParamTypes?: null | bool

		// Reports redundant params in jsdoc.
		checkRedundantParams?: null | bool

		// Checks for differences between the jsdoc and actual return
		// types if both exist.
		checkReturnTypes?: null | bool

		// Report statements for functions without a return, which are
		// described with an @return tag.
		checkRedundantReturns?: null | bool

		// Checks whether @returns in jsdoc contains type.
		requireReturnTypes?: null | bool

		// Reports invalid types for bunch of tags.
		checkTypes?: matchN(1, [bool, #nullRule & (null | bool | string), matchN(1, ["strictNativeCase", "capitalizedNativeCase"])])

		// Reports redundant access declarations.
		checkRedundantAccess?: matchN(1, [bool, #nullRule & (null | bool | string), matchN(1, ["enforceLeadingUnderscore", "enforceTrailingUnderscore"])])

		// Checks whether access declaration is set for _underscored
		// function names. Ignores a bunch of popular identifiers:
		// __filename, __dirname, __proto__, __defineGetter__, super_,
		// __constructor, etc.
		leadingUnderscoreAccess?: matchN(1, [bool, #nullRule & (null | bool | string), matchN(1, ["private", "protected"])])

		// Checks whether jsdoc block exists.
		enforceExistence?: matchN(1, [bool, #nullRule & (null | bool | string | {
			...
		}), {
			// Array of quoted keywords to exempt.
			allExcept?: list.UniqueItems() & [...] & [...matchN(1, ["expressions", "exports", "paramless-procedures"])]
			...
		}, "exceptExports"])

		// Checks whether a jsdoc param description has a hyphen before it
		// (checks for -).
		requireHyphenBeforeDescription?: null | bool

		// Checks whether a jsdoc comment description has a padding
		// (trailing) newline separator between it and additional @tags.
		requireNewlineAfterDescription?: null | bool

		// Checks whether a jsdoc comment description has no padding
		// (trailing) newline separator between it and additional @tags.
		disallowNewlineAfterDescription?: null | bool

		// Checks whether a jsdoc comment description is a complete
		// sentence. A complete sentence is defined as starting with an
		// upper case letter and ending with a period.
		requireDescriptionCompleteSentence?: null | bool

		// Checks whether a jsdoc param description exists.
		requireParamDescription?: null | bool

		// Checks whether a jsdoc return description exists.
		requireReturnDescription?: null | bool
		...
	}

	#keywords: null | list.UniqueItems() & [..."break" | "case" | "catch" | "continue" | "debugger" | "default" | "delete" | "do" | "else" | "finally" | "for" | "function" | "if" | "in" | "instanceof" | "new" | "return" | "switch" | "this" | "throw" | "try" | "typeof" | "var" | "void" | "while" | "with"]

	#keywords2: matchN(1, [#keywords & (null | bool | [...]), bool])

	// Removes the rule.
	#nullRule: null

	#operators: null | bool | list.UniqueItems() & [..."," | ":" | "?" | "^" | "^=" | "|" | "||" | "|=" | "&" | "&&" | "&=" | "+" | "+=" | "-" | "-=" | "%" | "%=" | "/" | "/=" | "*" | "*=" | "=" | "==" | "===" | "!=" | "!==" | ">" | ">>" | ">>>" | ">=" | ">>=" | ">>>=" | "<" | "<<" | "<=" | "<<=" | null]

	#unaryOperators: null | bool | list.UniqueItems() & [..."++" | "--" | "+" | "-" | "~" | "!"]
	...
}
