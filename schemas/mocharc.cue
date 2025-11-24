// Mocha JS Configuration File Schema
//
// A JSON schema describing a .mocharc.[json|yml|yaml] file
package mypackage

#Mocharc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mocharc")
	"allow-uncaught"?:     #bool
	"async-only"?:         #bool
	bail?:                 #bool
	"check-leaks"?:        #bool
	delay?:                #bool
	exit?:                 #bool
	"forbid-only"?:        #bool
	"forbid-pending"?:     #bool
	global?:               #."string-array"
	jobs?:                 #int
	parallel?:             #bool
	retries?:              #int
	slow?:                 #int
	timeout?:              #int
	ui?:                   #string
	color?:                #bool
	diff?:                 #bool
	"full-trace"?:         #bool
	growl?:                #bool
	"inline-diffs"?:       #bool
	reporter?:             #string
	"reporter-option"?:    #."string-array"
	config?:               #string
	package?:              #string
	extension?:            #."string-array"
	file?:                 #."string-array"
	ignore?:               #."string-array"
	recursive?:            #bool
	require?:              #."string-array"
	sort?:                 #bool
	watch?:                #bool
	"watch-files"?:        #."string-array"
	"watch-ignore"?:       #."string-array"
	fgrep?:                #string
	grep?:                 #string
	invert?:               #bool
	spec?:                 #."string-array"
	"enable-source-maps"?: #bool

	#: "string-array": matchN(>=1, [string, [...string]])

	#bool: bool

	#int: int & >=0

	#string: string
	...
}
