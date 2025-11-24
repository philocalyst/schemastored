// MapEHR Mapping
//
// Mapping for MapEHR.com v0.3.0
package mypackage

#Mapehr: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mapehr.json")
	close({
		define?: #define
		vars?:   #vars
		rules?:  #rules

		// Keep the target elements for which there is not source data.
		keep_missing_target_elements?: bool
	})

	#attribute: close({
		attributes?: #attributes
		elements?:   #elements
		define?:     #define
		vars?:       #vars
		choices?:    #choices

		// Value of the attribute. Can use formulas.
		value?: string

		// RM type of the attribute.
		value_type?: string

		// Value interval.
		value_interval?:  string
		value_intervals?: #value_intervals

		// The name of the key in the choices to use for this attribute.
		choice_key?:               string
		interpretation_interval?:  #interpretation_interval
		interpretation_intervals?: #interpretation_intervals
	})

	#attributes: close({
		{[=~"^.+$"]: #attribute}
	})

	#choices: [...#choices_map]

	#choices_map: #choices_map_entry

	#choices_map_entry: close({
		{[=~"^.+$"]: matchN(>=1, [bool, number, string, #choices_map_entry])}
	})

	#define: close({
		{[=~"^.+$"]: string}
	})

	// An RM element.
	#element: close({
		// Used to specify an RM attribute.
		attribute?: string

		// Used to specify an ADL path.
		path?:     string
		elements?: #elements

		// Value of the element. Can use formulas.
		value?: string

		// RM type of the element.
		value_type?: string

		// Value interval.
		value_interval?:  string
		value_intervals?: #value_intervals

		// The name of the key in the choices to use for this element.
		choice_key?:               string
		interpretation_interval?:  #interpretation_interval
		interpretation_intervals?: #interpretation_intervals
	})

	#elements: close({
		{[=~"^.+$"]: matchN(1, [#element, null])}
	})

	#interpretation_interval: close({
		// Low value of the interpretation interval.
		low!: number

		// High value of the interpretation interval.
		high!: number
	})

	#interpretation_intervals: close({
		{[=~"^.+$"]: #interpretation_interval}
	})

	#map: close({
		// Used to specify an RM attribute.
		attribute?: string

		// Used to specify an ADL path.
		path?:     string
		element?:  #element
		elements?: #elements
		formats?:  #map_formats
		define?:   #define
		vars?:     #vars
	})

	#map_format: close({
		// Used to specify an attribute to the element.
		attribute?: string

		// Used to specify a path to the element.
		path?:     string
		element?:  #map_format_element
		elements?: #map_format_elements
		define?:   #define
		vars?:     #vars
	})

	#map_format_element: close({
		// Used to specify an attribute.
		attribute?: string

		// Used to specify a path.
		path?:     string
		elements?: #map_format_elements
		one_of?:   #one_of
	})

	#map_format_elements: close({
		{[=~"^.+$"]: matchN(1, [#map_format_element, null])}
	})

	// Values of elements for the format.
	#map_format_item: [...#map_format]

	#map_formats: close({
		{[=~"^(fhir)$"]: #map_format_item}
	})

	#one_of: [...string]

	// Rule for a LOINC code or archetype.
	#rule: close({
		{[=~"^.+$"]: #rule_code}
	})

	#rule_code: matchN(>=1, [close({
		// Full URI for this rule.
		uri?: string

		// Name for this rule.
		name?: string

		// Description for this rule.
		description?: string

		// Keep the target elements for which there is not source data.
		keep_missing_target_elements?: bool
		formats?:                      #rule_formats

		// Map values for elements.
		map!: [...#map]
		define?: #define
		vars?:   #vars
	}), close({
		// Full URI for this rule.
		uri?: string

		// Name for this rule.
		name?: string

		// Description for this rule.
		description?: string

		// Keep the target elements for which there is not source data.
		keep_missing_target_elements?: bool

		// Set values of elements.
		set!: [...#set]
		define?:  #define
		vars?:    #vars
		choices?: #choices
	})])

	#rule_format: close({
		// Full URI for the model in this format.
		uri?: string

		// Name for the model in this format.
		name?: string

		// Description for the model in this format.
		description?: string

		// Resource name for the model in this format.
		resource?: string
	})

	#rule_formats: close({
		{[=~"^(fhir)$"]: #rule_format}
	})

	// Rules for a LOINC codes, archetypes, templates.
	#rules: close({
		{[=~"^.+$"]: #rule}
	})

	#set: close({
		// Used to specify an RM attribute.
		attribute?: string

		// Used to specify an ADL path.
		path?:                     string
		attributes?:               #attributes
		element?:                  #element
		elements?:                 #elements
		define?:                   #define
		vars?:                     #vars
		choices?:                  #choices
		value_intervals?:          #value_intervals
		interpretation_intervals?: #interpretation_intervals
	})

	// Interval as [low]..[high]. Example: 1..10
	#value_interval: string

	#value_intervals: close({
		{[=~"^.+$"]: #value_interval}
	})

	#vars: close({
		{[=~"^.+$"]: string}
	})
}
