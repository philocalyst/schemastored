package mypackage

#Luaurc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/luaurc.json")
	close({
		languageMode?: "strict" | "nonstrict" | "nocheck"
		lintErrors?:   bool
		typeErrors?:   bool
		globals?: [...=~"^[a-zA-Z_]\\w*"]
		aliases?: close({})
		lint?: close({
			"*"?:                      bool
			UnknownGlobal?:            bool
			DeprecatedGlobal?:         bool
			GlobalUsedAsLocal?:        bool
			LocalShadow?:              bool
			SameLineStatement?:        bool
			MultiLineStatement?:       bool
			LocalUnused?:              bool
			FunctionUnused?:           bool
			ImportUnused?:             bool
			BuiltinGlobalWrite?:       bool
			PlaceholderRead?:          bool
			UnreachableCode?:          bool
			UnknownType?:              bool
			ForRange?:                 bool
			UnbalancedAssignment?:     bool
			ImplicitReturn?:           bool
			DuplicateLocal?:           bool
			FormatString?:             bool
			TableLiteral?:             bool
			UninitializedLocal?:       bool
			DuplicateFunction?:        bool
			DeprecatedApi?:            bool
			TableOperations?:          bool
			DuplicateCondition?:       bool
			MisleadingAndOr?:          bool
			CommentDirective?:         bool
			IntegerParsing?:           bool
			ComparisonPrecedence?:     bool
			RedundantNativeAttribute?: bool
		})
	})
}
