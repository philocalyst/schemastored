package mypackage

#Vtesttree_schema_v2_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/8c8eb/full"

	// .NET test sequence
	//
	// Definition of a call to a .NET test sequence.
	_#defs: "/definitions/0975e/full": close({
		// Function name of the .NET test sequence.
		"dotnet-test-sequence"!: string

		// Title of the .NET test sequence.
		title?:  string
		params?: _#defs."/definitions/942bd/full"
	})

	// CAPL test sequence
	//
	// Definition of a call to a CAPL test sequence.
	_#defs: "/definitions/0c68b/full": close({
		// Function name of the CAPL test sequence.
		"capl-test-sequence"!: string

		// Title of the CAPL test sequence.
		title?:  string
		params?: _#defs."/definitions/942bd/full"
	})

	// Test fixture
	//
	// Definition of a test fixture containing other test fixtures,
	// test cases and test sequences.
	_#defs: "/definitions/3c2ad/full": close({
		// Name of the test fixture.
		"test-fixture"!: string

		// Description of the test fixture.
		description?: string
		elements?: [..._#defs."/definitions/7690e/full"]
		"capl-preparation"?:    _#defs."/definitions/6b2dc/full"
		"capl-completion"?:     _#defs."/definitions/54627/full"
		"dotnet-preparation"?:  _#defs."/definitions/57796/full"
		"dotnet-completion"?:   _#defs."/definitions/ffb07/full"
		"python-preparation"?:  _#defs."/definitions/84433/full"
		"python-completion"?:   _#defs."/definitions/96fd7/full"
		_t0="capl-completion"?: _
		if _t0 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"dotnet-completion"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"python-completion"!: _
				...
			}])])
		}
		_t1="dotnet-completion"?: _
		if _t1 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"capl-completion"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"python-completion"!: _
				...
			}])])
		}
		_t2="python-completion"?: _
		if _t2 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"dotnet-completion"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"capl-completion"!: _
				...
			}])])
		}
		_t3="capl-preparation"?: _
		if _t3 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"dotnet-preparation"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"python-preparation"!: _
				...
			}])])
		}
		_t4="dotnet-preparation"?: _
		if _t4 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"capl-preparation"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"python-preparation"!: _
				...
			}])])
		}
		_t5="python-preparation"?: _
		if _t5 != _|_ {
			matchN(2, [matchN(0, [null | bool | number | string | [...] | {
				"dotnet-preparation"!: _
				...
			}]), matchN(0, [null | bool | number | string | [...] | {
				"capl-preparation"!: _
				...
			}])])
		}
		{}
	})

	// CAPL completion
	//
	// Function name of the CAPL completion.
	_#defs: "/definitions/54627/full": string

	// .NET preparation
	//
	// Function name of the .NET preparation.
	_#defs: "/definitions/57796/full": string

	// CAPL preparation
	//
	// Function name of the CAPL preparation.
	_#defs: "/definitions/6b2dc/full": string

	// Python test case
	//
	// Definition of a call to a Python test case.
	_#defs: "/definitions/6da62/full": close({
		// Function name of the Python test case.
		"python-test-case"!: string

		// Identifier of the Python test case.
		id?: string

		// Title of the Python test case.
		title?: string

		// Description of the Python test case.
		description?: string
		params?:      _#defs."/definitions/942bd/full"
	})

	// .NET test case
	//
	// Definition of a call to a .NET test case.
	_#defs: "/definitions/74942/full": close({
		// Function name of the .NET test case.
		"dotnet-test-case"!: string

		// Identifier of the .NET test case.
		id?: string

		// Title of the .NET test case.
		title?: string

		// Description of the .NET test case.
		description?: string
		params?:      _#defs."/definitions/942bd/full"
	})

	// Element of a test tree or test fixture.
	_#defs: "/definitions/7690e/full": matchN(1, [_#defs."/definitions/d93a4/full", _#defs."/definitions/0c68b/full", _#defs."/definitions/74942/full", _#defs."/definitions/0975e/full", _#defs."/definitions/6da62/full", _#defs."/definitions/91a61/full", _#defs."/definitions/3c2ad/full"])

	// Python preparation
	//
	// Function name of the Python preparation.
	_#defs: "/definitions/84433/full": string

	// vtesttree.yaml
	//
	// Vector test execution tree description
	_#defs: "/definitions/8c8eb/full": close({
		version!:     _#defs."/definitions/c2b77/full"
		"test-tree"?: _#defs."/definitions/a25af/full"
	})

	// Python test sequence
	//
	// Definition of a call to a Python test sequence.
	_#defs: "/definitions/91a61/full": close({
		// Function name of the Python test sequence.
		"python-test-sequence"!: string

		// Title of the Python test sequence.
		title?:  string
		params?: _#defs."/definitions/942bd/full"
	})

	// parameter list
	//
	// List of parameter values for a test case or test sequence.
	_#defs: "/definitions/942bd/full": [..._#defs."/definitions/ccf9c/full"]

	// Python completion
	//
	// Function name of the Python completion.
	_#defs: "/definitions/96fd7/full": string

	// Test tree
	//
	// Definition of a test tree consisting of test fixtures, test
	// cases and test sequences.
	_#defs: "/definitions/a25af/full": [..._#defs."/definitions/7690e/full"]

	// Version
	//
	// Json schema version for the vtesttree.yaml file. Acceptance
	// criteria: equal major version, less/equal minor and patch
	// version.
	_#defs: "/definitions/c2b77/full": "2.1.0"

	// parameter
	//
	// Parameter value for a test case or test sequence.
	_#defs: "/definitions/ccf9c/full": matchN(>=1, [number, string])

	// CAPL test case
	//
	// Definition of a call to a CAPL test case.
	_#defs: "/definitions/d93a4/full": close({
		// Function name of the CAPL test case.
		"capl-test-case"!: string

		// Identifier of the CAPL test case.
		id?: string

		// Title of the CAPL test case.
		title?: string

		// Description of the CAPL test case.
		description?: string
		params?:      _#defs."/definitions/942bd/full"
	})

	// .NET completion
	//
	// Function name of the .NET completion.
	_#defs: "/definitions/ffb07/full": string
}
