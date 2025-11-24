// JSON-e templates
package mypackage

#Jsone: {
	@jsonschema(schema="https://json-schema.org/draft/2019-09/schema")
	_schema
	_schema: {
		@jsonschema(id="https://www.sourcemeta.com/schemas/vendor/json-e@1.json")
		$else?:        #."jsone-value"
		$eval?:        string
		$flatten?:     #."jsone-array"
		$flattenDeep?: #."jsone-array"
		$fromNow?:     string
		$if?:          string
		$json?:        #."jsone-value"
		$let?: [string]: null | bool | number | string | [...] | {
			[string]: _schema
		}
		$map?:       #."jsone-array"
		$match?:     _schema
		$merge?:     #."jsone-object-array"
		$mergeDeep?: #."jsone-object-array"
		$reverse?:   _schema
		$sort?: matchN(>=1, [_schema, [...number]])
		$switch?: _schema
		$then?:   #."jsone-value"
		in?:      _schema
		{[!~"^(\\$else|\\$eval|\\$flatten|\\$flattenDeep|\\$fromNow|\\$if|\\$json|\\$let|\\$map|\\$match|\\$merge|\\$mergeDeep|\\$reverse|\\$sort|\\$switch|\\$then|in)$"]: #."jsone-value"}

		#: "jsone-array": [...#."jsone-value"]

		#: "jsone-object-array": [..._schema]

		#: "jsone-value": matchN(1, [_schema, [..._schema], null | bool | int | string])
	}
}
