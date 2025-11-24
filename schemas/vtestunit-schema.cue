package mypackage

import "list"

#Vtestunit_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/e517/full"

	// vtestunit.yaml
	//
	// Vector test unit description
	_#defs: "/definitions/1edb/full": close({
		version!:                    _#defs."/definitions/5be0/full"
		includes?:                   _#defs."/definitions/6c39/full"
		"test-unit-information"?:    _#defs."/definitions/2f00/full"
		"test-unit-implementation"?: _#defs."/definitions/4c33/full"
		"variant-properties"?:       _#defs."/definitions/2b58/full"
		"trace-items"?:              _#defs."/definitions/9ddf/full"
	})

	// Variant Properties
	//
	// Extension with variant support. The name of the variant and the
	// corresponding variant table must be specified.
	_#defs: "/definitions/2b58/full": list.MaxItems(1) & [...] & [...close({
		name!: string
		"value-table"!: [...string]
	})]

	// Test Unit Information
	//
	// Miscellaneous test unit information can be defined. After the
	// execution they are available in the test report.
	_#defs: "/definitions/2f00/full": close({
		// Caption of the test unit.
		caption?: string

		// Description of the test unit.
		description?: string

		// Version of the test unit.
		version?: string

		// Information on the test developer(s). A sequence of key-value
		// pairs that can be freely selected.
		"test-designers"?: [...{
			...
		}]

		// Additional key-value pairs. One key 'name' is required, the
		// other keys can be freely selected.
		"additional-information"?: [...{
			name!: string
			...
		}]
	})

	// Test Unit Implementation
	//
	// Source artifacts of the test unit. Absolute and relative paths
	// are allowed. Relative path specifications are resolved
	// relative to the vtestunit.yaml file.
	_#defs: "/definitions/4c33/full": [...matchN(>=1, [close({
		// Source File Path
		//
		// Path to a source file (.can/.canencr/.py/.cs/.vtesttree.yaml).
		"source-file-path"?: matchN(1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.vtesttree.[yY][aA][mM][lL]$"])
	}), close({
		// Python Package Path
		//
		// Path to a python package.
		"python-package-path"?: string
	}), close({
		"capl-library-path"?: _#defs."/definitions/5342/full"
	}), close({
		"dotnet-assembly-path"?: _#defs."/definitions/5342/full"
	}), close({
		// .NET framework assembly name
		//
		// Name of .NET framework assembly
		"dotnet-framework-assembly-name"?: string
	}), close({
		// Modeling Library Path
		//
		// Path to a modeling library file (.vmodule).
		"modeling-library-path"?: =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$"
	}), close({
		// Traceitem File Path
		//
		// Path to a traceitem file (.vti-tso).
		"traceitem-file-path"?: =~"^.*\\.[Vv][Tt][Ii]-[Tt][Ss][Oo]$"
	})])]

	// Test Unit Information
	//
	// Miscellaneous test unit information can be defined. After the
	// execution they are available in the test report.
	_#defs: "/definitions/52a0/full": close({
		// Caption of the test unit.
		caption?: string

		// Description of the test unit.
		description?: string

		// Version of the test unit.
		version?: string

		// Information on the test developer(s). A sequence of key-value
		// pairs that can be freely selected.
		"test-designer"?: [...{
			...
		}]

		// Additional key-value pairs. One key 'name' is required, the
		// other keys can be freely selected.
		"additional-information"?: [...{
			name!: string
			...
		}]
	})

	_#defs: "/definitions/5342/full": =~"^.*\\.[dD][lL][lL]$"

	// vtestunit.yaml
	//
	// Vector test unit description
	_#defs: "/definitions/5701/full": close({
		version!:                    _#defs."/definitions/b807/full"
		includes?:                   _#defs."/definitions/6c39/full"
		"test-unit-information"?:    _#defs."/definitions/52a0/full"
		"test-unit-implementation"?: _#defs."/definitions/d6e3/full"
	})

	// Version
	//
	// Json schema version for the test unit configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/5be0/full": =~"^2.1.0$"

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/6c39/full": matchN(1, [_#defs."/definitions/6c39/local/one", [..._#defs."/definitions/6c39/local/one"]])

	_#defs: "/definitions/6c39/local/one": =~"\\.([Yy][Aa][Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Test Unit Implementation
	//
	// Source artifacts of the test unit. Absolute and relative paths
	// are allowed. Relative path specifications are resolved
	// relative to the vtestunit.yaml file.
	_#defs: "/definitions/7d27/full": [...matchN(>=1, [close({
		// Source File Path
		//
		// Path to a source file (.can/.canencr/.py/.cs.vtesttree.yaml).
		"source-file-path"?: matchN(1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.vtesttree.[yY][aA][mM][lL]$"])
	}), close({
		// Python Package Path
		//
		// Path to a python package.
		"python-package-path"?: string
	}), close({
		"capl-library-path"?: _#defs."/definitions/5342/full"
	}), close({
		"dotnet-assembly-path"?: _#defs."/definitions/5342/full"
	}), close({
		// .NET framework assembly name
		//
		// Name of .NET framework assembly
		"dotnet-framework-assembly-name"?: string
	}), close({
		// Modeling Library Path
		//
		// Path to a modeling library file (.vmodule).
		"modeling-library-path"?: =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$"
	})])]

	// Trace Items
	//
	// File paths to requirement or test specification files
	// (.vti-tso).
	_#defs: "/definitions/9ddf/full": [...close({
		// Trace Item File Path
		//
		// File path to a requirement or test specification file
		// (.vti-tso).
		"file-path"?: =~"^.*\\.[Vv][Tt][Ii]-[Tt][Ss][Oo]$"
	})]

	// Version
	//
	// Json schema version for the test unit configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/b807/full": =~"^1.0.0$"

	// Test Unit Implementation
	//
	// Source artifacts of the test unit. Absolute and relative paths
	// are allowed. Relative path specifications are resolved
	// relative to the vtestunit.yaml file.
	_#defs: "/definitions/d6e3/full": [...matchN(1, [close({
		// Source File Path
		//
		// Path to a source file (.can/.canencr/.vtesttree.yaml).
		"source-file-path"?: matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.vtesttree.[yY][aA][mM][lL]$"])
	}), close({
		"capl-library-path"?: _#defs."/definitions/5342/full"
	}), close({
		// Modeling Library Path
		//
		// Path to a modeling library file (.vmodule).
		"modeling-library-path"?: =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$"
	})])]

	// Version
	//
	// Json schema version for the test unit configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/dfd6/full": =~"^2.0.0$"

	// vtestunit.yaml
	//
	// Vector test unit description
	_#defs: "/definitions/e517/full": matchN(1, [_#defs."/definitions/1edb/full" & {
		...
	}, _#defs."/definitions/eacd/full" & {
		...
	}, _#defs."/definitions/5701/full" & {
		...
	}])

	// vtestunit.yaml
	//
	// Vector test unit description
	_#defs: "/definitions/eacd/full": close({
		version!:                    _#defs."/definitions/dfd6/full"
		includes?:                   _#defs."/definitions/6c39/full"
		"test-unit-information"?:    _#defs."/definitions/2f00/full"
		"test-unit-implementation"?: _#defs."/definitions/7d27/full"
	})
}
