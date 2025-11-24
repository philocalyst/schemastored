// BigQuery lets you specify a table's schema when you load data
// into a table or when you create an empty table. A table schema
// is a JSON file.
package mypackage

#Bigquery_table: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bigquery-table")
	[...#field]

	#field: matchIf({
		type?: "STRUCT" | "RECORD"
		...
	}, {
		name!:        #field_name
		type!:        #field_type
		mode?:        #field_mode
		description?: #field_description
		fields!: [...#field]
		...
	}, _) & {
		name!:        #field_name
		type!:        #field_type
		mode?:        #field_mode
		description?: #field_description
		...
	}

	#field_description: string

	#field_mode: "NULLABLE" | "REQUIRED" | "REPEATED"

	#field_name: string

	#field_type: "INT64" | "INTEGER" | "FLOAT64" | "FLOAT" | "NUMERIC" | "BIGNUMERIC" | "BOOL" | "BOOLEAN" | "STRING" | "BYTES" | "DATE" | "DATETIME" | "TIME" | "TIMESTAMP" | "STRUCT" | "RECORD" | "JSON" | "GEOGRAPHY"
}
