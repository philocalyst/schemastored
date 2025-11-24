package mypackage

#Factorial_drupal_breakpoints_css_0_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#."drupal-breakpoints-css"

	// Drupal breakpoints to CSS configuration
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#: "drupal-breakpoints-css": close({
		drupal!:   #drupal
		js?:       #js
		css?:      #css
		options?:  #options
		prettier?: #prettier
	})

	// CSS configuration
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#css: close({
		enabled?:        bool
		path?:           string
		element?:        string
		customMedia?:    bool
		customProperty?: bool
	})

	// Drupal configuration
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#drupal: close({
		breakpointsPath!: string
		themeName!:       string
	})

	// JavaScript configuration
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#js: close({
		enabled?: bool
		path?:    string
		type?:    "module" | "commonjs"
	})

	// Toggle available extraction options
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#options: close({
		mediaQuery?: bool
		resolution?: bool
		minWidth?:   bool
		maxWidth?:   bool
	})

	// Prettier options
	//
	// https://github.com/factorial-io/drupal-breakpoints-css
	#prettier: close({
		configPath?: string
	})
}
