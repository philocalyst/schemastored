// $jason
package mypackage

#Jasonette: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jasonette.json")

	// The head contains a set of metadata that doesn't get displayed
	// directly
	head?: {
		title?:       string
		description?: string
		icon?:        #imgUrl
		offline?:     bool
		styles?: [string]:  #style
		actions?: [string]: #action
		templates?: _
		data?:      _
		...
	}

	// Body contains everything that gets displayed on the screen.
	body?: {
		ads?: _

		// Header describes the top header bar and its components.
		header?: null | bool | number | string | [...] | {
			title?: matchN(>=1, [string, #advancedTitle])

			// Search component. Calls an action you define when user submits
			// a query.
			search?: null | bool | number | string | [...] | {
				// The value inside the search input is automatically stored to
				// the local variable named by this property
				name?:        string
				placeholder?: _
				action?:      #action
				style?: null | bool | number | string | [...] | {
					// background color
					background?: string
					...
				}
				...
			}
			menu?:  _
			style?: #style
			...
		}
		sections?: _
		layers?:   _
		footer?:   _
		style?: null | bool | number | string | [...] | {
			// setting the background of the view
			background?: matchN(1, [string, #imgUrl])

			// setting the border color for section items
			border?: matchN(1, ["none", string])
			...
		}
		...
	}

	#action: {
		type!: matchN(1, [string, #builtinActionsEnum])
		options?: {
			...
		}
		success?: null | bool | number | string | [...] | {
			type?: string
			options?: {
				...
			}
			...
		}
		error?: null | bool | number | string | [...] | {
			type?: string
			options?: {
				...
			}
			...
		}
		...
	}

	// Advanced Title
	#advancedTitle: matchN(1, [{
		type!: "image"
		url!:  #imgUrl
		style?: {
			width?:           int
			height?:          int
			"width, height"!: _
			...
		}
		...
	}, {
		type!: "label"
		text!: string
		...
	}]) & close({})

	#builtinActionsEnum: "$render" | "$reload" | "$snapshot" | "$href" | "$close" | "$back" | "$network.request" | "$network.upload" | "$session.set" | "$session.reset" | "$set" | "$get" | "$cache.set" | "$cache.reset" | "$global.set" | "$global.reset" | "$util.banner" | "$util.toast" | "$util.alert" | "$util.share" | "$util.picker" | "$util.datepicker" | "$util.addressbook" | "$media.camera" | "$media.picker" | "media.player" | "$audio.play" | "$audio.pause" | "$audio.stop" | "$audio.seek" | "$audio.position" | "$audio.duration" | "audio.record" | "$geo.get" | "$timer.start" | "$timer.stop" | "$convert.csv" | "$convert.rss"

	#data: {
		...
	}

	#imgUrl: string

	#style: {
		font?:    string
		size?:    int
		padding?: int
		color?:   string
		...
	}

	#template: {
		...
	}
	...
}
