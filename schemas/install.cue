// JSON schema for configuring Cloudflare Apps install.json files
package mypackage

import "list"

#Install: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/install.json")

	// Files included in your app to be inserted onto HTML pages.
	//
	// Each resource should be unminified and human-readable.
	resources?: close({
		// JavaScript and CSS files included in the <head> of a site.
		//
		// <head> resources block the page from rendering while your code
		// executes.
		head?: [_, ...] & [...#resource]

		// JavaScript and CSS files included in the <body> of the site.
		//
		// <body> resources load and execute asynchronously. This is
		// useful if your code should allow the page to render first.
		body?: [_, ...] & [...#resource]

		// (Alpha) JavaScript files executed in the install preview.
		//
		// Preview resources can be used for local hook events, allowing
		// your app to modify the install record e.g. fetching an API key
		// with an OAuth token, then storing the key on an option.
		preview?: [_, ...] & [...null | bool | number | string | [...] | close({
			src?: #src
		})]
	})

	// Configuration of the installer preview experience.
	//
	// Preview options can be used to declare handlers that execute
	// after an event has been triggered.
	preview?: null | bool | number | string | [...] | {
		// Declarations for each group of matching options and their
		// executing function. Multiple update handlers are useful when
		// an app has options that have different updating procedures.
		handlers?: [...null | bool | number | string | [...] | {
			// The options section is an array of property keys which this
			// handler should apply to. When any of those options are changed
			// during a preview, this handler will be triggered. A given
			// property may have multiple handlers.
			// Options can also be handled using special keys:
			// "_default": Trigger when any property that hasn't yet been
			// handled by a more specific entry changes.
			// "_any": Trigger when any property changes, regardless of any
			// other entry.
			// "_product": Trigger when the customer changes their chosen
			// product.
			options?: [...string]

			// A function to execute when a matching option has changed. This
			// function should be defined in your app's JavaScript. e.g.
			// window.INSTALL_SCOPE = { updateOptions (nextOptions) { } }
			execute?: string
			...
		}]

		// Hide the preview pane.
		//
		// Some apps don't add anything visually to the site they're being
		// installed upon. Showing a preview when nothing visually on the
		// site has changed can be confusing to the customer, leading
		// them to think your app is broken.
		// Often it still makes sense to embed a message on the previewed
		// page to explain to the customer what is being installed and
		// how it works. For example, if you are building an analytics
		// tool you could take the customer through a tour of the types
		// of things which would be measured.
		// If you can't find such an opportunity however, you can disable
		// the preview to prevent any confusion.
		hide?: bool
		...
	}

	// Hook declarations
	//
	// A Cloudflare hook is similar to other WebHooks, the key
	// difference being that Cloudflare hooks are two-way: you can
	// alter the install with your response. Hook events includes
	// information about the customer, their site, and the action
	// that triggered it.
	// Hook events can be handled with preview resources, or by an
	// external server configured as a "service". You can optionally
	// respond with changes we should make to that customer's
	// installation experience.
	hooks?: [...{
		// URL to a server handling the POST request triggered from the
		// event.
		endpoint?: string

		// Show a loading indicator until your response has been loaded.
		// Your changes **will** be ignored if you do not set this
		// property.
		//
		// Unlike most other WebHook implementations, Cloudflare hooks
		// allow you to modify the elements you are being notified about.
		// For example, you might choose to show a new option when the
		// customer has selected a specific entry in one of your option's
		// dropdowns. You may also wish to use the hooks feature to
		// support OAuth-based login in your app.
		block?: bool

		// Event names that trigger a hook event.
		events?: [...string]

		// Matching option keys of OAuth account fields.
		//
		// This option should contain:
		// {"type": "object", "format": "account"}
		authenticate?: [...string]
		...
	}]

	// DNS Record declarations
	//
	// Cloudflare DNS record to be created upon installing a
	// Cloudflare App. Note all other records previously created by
	// the app on the site will be removed. Following the Cloudflare
	// API
	// https://api.cloudflare.com/#dns-records-for-a-zone-create-dns-record.
	dns?: [...{
		// Name of the DNS Record.
		//
		// For example sub for sub.example.com max length: 255
		name?: string

		// Content of the DNS record.
		//
		// Varies depending on the record type.
		content?: string

		// Type of the DNS Record
		//
		// valid values: A, AAAA, CNAME, TXT, SRV, LOC, MX, NS, SPF, CERT,
		// DNSKEY, DS, NAPTR, SMIMEA, SSHFP, TLSA, URI
		type?: string

		// Event names that trigger a hook event.
		//
		// Whether the record is receiving the performance and security
		// benefits of Cloudflare.
		proxied?: bool

		// Priority
		//
		// Used with some records like MX and SRV to determine priority.
		priority?: number

		// Matching option keys of OAuth account fields.
		//
		// Time to live for DNS record.
		ttl?: number

		// Metadata about the record.
		data?: {
			...
		}
		...
	}]

	// Cloudflare Workers
	//
	// Cloudflare workers declarations to be installed through an app
	// onto a site.
	workers?: [...{
		src?: #src
		...
	}]

	// A parent object containing your app's install options.
	//
	// Must contain a "properties" object.
	options?: {
		properties!: #optionDeclaration
		...
	}

	#optionDeclaration: #optionDeclarationCommonProperties

	// An object containing your app's install options.
	//
	// Each declaration will appear in your app's installer for
	// end-user customization. Their choices will accessible in your
	// app's JavaScript resources as the constant `INSTALL_OPTIONS`.
	#optionDeclarationCommonProperties: null | bool | number | string | [...] | {
		[string]: matchN(1, [{
			title!: _
			...
		}, {
			helpvalue!: _
			...
		}]) & {
			// The title related to your form field.
			//
			// Each word should be capitalized.
			title?: string

			// The description which appears next to your form field.
			//
			// This should be omitted unless the field needs further detail.
			// Descriptions often pose a question e.g. "Where should the
			// button appear on your site?"
			// Supports sanitized HTML. External links should be used
			// sparingly e.g.
			// <a target="_blank" href="https://example.com">External Link</a>
			description?: string

			// Extra instructions or context to the install process.
			//
			// Unlike every other option type, this doesn't collect any input
			// nor set any value on the INSTALL_OPTIONS object.
			// **This should be used sparingly.** If you believe your install
			// option needs more context, consider separating the
			// installation flow in to more steps, or move this content into
			// the app configuration page "Additional Install Instructions"
			// field.
			helpvalue?: string

			// Service alias
			//
			// An string alias defined in the Cloudflare service creator.
			// https://www.cloudflare.com/apps/services/new
			services?: list.MaxItems(1) & [_, ...] & [...string]

			// Conditionally show a field
			//
			// The `showIf` property can accept a boolean option property key:
			//
			//
			// "showIf": "optionName"
			//
			// An object with a property key, operator, and expected value can
			// also be used for more complex matching:
			// "showIf": {"optionName": {"op": "==", "value": "foo"}}
			// The showIf property can also accept multiple criteria, all of
			// which must be matched for the field to be visible.
			// You can also use `showIf` to show options based on the current
			// product the customer has elected to purchase:
			// "showIf": {"INSTALL_PRODUCT.id": "business"}
			showIf?: string | {
				[string]: null | bool | number | string | [...] | close({
					// JavaScript operator
					op?: "==" | "!=" | "<" | ">" | "<=" | ">="

					// Expected value
					value?: null | number | string
				})
			}

			// Require field
			required?: bool

			// Declare a list of values to select from
			//
			// Presented as a <select> element with enum strings as <option>s.
			// Declare "enumNames" for human-readable names
			// Declare "format": "radios" for radio buttons.
			enum?: [...string]

			// Declare human readable names
			//
			// Used with "enum"
			enumNames?: [string]: string

			// The order the option appears in the install form.
			//
			// Note that JavaScript does **not** retain the order of keys in
			// an object. This property must be added to ensure your options
			// are rendered in the right order.
			order!:      number
			properties?: #optionDeclarationCommonProperties

			// Specify the max number of entries in an array object.
			maxItems?: number

			// The minimum number allowed in the field.
			minimum?: number

			// The maximum number allowed in the field.
			maximum?: number

			// Declare the increment of a slider. Used with {"type": "number",
			// "format": "slider"}
			step?: number

			// Limit this option to a set of eligible products.
			//
			// Most option types can be limited to a set of eligible products
			// with an array of qualifying product IDs:
			// {"products": ["pro", "enterprise"]}
			// Radio options can be limited to specific products with
			// products. Much like `enumNames`, each key in the object is a
			// string from the enum array. However the value is an array
			// containing a string `productId` for each eligible product:
			// "{enumNames":{
			// "announcement": "Just show a message",
			// "cta": "Redirect them to a special page",
			// "signup": "Gather emails to sign visitors up for your
			// newsletter"
			// },
			// "products": {
			// "cta": ["plus", "pro"],
			// "signup": ["pro"]
			// }
			products?: [...string] | {
				[string]: [...]
			}

			// Declare which units the installer can choose. Used with
			// {"type": "object", "format": "number"}
			//
			// Presented as a floating-point number input and unit selector.
			// This is useful when a customer has to set a specific size on
			// an element.
			units?: [...string]

			// Declares the type this option will use in your app's
			// INSTALL_OPTIONS constant.
			type!: "array" | "boolean" | "help" | "hidden" | "integer" | "number" | "object" | "string"

			// A value that describes what should be provided in the form
			// field.
			//
			// Many developers duplicate the placeholder content as a default
			// text in their app. This allows customers to always have sane
			// default labels that can be overridden for localization. If
			// this proves cumbersome, we recommend importing the
			// install.json contents into your app JavaScript with Webpack.
			placeholder?: string

			// A default value that appears the form field.
			//
			// Ensure that your app renders correctly without the default
			// value. Alternatively, use a "placeholder" property.
			default?: null | bool | number | string | [...] | {
				// CSS selector matching an element on the page.
				//
				// Used with the "selector" and "element" formats.
				selector?: _

				// The insertion strategy used by
				// `INSTALL.createElement(optionName, [previousElement])`
				//
				// `INSTALL` provides a method, `createElement`, which can turn
				// this resulting object into a new element on the page in the
				// specified location. To use it, pass the value of the element
				// option into the method.
				method?: "before" | "after" | "prepend" | "replace"
				...
			}

			// The format your input will appear as in the install form.
			format?: "account" | "code" | "color" | "date-time" | "date" | "element" | "email" | "image" | "number" | "page" | "radios" | "richtext" | "selector" | "slider" | "textarea" | "time" | "url"

			// Add item button declaration
			add?: {
				// Modal description
				description?: _
				properties?:  #optionDeclarationCommonProperties

				// Button label
				buttonLabel?: string
				...
			}

			// Declarations for each item in an array.
			//
			// Used with {"type": "array"}. Must have "properties" key.
			items?: {
				properties?: #optionDeclarationCommonProperties
				...
			}
			...
		}
	}

	#resource: null | bool | number | string | [...] | {
		// Which HTML element your resource should be inserted as.
		type?: "script" | "style"
		src?:  #src

		// Conditionally include resource
		//
		// Specify that a resource should be conditionally included.
		// Prefix the option's name with a ! to invert the match.
		if?: string
		...
	}

	// *nix style path to your resource
	//
	// This should be relative to the root of the project e.g.
	// "./source/app.js"
	// . Declared options may interpolate option keys in the path.
	// e.g. ./path/{{options.optionName}}/file.ext. This allows you
	// to include different files based on the options set by the
	// customer.
	#src: string
	...
}
