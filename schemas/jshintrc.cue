// JSON schema for JSHint configuration files
package mypackage

#Jshintrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jshintrc")

	// Prohibit the use of bitwise operators (&, |, ^, etc.)
	bitwise?: bool

	// Requires you to always put curly braces around blocks in loops
	// and conditionals
	curly?: bool

	// Prohibits the use of `==` and `!=` in favor of `===` and `!==`
	eqeqeq?: bool

	// The ECMAScript version to which the code must adhere
	esversion?: (3 | 5 | 6 | 7 | 8 | 9 | 10 | 11) & int

	// Requires all `for in` loops to filter object's items with
	// obj.hasOwnProperty()
	forin?: bool

	// Prohibits overwriting prototypes of native objects such as
	// Array, Date and so on
	freeze?: bool

	// Suppresses warnings about declaring variables inside of control
	// structures while accessing them later from the outside
	funcscope?: bool

	// Enables warnings about the use of identifiers which are defined
	// in future versions of JavaScript
	futurehostile?: bool

	// Suppresses warnings about the __iterator__ property.
	iterator?: bool

	// Prohibits the use of a variable before it was defined
	latedef?: true | false | "nofunc"

	// Prohibits unnecessary clauses within `switch` statements
	leanswitch?: bool

	// Max cyclomatic complexity per function
	maxcomplexity?: bool | int

	// Max depth of nested blocks
	maxdepth?: bool | int

	// Maximum amount of warnings JSHint will produce before giving up
	maxerr?: int

	// Max number of formal parameters allowed per function
	maxparams?: bool | int

	// Max number statements per function
	maxstatements?: bool | int

	// Prohibits the use of `arguments.caller` and `arguments.callee`
	noarg?: bool

	// Prohibits the use of the comma operator
	nocomma?: bool

	// Warns about `non-breaking whitespace` characters
	nonbsp?: bool

	// Prohibits the use of constructors for side-effects (without
	// assignment)
	nonew?: bool

	// Suppresses warnings about invalid `typeof`operator values
	notypeof?: bool

	// Async functions resolve on their return value. In most cases,
	// this makes returning the result of an AwaitExpression (which
	// is itself a Promise instance) unnecessary
	noreturnawait?: bool

	// Enables warnings for regular expressions which do not include
	// the 'u' flag
	regexpu?: bool

	// Suppresses warnings about variable shadowing. i.e. declaring a
	// variable that had been already declared somewhere in the outer
	// scope
	shadow?: true | false | "inner" | "outer"

	// Prohibits the use of the grouping operator when it is not
	// strictly required.
	singleGroups?: bool

	// Requires all code to run in ES5 strict mode
	strict?: true | false | "implied" | "global" | "func"

	// Warns when a comma is not placed after the last element in an
	// array or object literal
	trailingcomma?: bool

	// Prohibits the use of explicitly undeclared variables
	undef?: bool

	// Warns when you define and never use your variables
	unused?: true | false | "vars" | "strict"

	// Forbids the use of VariableStatements (`var`) in favor of `let`
	// and `const`
	varstmt?: bool

	// Suppresses warnings about missing semicolons
	asi?: bool

	// Suppresses warnings about the use of assignments in cases where
	// comparisons are expected
	boss?: bool

	// Suppresses warnings about the `debugger` statements in your
	// code
	debug?: bool

	// Tells JSHint that your code uses ES3 array elision elements, or
	// empty elements
	elision?: bool

	// Suppresses warnings about `== null` comparisons
	eqnull?: bool

	// Suppresses warnings about the use of `eval`
	evil?: bool

	// Suppresses warnings about the use of expressions where normally
	// you would expect to see assignments or function calls
	expr?: bool

	// Suppresses warnings about missing semicolons, but only when the
	// semicolon is omitted for the last statement in a one-line
	// block
	lastsemic?: bool

	// Suppresses warnings about functions inside of loops
	loopfunc?: bool

	// Tells JSHint that your code uses Mozilla JavaScript extensions
	moz?: bool

	// Suppresses warnings about generator functions with no `yield`
	// statement in them
	noyield?: bool

	// Prohibits the use of `++` and `--`
	plusplus?: bool

	// Suppresses warnings about the `__proto__` property
	proto?: bool

	// Suppresses warnings about the use of script-targeted URLs
	scripturl?: bool

	// Suppresses warnings about constructions like `new function () {
	// ... };` and `new Object;`
	supernew?: bool

	// Suppresses warnings about possible strict violations when the
	// code is running in strict mode and you use `this` in a
	// non-constructor function
	validthis?: bool

	// Suppresses warnings about the use of the `with` statement
	withstmt?: bool

	// [Environment] Web Browser (window, document, etc)
	browser?: bool

	// [Environment] Browserify
	browserify?: bool

	// [Environment] CouchDB
	couch?: bool

	// [Environment] Development/debugging (alert, confirm, etc)
	devel?: bool

	// [Environment] Dojo Toolkit
	dojo?: bool

	// [Environment] Jasmine unit testing framework
	jasmine?: bool

	// [Environment] jQuery
	jquery?: bool

	// [Environment] Mocha unit testing framework
	mocha?: bool

	// [Environment] ES6 module
	module?: bool

	// [Environment] MooTools
	mootools?: bool

	// [Environment] Node.js
	node?: bool

	// [Environment] Widely adopted globals (escape, unescape, etc)
	nonstandard?: bool

	// [Environment] PhantomJS runtime environment
	phantom?: bool

	// [Environment] Prototype JavaScript framework
	prototypejs?: bool

	// [Environment] Rhino
	rhino?: bool

	// [Environment] Defines globals exposed by the ShellJS library
	shelljs?: bool

	// [Environment] Defines globals for typed array constructors
	typed?: bool

	// [Environment] Web Workers
	worker?: bool

	// [Environment] Windows Scripting Host
	wsh?: bool

	// [Environment] Yahoo User Interface
	yui?: bool

	// Specify a white list of global variables that are not formally
	// defined in the source code
	globals?: [string]: bool

	// Specify the path to another configuration file to use as a
	// base, relative to the current file
	extends?: string

	// Specify the options that should only be applied to files
	// matching a given path pattern
	overrides?: [string]: {
		...
	}
	...
}
