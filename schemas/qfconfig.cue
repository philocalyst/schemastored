// A configuration file for Queryfirst (https://queryfirst.net),
// named qfconfig.json
package mypackage

#Qfconfig: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/qfconfig.json")
	close({
		defaultConnection?: string
		provider?:          "Microsoft.Data.SqlClient" | "MySql.Data.MySqlClient" | "Npgsql" | "System.Data.SqlClient"
		generators?: [...#generator]
		connectEditor2DB?: bool
		helperAssemblies?: [...string]

		// Should QueryFirst add a selfTest method to the generated code?
		// You will need add xunit and QueryFirst.CoreLib nugets to your
		// project.
		makeSelfTest?: bool

		// Suffix to append to the query base name to get the generated
		// repository class name
		repoSuffix?: string

		// Suffix to append to the query base name to get the result class
		// name
		dtoSuffix?: string
	})

	#generator: close({
		name!: "CSharp" | "TsInterfaceFromDto"

		// Generators are loosely coupled. Options are passed as a string
		// dictionary. Only strings here sorry.
		options?: [string]: string
	})
}
