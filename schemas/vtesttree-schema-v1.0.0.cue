package mypackage

#Vtesttree_schema_v1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/49a13/full"

	// CAPL parameter list
	//
	// List of parameter values for a CAPL test case or CAPL test
	// sequence.
	_#defs: "/definitions/2283a/full": [..._#defs."/definitions/86925/full"]

	// Version
	//
	// Json schema version for the vtesttree.yaml file. Acceptance
	// criteria: equal major version, less/equal minor and patch
	// version.
	_#defs: "/definitions/24937/full": "1.0.0"

	// vtesttree.yaml
	//
	// Vector test execution tree description
	_#defs: "/definitions/49a13/full": close({
		version!:     _#defs."/definitions/24937/full"
		"test-tree"?: _#defs."/definitions/9c5a7/full"
	})

	// CAPL test case
	//
	// Definition of a call to a CAPL test case.
	_#defs: "/definitions/68a46/full": close({
		// Function name of the CAPL test case.
		"capl-test-case"!: string

		// Identifier of the CAPL test case.
		id?: string

		// Title of the CAPL test case.
		title?: string

		// Description of the CAPL test case.
		description?: string
		params?:      _#defs."/definitions/2283a/full"
	})

	// Element of a test tree or test group.
	_#defs: "/definitions/75780/full": matchN(1, [_#defs."/definitions/68a46/full", _#defs."/definitions/ea7d2/full", _#defs."/definitions/d4a30/full"])

	// CAPL parameter
	//
	// Parameter value for a CAPL test case or CAPL test sequence.
	_#defs: "/definitions/86925/full": matchN(>=1, [number, string])

	// Test tree
	//
	// Definition of a test tree consisting of test groups, CAPL test
	// cases and CAPL test sequences.
	_#defs: "/definitions/9c5a7/full": [..._#defs."/definitions/75780/full"]

	// Test group
	//
	// Definition of a test group containing other test groups, CAPL
	// test cases and CAPL test sequences.
	_#defs: "/definitions/d4a30/full": close({
		// Name of the test group.
		"test-group"!: string

		// Description of the test group.
		description?: string
		elements?: [..._#defs."/definitions/75780/full"]
	})

	// CAPL test sequence
	//
	// Definition of a call to a CAPL test sequence.
	_#defs: "/definitions/ea7d2/full": close({
		// Function name of the CAPL test sequence.
		"capl-test-sequence"!: string

		// Title of the CAPL test sequence.
		title?:  string
		params?: _#defs."/definitions/2283a/full"
	})
}
