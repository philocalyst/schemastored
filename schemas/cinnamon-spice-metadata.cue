// extension metadata
//
// Metadata of Cinnamon extension
// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
package mypackage

import (
	"strings"
	"list"
)

#Cinnamon_spice_metadata: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://raw.githubusercontent.com/cinnamon-spice-metadata.json")
	close({
		// uuid
		//
		// A UUID of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		uuid!:        =~"^[^@]+@[^@]+$"
		name!:        #."string-property-partial"
		description!: #."string-property-partial"
		comments?:    #."string-property-partial"

		// website
		//
		// A site of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		website?: strings.MinRunes(1) & =~"^https://"

		// url
		//
		// A URL of repository of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		url?:     strings.MinRunes(1) & =~"^https://"
		version?: #."version-property-partial"

		// shell version
		//
		// Versions of Cinnamon supported by the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		"shell-version"?: list.UniqueItems() & [_, ...] & [...#."version-property-partial"]

		// author
		//
		// An author of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		author?: strings.MinRunes(1) & =~"\\S"

		// contributors
		//
		// Contributors of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		contributors?: strings.MinRunes(1) & =~"\\S"

		// prevent decorations
		//
		// Whether to prevent decorations of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		"prevent-decorations"?: bool

		// multi version
		//
		// Whether to allow several versions of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		"multiversion"?: true

		// maximum instances
		//
		// A count of maximum instances of the extension
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/write-applet.html
		"max-instances"?: int & >=-1
		multiversion?:    _
		if multiversion != _|_ {
			version!: _
		}
		{}
	})

	#: "string-property-partial": strings.MinRunes(1) & =~"\\S"

	#: "version-property-partial": strings.MinRunes(1) & =~"^\\d+(\\.\\d+){1,2}$"
}
