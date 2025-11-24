// JSON schema for Foundry VTT manifest files - module.json,
// system.json, or world.json. This is the base from which others
// inherit.
package mypackage

import (
	"list"
	"net"
	"regexp"
)

#Foundryvtt_base_package_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/foundryvtt-base-package-manifest.json")
	id!:    #Identifier
	name?:  #Identifier
	title!: #NonBlankString

	// This field can contain a more lengthy description of the
	// package. This text can be used to describe the functionality,
	// list contact information, provide recommendations to
	// contributors or testers, or any other information you feel is
	// important to provide. This field can contain HTML to structure
	// and style your text. For a system, this is also a good place
	// to include any special licensing or attribution information
	// that you need to distribute.
	description!: string
	author?:      #NonBlankString

	// An array listing each author as an object that contains a name
	// and potentially some contact details.
	authors?: list.UniqueItems() & [...close({
		name!:    #NonBlankString
		email?:   #NonBlankString
		url?:     #URL
		discord?: =~"^.+#\\d+$|^[a-z0-9._]+$"
		flags?:   #Flags
		"ko-fi"?: #NonBlankString
		patreon?: #NonBlankString
		reddit?:  #NonBlankString
		twitter?: #NonBlankString
	})]
	url?: #URL

	// A path to a license file relative to the root package folder or
	// a publicly accessible URL which contains the software license
	// that applies to this package.
	license?: matchN(>=1, [#URL, #File])

	// A path to a read-me file relative to the root package folder or
	// a publicly accessible URL which contains instructions or
	// information about the package.
	readme?: matchN(>=1, [#URL, #File])
	bugs?:      #URL
	changelog?: #URL
	flags?:     #Flags

	// (undocumented, intended to be used by core Foundry in the
	// future)
	media?: [...{
		type?:      #NonBlankString
		url?:       #URL
		caption?:   #NonBlankString
		loop?:      bool
		thumbnail?: #NonBlankString
		flags?:     #Flags
		...
	}]
	version!:               #Version
	compatibility?:         #PackageCompatibility
	minimumCoreVersion?:    #Version
	compatibleCoreVersion?: #Version
	scripts?:               #FileArray
	esmodules?:             #FileArray
	styles?:                #FileArray

	// A list of localization files that Foundry can use to translate
	// strings.
	languages?: [...close({
		lang!:   #NonBlankString
		name?:   #NonBlankString
		path!:   #File
		system?: #Identifier
		module?: #Identifier
		flags?:  #Flags
	})]

	// Packages may come bundled with Compendium packs which include
	// game content for various Document types. Compendium packs are
	// defined as objects which have their own internal metadata
	// structure.
	packs?: [...close({
		name!:  #Identifier
		label!: #NonBlankString
		path!:  #File

		// (undocumented, will hide pack from non-GMs)
		private?: bool

		// Each Compendium pack must designate which type of Entity it
		// contains.
		type!:   "Actor" | "Cards" | "Adventure" | "Item" | "Journal" | "JournalEntry" | "Macro" | "Playlist" | "RollTable" | "Table" | "Scene"
		entity?: string

		// The id of the system/s the Compendium pack is created for. This
		// ensures Foundry knows this Compendium only works for that
		// system. This may be a string or an array of strings.
		// Important: Actor, Item, and Adventure compendium packs MUST
		// define a system field.
		system?: matchN(1, [#Identifier, [...#Identifier]])
		flags?: #Flags
	})]

	// Packages can require modules, systems, or worlds be installed
	// to allow their use. If a package has been installed with
	// dependencies, but its dependencies are missing, it cannot be
	// enabled.
	relationships?: close({
		// Will only allow the package to activated within Worlds which
		// are running one of these systems and with a compatible
		// version.
		systems?: [...#PackageRelationship]

		// If a package has been installed with dependencies, but its
		// dependencies are missing, it cannot be enabled.
		requires?: [...#PackageRelationship]

		// (undocumented, intended to be used by core Foundry in the
		// future)
		recommends?: [...#PackageRelationship]

		// (undocumented, intended to be used by core Foundry in the
		// future)
		conflicts?: [...#PackageRelationship]
	})
	dependencies?: [...close({
		id?:   #Identifier
		name?: #Identifier

		// The type of dependency.
		type?:     "module" | "system" | "world"
		manifest?: #URL
	})]
	system?: string

	// A package may request for a specialized socket namespace to be
	// provided. If set to true, a socket event will be handled by
	// the server with the name `system.${id}` (for a system) or
	// `module.${id}` (for a module), and will transact a arbitrary
	// data object by broadcasting that data to all connected
	// clients. This allows the package to have a reserved channel
	// for messaging events which are needed to coordinate actions
	// across multiple connected clients.
	socket?:   bool
	manifest?: #URL
	download?: #URL

	// (undocumented, used for premium packages)
	protected?: bool

	// (undocumented)
	exclusive?: bool

	// (undocumented, intended to be used by core Foundry in the
	// future)
	persistentStorage?: bool

	// (intended to be used by core Foundry in the future, see Module
	// Sub-Types article)
	documentTypes?: {
		...
	}
	manifestPlusVersion?: #Version

	// (Manifest+ field)
	includes?: [...]

	// (Manifest+ field)
	deprecated?: {
		...
	}

	// (Manifest+ field)
	conflicts?: {
		...
	}

	// Relative path to a file, case sensitive.
	#File: net.URL

	#FileArray: list.UniqueItems() & [...#File]

	// Flag data.
	#Flags: {
		...
	}

	#Identifier: regexp.Valid & =~"^[a-zA-Z0-9_-]+$"

	#NonBlankString: =~".+"

	#PackageCompatibility: close({
		minimum?:  #Version
		verified?: #Version
		maximum?:  #Version
	})

	#PackageRelationship: close({
		id!: #Identifier

		// The type attribute instructs FoundryVTT that the dependency may
		// be on a different type of package. By default dependencies are
		// assumed to be a module, so if you want to depend on a system
		// or world you should be explicit.
		type?:          "module" | "system" | "world"
		manifest?:      #URL
		compatibility?: #PackageCompatibility
		reason?:        #NonBlankString
		flags?:         #Flags
	})

	// A public URL.
	#URL: net.AbsURL & =~"^https?://[^.\\s]+\\.[^.\\s]"

	#Version: number | string
	...
}
