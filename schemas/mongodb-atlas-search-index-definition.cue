// JSON schema for MongoDB Atlas Search index definition
package mypackage

#Mongodb_atlas_search_index_definition: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mongodb-atlas-search-index-definition.json")
	close({
		// Specifies the analyzer to apply to string fields when indexing.
		// If you set this only at the top and do not specify an analyzer
		// for the fields in the index definition, Atlas Search applies
		// this analyzer to all the fields.
		// To use a different analyzer for each field, you must specify a
		// different analyzer for the field.
		// If omitted, defaults to Standard Analyzer.
		analyzer?: string

		// Specifies the Custom Analyzers to use in this index.
		analyzers?: [...#CustomAnalyzer]
		mappings!: #Mappings

		// Specifies a name for the index. In each namespace, names of all
		// indexes in the namespace must be unique.
		// If omitted, defaults to default.
		name?: string

		// Specifies the analyzer to apply to query text before searching
		// with it.
		// If omitted, defaults to Standard Analyzer.
		searchAnalyzer?: string

		// Specifies fields in the documents to store for query-time
		// look-ups using the returnedStoredSource option.
		// You can store fields of all BSON Data Types on Atlas Search.
		//
		// Value can be one of the following:
		// true, to store all fields
		// false, to not store any fields
		// Object that specifies the fields to include or exclude from
		// storage
		//
		// If omitted, defaults to false.
		storedSource?: matchN(1, [bool, #StoredSource])

		// Synonym mappings to use in your index.
		synonyms?: [...#Synonym]
	})

	// CharFilter
	#CharFilter: matchIf({
		type?: "mapping"
		...
	}, {
		mappings!: {
			...
		}
		...
	}, _) & close({
		// Human-readable label that identifies this character filter
		// type.
		type!: "htmlStrip" | "icuNormalize" | "mapping" | "persian"

		// List that contains the HTML tags to exclude from filtering.
		"ignoredTags"?: [...string]
		ignoredTags?: _
		if ignoredTags != _|_ {
			null | bool | number | string | [...] | {
				type?: "htmlStrip"
				...
			}
		}
		{}
	})

	// Analyzer
	#CustomAnalyzer: close({
		// Name of the custom analyzer.
		// Names must be unique within an index, and may not start with
		// any of the following strings:
		// - lucene.
		// - builtin.
		// - mongodb.
		name!: string

		// Array containing zero or more character filters.
		charFilters?: [...#CharFilter]
		tokenizer!: #Tokenizer

		// Array containing zero or more token filters.
		tokenFilters?: [...#TokenFilter]
	})

	// Mappings
	//
	// Specifies how to index fields at different paths for this
	// index.
	#Mappings: matchN(1, [close({
		dynamic?: true
	}), close({
		// Enables or disables dynamic mapping of fields for this index.
		// If set to true, Atlas Search recursively indexes all fields and
		// embedded documents in the document except:
		// Fields of certain data types. To learn more, see BSON Data
		// Types.
		// Any fields explicitly excluded by the mappings.fields
		// parameter.
		// If set to false, you must specify individual fields to index
		// using mappings.fields.
		// If omitted, defaults to false.
		dynamic?: bool
		fields!: {
			{[=~"^.*$"]: matchN(1, [#MappingsField, [...#MappingsField]])}
			...
		}
	})])

	#MappingsField: close({
		type?:             "autocomplete" | "boolean" | "date" | "dateFacet" | "document" | "embeddedDocuments" | "geo" | "number" | "numberFacet" | "objectId" | "string" | "stringFacet" | "token" | "uuid"
		"analyzer"?:       string
		"maxGrams"?:       int
		"minGrams"?:       int
		"tokenization"?:   "edgeGram" | "rightEdgeGram" | "nGram"
		"foldDiacritics"?: bool
		"dynamic"?:        bool
		"fields"?: {
			...
		}
		"indexShapes"?:    bool
		"representation"?: "int64" | "double"
		"indexIntegers"?:  bool
		"indexDoubles"?:   bool
		"searchAnalyzer"?: string
		"indexOptions"?:   "docs" | "freqs" | "positions" | "offsets"
		"store"?:          bool
		"ignoreAbove"?:    int
		"multi"?: {
			type?:     "string"
			analyzer?: string
			...
		}
		"norms"?:  "include" | "omit"
		analyzer?: _
		if analyzer != _|_ {
			null | bool | number | string | [...] | {
				type?: "autocomplete" | "string"
				...
			}
		}
		maxGrams?: _
		if maxGrams != _|_ {
			null | bool | number | string | [...] | {
				type?: "autocomplete"
				...
			}
		}
		minGrams?: _
		if minGrams != _|_ {
			null | bool | number | string | [...] | {
				type?: "autocomplete"
				...
			}
		}
		tokenization?: _
		if tokenization != _|_ {
			null | bool | number | string | [...] | {
				type?: "autocomplete"
				...
			}
		}
		foldDiacritics?: _
		if foldDiacritics != _|_ {
			null | bool | number | string | [...] | {
				type?: "autocomplete"
				...
			}
		}
		dynamic?: _
		if dynamic != _|_ {
			null | bool | number | string | [...] | {
				type?: "document" | "embeddedDocuments"
				...
			}
		}
		fields?: _
		if fields != _|_ {
			null | bool | number | string | [...] | {
				type?: "document" | "embeddedDocuments"
				...
			}
		}
		indexShapes?: _
		if indexShapes != _|_ {
			null | bool | number | string | [...] | {
				type?: "geo"
				...
			}
		}
		representation?: _
		if representation != _|_ {
			null | bool | number | string | [...] | {
				type?: "number" | "numberFacet"
				...
			}
		}
		indexIntegers?: _
		if indexIntegers != _|_ {
			null | bool | number | string | [...] | {
				type?: "number" | "numberFacet"
				...
			}
		}
		indexDoubles?: _
		if indexDoubles != _|_ {
			null | bool | number | string | [...] | {
				type?: "number" | "numberFacet"
				...
			}
		}
		searchAnalyzer?: _
		if searchAnalyzer != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		indexOptions?: _
		if indexOptions != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		store?: _
		if store != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		ignoreAbove?: _
		if ignoreAbove != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		multi?: _
		if multi != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		norms?: _
		if norms != _|_ {
			null | bool | number | string | [...] | {
				type?: "string"
				...
			}
		}
		{}
	})

	// StoredSource
	#StoredSource: matchN(>=1, [close({
		// List that contains the field names or dot-separated paths to
		// fields to store.
		// In addition to the specified fields, Atlas Search stores _id
		// also by default.
		include!: [...string]

		// List that contains the field names or dot-separated paths to
		// fields to exclude from being stored.
		// If specified, Atlas Search stores original documents except the
		// fields listed here.
		exclude?: [...string]
	}), close({
		// List that contains the field names or dot-separated paths to
		// fields to store.
		// In addition to the specified fields, Atlas Search stores _id
		// also by default.
		include?: [...string]

		// List that contains the field names or dot-separated paths to
		// fields to exclude from being stored.
		// If specified, Atlas Search stores original documents except the
		// fields listed here.
		exclude!: [...string]
	})])

	#Synonym: close({
		name?:     string
		analyzer?: "lucene.standard" | "lucene.simple" | "lucene.whitespace" | "lucene.keyword" | "lucene.arabic" | "lucene.armenian" | "lucene.basque" | "lucene.bengali" | "lucene.brazilian" | "lucene.bulgarian" | "lucene.catalan" | "lucene.chinese" | "lucene.cjk" | "lucene.czech" | "lucene.danish" | "lucene.dutch" | "lucene.english" | "lucene.finnish" | "lucene.french" | "lucene.galician" | "lucene.german" | "lucene.greek" | "lucene.hindi" | "lucene.hungarian" | "lucene.indonesian" | "lucene.irish" | "lucene.italian" | "lucene.japanese" | "lucene.korean" | "lucene.latvian" | "lucene.lithuanian" | "lucene.morfologik" | "lucene.nori" | "lucene.norwegian" | "lucene.persian" | "lucene.portuguese" | "lucene.romanian" | "lucene.russian" | "lucene.smartcn" | "lucene.sorani" | "lucene.spanish" | "lucene.swedish" | "lucene.thai" | "lucene.turkish" | "lucene.ukrainian" | "nGram" | "edgeGram" | "daitchMokotoffSoundex" | "shingle"
		source?: {
			collection?: string
			...
		}
	})

	// TokenFilter
	#TokenFilter: close({
		// Human-readable label that identifies this token filter type.
		type!: "asciiFolding" | "daitchMokotoffSoundex" | "edgeGram" | "icuFolding" | "icuNormalizer" | "length" | "lowercase" | "nGram" | "regex" | "reverse" | "shingle" | "snowballStemming" | "stopword" | "trim"
	})

	// Tokenizer
	//
	// Tokenizer to use to create tokens.
	#Tokenizer: close({
		type!: "edgeGram" | "keyword" | "nGram" | "regexCaptureGroup" | "regexSplit" | "standard" | "uaxUrlEmail" | "whitespace"
	})
}
