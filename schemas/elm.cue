package mypackage

#Elm: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/elm.json")
	matchN(>=1, [#Application, #Package])

	#Application: close({
		type!: "application"
		"source-directories"!: [...string]
		"elm-version"!:       #Version
		dependencies!:        #ApplicationDependenciesGroup
		"test-dependencies"!: #ApplicationDependenciesGroup
	})

	#ApplicationDependencies: close({
		{[=~"^[^/]+/[^/]+$"]: #Version}
	})

	#ApplicationDependenciesGroup: close({
		direct!:   #ApplicationDependencies
		indirect!: #ApplicationDependencies
	})

	#Package: close({
		type!:    "package"
		name!:    =~"^[^/]+/[^/]+$"
		summary!: string
		license!: matchN(>=1, [string, "AGPL-3.0-only" | "Apache-2.0" | "BSD-2-Clause" | "BSD-3-Clause" | "BSL-1.0" | "CC0-1.0" | "CDDL-1.0" | "CDDL-1.1" | "EPL-1.0" | "EPL-2.0" | "GPL-2.0-only" | "GPL-3.0-only" | "ISC" | "LGPL-2.0-only" | "LGPL-2.1-only" | "LGPL-2.1-or-later" | "LGPL-3.0-only" | "LGPL-3.0-or-later" | "MIT" | "MPL-2.0" | "MS-PL" | "UNLICENSED"])
		version!: string
		"exposed-modules"!: matchN(1, [[...string], close({
			{[=~".*"]: [...string]}
		})])
		"elm-version"!:       #Range
		dependencies!:        #PackageDependencies
		"test-dependencies"!: #PackageDependencies
	})

	#PackageDependencies: close({
		{[=~"^[^/]+/[^/]+$"]: #Range}
	})

	#Range: =~"^[0-9]+\\.[0-9]+\\.[0-9]+ <= v < [0-9]+\\.[0-9]+\\.[0-9]+$"

	#Version: =~"^[0-9]+\\.[0-9]+\\.[0-9]+$"
}
