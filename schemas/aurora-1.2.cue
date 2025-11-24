// Aurora Agile Meta Framework
//
// Make agile applications without technical debt
package mypackage

import "strings"

#Aurora_1_2: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/aurora-1.1.json")
	close({
		// Schema version
		version?: strings.MinRunes(2)

		// The name of the package, singular in kebab-case
		boundedContextName!: strings.MinRunes(2)

		// The name of the module, singular in kebab-case
		moduleName!: strings.MinRunes(2)

		// The name of the module, plural in kebab-case
		moduleNames!: strings.MinRunes(2)

		// The name of the aggregateName, singular in PascalCase
		aggregateName!: strings.MinRunes(2)

		// Enabled authentication for this module
		hasOAuth?: bool

		// Enabled tenant for this module
		hasTenant?: bool

		// Enabled auditing for this module
		hasAuditing?: bool
		front?:       #front
		aggregateProperties?: [...#property]
		additionalApis?: [...#apiDefinition]
		excludedFiles?: [...string]
		excludedOperations?: #excludedOperationValues
	})

	#apiDefinition: {
		// Path to access api
		path!: strings.MinRunes(2)

		// Type of resolver, query or mutation
		resolverType!: "query" | "mutation"

		// Verb of api rest
		httpMethod!: "get" | "post" | "put" | "delete" | "patch"
		...
	}

	#excludedOperationValues: [..."count" | "create" | "createBatch" | "deleteById" | "delete" | "findById" | "find" | "get" | "max" | "min" | "paginate" | "rawSql" | "sum" | "updateAndIncrement" | "updateById" | "update" | "upsert"]

	// Appearance properties for front application
	#front: close({
		// Font set outline icon to be used in the front application,
		// example: material-symbols-outlined
		outlineFontSetIcon?: strings.MinRunes(2)

		// Outline icon to be used in the front application, example:
		// heroicons_solid:tag
		outlineIcon?: strings.MinRunes(2)

		// Font set solid icon to be used in the front application,
		// example: material-symbols-outlined
		solidFontSetIcon?: strings.MinRunes(2)

		// Solid icon to be used in the front application, example:
		// heroicons_solid:tag
		solidIcon?: strings.MinRunes(2)
	})

	// Relationship pivot table definition for this relationship
	#pivotTable: close({
		// The name of the package, singular in kebab-case
		boundedContextName?: strings.MinRunes(2)

		// The name of the module, singular in kebab-case
		moduleName?: strings.MinRunes(2)

		// The name of the module, plural in kebab-case
		moduleNames?: strings.MinRunes(2)

		// The name of the aggregateName, singular in PascalCase
		aggregateName?: strings.MinRunes(2)

		// Enabled authentication for this pivot table
		hasOAuth?: bool

		// Enabled auditing for pivot table
		hasAuditing?: bool
		aggregateProperties?: [...#property]
		excludedFiles?: [...string]
		excludedOperations?: #excludedOperationValues
	})

	#property: close({
		// The name of property, in camelCase
		name!: strings.MinRunes(2)

		// The type of property
		type!: "array" | "bigint" | "blob.long" | "blob.medium" | "blob.tiny" | "blob" | "boolean" | "char" | "date" | "decimal" | "enum" | "float" | "id" | "int" | "json" | "jsonb" | "manyToMany" | "password" | "relationship" | "smallint" | "text" | "timestamp" | "varchar"

		// Options to define array property
		arrayOptions?: {
			// The type of property
			type!: "char" | "date" | "decimal" | "enum" | "id" | "int" | "timestamp" | "varchar"

			// Set max length to property
			length?: >=1

			// Set max length to property
			maxLength?: >=1

			// Values for enum type
			enumOptions?: [...strings.MinRunes(1)]
			...
		}

		// Set max length to property
		length?: >=1

		// Set max length to property
		maxLength?: >=1

		// Set property to nullable
		nullable?: bool

		// Set property like unsigned
		unsigned?: bool

		// Set property to primary key
		primaryKey?: bool

		// To define property like a index
		index?: "index" | "unique"

		// Fields to do composite unique index
		indexFields?: [...strings.MinRunes(1)]

		// The name of index, if there are various indexes with the same
		// name, they will be grouped
		indexName?: strings.MinRunes(2)

		// Set property as i18n, this property will be used to translate
		// the entity in the translation table
		isI18n?: bool

		// Values for enum type
		enumOptions?: [...strings.MinRunes(1)]

		// Default value for property
		defaultValue?: bool | number | string

		// Example value for property, this value will be used in swagger
		// documentation
		example?: bool | number | string | [...]

		// Total digits of the number and length of the decimal places in
		// the back of the number, example: [10, 2].
		decimals?: [...>=1]

		// Set number property as auto increment
		autoIncrement?: bool
		relationship?:  #relationship
		webComponent?:  #webComponent
	})

	// Relationship definition for this property
	#relationship: close({
		// The type of web component
		type?: "many-to-many" | "many-to-one" | "none" | "one-to-many" | "one-to-one"

		// Singular name of the property referred to in the relationship,
		// only for one-to-many and many-to-many relationship, example:
		// book
		singularName?: strings.MinRunes(2)

		// Aggregate referring to this relationship, example:
		// LibraryAuthor
		aggregateName?: strings.MinRunes(2)

		// Path to the module that refers to this relationship, example:
		// library/author
		modulePath?: strings.MinRunes(2)

		// Property key that refers to this relationship, only for
		// many-to-one relationship, example: id
		key?: strings.MinRunes(2)

		// Field to obtain the relationship data, example: author
		field?: strings.MinRunes(2)

		// Avoid constraint rules for this relationship
		avoidConstraint?: bool

		// Path to packageName where is the relationship, example:
		// @aurora-ts/core
		packageName?: strings.MinRunes(2)

		// Set many-to-many relationship as denormalized, creating a field
		// to store the selected ids
		isDenormalized?: bool
		pivot?:          #pivotTable
	})

	// Web Component that wil be rendered for this property
	#webComponent: close({
		// The type of web component
		type?: "async-search-multiple-select" | "async-search-select" | "grid-elements-manager" | "grid-select-element" | "grid-select-multiple-elements" | "multiple-select" | "search-multiple-select" | "search-select" | "select"

		// CSS class for web component
		className?: strings.MinRunes(2)

		// Web component order on detail view
		detailSort?: >=1

		// Web component order on list view
		listSort?: >=1

		// Set hidden web component on list view
		isListHidden?: bool

		// Set hidden web component on detail view
		isDetailHidden?: bool
	})
}
