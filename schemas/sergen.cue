// Serenity Code Generator (sergen) Configuration
//
// Serenity code generator (sergen) configuration
package mypackage

import (
	"strings"
	"list"
)

#Sergen: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/sergen.json")
	close({
		// Extends
		//
		// If specified, the settings in this file extends settings in a
		// base file similar to tsconfig.json
		// You can also use Sergen defaults by specifying this like
		// "defaults@9.0.0"
		Extends?: matchN(>=1, [=~"\\.json$", "defaults@9.0.0" | "defaults@6.6.0"]) & strings.MinRunes(1)

		// The root namespace for the target project. It is recommended to
		// have this in sergen.json. If not there, it will be auto
		// calculated from root namespace in CSPROJ file, or derived from
		// project file name by removing .Web suffix. Generated code will
		// be placed under this namespace and project's own types are
		// assumed to be under this namespace as well
		RootNamespace?: strings.MinRunes(1)

		// If true, generated code will declare and use jFKTable type of
		// constants for expressions in entities
		DeclareJoinConstants?: bool

		// If true, it allows the use of [GenerateFields] attributes on
		// rows, which automatically generates the fields using a source
		// generator. This should only be used when Serenity.Pro.Coder is
		// enabled in the project
		EnableGenerateFields?: bool

		// If true, it allows the use of [GenerateInterface] attributes on
		// handlers, which automatically generates the interface using a
		// source generator. This should only be used when
		// Serenity.Pro.Coder is enabled in the project
		EnableGenerateInterface?: bool

		// If true, enables RowTemplate class generation. This should only
		// be used when Serenity.Pro.Coder is enabled in the project. Has
		// no effect when EnableGenerateFields is true.
		// EnableGenerateFields should be preferred over this as
		// RowTemplate might cause some issues
		EnableRowTemplates?: bool

		// EndOfLine
		//
		// End of line character to use in generated files. If not
		// specified, it will be auto detected from the environment. It
		// is recommended to have "lf" for multi platform projects
		EndOfLine?: "LF" | "CRLF"

		// If true, generated code will use file scoped namespaces
		FileScopedNamespaces?: bool

		// If true, generated code will parse global usings from the
		// current project. Default is true
		ParseGlobalUsings?: bool

		// If specified, generated code will assume these usings are in
		// global using scope
		IncludeGlobalUsings?: list.UniqueItems() & [...strings.MinRunes(1)]

		// If specified, generated code will assume these usings are not
		// in global using scope even if they are in global using scope
		ExcludeGlobalUsings?: list.UniqueItems() & [...strings.MinRunes(1)]

		// If true, the default schema name, e.g. "dbo" for SQL Server
		// won't be emitted in generated field expressions in Row.cs
		// files. This is true by default only for MySql as in MySql
		// schema names are actually database names
		OmitDefaultSchema?: bool

		// If true, instead of using [Expression] attributes for foreign
		// view fields, it will use Origin(nameof(jFK),
		// nameof(FKRow.ViewField)) if the FKRow is already generated in
		// the project. It will also use ForeignKey(typeof(FKRow)) type
		// of foreign keys instead of strings
		UseOriginAttribute?: bool

		// If true, generated table options like Identity, Module etc.
		// will be saved to the Connections array in sergen.json after
		// code generation. Default is true
		SaveGeneratedTables?: bool

		// ClientTypes
		//
		// Client types code generation related configuration
		ClientTypes?: close({
			// The output directory for generated client types .cs files
			OutDir?: strings.MinRunes(1)

			// If false, the client types source generator in
			// Serenity.Pro.Coder will be disabled
			SourceGenerator?: bool
		})

		// MVC
		//
		// MVC (e.g. view locations) related configuration
		MVC?: close({
			// Deprecated, Sergen will always use the root namespace to avoid
			// class name clashes
			UseRootNamespace?: bool

			// If true, use namespace {RootNamespace}.MVC instead of a MVC
			// class inside the RootNamespace.
			// ESM helpers will also be generated in this namespace. Default
			// is false.
			// This is useful if to avoid class name clashes with referenced
			// projects.
			// E.g. when add Serenity.Extensions to global usings, its MVC
			// class would
			// clash with the MVC class generated for the current project,
			// sometimes causing issues in Razor views without a @namespace
			// directive.
			// So this is recommended for feature projects like
			// Serenity.Extensions
			AsNamespace?: bool

			// If true, Use internal instead of public for generated top level
			// class (MVC/ESM)
			InternalAccess?: bool

			// The output directory for MVC.cs
			OutDir?: strings.MinRunes(1)

			// View paths to search for, defaults to "Modules" and "Views".
			// "ProjectName" is used instead of "Modules" if Razor SDK is
			// used for the project, e.g. a Razor class library
			SearchViewPaths?: list.UniqueItems() & [...strings.MinRunes(1)]

			// Strip view paths from generated files. Defaults to "Modules",
			// "Views". E.g. a subclass for Modules and Views won't be
			// generated
			StripViewPaths?: list.UniqueItems() & [...strings.MinRunes(1)]

			// If false, the view paths source generator in Serenity.Pro.Coder
			// will be disabled
			SourceGenerator?: bool
		})

		// ServerTypings
		//
		// Server typings code generation related configuration
		ServerTypings?: close({
			// Assemblies for server typings generation. Specify only if
			// Sergen can't auto determine your project output file
			Assemblies?: list.UniqueItems() & [...strings.MinRunes(1)]

			// The output directory for generated server typings files. Not
			// used for modules
			OutDir?: strings.MinRunes(1)

			// If true, local texts will be generated
			LocalTexts?: bool

			// If true, module re-exports will be generated. Defaults to true
			ModuleReExports?: bool

			// Deprecated as only ES modules style code generation is
			// supported now. If true, module typings will be generated.
			// Defaults to true if you have "module" defined in tsconfig.json
			ModuleTypings?: bool

			// Deprecated as only ES modules style code generation is
			// supported now. If true, namespace typings will be generated.
			// Defaults to true if you don't have "module" defined in
			// tsconfig.json
			NamespaceTypings?: bool

			// If true, generated typings will use relative paths instead of
			// paths from tsconfig.json, e.g. "../ServerTypes/" instead of
			// "@/ServerTypes/"
			PreferRelativePaths?: bool

			// If false, the server typings source generator in
			// Serenity.Pro.Coder will be disabled
			SourceGenerator?: bool
		})

		// Restore
		//
		// Deprecated as Sergen no longer supports restoring static
		// content. Sergen restore command related configuration
		Restore?: close({
			// List of files (git ignore like) to include while restoring
			Include?: list.UniqueItems() & [...strings.MinRunes(1)]

			// List of files (git ignore like) to exclude while restoring
			Exclude?: list.UniqueItems() & [...strings.MinRunes(1)]

			// Set false to disable namespace typings restore to typings/
			// folder
			Typings?: bool
		})

		// TSBuild
		TSBuild?: {
			// List of entry point globs, default is "Modules/**/*Page.ts",
			// "Modules/**/*Page.tsx", "Modules/**/ScriptInit.ts",
			// "Modules/**/*.mts"
			EntryPoints?: list.UniqueItems() & [...strings.MinRunes(1)]

			// Should the list of entry points, e.g. ESM be generated, only
			// available with Serenity.Pro.Coder
			SourceGenerator?: bool
			...
		}

		// Connections
		//
		// List of connections. It is only needed when it is desired to
		// work / generated code based on a connection string that is not
		// in appsettings.json
		Connections?: list.UniqueItems() & [...#Connection]

		// Deprecated. Path to KDiff3 executable. If not specified, it
		// will be auto detected from the environment
		KDiff3Path?: strings.MinRunes(1)

		// Deprecated. Full path to TypeScript compiler. It is assumed to
		// be in path if not specified
		TSCPath?: strings.MinRunes(1)

		// BaseRowClasses
		//
		// List of base row classes to be used instead of Row. They are
		// matched by list of base properties
		BaseRowClasses?: list.UniqueItems() & [...#BaseRowClass]

		// ForeignFieldSelection
		//
		// The set of foreign fields to generate, default is NameOnly.
		//
		// None: Don't generate any foreign view fields except the ones
		// explicitly included via IncludeForeignFields
		// All: Generate all the foreign view fields, except ones excluded
		// explicitly via RemoveForeignFields
		// NameOnly: Don't generate any foreign view fields except the
		// Name property of the target row and ones explicitly included
		// via IncludeForeignFields
		ForeignFieldSelection?: "None" | "All" | "NameOnly"

		// A list of foreign fields to include in generated code. This
		// could be used to include some additional fields This could be
		// used to include some additional fields. Not so useful if
		// ForeignFieldSelection is All
		IncludeForeignFields?: list.UniqueItems() & [...strings.MinRunes(1)]

		// A list of foreign fields to omit from generated code. This
		// could be used to disable generating code for join fields like
		// CreatedBy, ModifiedBy etc, so properties like
		// CustomerCreatedBy, CustomerModifiedBy etc. won't be generated
		// in OrderRow. Not so useful if ForeignFieldSelection is None or
		// NameOnly
		RemoveForeignFields?: list.UniqueItems() & [...strings.MinRunes(1)]

		// The location of custom templates folder. The files in this
		// folder will override the default scriban templates in Sergen.
		// You may also include additional files to be generated. Their
		// names must match the names at
		// https://github.com/serenity-is/Serenity/tree/master/src/codegenerator/Templates
		// You may also include additional files to be generated
		CustomTemplates?: strings.MinRunes(1)

		// CustomGenerate
		//
		// The relative paths of custom generated files
		CustomGenerate?: [string]: strings.MinRunes(1)

		// CustomSettings
		//
		// Custom settings to be passed to and used in custom templates
		CustomSettings?: {
			...
		}

		// The list of appsettings.json files in order. Default is
		// appsettings.json, appsettings.machine.json
		AppSettingFiles?: list.UniqueItems() & [...strings.MinRunes(1)]

		// UpgradeInfo
		//
		// The upgrade / migration related information used by stargen to
		// determine the base version of template used, and already
		// applied upgrades
		UpgradeInfo?: close({
			// InitialType
			//
			// Initial type of project. Available options are "Community" e.g.
			// Serene, "Premium" e.g. StartSharp
			InitialType?: "Community" | "Premium"

			// InitialVersion
			//
			// Version this project is created from. Used to determine which
			// migrations should be applied to project (starting from)
			InitialVersion?: =~"^(\\d+.)?(\\d+.)?(\\d+.)?(\\d+)?$" & strings.MinRunes(1)

			// AppliedUpgrades
			//
			// List of already applied upgrades if any
			AppliedUpgrades?: list.UniqueItems() & [...strings.MinRunes(1)]
		})
	})

	// BaseRowClass
	#BaseRowClass: close({
		// The class name
		ClassName!: strings.MinRunes(1)

		// The base class fields that should exists in a table for this
		// base class to be used
		Fields!: list.UniqueItems() & [...strings.MinRunes(1)]
	})

	// Connection
	//
	// Connection information
	#Connection: close({
		// Key of connection
		Key!: strings.MinRunes(1)

		// Connection string
		ConnectionString?: strings.MinRunes(1)

		// Provider name
		ProviderName?: strings.MinRunes(1)

		// Dialect
		//
		// Dialect
		Dialect?: matchN(>=1, ["SqlServer" | "SqlServer2012" | "SqlServer2008" | "SqlServer2005" | "SqlServer2000" | "Sqlite" | "Postgres" | "Oracle" | "Oracle12c" | "MySql" | "Firebird", string]) & strings.MinRunes(1)

		// Tables
		//
		// Generated table information
		Tables?: list.UniqueItems() & [...#Table]
	})

	// Table
	#Table: close({
		// Table name
		Tablename!: strings.MinRunes(1)

		// Row identifier without Row suffix
		Identifier!: strings.MinRunes(1)

		// Module name
		Module!: strings.MinRunes(1)

		// Permission key
		PermissionKey!: strings.MinRunes(1)
	})
}
