// Tombi
//
// **Tombi** (鳶) is a toolkit for TOML; providing a
// formatter/linter and language server.
// See the [GitHub
// repository](https://github.com/tombi-toml/tombi) for more
// information.
package mypackage

import "strings"

#Tombi: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/tombi.json")
	close({
		// TOML version
		//
		// TOML version to use if not specified in the schema and comment
		// directive.
		"toml-version"?: matchN(>=1, [#TomlVersion, null])

		// File patterns to include
		//
		// **🚧 Deprecated 🚧**\
		// Please use `files.include` instead.
		include?: null | [...string] & [_, ...]

		// File patterns to exclude
		//
		// **🚧 Deprecated 🚧**\
		// Please use `files.exclude` instead.
		exclude?: null | [...string] & [_, ...]
		files?: matchN(>=1, [#FilesOptions, null])

		// Formatter options
		format?: matchN(>=1, [#FormatOptions, null])

		// Linter options
		lint?: matchN(>=1, [#LintOptions, null])

		// Language Server options
		lsp?: matchN(>=1, [#LspOptions, null])

		// Language Server options
		//
		// **🚧 Deprecated 🚧**\
		// Please use `lsp` instead.
		server?: matchN(>=1, [#LspOptions, null])

		// Schema options
		schema?: matchN(>=1, [#SchemaOptions, null])

		// Schema catalog items
		schemas?: null | [...#Schema]
	})

	#BoolDefaultTrue: bool

	// Files options
	#FilesOptions: close({
		// File patterns to include
		//
		// The file match pattern to include in formatting and linting.
		// Supports glob pattern.
		include?: null | [...string] & [_, ...]

		// File patterns to exclude
		//
		// The file match pattern to exclude from formatting and linting.
		// Supports glob pattern.
		exclude?: null | [...string] & [_, ...]
	})

	// Formatter options
	//
	// To avoid needless discussion of formatting rules,
	// we do not currently have a configuration item for formatting.
	#FormatOptions: close({})

	#LintOptions: close({
		// Lint rules
		rules?: matchN(>=1, [#LintRules, null])
	})

	#LintRules: close({
		// Key empty
		//
		// Check if the key is empty.
		//
		// ```toml
		// # VALID BUT DISCOURAGED
		// "" = true
		// ```
		"key-empty"?: matchN(>=1, [#SeverityLevelDefaultWarn, null])

		// Dotted keys out of order
		//
		// Check if dotted keys are defined out of order.
		//
		// ```toml
		// # VALID BUT DISCOURAGED
		// apple.type = "fruit"
		// orange.type = "fruit"
		// apple.skin = "thin"
		// orange.skin = "thick"
		//
		// # RECOMMENDED
		// apple.type = "fruit"
		// apple.skin = "thin"
		// orange.type = "fruit"
		// orange.skin = "thick"
		// ```
		"dotted-keys-out-of-order"?: matchN(>=1, [#SeverityLevelDefaultWarn, null])

		// Tables out of order
		//
		// Check if tables are defined out of order.
		//
		// ```toml
		// # VALID BUT DISCOURAGED
		// [fruit.apple]
		// [animal]
		// [fruit.orange]
		//
		// # RECOMMENDED
		// [fruit.apple]
		// [fruit.orange]
		// [animal]
		// ```
		"tables-out-of-order"?: matchN(>=1, [#SeverityLevelDefaultWarn, null])
	})

	#LspCodeAction: close({
		// Enable code action feature
		//
		// Whether to enable code action.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspCompletion: close({
		// Enable completion feature
		//
		// Whether to enable completion.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspDiagnostic: close({
		// Enable diagnostic feature
		//
		// Whether to enable diagnostic.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspDocumentLink: close({
		// Enable document link feature
		//
		// Whether to enable document link.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspFormatting: close({
		// Enable formatting feature
		//
		// Whether to enable formatting.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspGotoDefinition: close({
		// Enable goto definition feature
		//
		// Whether to enable goto definition.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspHover: close({
		// Enable hover feature
		//
		// Whether to enable hover.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#LspOptions: close({
		// Code Action Feature options
		"code-action"?: matchN(>=1, [#LspCodeAction, null])

		// Completion Feature options
		completion?: matchN(>=1, [#LspCompletion, null])

		// Diagnostic Feature options
		diagnostic?: matchN(>=1, [#LspDiagnostic, null])

		// Diagnostic Feature options
		//
		// **🚧 Deprecated 🚧**\
		// Please use `lsp.diagnostic` instead.
		diagnostics?: matchN(>=1, [#LspDiagnostic, null])

		// Document Link Feature options
		"document-link"?: matchN(>=1, [#LspDocumentLink, null])

		// Formatting Feature options
		formatting?: matchN(>=1, [#LspFormatting, null])

		// Goto Declaration Feature options
		"goto-declaration"?: matchN(>=1, [#LspGotoDefinition, null])

		// Goto Definition Feature options
		"goto-definition"?: matchN(>=1, [#LspGotoDefinition, null])

		// Goto Type Definition Feature options
		"goto-type-definition"?: matchN(>=1, [#LspGotoDefinition, null])

		// Hover Feature options
		hover?: matchN(>=1, [#LspHover, null])

		// Workspace Diagnostics Feature options
		"workspace-diagnostic"?: matchN(>=1, [#LspWorkspaceDiagnostic, null])
	})

	#LspWorkspaceDiagnostic: close({
		// Enable workspace diagnostic feature
		//
		// Whether to enable workspace diagnostic.
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])
	})

	#NewSchemaCatalog: close({
		// The schema catalog path/url array
		//
		// The catalog is evaluated after the schemas specified by
		// [[schemas]].\
		// Schemas are loaded in order from the beginning of the catalog
		// list.
		paths?: null | [...#SchemaCatalogPath]
	})

	// The schema for the old sub value
	//
	// This is for backward compatibility.
	#OldSubSchema: close({
		// The sub schema path
		path!: string

		// The file match pattern of the sub schema
		//
		// The file match pattern to include the target to apply the sub
		// schema.
		// Supports glob pattern.
		include!: [...string] & [_, ...]

		// The keys to apply the sub schema
		//
		// **🚧 Deprecated 🚧**\
		// Please use `schemas[*].root` instead.
		"root-keys"!: strings.MinRunes(1)
	})

	#OneOrMany: matchN(>=1, [#SchemaCatalogPath, [...#SchemaCatalogPath]])

	// The schema for the root table
	#RootSchema: close({
		// The TOML version that the schema is available
		"toml-version"?: matchN(>=1, [#TomlVersion, null])

		// The schema path
		path!: string

		// The file match pattern of the schema
		//
		// The file match pattern to include the target to apply the
		// schema.
		// Supports glob pattern.
		include!: [...string] & [_, ...]
	})

	#Schema: matchN(>=1, [#RootSchema, #SubSchema, #OldSubSchema])

	#SchemaCatalog: matchN(>=1, [#NewSchemaCatalog, #SchemaCatalogOld])

	#SchemaCatalogOld: close({
		// The schema catalog path or url
		//
		// **🚧 Deprecated 🚧**\
		// Please use `schema.catalog.paths` instead.
		path?: matchN(>=1, [#OneOrMany, null])
	})

	// Generic value that can be either single or multiple
	#SchemaCatalogPath: string

	#SchemaOptions: close({
		// Enable the schema validation
		enabled?: matchN(>=1, [#BoolDefaultTrue, null])

		// Enable strict schema validation
		//
		// If `additionalProperties` is not specified in the JSON Schema,
		// the strict mode treats it as `additionalProperties: false`,
		// which is different from the JSON Schema specification.
		strict?: matchN(>=1, [#BoolDefaultTrue, null])

		// Schema catalog options
		catalog?: matchN(>=1, [#SchemaCatalog, null])
	})

	#SeverityLevel: "off" | "warn" | "error"

	#SeverityLevelDefaultWarn: #SeverityLevel

	// The schema for the sub value
	#SubSchema: close({
		// The accessors to apply the sub schema
		root!: strings.MinRunes(1)

		// The sub schema path
		path!: string

		// The file match pattern of the sub schema
		//
		// The file match pattern to include the target to apply the sub
		// schema.
		// Supports glob pattern.
		include!: [...string] & [_, ...]
	})

	// TOML version
	#TomlVersion: "v1.0.0" | "v1.1.0-preview"
}
