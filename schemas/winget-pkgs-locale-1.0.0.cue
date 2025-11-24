// A representation of a multiple-file manifest representing app
// metadata in other locale in the OWC. v1.0.0
package mypackage

import (
	"strings"
	"list"
)

#Winget_pkgs_locale_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://aka.ms/winget-manifest.locale.1.0.0.schema.json")

	// The package unique identifier
	PackageIdentifier!: =~"^[^\\.\\s\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]{1,32}(\\.[^\\.\\s\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]{1,32}){1,3}$" & strings.MaxRunes(128)

	// The package version
	PackageVersion!: =~"^[^\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]+$" & strings.MaxRunes(128)

	// The package meta-data locale
	PackageLocale!: =~"^([a-zA-Z]{2}|[iI]-[a-zA-Z]+|[xX]-[a-zA-Z]{1,8})(-[a-zA-Z]{1,8})*$" & strings.MaxRunes(20)

	// The publisher name
	Publisher?:           null | strings.MinRunes(2) & strings.MaxRunes(256)
	PublisherUrl?:        #Url
	PublisherSupportUrl?: #Url
	PrivacyUrl?:          #Url

	// The package author
	Author?: null | strings.MinRunes(2) & strings.MaxRunes(256)

	// The package name
	PackageName?: null | strings.MinRunes(2) & strings.MaxRunes(256)
	PackageUrl?:  #Url

	// The package license
	License?:    null | strings.MinRunes(3) & strings.MaxRunes(512)
	LicenseUrl?: #Url

	// The package copyright
	Copyright?:    null | strings.MinRunes(3) & strings.MaxRunes(512)
	CopyrightUrl?: #Url

	// The short package description
	ShortDescription?: null | strings.MinRunes(3) & strings.MaxRunes(256)

	// The full package description
	Description?: null | strings.MinRunes(3) & strings.MaxRunes(10000)
	Moniker?:     #Tag

	// List of additional package search terms
	Tags?: null | list.MaxItems(16) & list.UniqueItems() & [...#Tag]

	// The manifest type
	ManifestType!: "locale"

	// The manifest syntax version
	ManifestVersion!: =~"^(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])(\\.(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])){2}$"

	// Package moniker or tag
	#Tag: null | strings.MinRunes(1) & strings.MaxRunes(40)

	// Optional Url type
	#Url: null | =~"^([Hh][Tt][Tt][Pp][Ss]?)://.+$" & strings.MaxRunes(2000)
	...
}
