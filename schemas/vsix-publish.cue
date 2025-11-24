package mypackage

import (
	"strings"
	"list"
	"net"
)

#Vsix_publish: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/vsix-publish.json")
	identity!: {
		// Description
		//
		// A description for the extension. Required if the extension is
		// not a VSIX.
		description?: strings.MinRunes(1) & strings.MaxRunes(280)

		// DisplayName
		//
		// A display name for the extension. Required if the extension is
		// not a VSIX.
		displayName?: strings.MinRunes(1) & strings.MaxRunes(80)

		// Icon
		//
		// An icon for the extension. Required if the extension is not a
		// VSIX. Can be relative to the current json file's directory.
		icon?: strings.MinRunes(1)

		// InstallTargets
		//
		// A list of install targets for the extension. At least one is
		// required if the extension is not a VSIX.
		installTargets?: list.UniqueItems() & [_, ...] & [...{
			// Install target SKU
			//
			// The SKU name of the installation target.
			sku!: "Microsoft.VisualStudio.Community" | "Microsoft.VisualStudio.Enterprise" | "Microsoft.VisualStudio.Express_All" | "Microsoft.VisualStudio.IntegratedShell" | "Microsoft.VisualStudio.Pro" | "Microsoft.VisualStudio.TestProfessional" | "Microsoft.VisualStudio.Ultimate" | "Microsoft.VisualStudio.Premium" | "Microsoft.VisualStudio.VBExpress" | "Microsoft.VisualStudio.VCExpress" | "Microsoft.VisualStudio.VCSExpress" | "Microsoft.VisualStudio.VPDExpress" | "Microsoft.VisualStudio.VSLS" | "Microsoft.VisualStudio.VSWinExpress" | "Microsoft.VisualStudio.VSWinDesktopExpress" | "Microsoft.VisualStudio.VWDExpress"

			// Install target version range
			//
			// The version range of the install target that the extension can
			// be installed to.
			version!: =~"^[0-9\\[\\(,. \\)\\]]+$"
			...
		}]

		// Internal name
		//
		// The internal name of the extension. A marketplace extension is
		// identified as 'publisherName'.'internalName'. Cannot contain
		// spaces.
		internalName!: strings.MinRunes(1) & strings.MaxRunes(63) & =~"^[^\\s-]+$"

		// Language
		//
		// The default language the extension applies to. Must be a CLR
		// locale code or an lcid code.
		language?: number | =~"^(\\d{4})$|^([a-zA-Z]{2}(-[A-Za-z]{2})?)$|^neutral$"

		// Tags
		//
		// A list of tags for the extension.
		tags?: [...strings.MinRunes(1) & strings.MaxRunes(50)]

		// Version
		//
		// The version of the extension. Required if the extension is not
		// a VSIX.
		version?: =~"^([0-9]+\\.){1,3}([0-9]+)$"

		// VsixId
		//
		// The vsix identifier of the extension.
		vsixId?: strings.MinRunes(1)
		...
	}

	// AssetFiles
	//
	// A list of assets to include in the package sent to the
	// marketplace.
	assetFiles?: [...{
		// PathOnDisk
		//
		// A path to the file to include in the package. Can be relative
		// to the current json file's directory.
		pathOnDisk!: strings.MinRunes(1)

		// TargetPath
		//
		// The path to embed the file in the package. This can be
		// referenced from your overview file via an image link, for
		// example
		targetPath!: string
		...
	}]

	// Categories
	//
	// A list of categories that the extension applies to.
	categories!: list.MaxItems(3) & list.UniqueItems() & [_, ...] & [...matchN(>=1, [strings.MinRunes(1), "ajax" | "build" | "coding" | "connected services" | "data" | "database" | "documentation" | "extension sdk" | "framework and libraries" | "lightswitch" | "lightswitch controls" | "lightswitch templates" | "modelling" | "office" | "other" | "other templates" | "performance" | "process templates" | "programming languages" | "reporting" | "scaffolding" | "security" | "services" | "setup and deployment" | "sharepoint" | "sharepoint controls" | "sharepoint templates" | "silverlight controls" | "source control" | "start pages" | "team development" | "testing" | "theme" | "visual studio extensions" | "wcf" | "web" | "windows forms templates" | "windows forms controls" | "workflow" | "wpf templates" | "wpf controls" | "xna"])]

	// Overview
	//
	// A path to a markdown file that will be displayed on the
	// extension's page in the marketplace. The path can be relative
	// to the current json file's path.
	overview!: strings.MinRunes(1)

	// PriceCategory
	//
	// The pricing model for the extension.
	priceCategory?: "free" | "trial" | "paid"

	// Publisher
	//
	// The publisher of the extension. Must not be a display name of
	// the publisher.
	publisher!: strings.MinRunes(1)

	// Private
	//
	// If true, the extension will be uploaded as a private extension.
	private?: bool

	// Q&A
	//
	// If true, the extension will have a Q&A page on the marketplace.
	qna?: bool

	// Repo
	//
	// A URL that points to the GitHub repo for the extension.
	repo?: net.AbsURL
	...
}
