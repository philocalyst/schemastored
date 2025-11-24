// JSON schema for .NET product collection manifests
//
// A collection of manifests for .NET products, which is updated
// with each preview and stable release of the .NET SDK and/or
// Runtime
package mypackage

import "net"

#Dotnet_releases_index: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/dotnet-releases-index.json")
	close({
		// A collection of all released products
		"releases-index"!: [...#product]
	})

	// A date in the format YYYY-MM-DD
	#dateYYYYMMDD: =~"^[0-9]{4}-[0-9]{2}-[0-9]{2}$"

	#product: close({
		// ProductVersion
		//
		// The version of the product, e.g '5.0' or '1.1'
		"channel-version"!: =~"^[0-9]+\\.[0-9]+$"

		// EndOfLifeDate
		//
		// The end-of-life (EOL) date for this Product when it is
		// considered to be out of support. The value may be `null` if
		// the EOL date is undetermined, e.g. when a product is still a
		// prerelease.
		"eol-date"?: matchN(1, [#dateYYYYMMDD, null])

		// LatestReleaseIncludesSecurityUpdate
		//
		// `true` if the latest release of this product includes a
		// security update, `false` otherwise.
		security!:              bool
		"latest-release-date"!: #dateYYYYMMDD
		"latest-release"!:      #releaseVersion
		"latest-runtime"!:      #releaseVersion
		"latest-sdk"!:          #releaseVersion

		// ProductName
		//
		// The name of the product.
		product!: string

		// The URL pointing to the releases.json file that contains
		// information about all the releases associated with this
		// Product.
		"releases.json"!: net.AbsURL
		"release-type"!:  #releaseType
		"support-phase"!: #supportPhase

		// The URL pointing to the supported-os.json file that contains
		// information about the operating systems supported by this
		// Product.
		"supported-os.json"?: net.AbsURL
	})

	// An enumeration describing the different release types of a
	// product
	#releaseType: "sts" | "lts"

	// A SemVer-compatible version string
	#releaseVersion: =~"^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(?:-((?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"

	// An enumeration describing the different support phases of a
	// product
	#supportPhase: "preview" | "go-live" | "active" | "maintenance" | "eol"
}
