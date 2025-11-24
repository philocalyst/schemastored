// gadget.yaml
//
// Schema for Revel Digital gadget.yaml files. See
// https://developer.reveldigital.com/gadgets for more
// information.
package mypackage

import "net"

#Gadget_yaml: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://www.schemastore.org/gadget-yaml.json")
	close({
		title!:       string
		title_url!:   null | net.AbsURL
		description!: string
		author!:      string
		background!:  string
		requirements!: [...string]
		locales!: [...#Locale]
		prefs!: [...#Pref]
	})

	// AllOf
	#AllOf: close({
		values!: [...string]
	})

	// AnyOf
	#AnyOf: close({
		values!: [...string]
	})

	// DefaultValue
	#DefaultValue: matchN(>=1, [bool, number, null, string])

	// Depend
	#Depend: close({
		name!: string
		any_of?: [...#AnyOf]
		all_of?: [...#AllOf]
		none_of?: [...#NoneOf]
	})

	// Locale
	#Locale: close({
		messages!: net.AbsURL
		lang?:     string
	})

	// NoneOf
	#NoneOf: close({
		values!: [...string]
	})

	// Option
	#Option: close({
		display_value!: string
		value?:         null | string
	})

	// Pref
	#Pref: close({
		name!:          string
		display_name!:  string
		datatype!:      string
		default_value!: #DefaultValue
		required!:      bool
		options?: [...#Option]
		depends?: [...#Depend]
		multiple?:  bool
		multiline?: bool
	})
}
