package mypackage

import "list"

#Putout: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/putout.json")
	close({
		// Tell 🐊Putout which printer to use
		printer?: matchN(1, [string, list.MaxItems(2) & [_, _, ...] & [string, {
			...
		}, ...]])

		// Tell 🐊Putout which parser to use
		parser?: string

		// Choose the way to show information about errors found
		formatter?: string | [...]

		// Tell 🐊Putout which processors to use to support file types
		// other then JavaScript
		processors?: list.UniqueItems() & [...string]

		// Tell 🐊Putout to ignore specific files and directories.
		ignore?: list.UniqueItems() & [...string]

		// Allows to match rules for files and folders, specified by glob
		// patterns.
		match?: {
			{[=~"^.*$"]: #rules}

			{[=~"additionalProperties"]: _|_}
			...
		}

		// Tell 🐊Putout which plugins to load
		plugins?: list.UniqueItems()
		rules?:   #rules
	})

	#rule: matchN(1, ["on" | "off", ["on" | "off", {
		...
	}] & [_, _, ...], ["on" | "off", string, {
		...
	}] & [_, _, _, ...], ["on" | "off", string] & [_, _, ...]])

	// 🐊Putout comes with a large number of rules. You can modify
	// which rules your project uses.
	#rules: {
		"apply-at"?:                                             #rule
		"apply-destructuring"?:                                  #rule
		return?:                                                 #rule
		"return/apply-early"?:                                   #rule
		"return/simplify-boolean"?:                              #rule
		"return/convert-from-break"?:                            #rule
		"return/remove-useless"?:                                #rule
		"apply-montag"?:                                         #rule
		"apply-nullish-coalescing"?:                             #rule
		math?:                                                   #rule
		"math/apply-numeric-separators"?:                        #rule
		"math/apply-exponentiation"?:                            #rule
		"math/apply-multiplication"?:                            #rule
		"math/convert-sqrt-to-hypot"?:                           #rule
		"math/declare"?:                                         #rule
		"math/remove-unchanged-zero-declarations"?:              #rule
		"apply-shorthand-properties"?:                           #rule
		"try-catch"?:                                            #rule
		"try-catch/await"?:                                      #rule
		"try-catch/async"?:                                      #rule
		"try-catch/sync"?:                                       #rule
		"try-catch/declare"?:                                    #rule
		"try-catch/args"?:                                       #rule
		"try-catch/expand-args"?:                                #rule
		browserlist?:                                            #rule
		cloudcmd?:                                               #rule
		conditions?:                                             #rule
		"conditions/apply-comparison-order"?:                    #rule
		"conditions/apply-if"?:                                  #rule
		"conditions/convert-comparison-to-boolean"?:             #rule
		"conditions/convert-equal-to-strict-equal"?:             #rule
		"conditions/evaluate"?:                                  #rule
		"conditions/merge-if-statements"?:                       #rule
		"conditions/simplify"?:                                  #rule
		"conditions/remove-constant"?:                           #rule
		"conditions/remove-boolean"?:                            #rule
		"conditions/remove-useless-else"?:                       #rule
		label?:                                                  #rule
		"label/convert-to-object"?:                              #rule
		"label/remove-unused"?:                                  #rule
		"convert-apply-to-spread"?:                              #rule
		"convert-arguments-to-rest"?:                            #rule
		"convert-array-copy-to-slice"?:                          #rule
		"convert-bitwise-to-logical"?:                           #rule
		"convert-concat-to-flat"?:                               #rule
		"convert-index-of-to-includes"?:                         #rule
		"convert-is-nan-to-number-is-nan"?:                      #rule
		"convert-math-pow"?:                                     #rule
		"convert-mock-require-to-mock-import"?:                  #rule
		"convert-object-assign-to-merge-spread"?:                #rule
		"convert-quotes-to-backticks"?:                          #rule
		"convert-spread-to-array-from"?:                         #rule
		"convert-template-to-string"?:                           #rule
		"convert-throw"?:                                        #rule
		"convert-to-arrow-function"?:                            #rule
		declare?:                                                #rule
		eslint?:                                                 #rule
		"extract-object-properties"?:                            #rule
		"extract-sequence-expressions"?:                         #rule
		"for-of/for"?:                                           #rule
		"for-of/for-each"?:                                      #rule
		"for-of/for-in"?:                                        #rule
		"for-of/map"?:                                           #rule
		"for-of/remove-useless"?:                                #rule
		"for-of/remove-unused-variables"?:                       #rule
		"for-of/remove-useless-array-from"?:                     #rule
		github?:                                                 #rule
		gitignore?:                                              #rule
		jest?:                                                   #rule
		madrun?:                                                 #rule
		maybe?:                                                  #rule
		"merge-destructuring-properties"?:                       #rule
		parens?:                                                 #rule
		"parens/add-missing"?:                                   #rule
		nodejs?:                                                 #rule
		"nodejs/convert-esm-to-commonjs"?:                       #rule
		"nodejs/convert-commonjs-to-esm"?:                       #rule
		"nodejs/convert-dirname-to-url"?:                        #rule
		"nodejs/convert-fs-promises"?:                           #rule
		"nodejs/convert-promisify-to-fs-promises"?:              #rule
		"nodejs/convert-top-level-return"?:                      #rule
		"nodejs/remove-process-exit"?:                           #rule
		"nodejs/add-missing-strict-mode"?:                       #rule
		"nodejs/remove-useless-strict-mode"?:                    #rule
		"nodejs/rename-file-mjs-to-js"?:                         #rule
		"nodejs/cjs-file"?:                                      #rule
		"nodejs/mjs-file"?:                                      #rule
		npmignore?:                                              #rule
		"package-json"?:                                         #rule
		postcss?:                                                #rule
		promises?:                                               #rule
		"promises/add-missing-await"?:                           #rule
		"promises/apply-top-level-await"?:                       #rule
		"promises/apply-await-import"?:                          #rule
		"promises/convert-new-promise-to-async"?:                #rule
		"promises/convert-reject-to-throw"?:                     #rule
		"promises/remove-useless-async"?:                        #rule
		"promises/remove-useless-await"?:                        #rule
		"promises/remove-useless-resolve"?:                      #rule
		putout?:                                                 #rule
		"putout/add-args"?:                                      #rule
		"putout/add-index-to-import"?:                           #rule
		"putout/add-push"?:                                      #rule
		"putout/apply-async-formatter"?:                         #rule
		"putout/apply-create-test"?:                             #rule
		"putout/apply-declare"?:                                 #rule
		"putout/apply-insert-after"?:                            #rule
		"putout/apply-insert-before"?:                           #rule
		"putout/apply-namaspace-specifier"?:                     #rule
		"putout/apply-processors-destructuring"?:                #rule
		"putout/apply-remove"?:                                  #rule
		"putout/check-match"?:                                   #rule
		"putout/check-replace-code"?:                            #rule
		"putout/convert-add-argument-to-add-args"?:              #rule
		"putout/convert-babel-types"?:                           #rule
		"putout/convert-destructuring-to-identifier"?:           #rule
		"putout/convert-dirname-to-url"?:                        #rule
		"putout/convert-find-to-traverse"?:                      #rule
		"putout/convert-get-rule-to-require"?:                   #rule
		"putout/convert-match-to-function"?:                     #rule
		"putout/convert-method-to-property"?:                    #rule
		"putout/convert-node-to-path-in-get-template-values"?:   #rule
		"putout/convert-number-to-numeric"?:                     #rule
		"putout/convert-process-to-find"?:                       #rule
		"putout/convert-putout-test-to-create-test"?:            #rule
		"putout/convert-replace-to-function"?:                   #rule
		"putout/convert-replace-with"?:                          #rule
		"putout/convert-replace-with-multiple"?:                 #rule
		"putout/convert-report-to-function"?:                    #rule
		"putout/convert-to-no-transform-code"?:                  #rule
		"putout/convert-traverse-to-include"?:                   #rule
		"putout/convert-traverse-to-replace"?:                   #rule
		"putout/convert-url-to-dirname"?:                        #rule
		"putout/create-test"?:                                   #rule
		"putout/declare"?:                                       #rule
		"putout/includer"?:                                      #rule
		"putout/insert-rust"?:                                   #rule
		"putout/move-require-on-top-level"?:                     #rule
		"putout/rename-operate-to-operator"?:                    #rule
		"putout/replace-operate-with-operator"?:                 #rule
		"putout/replace-test-message"?:                          #rule
		"putout/shorten-imports"?:                               #rule
		"putout-config"?:                                        #rule
		"react-hooks"?:                                          #rule
		regexp?:                                                 #rule
		"remove-boolean-from-assertions"?:                       #rule
		"remove-boolean-from-logical-expressions"?:              #rule
		"remove-console"?:                                       #rule
		"remove-debugger"?:                                      #rule
		"remove-duplicate-case"?:                                #rule
		"remove-duplicate-interface-keys"?:                      #rule
		"remove-duplicate-keys"?:                                #rule
		"remove-duplicates-from-logical-expressions"?:           #rule
		"remove-duplicates-from-union"?:                         #rule
		"remove-empty"?:                                         #rule
		"remove-empty/argument"?:                                #rule
		"remove-empty/block"?:                                   #rule
		"remove-empty/pattern"?:                                 #rule
		esm?:                                                    #rule
		"esm/remove-empty-import"?:                              #rule
		"esm/remove-empty-export"?:                              #rule
		"esm/convert-assert-to-with"?:                           #rule
		"esm/group-imports-by-source"?:                          #rule
		"esm/declare-imports-first"?:                            #rule
		"esm/remove-quotes-from-import-assertions"?:             #rule
		"esm/merge-duplicate-imports"?:                          #rule
		"esm/sort-imports-by-specifier"?:                        #rule
		"optional-chaining"?:                                    #rule
		"optional-chaining/convert-optional-assign-to-logical"?: #rule
		"optional-chaining/convert-optional-to-logical"?:        #rule
		"optional-chaining/convert-logical-assign-to-optional"?: #rule
		"optional-chaining/convert-logical-to-optional"?:        #rule
		"remove-iife"?:                                          #rule
		"remove-nested-blocks"?:                                 #rule
		"remove-unreachable-code"?:                              #rule
		"remove-unreferenced-variables"?:                        #rule
		"remove-unused-expressions"?:                            #rule
		"remove-unused-private-fields"?:                         #rule
		"remove-unused-types"?:                                  #rule
		"remove-unused-variables"?:                              #rule
		"remove-useless-arguments"?:                             #rule
		"remove-useless-array"?:                                 #rule
		"remove-useless-array-constructor"?:                     #rule
		"remove-useless-array-entries"?:                         #rule
		"remove-useless-constructor"?:                           #rule
		"remove-useless-continue"?:                              #rule
		"remove-useless-escape"?:                                #rule
		"remove-useless-functions"?:                             #rule
		"remove-useless-map"?:                                   #rule
		"remove-useless-new"?:                                   #rule
		"remove-useless-operand"?:                               #rule
		"remove-useless-spread"?:                                #rule
		"remove-useless-template-expressions"?:                  #rule
		"remove-useless-templates"?:                             #rule
		"remove-useless-type-conversion"?:                       #rule
		"remove-useless-types-from-constants"?:                  #rule
		"remove-useless-variables"?:                             #rule
		"reuse-duplicate-init"?:                                 #rule
		assignment?:                                             #rule
		"assignment/simplify"?:                                  #rule
		"assignment/split"?:                                     #rule
		"assignment/convert-to-arrow-function"?:                 #rule
		"assignment/convert-to-comparison"?:                     #rule
		"assignment/convert-to-declaration"?:                    #rule
		"simplify-logical-expressions"?:                         #rule
		"simplify-ternary"?:                                     #rule
		"split-nested-destructuring"?:                           #rule
		"split-variable-declarations"?:                          #rule
		tape?:                                                   #rule
		"tape/remove-only"?:                                     #rule
		"tape/remove-skip"?:                                     #rule
		travis?:                                                 #rule
		types?:                                                  #rule
		"types/convert-typeof-to-is-type"?:                      #rule
		"types/remove-useless-conversion"?:                      #rule
		"types/remove-double-negations"?:                        #rule
		"types/remove-useless-typeof"?:                          #rule
		"types/apply-is-array"?:                                 #rule
		typescript?:                                             #rule
		"typescript/apply-as-type-assertion"?:                   #rule
		"typescript/apply-utility-types"?:                       #rule
		"typescript/convert-generic-to-shorthand"?:              #rule
		"typescript/remove-duplicate-interface-keys"?:           #rule
		"typescript/remove-duplicates-from-union"?:              #rule
		"typescript/remove-unused-types"?:                       #rule
		"typescript/remove-useless-mapped-types"?:               #rule
		"typescript/remove-useless-mapping-modifiers"?:          #rule
		"typescript/remove-useless-types"?:                      #rule
		"typescript/remove-useless-types-from-constants"?:       #rule
		webpack?:                                                #rule
		...
	}
}
