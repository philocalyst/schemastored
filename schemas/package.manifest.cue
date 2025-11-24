// JSON schema for Umbraco package.manifest files.
package mypackage

import (
	"strings"
	"list"
	"struct"
)

#Package_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/package.manifest.json")

	// The (NuGet) package ID, shown in the backoffice and included in
	// package telemetry as unique identifier (supported in v12+).
	// Also used to retrieve the assembly informational version if no
	// explicit `version` and `versionAssemlbyName` is set.
	id?: string

	// The (friendly) package name, shown in the backoffice and
	// included in package telemetry. If not specified, uses the
	// directory name instead.
	name?: string

	// The package version, shown in the backoffice and included in
	// package telemetry. If not specified, uses the
	// `versionAssemblyName` or `id` to retrieve the assembly
	// informational version.
	version?: string

	// The assembly name to retrieve the informational version, if no
	// explicit `version` is set. If not specified, uses the `id`
	// instead (supported in v12+).
	versionAssemblyName?: string

	// Allows you to opt-out of including your package in telemetry
	// reports if set to false, defaults to true.
	allowPackageTelemetry?: bool

	// The full path to an HTML view for your package to help users
	// maintain configuration data when viewing installed packages in
	// the backoffice.
	packageView?: strings.MinRunes(1)

	// Default: The assets will be bundled with the typical packages
	// bundle. None: The assets in the package will not be processed
	// at all and will all be requested as individual assets in debug
	// and production. Independent: The packages assets will be
	// processed as it's own separate bundle (in debug, files will
	// not be processed).
	bundleOptions?: "Default" | "None" | "Independent"

	// A list of JavaScript files with full path to load in the
	// backoffice.
	javascript?: list.UniqueItems() & [...string]

	// A list of CSS files with full path to load in the backoffice.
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

	// Returns an array of dashboards, each object specified a
	// dashboard to make available in the backoffice.
	dashboards?: list.UniqueItems() & [_, ...] & [...#dashboard]

	// Returns an array of sections/applications to add to the
	// backoffice.
	sections?: list.UniqueItems() & [_, ...] & [...#section]

	// Returns an array of Content Apps to add to the backoffice.
	contentApps?: list.UniqueItems() & [_, ...] & [...#contentApp]

	// A section/application to extend the backoffice.
	#contentApp: close({
		// The friendly name of the content app that appears under the
		// icon.
		name!: strings.MinRunes(1)

		// A unique alias of the content app.
		alias!: strings.MinRunes(1)

		// A CSS class for the icon to be used for the content app, e.g.
		// `icon-calculator`.
		icon!: string

		// This is the full path to the HTML view for your content app.
		view!: string

		// The weight (sort order) of the content app. Default is 0, use
		// values between -99 and +99 to appear between the existing
		// Content (-100) and Info (100) apps.
		weight?: int

		// A list of rules to show or hide the content app based on
		// content, media and member types.
		show?: list.UniqueItems() & [...string]
	})

	// A dashboard to display contextual information when in a
	// section/application.
	#dashboard: close({
		// The alias of the dashboard which can be queried via the
		// Dashboard Service API.
		alias!: strings.MinRunes(1)

		// This is the full path to the HTML view for your dashboard.
		view!: strings.MinRunes(1)

		// A list of section/application aliases that the dashboard should
		// be visible in.
		sections!: list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]

		// The weight (sort order) of the dashboard. Defaults to 100 if
		// not specified.
		weight?: int

		// A list of what user groups aliases are granted or denied
		// permission to see the dashboard. All users will have access if
		// not specified.
		access?: list.UniqueItems() & [_, ...] & [...matchN(1, [{
			deny!: _
			...
		}, {
			grant!: _
			...
		}]) & {
			// A user group alias who is denied access.
			deny?: string

			// A user group alias who is granted access.
			grant?: string
			...
		}]
	})

	// This describes details about the editor.
	#editor: close({
		// This is the full path to the HTML view for your property
		// editor.
		view?: string

		// If set to true, this hides the label for the property editor
		// when used on a document type.
		hideLabel?: bool

		// This is the type of data you want your property editor to save
		// to the database.
		valueType?: "STRING" | "JSON" | "DATETIME" | "TEXT" | "INT"

		// Object describing required validators on the editor.
		validation?: {
			...
		}

		// If set to true, this makes the property editor read-only.
		isReadOnly?: bool

		// If set to true, this will disable the default read-only overlay
		// and requires the editor to implement support for this instead.
		supportsReadOnly?: bool
	})

	#editors: {
		// This must be a unique alias to your property editor.
		alias!: string

		// Provides a collection of default configuration values, in cases
		// the property editor is not configured or is used a parameter
		// editor, which doesn't allow configuration. The object is a
		// key/value collection and must match the prevalue fields keys.
		defaultConfig?: struct.MinFields(1)
		editor!:        #editor

		// Enables the property editor as a macro parameter editor.
		isParameterEditor?: bool

		// The friendly name of the property editor, shown in the
		// backoffice.
		name!: string

		// A CSS class for the icon to be used in the 'Select Editor'
		// dialog, e.g. `icon-autofill`.
		icon?: string

		// The group to place this editor in within the 'Select Editor'
		// dialog. Use a new group name or alternatively use an existing
		// one such as `Pickers`.
		group?: string
		...
	}

	// This is the collection of prevalue fields.
	#fields: [_, ...] & [...struct.MinFields(1) & {
		// A unique key for the prevalue field.
		key?: strings.MinRunes(1)

		// The user friendly label for the prevalue.
		label?: string

		// A more detailed description for the user.
		description?: string

		// The type of editor to use for this prevalue field.
		view?: string
		validation?: [...{
			type?: string
			...
		}]
		...
	}]

	#gridEditor: {
		// The friendly name of the grid editor, shown in the backoffice.
		name!: string

		// This must be a unique alias to your grid editor.
		alias!: string

		// A CSS class for the icon to be used in the 'Select Editor'
		// dialog, e.g. `icon-autofill`.
		icon?: string

		// This is backoffice HTML view for your grid editor. Either
		// refers to one of the built-in view (textstring, rte, embed,
		// macro, media) or the full path to a custom view, e.g.
		// `~/App_Plugins/FolderName/editor.html`.
		view!: string

		// This is front end Razor view for your grid editor. Accepts full
		// path to a custom view, e.g.
		// `~/App_Plugins/FolderName/editor.cshtml`.
		render?: string

		// Configuration for the grid editor. Can be used with textstring
		// and media views or for custom configuration properties.
		config?: struct.MinFields(1) & {
			// If used with the textstring view, this accepts inline CSS to
			// style the textstring box, e.g. `font-size: 30px; line-height:
			// 40px; font-weight: bold;`.
			style?: string

			// If used with the textstring view, this allows wrapping the
			// value in custom markup, e.g. `<h2>#value#</h2>`.
			markup?: string

			// If used with the media view, this accepts height and width
			// key/value pairs for cropping.
			size?: {
				// Height of image in pixels.
				height?: int

				// Width of image in pixels.
				width?: int
				...
			}
			...
		}
		...
	}

	#preValues: {
		// This is an object that stores an array of prevalue fields or
		// options to configure your property editor.
		prevalues?: {
			fields?: #fields
			...
		}
		...
	}

	// A section/application to extend the backoffice.
	#section: close({
		// The friendly name of the section/application, shown in the
		// backoffice.
		name!: strings.MinRunes(1)

		// The alias of the section/application which can be queried via
		// the Section Service API.
		alias!: strings.MinRunes(1)
	})
	...
}
