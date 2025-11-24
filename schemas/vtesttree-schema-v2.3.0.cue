package mypackage

#Vtesttree_schema_v2_3_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/ebb0b/full"

	// CAPL test sequence
	//
	// Definition of a call to a CAPL test sequence.
	_#defs: "/definitions/0e9b4/full": close({
		// Function name of the CAPL test sequence.
		"capl-test-sequence"!: string

		// Title of the CAPL test sequence.
		title?:                  string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// Test tree
	//
	// Definition of a test tree consisting of test fixtures, test
	// cases and test sequences.
	_#defs: "/definitions/17fb5/full": [..._#defs."/definitions/21bc6/full"]

	// Element of a test tree or test fixture.
	_#defs: "/definitions/21bc6/full": matchN(1, [_#defs."/definitions/6ce30/full", _#defs."/definitions/88c87/full", _#defs."/definitions/0e9b4/full", _#defs."/definitions/86123/full", _#defs."/definitions/e98fd/full", _#defs."/definitions/fd551/full", _#defs."/definitions/ca40f/full", _#defs."/definitions/d0f50/full", _#defs."/definitions/e3001/full", _#defs."/definitions/88302/full", _#defs."/definitions/43cc1/full", _#defs."/definitions/41b94/full", _#defs."/definitions/b896c/full"])

	// Python test sequence list
	//
	// Definition of calls to a Python test sequence with a list of
	// parameter combinations.
	_#defs: "/definitions/41b94/full": close({
		// Function name of the Python test sequence.
		"python-test-sequence-list"!: string

		// Title of the Python test sequence calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// Python test sequence
	//
	// Definition of a call to a Python test sequence.
	_#defs: "/definitions/43cc1/full": close({
		// Function name of the Python test sequence.
		"python-test-sequence"!: string

		// Title of the Python test sequence.
		title?:                  string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// CAPL completion
	//
	// Function name of the CAPL completion.
	_#defs: "/definitions/54627/full": string

	// .NET preparation
	//
	// Function name of the .NET preparation.
	_#defs: "/definitions/57796/full": string

	// parameter values list
	//
	// List of lists of parameter values for a test case or test
	// sequence. Each list specifies values for one parameter.
	_#defs: "/definitions/69996/full": [..._#defs."/definitions/942bd/full"] & [_, ...]

	// CAPL preparation
	//
	// Function name of the CAPL preparation.
	_#defs: "/definitions/6b2dc/full": string

	// CAPL test case
	//
	// Definition of a call to a CAPL test case.
	_#defs: "/definitions/6ce30/full": close({
		// Function name of the CAPL test case.
		"capl-test-case"!: string

		// Identifier of the CAPL test case.
		id?: string

		// Title of the CAPL test case.
		title?: string

		// Description of the CAPL test case.
		description?:            string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// Python preparation
	//
	// Function name of the Python preparation.
	_#defs: "/definitions/84433/full": string

	// CAPL test sequence list
	//
	// Definition of calls to a CAPL test sequence with a list of
	// parameter combinations.
	_#defs: "/definitions/86123/full": close({
		// Function name of the CAPL test sequence.
		"capl-test-sequence-list"!: string

		// Title of the CAPL test sequence calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// Python test case list
	//
	// Definition of calls to a Python test case with a list of
	// parameter combinations.
	_#defs: "/definitions/88302/full": close({
		// Function name of the Python test case.
		"python-test-case-list"!: string

		// Identifier used for all created Python test case calls.
		id?: string

		// Title of the Python test case calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// CAPL test case list
	//
	// Definition of calls to a CAPL test case with a list of
	// parameter combinations.
	_#defs: "/definitions/88c87/full": close({
		// Function name of the CAPL test case.
		"capl-test-case-list"!: string

		// Identifier used for all created CAPL test case calls.
		id?: string

		// Title of the CAPL test case calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// variant dependencies
	//
	// A condition based on variant property values. If the condition
	// is not fulfilled, the node will not be added to the test tree.
	// The variant property must be defined in the vtestunit.yaml.
	// The only allowed operators are !=, == and ||.
	_#defs: "/definitions/933e9/full": string

	// parameter list
	//
	// List of parameter values for a test case or test sequence.
	_#defs: "/definitions/942bd/full": [..._#defs."/definitions/ccf9c/full"]

	// The style of combinatorics to be used for parameter generation.
	// The default value is sequential.
	_#defs: "/definitions/95474/full": matchN(1, ["sequential", "pairwise", "combinatorial"])

	// Python completion
	//
	// Function name of the Python completion.
	_#defs: "/definitions/96fd7/full": string

	// Version
	//
	// Json schema version for the vtesttree.yaml file. Acceptance
	// criteria: equal major version, less/equal minor and patch
	// version.
	_#defs: "/definitions/b52ca/full": "2.3.0"

	// Test fixture
	//
	// Definition of a test fixture containing other test fixtures,
	// test cases and test sequences.
	_#defs: "/definitions/b896c/full": close({
		// Name of the test fixture.
		"test-fixture"!: string

		// Description of the test fixture.
		description?: string
		elements?: [..._#defs."/definitions/21bc6/full"]
		"capl-preparation"?:     _#defs."/definitions/6b2dc/full"
		"capl-completion"?:      _#defs."/definitions/54627/full"
		"dotnet-preparation"?:   _#defs."/definitions/57796/full"
		"dotnet-completion"?:    _#defs."/definitions/ffb07/full"
		"python-preparation"?:   _#defs."/definitions/84433/full"
		"python-completion"?:    _#defs."/definitions/96fd7/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
		_t0="capl-completion"?:  _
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

	// .NET test sequence
	//
	// Definition of a call to a .NET test sequence.
	_#defs: "/definitions/ca40f/full": close({
		// Function name of the .NET test sequence.
		"dotnet-test-sequence"!: string

		// Title of the .NET test sequence.
		title?:                  string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// parameter
	//
	// Parameter value for a test case or test sequence.
	_#defs: "/definitions/ccf9c/full": matchN(>=1, [number, string])

	// .NET test sequence list
	//
	// Definition of calls to a .NET test sequence with a list of
	// parameter combinations.
	_#defs: "/definitions/d0f50/full": close({
		// Function name of the .NET test sequence.
		"dotnet-test-sequence-list"!: string

		// Title of the .NET test sequence calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// Python test case
	//
	// Definition of a call to a Python test case.
	_#defs: "/definitions/e3001/full": close({
		// Function name of the Python test case.
		"python-test-case"!: string

		// Identifier of the Python test case.
		id?: string

		// Title of the Python test case.
		title?: string

		// Description of the Python test case.
		description?:            string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// .NET test case
	//
	// Definition of a call to a .NET test case.
	_#defs: "/definitions/e98fd/full": close({
		// Function name of the .NET test case.
		"dotnet-test-case"!: string

		// Identifier of the .NET test case.
		id?: string

		// Title of the .NET test case.
		title?: string

		// Description of the .NET test case.
		description?:            string
		params?:                 _#defs."/definitions/942bd/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// vtesttree.yaml
	//
	// Vector test execution tree description
	_#defs: "/definitions/ebb0b/full": close({
		version!:     _#defs."/definitions/b52ca/full"
		"test-tree"?: _#defs."/definitions/17fb5/full"
	})

	// .NET test case list
	//
	// Definition of calls to a .NET test case with a list of
	// parameter combinations.
	_#defs: "/definitions/fd551/full": close({
		// Function name of the .NET test case.
		"dotnet-test-case-list"!: string

		// Identifier used for all created .NET test case calls.
		id?: string

		// Title of the .NET test case calls.
		title?:                  string
		"param-values"!:         _#defs."/definitions/69996/full"
		combinatorics?:          _#defs."/definitions/95474/full"
		"variant-dependencies"?: _#defs."/definitions/933e9/full"
	})

	// .NET completion
	//
	// Function name of the .NET completion.
	_#defs: "/definitions/ffb07/full": string
}
