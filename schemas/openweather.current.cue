// OpenWeather Current Weather Data API
//
// API responses from the OpenWeather Current Weather Data API
// from https://openweathermap.org/current
package mypackage

#Openweather_current: {
	@jsonschema(schema="https://json-schema.org/draft/2019-09/schema")
	@jsonschema(id="https://json.schemastore.org/openweather.current")
	close({
		coord!: close({
			lat!: number
			lon!: number
		})
		weather!: [...close({
			id!:          int
			main!:        string
			description!: string
			icon!:        string
		})]
		base!: string
		main!: close({
			temp?:       number
			feels_like?: number
			temp_min?:   number
			temp_max?:   number
			pressure?:   number
			humidity?:   number
			sea_level?:  number
			grnd_level?: number
		})
		visibility!: int
		wind!: close({
			speed!: number
			deg!:   number
		})
		clouds!: close({
			all!: >=0
		})
		dt!: number
		sys!: close({
			type!:    int
			id!:      int
			message!: number
			country!: string
			sunrise!: int
			sunset!:  int
		})
		timezone!: int
		id!:       int
		name!:     string
		cod!:      int
	})
}
