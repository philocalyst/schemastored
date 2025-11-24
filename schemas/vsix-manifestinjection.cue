// JSON schema for Visual Studio manifest extensions
package mypackage

import "strings"

#Vsix_manifestinjection: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/vsix-manifestinjection.json")

	// A list of file associations (protocol handlers).
	fileAssociations?: [...#fileAssociation]

	// A list of URL associations (protocol handlers).
	urlAssociations?: [...#urlAssociation]

	// A list of URL associations (protocol handlers).
	progIds?: [...#progIds]

	#fileAssociation: null | bool | number | string | [...] | {
		// Content type of the file with this extension.
		contentType?: string

		// The registry path to where this file association should be
		// registered with default program.
		defaultProgramRegistrationPath?: string

		// The file extension.
		extension!: strings.MinRunes(1)

		// Indicates whether this file association is used for display
		// icons only.
		isIconOnly?: bool

		// Perceived type of the file with this extension.
		perceivedType?: string

		// The matching /progId/id that's associated with this file
		// extension.
		progId!: strings.MinRunes(1)
		...
	}

	#progIds: null | bool | number | string | [...] | {
		// Indicates whether silent default takeover is allowed.
		allowSilentDefaultTakeOver?: bool

		// Indicates if extensions should always be shown in Windows
		// Explorer.
		alwaysShowExtension?: bool

		// App user model ID for taskbar and jump list grouping.
		appUserModelId?: string

		// Arguments to pass to the executable.
		arguments?: string

		// CLSID for the progId
		clsid?: string

		// Indicates whether application needs to support DDE.
		dde?: bool

		// DDE application name.
		ddeApplication?: string

		// DDE topic name.
		ddeTopic?: string

		// Default icon resource DLL path.
		defaultIconPath?: string

		// Default icon position.
		defaultIconPosition?: int

		// The name of progId.
		displayName?: strings.MinRunes(1)

		// Icon handler GUID.
		iconHandler?: string

		// The unique identifier.
		id!: strings.MinRunes(1)

		// Id for localization purpose only.
		locId?: string

		// The path to the executable.
		path?: string
		...
	}

	#urlAssociation: null | bool | number | string | [...] | {
		// The registry path to where this url association should be
		// registered with default program.
		defaultProgramRegistrationPath!: string

		// The name of the association.
		displayName?: strings.MinRunes(1)

		// Id for localization purpose only.
		locId?: string

		// The matching /progId/id that's associated with this protocol.
		progId!: strings.MinRunes(1)

		// The URL protocol to associate.
		protocol!: strings.MinRunes(1)
		...
	}
	...
}
