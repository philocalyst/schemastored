// A schema for Umbraco's package.manifest files.
package mypackage

import (
	"list"
	"struct"
	"strings"
)

#Package_manifest_7_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/package.manifest-7.0.0.json")

	// A list of Javascript files with full path to load for your
	// property editor
	javascript?: list.UniqueItems() & [...string]

	// A list of CSS files with full path to load for your property
	// editor
	css?: list.UniqueItems() & [...string]

	// Returns an array of editor objects, each object specifies an
	// editor to make available to data types as an editor component.
	// These editors are primarily property editors for content,
	// media and members, but can also be made available as a macro
	// parameter editor.
	propertyEditors?: [_, ...] & [...matchN(2, [#editors, #preValues])]

	// Returns an array of editor objects, each object specifies an
	// editor to make available to macro parameters as an editor
	// component. These editors work solely as parameter editors, and
	// will not show up on the property editors list.
	parameterEditors?: [_, ...] & [...#editors]

	// Returns an array of grid editor objects, each object specifies
	// a grid editor to make available in the Grid Layout property
	// editor.
	gridEditors?: [_, ...] & [...#gridEditor]

	// This describes details about the editor
	#editor: close({
		// This is the full path to the HTML view for your property editor
		view?: string

		// If set to true this hides the label for the property editor
		// when used in Umbraco on a document type
		hideLabel?: bool

		// This is the type of data you want your property editor to save
		// to Umbraco
		valueType?: "STRING" | "JSON" | "DATETIME" | "TEXT" | "INT"

		// Object describing required validators on the editor
		validation?: {
			...
		}

		// If set to true this makes the property editor read only
		isReadOnly?: bool
	})

	#editors: {
		// This must be a unique alias to your property editor
		alias!: string

		// Provides a collection of default configuration values, in cases
		// the property editor is not configured or is used a parameter
		// editor, which doesn't allow configuration. The object is a
		// key/value collection and must match the prevalue fields keys.
		defaultConfig?: struct.MinFields(1)
		editor!:        #editor

		// Enables the property editor as a macro parameter editor can be
		// true/false
		isParameterEditor?: bool

		// The friendly name of the property editor, shown in the Umbraco
		// backoffice
		name!: string

		// A CSS class for the icon to be used in the 'Select Editor'
		// dialog eg: icon-autofill
		icon?: string

		// The group to place this editor in within the 'Select Editor'
		// dialog. Use a new group name or alternatively use an existing
		// one such as 'Pickers'
		group?: string
		...
	}

	// This is the collection of prevalue fields
	#fields: [_, ...] & [...struct.MinFields(1) & {
		// A unique key for the prevalue field
		key?: strings.MinRunes(1)

		// The user friendly label for the prevalue
		label?: string

		// A more detailed description for the user
		description?: string

		// The type of editor to use for this prevalue field
		view?: string
		validation?: [...{
			type?: string
			...
		}]
		...
	}]

	#gridEditor: {
		// The friendly name of the grid editor, shown in the Umbraco
		// backoffice
		name!: string

		// This must be a unique alias to your grid editor
		alias!: string

		// A CSS class for the icon to be used in the 'Select Editor'
		// dialog eg: icon-autofill
		icon?: string

		// This is backoffice HTML view for your grid editor. Either
		// refers to one of the built-in view (textstring, rte, embed,
		// macro, media) or the full path to a custom view eg.:
		// '~/App_Plugins/FolderName/editor.html'
		view!: string

		// This is front end razor view for your grid editor. Accepts full
		// path to a custom view eg.:
		// '~/App_Plugins/FolderName/editor.cshtml
		render?: string

		// Configuration for the grid editor. Can be used with textstring
		// and media views or for custom configuration properties
		config?: struct.MinFields(1) & {
			// If used with the textstring view this accepts inline css to
			// style the textstring box eg.: font-size: 30px; line-height:
			// 40px; font-weight: bold
			style?: string

			// If used with the textstring view this allows wrapping the value
			// in custom markup eg.: <h2>#value#</h2>
			markup?: string

			// If used with the media view this accepts height and width
			// key/value pairs for cropping
			size?: {
				// Height of image in pixels
				height?: int

				// Width of image in pixels
				width?: int
				...
			}
			...
		}
		...
	}

	#preValues: {
		// This is an object that stores an array of prevalue fields or
		// options to configure your property editor
		prevalues?: {
			fields?: #fields
			...
		}
		...
	}
	...
}
