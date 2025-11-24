// syntax
//
// A syntax
// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-files
package mypackage

import (
	"strings"
	"list"
)

#Micro_syntax: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/micro-syntax.json")
	close({
		// A file type
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#filetype-definition
		filetype?: strings.MinRunes(1)

		// detection options
		//
		// Detection options
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#detect-definition
		detect?: close({
			// A file name
			// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#detect-definition
			filename?: strings.MinRunes(1)

			// A file header
			// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#detect-definition
			header?: strings.MinRunes(1)
		})
		rules?: #rules
	})

	#: "string-or-region": matchN(1, [strings.MinRunes(1), close({
		// A region start
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-rules
		start?: strings.MinRunes(1)

		// A region end
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-rules
		end?: strings.MinRunes(1)

		// Ignored region sequences
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-rules
		skip?:  strings.MinRunes(1)
		rules?: #rules
	})])

	// Rules
	// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-rules
	#rules: list.UniqueItems() & [...{
		comment?:                       #."string-or-region"
		"comment.line"?:                #."string-or-region"
		"comment.block"?:               #."string-or-region"
		identifier?:                    #."string-or-region"
		"identifier.builtin"?:          #."string-or-region"
		"identifier.type"?:             #."string-or-region"
		"identifier.type.builtin"?:     #."string-or-region"
		"identifier.callable"?:         #."string-or-region"
		"identifier.callable.builtin"?: #."string-or-region"
		"identifier.macro"?:            #."string-or-region"
		"identifier.macro.builtin"?:    #."string-or-region"
		"identifier.var"?:              #."string-or-region"
		"identifier.var.builtin"?:      #."string-or-region"
		constant?:                      #."string-or-region"
		"identifier.null"?:             #."string-or-region"
		"constant.bool"?:               #."string-or-region"
		"constant.bool.true"?:          #."string-or-region"
		"constant.bool.false"?:         #."string-or-region"
		"constant.number"?:             #."string-or-region"
		"constant.number.integer"?:     #."string-or-region"
		"constant.number.float"?:       #."string-or-region"
		"constant.number.complex"?:     #."string-or-region"
		"constant.string"?:             #."string-or-region"
		"constant.string.builtin"?:     #."string-or-region"
		"constant.string.url"?:         #."string-or-region"
		"constant.string.escape"?:      #."string-or-region"
		"constant.string.format"?:      #."string-or-region"
		statement?:                     #."string-or-region"
		symbol?:                        #."string-or-region"
		"symbol.brackets"?:             #."string-or-region"
		"symbol.operator"?:             #."string-or-region"
		"symbol.tag"?:                  #."string-or-region"
		preproc?:                       #."string-or-region"
		"preproc.shebang"?:             #."string-or-region"
		type?:                          #."string-or-region"
		"type.builtin"?:                #."string-or-region"
		"type.keyword"?:                #."string-or-region"
		todo?:                          #."string-or-region"

		// An include
		// https://github.com/zyedidia/micro/blob/master/runtime/help/colors.md#syntax-rules
		include?: string
		{[!~"^(comment|comment\\.line|comment\\.block|identifier|identifier\\.builtin|identifier\\.type|identifier\\.type\\.builtin|identifier\\.callable|identifier\\.callable\\.builtin|identifier\\.macro|identifier\\.macro\\.builtin|identifier\\.var|identifier\\.var\\.builtin|constant|identifier\\.null|constant\\.bool|constant\\.bool\\.true|constant\\.bool\\.false|constant\\.number|constant\\.number\\.integer|constant\\.number\\.float|constant\\.number\\.complex|constant\\.string|constant\\.string\\.builtin|constant\\.string\\.url|constant\\.string\\.escape|constant\\.string\\.format|statement|symbol|symbol\\.brackets|symbol\\.operator|symbol\\.tag|preproc|preproc\\.shebang|type|type\\.builtin|type\\.keyword|todo|include)$"]: #."string-or-region"}
	}]
}
