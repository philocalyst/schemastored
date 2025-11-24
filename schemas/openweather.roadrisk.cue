// OpenWeather Road Risk API
//
// API responses from the OpenWeather Road Risk API from
// https://openweathermap.org/api/road-risk
package mypackage

#Openweather_roadrisk: {
	@jsonschema(schema="https://json-schema.org/draft/2019-09/schema")
	@jsonschema(id="https://json.schemastore.org/openweather.roadrisk")
	[...close({
		dt!: int
		coord!: [...number]
		weather!: close({
			temp?:                    number
			wind_speed?:              number
			wind_deg?:                number
			precipitation_intensity?: number
			dew_point?:               number
		})
		alerts!: [...close({
			sender_name!: string
			event!:       string
			event_level!: int
		})]
	})]
}
