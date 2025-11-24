// settings
//
// Global settings
// https://github.com/yamnikov-oleg/projektor#configuration
package mypackage

import "strings"

#Projektor: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/projektor.json")
	close({
		// keybinding
		//
		// A daemon keybinding
		// https://github.com/yamnikov-oleg/projektor#configuration
		keybind?: strings.MinRunes(1)

		// force cache interval
		//
		// A delay between daemon run with '-dry' flag
		// https://github.com/yamnikov-oleg/projektor#configuration
		forcecacheinterval?: int & >=0

		// enabled categories
		//
		// Global enabled category settings
		// https://github.com/yamnikov-oleg/projektor#configuration
		enabledcategories?: close({
			// calculator
			//
			// Whether to enable calculator
			// https://github.com/yamnikov-oleg/projektor#configuration
			calc?: string

			// history
			//
			// Whether to show history
			// https://github.com/yamnikov-oleg/projektor#configuration
			history?: string

			// applications
			//
			// Whether to show applications
			// https://github.com/yamnikov-oleg/projektor#configuration
			apps?: string

			// url
			//
			// Whether to show urls
			// https://github.com/yamnikov-oleg/projektor#configuration
			url?: string

			// commands
			//
			// Whether to show commands
			// https://github.com/yamnikov-oleg/projektor#configuration
			commands?: string

			// files
			//
			// Whether to show files
			// https://github.com/yamnikov-oleg/projektor#configuration
			files?: string

			// web search
			//
			// Whether to allow web search
			// https://github.com/yamnikov-oleg/projektor#configuration
			websearch?: string
		})

		// history
		//
		// Global history settings
		// https://github.com/yamnikov-oleg/projektor#configuration
		history?: close({
			// capacity
			//
			// A capacity
			// https://github.com/yamnikov-oleg/projektor#configuration
			capacity?: int & >=0
		})

		// url
		//
		// Global url settings
		// https://github.com/yamnikov-oleg/projektor#configuration
		url?: close({
			// icon
			//
			// An icon
			// https://github.com/yamnikov-oleg/projektor#configuration
			capacity?: strings.MinRunes(1)
		})

		// websearch
		//
		// Global web search settings
		// https://github.com/yamnikov-oleg/projektor#configuration
		websearch?: close({
			// engine
			//
			// A url template
			// https://github.com/yamnikov-oleg/projektor#configuration
			engine?: strings.MinRunes(1)

			// icon
			//
			// An entry icon
			// https://github.com/yamnikov-oleg/projektor#configuration
			icon?: strings.MinRunes(1)
		})

		// ui
		//
		// Global UI settings
		// https://github.com/yamnikov-oleg/projektor#configuration
		ui?: close({
			// width
			//
			// A width
			// https://github.com/yamnikov-oleg/projektor#configuration
			width?: =~"^\\d+$"

			// height
			//
			// A height
			// https://github.com/yamnikov-oleg/projektor#configuration
			height?: =~"^\\d+$"
		})
	})
}
