// A representation of a single-file manifest representing an app
// in the OWC. v1.0.0
package mypackage

import (
	"strings"
	"list"
)

#Winget_pkgs_singleton_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://aka.ms/winget-manifest.singleton.1.0.0.schema.json")
	PackageIdentifier!: #PackageIdentifier
	PackageVersion!:    #PackageVersion

	// The package meta-data locale
	PackageLocale!: =~"^([a-zA-Z]{2}|[iI]-[a-zA-Z]+|[xX]-[a-zA-Z]{1,8})(-[a-zA-Z]{1,8})*$" & strings.MaxRunes(20)

	// The publisher name
	Publisher!:           strings.MinRunes(2) & strings.MaxRunes(256)
	PublisherUrl?:        #Url
	PublisherSupportUrl?: #Url
	PrivacyUrl?:          #Url

	// The package author
	Author?: null | strings.MinRunes(2) & strings.MaxRunes(256)

	// The package name
	PackageName!: strings.MinRunes(2) & strings.MaxRunes(256)
	PackageUrl?:  #Url

	// The package license
	License!:    strings.MinRunes(3) & strings.MaxRunes(512)
	LicenseUrl?: #Url

	// The package copyright
	Copyright?:    null | strings.MinRunes(3) & strings.MaxRunes(512)
	CopyrightUrl?: #Url

	// The short package description
	ShortDescription!: strings.MinRunes(3) & strings.MaxRunes(256)

	// The full package description
	Description?: null | strings.MinRunes(3) & strings.MaxRunes(10000)
	Moniker?:     #Tag

	// List of additional package search terms
	Tags?: null | list.MaxItems(16) & list.UniqueItems() & [...#Tag]
	Channel?:                #Channel
	InstallerLocale?:        #Locale
	Platform?:               #Platform
	MinimumOSVersion?:       #MinimumOSVersion
	InstallerType?:          #InstallerType
	Scope?:                  #Scope
	InstallModes?:           #InstallModes
	InstallerSwitches?:      #InstallerSwitches
	InstallerSuccessCodes?:  #InstallerSuccessCodes
	UpgradeBehavior?:        #UpgradeBehavior
	Commands?:               #Commands
	Protocols?:              #Protocols
	FileExtensions?:         #FileExtensions
	Dependencies?:           #Dependencies
	PackageFamilyName?:      #PackageFamilyName
	ProductCode?:            #ProductCode
	Capabilities?:           #Capabilities
	RestrictedCapabilities?: #RestrictedCapabilities
	Installers!: list.MaxItems(1) & [...#Installer] & [_, ...]

	// The manifest type
	ManifestType!: "singleton"

	// The manifest syntax version
	ManifestVersion!: =~"^(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])(\\.(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])){2}$"

	// List of appx or msix installer capabilities
	#Capabilities: null | list.MaxItems(1000) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(40)]

	// The distribution channel
	#Channel: null | strings.MinRunes(1) & strings.MaxRunes(16)

	// List of commands or aliases to run the package
	#Commands: null | list.MaxItems(16) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(40)]

	#Dependencies: null | {
		// List of Windows feature dependencies
		WindowsFeatures?: null | list.MaxItems(16) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(128)]

		// List of Windows library dependencies
		WindowsLibraries?: null | list.MaxItems(16) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(128)]

		// List of package dependencies from current source
		PackageDependencies?: null | list.MaxItems(16) & [...{
			PackageIdentifier!: #PackageIdentifier
			MinimumVersion?:    #PackageVersion
			...
		}]

		// List of external package dependencies
		ExternalDependencies?: null | list.MaxItems(16) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(128)]
		...
	}

	// List of file extensions the package could support
	#FileExtensions: null | list.MaxItems(256) & list.UniqueItems() & [...=~"^[^\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]+$" & strings.MaxRunes(40)]

	// List of supported installer modes
	#InstallModes: null | list.MaxItems(3) & list.UniqueItems() & [..."interactive" | "silent" | "silentWithProgress"]

	#Installer: {
		InstallerLocale?:  #Locale
		Platform?:         #Platform
		MinimumOSVersion?: #MinimumOSVersion

		// The installer target architecture
		Architecture!:  "x86" | "x64" | "arm" | "arm64" | "neutral"
		InstallerType?: #InstallerType
		Scope?:         #Scope

		// The installer Url
		InstallerUrl!: =~"^([Hh][Tt][Tt][Pp][Ss]?)://.+$"

		// Sha256 is required. Sha256 of the installer
		InstallerSha256!: =~"^[A-Fa-f0-9]{64}$"

		// SignatureSha256 is recommended for appx or msix. It is the
		// sha256 of signature file inside appx or msix. Could be used
		// during streaming install if applicable
		SignatureSha256?:        null | =~"^[A-Fa-f0-9]{64}$"
		InstallModes?:           #InstallModes
		InstallerSwitches?:      #InstallerSwitches
		InstallerSuccessCodes?:  #InstallerSuccessCodes
		UpgradeBehavior?:        #UpgradeBehavior
		Commands?:               #Commands
		Protocols?:              #Protocols
		FileExtensions?:         #FileExtensions
		Dependencies?:           #Dependencies
		PackageFamilyName?:      #PackageFamilyName
		ProductCode?:            #ProductCode
		Capabilities?:           #Capabilities
		RestrictedCapabilities?: #RestrictedCapabilities
		...
	}

	// List of additional non-zero installer success exit codes other
	// than known default values by winget
	#InstallerSuccessCodes: null | list.MaxItems(16) & list.UniqueItems() & [...matchN(0, [0]) & int]

	#InstallerSwitches: {
		// Silent is the value that should be passed to the installer when
		// user chooses a silent or quiet install
		Silent?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// SilentWithProgress is the value that should be passed to the
		// installer when user chooses a non-interactive install
		SilentWithProgress?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// Interactive is the value that should be passed to the installer
		// when user chooses an interactive install
		Interactive?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// InstallLocation is the value passed to the installer for custom
		// install location. <INSTALLPATH> token can be included in the
		// switch value so that winget will replace the token with user
		// provided path
		InstallLocation?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// Log is the value passed to the installer for custom log file
		// path. <LOGPATH> token can be included in the switch value so
		// that winget will replace the token with user provided path
		Log?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// Upgrade is the value that should be passed to the installer
		// when user chooses an upgrade
		Upgrade?: null | strings.MinRunes(1) & strings.MaxRunes(512)

		// Custom switches will be passed directly to the installer by
		// winget
		Custom?: null | strings.MinRunes(1) & strings.MaxRunes(2048)
		...
	}

	// Enumeration of supported installer types
	#InstallerType: "msix" | "msi" | "appx" | "exe" | "zip" | "inno" | "nullsoft" | "wix" | "burn" | "pwa"

	// The package meta-data locale
	#Locale: null | =~"^([a-zA-Z]{2}|[iI]-[a-zA-Z]+|[xX]-[a-zA-Z]{1,8})(-[a-zA-Z]{1,8})*$" & strings.MaxRunes(20)

	// The installer minimum operating system version
	#MinimumOSVersion: null | =~"^(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])(\\.(0|[1-9][0-9]{0,3}|[1-5][0-9]{4}|6[0-4][0-9]{3}|65[0-4][0-9]{2}|655[0-2][0-9]|6553[0-5])){0,3}$"

	// PackageFamilyName for appx or msix installer. Could be used for
	// correlation of packages across sources
	#PackageFamilyName: null | =~"^[A-Za-z0-9][-\\.A-Za-z0-9]+_[A-Za-z0-9]{13}$" & strings.MaxRunes(255)

	// The package unique identifier
	#PackageIdentifier: =~"^[^\\.\\s\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]{1,32}(\\.[^\\.\\s\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]{1,32}){1,3}$" & strings.MaxRunes(128)

	// The package version
	#PackageVersion: =~"^[^\\\\/:\\*\\?\"<>\\|\\x01-\\x1f]+$" & strings.MaxRunes(128)

	// The installer supported operating system
	#Platform: null | list.MaxItems(2) & list.UniqueItems() & [..."Windows.Desktop" | "Windows.Universal"]

	// ProductCode could be used for correlation of packages across
	// sources
	#ProductCode: null | strings.MinRunes(1) & strings.MaxRunes(255)

	// List of protocols the package provides a handler for
	#Protocols: null | list.MaxItems(16) & list.UniqueItems() & [...=~"^[a-z][-a-z0-9\\.\\+]*$" & strings.MaxRunes(2048)]

	// List of appx or msix installer restricted capabilities
	#RestrictedCapabilities: null | list.MaxItems(1000) & list.UniqueItems() & [...strings.MinRunes(1) & strings.MaxRunes(40)]

	// Scope indicates if the installer is per user or per machine
	#Scope: "user" | "machine"

	// Package moniker or tag
	#Tag: null | strings.MinRunes(1) & strings.MaxRunes(40)

	// The upgrade method
	#UpgradeBehavior: "install" | "uninstallPrevious"

	// Optional Url type
	#Url: null | =~"^([Hh][Tt][Tt][Pp][Ss]?)://.+$" & strings.MaxRunes(2000)
	...
}
