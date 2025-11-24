// JSON schema for the Source Maps v3
package mypackage

import "list"

#Sourcemap_v3: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	_schema
	_schema: {
		@jsonschema(id="https://json.schemastore.org/sourcemap-v3.json")

		// File version (always the first entry in the object) and must be
		// a positive integer.
		version!: int

		// An optional name of the generated code that this source map is
		// associated with.
		file?: string

		// An optional source root, useful for relocating source files on
		// a server or removing repeated values in the 'sources' entry.
		// This value is prepended to the individual entries in the
		// 'source' field.
		sourceRoot?: string

		// A list of original sources used by the 'mappings' entry.
		sources?: [...string]

		// An optional list of source content, useful when the 'source'
		// can�t be hosted. The contents are listed in the same order as
		// the sources in line 5. 'null' may be used if some original
		// sources should be retrieved by name.
		sourcesContent?: [...null | string]

		// A list of symbol names used by the 'mappings' entry.
		names?: [...string]

		// A string with the encoded mapping data.
		mappings?: string
		sections?: list.UniqueItems() & [_, ...] & [...matchN(2, [#sectionMap, {
			offset?: {
				line?:   int
				column?: int
				...
			}
			...
		}]) & {
			...
		}]

		{[=~"^x_" & !~"^(version|file|sourceRoot|sources|sourcesContent|names|mappings|sections)$"]: {
			...
		}}

		#sectionMap: matchN(>=1, [{
			url?: string
			...
		}, {
			map?: _schema
			...
		}])
		...
	}
}
