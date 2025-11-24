// JSON schema for CSS Lint configuration files
package mypackage

#Csslintrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/csslintrc.json")
	"adjoining-classes"?:           #rule
	"box-model"?:                   #rule
	"box-sizing"?:                  #rule
	"bulletproof-font-face"?:       #rule
	"compatible-vendor-prefixes"?:  #rule
	"display-property-grouping"?:   #rule
	"duplicate-background-images"?: #rule
	"duplicate-properties"?:        #rule
	"empty-rules"?:                 #rule
	"fallback-colors"?:             #rule
	floats?:                        #rule
	"font-faces"?:                  #rule
	"font-sizes"?:                  #rule
	gradients?:                     #rule
	ids?:                           #rule
	import?:                        #rule
	important?:                     #rule
	"known-properties"?:            #rule
	"outline-none"?:                #rule
	"overqualified-elements"?:      #rule
	"qualified-headings"?:          #rule
	"regex-selectors"?:             #rule
	shorthand?:                     #rule
	"star-property-hack"?:          #rule
	"text-indent"?:                 #rule
	"underscore-property-hack"?:    #rule
	"unique-headings"?:             #rule
	"universal-selector"?:          #rule
	"unqualified-attributes"?:      #rule
	"vendor-prefix"?:               #rule
	"zero-units"?:                  #rule

	// CSS Lint rule
	//
	// 'false' means rule is off
	// 'true' means it is a warning
	// '2' means the rule is an error
	#rule: 2 | true | false
	...
}
