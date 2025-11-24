// JSON Schema for Azure DevOps Extensions
package mypackage

import (
	"strings"
	"list"
	"net"
	"struct"
)

#Vss_extension: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/vss-extension")

	// A number corresponding to the version of the manifest format.
	//
	// This should be 1.
	manifestVersion!: 1 & int

	// The extension's identifier
	//
	// This is a string that must be unique among extensions from the
	// same publisher.
	id!: #id_pattern & string

	// A string specifying the version of an extension.
	//
	// Should be in the format major.minor.patch, for example 0.1.2 or
	// 1.0.0. You can also add a fourth number for the following
	// format: 0.1.2.3
	version!: =~"^\\d+\\.\\d+\\.\\d+(\\.\\d+)?$"

	// A short, human-readable name of the extension. Limited to 200
	// characters.
	name!: strings.MaxRunes(200)

	// The identifier of the publisher.
	//
	// This identifier must match the identifier the extension is
	// published under.
	publisher!: =~"^[a-zA-Z0-9][a-zA-Z0-9-]+$"

	// Array of strings representing the categories your extension
	// belongs to.
	//
	// At least one category must be provided and there is no limit to
	// how many categories you may include.
	categories!: list.UniqueItems() & [..."Azure Repos" | "Azure Boards" | "Azure Pipelines" | "Azure Test Plans" | "Azure Artifacts"]

	// The products and services supported by your integration or
	// extension.
	targets!: [...{
		// Installation targets:
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#installation-targets
		//
		// Id of the product or service which your integration/extension
		// should support
		id!: "Microsoft.VisualStudio.Services" | "Microsoft.TeamFoundation.Server" | "Microsoft.VisualStudio.Services.Integration" | "Microsoft.TeamFoundation.Server.Integration" | "Microsoft.VisualStudio.Services.Cloud" | "Microsoft.VisualStudio.Services.Cloud.Integration"

		// Installation target versions:
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#installation-targets
		//
		// Some installation target identifiers, like and , support an
		// optional version range. This further clarifies the supported
		// releases the extension or integration is supported
		// on.Microsoft.TeamFoundation.ServerMicrosoft.TeamFoundation.Server.Integration
		version?: =~"^(\\[|\\()\\d{2}\\.\\d,(\\d{2}\\.\\d)?(\\)|\\])$"
		...
	}]

	// Authorization scopes required by your extension.
	//
	// An array of authorization scopes (strings) listing permissions
	// required by your extension.
	scopes?: [..."vso.acquisition_write" | "vso.agentpools" | "vso.agentpools_listen" | "vso.agentpools_manage" | "vso.analytics" | "vso.auditlog" | "vso.base" | "vso.build" | "vso.build_execute" | "vso.build_fork" | "vso.code" | "vso.code_full" | "vso.code_manage" | "vso.code_status" | "vso.code_write" | "vso.commerce.write" | "vso.connected_server" | "vso.dashboards" | "vso.dashboards_manage" | "vso.entitlements" | "vso.extension" | "vso.extension.data" | "vso.extension.data_write" | "vso.extension.default" | "vso.extension_manage" | "vso.features" | "vso.features_write" | "vso.gallery" | "vso.gallery_acquire" | "vso.gallery_manage" | "vso.gallery_publish" | "vso.governance_manage" | "vso.graph" | "vso.graph_manage" | "vso.graph_write" | "vso.hooks" | "vso.hooks_interact" | "vso.hooks_write" | "vso.identity" | "vso.identity_manage" | "vso.licensing" | "vso.loadtest" | "vso.loadtest_write" | "vso.machinegroup_manage" | "vso.memberentitlementmanagement" | "vso.memberentitlementmanagement_write" | "vso.notification" | "vso.notification_diagnostics" | "vso.notification_manage" | "vso.notification_publish" | "vso.notification_write" | "vso.packaging" | "vso.packaging_manage" | "vso.packaging_write" | "vso.profile" | "vso.profile_write" | "vso.project" | "vso.project_manage" | "vso.project_write" | "vso.release" | "vso.release_execute" | "vso.release_logs" | "vso.release_manage" | "vso.security_manage" | "vso.serviceendpoint" | "vso.serviceendpoint_manage" | "vso.serviceendpoint_query" | "vso.settings" | "vso.settings_write" | "vso.symbols" | "vso.symbols_manage" | "vso.symbols_write" | "vso.taskgroups_manage" | "vso.taskgroups_read" | "vso.taskgroups_write" | "vso.test" | "vso.test_write" | "vso.tokenadministration" | "vso.tokens" | "vso.variablegroups_manage" | "vso.variablegroups_read" | "vso.variablegroups_write" | "vso.wiki" | "vso.wiki_write" | "vso.work" | "vso.work_full" | "vso.work_write"]

	// Capabilities required by your extension.
	//
	// An array of demands (strings) listing the capabilities required
	// by your extension.
	demands?: [...#demand_pattern & string]

	// This property should be left empty if your extension's contents
	// are packaged with your extension.
	//
	// (Optional) base URL for all relative URLs specified by the
	// extension's contributions.
	baseUri?: net.AbsURL

	// A few sentences describing the extension.
	description?: strings.MaxRunes(200)

	// Dictionary of icons representing the extension.
	icons?: {
		// (128x128 pixels) of type BMP, GIF, EXIF, JPG, PNG and TIFF.
		//
		// The value must be the path to the icon file in the extension
		default!: net.URL
		...
	}

	// Array of string tags to help users find your extension.
	tags?: [_, ...] & [...string]

	// Array of string tags to classify your extension within the
	// Visual Studio Marketplace
	galleryFlags?: [_, ...] & [..."Paid" | "Preview" | "Public"]

	// More information:
	// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#mark-an-extension-as-paid
	licensing?: {
		...
	}

	// More information:
	// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#mark-an-extension-as-paid
	galleryproperties?: {
		...
	}

	// Screenshots are more valuable when featured in your content,
	// and should be used there to help make a quality market details
	// page for your extension. Use screenshots for less important
	// images not featured in your content.
	//
	// Array of images that could not be included in your **content*.
	screenshots?: [...{
		// Each image should be 1366x768 pixels.
		//
		// The path of each item is the path to the file in the extension.
		path!: net.URL
		...
	}]

	// Dictionary of content files that describe your extension to
	// users.
	content?: {
		// Extension Details (GitHub Flavored Markdown File)
		//
		// GitHub Flavored Markdown file which describes the details of
		// the Extension
		details!: #content_definition

		// Extension License Information (GitHub Flavored Markdown File)
		//
		// GitHub Flavored Markdown file which describes the license
		// information of the Extension
		license?: #content_definition

		// Extension Pricing Information (GitHub Flavored Markdown File)
		//
		// GitHub Flavored Markdown file which describes the pricing
		// information of the Extension
		pricing?: #content_definition
		...
	}

	// Dictionary of links that help users learn more about your
	// extension, get support, and move.
	links?: struct.MinFields(1) & {
		// Get Started Documentation (GitHub Flavored Markdown File)
		//
		// First steps, how to setup or use.
		getstarted?: #link_definition

		// Learning Documentation (GitHub Flavored Markdown File)
		//
		// Deeper content to help users better understand your extension
		// or service.
		learn?: #link_definition

		// License Documentation (GitHub Flavored Markdown File)
		//
		// End user license agreement.
		license?: #link_definition

		// Privacy Policy (GitHub Flavored Markdown File)
		//
		// Privacy policy for an extension.
		privacypolicy?: #link_definition

		// Support Information (GitHub Flavored Markdown File)
		//
		// Get help and support for an extension.
		support?: #link_definition
		...
	}

	// The source code repository for the extension
	repository?: {
		// Type of the repository
		type!: "git" | "mercurial" | "svn" | "cvs"

		// Absolute URI of the repository
		uri!: net.AbsURL
		...
	}

	// Approved Badge Sites:
	// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest.#approvedbadges
	//
	// Array of links to external metadata badges like TravisCI,
	// Appveyor etc from the approved badges sites.
	badges?: [...{
		// Link the user navigates to when clicking the badge.
		href!: net.AbsURL

		// The absolute URL of the badge image to be displayed.
		uri!: net.AbsURL

		// Description of the badge, to be displayed on hover.
		description?: string
		...
	}]

	// Dictionary of brand-related properties.
	branding?: {
		// Primary color of the extension or publisher; can be a hex
		// (#ff00ff), RGB (rgb(100,200,50)), or supported HTML color
		// names (blue).
		color!: string

		// Complements the color; use dark for dark branding colors, or
		// light for lighter branding colors.
		theme?: "light" | "dark"
		...
	}

	// Set to true to make this extension public in the Visual Studio
	// Market Place
	public?: bool

	// The files section is where you reference any files you wish to
	// include in your extension. You can add both folders and
	// individual files.
	files?: [...{
		// Path of resource, root directory is where your manifest file is
		// located
		path!: net.URL

		// Set to true if you want your file to be URL-addressable
		addressable?: bool

		// Places your resource from disk to the specified value when
		// packaged
		packagePath?: net.URL
		...
	}]

	// An array of contributions to the system.
	contributions?: [...#contribution_definition]

	// An array of contribution types defined by the extension
	contributionTypes?: [...#contributionType_definition]

	#content_definition: {
		// Valid file path in the extension
		path!: net.URL
		...
	}

	// A contribution Type that is part of this extension
	#contributionType_definition: {
		// Referencing contributions and types =>
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#contributionIds
		//
		// A reference ID (string) for the contribution type. Each
		// contribution type's ID must be unique within an extension.
		id!: string

		// The friendly name of the contribution type.
		name!: string

		// (Optional) A string describing in more detail what the
		// contribution type is for.
		description?: string

		// (Optional) A dictionary that maps property names to property
		// descriptions. These properties describe the required and
		// optional properties that can be used by contributions of this
		// type.
		properties?: [...{
			// The type of value that the property can have.
			type!: "string" | "uri" | "guid" | "boolean" | "integer" | "double" | "dateTime" | "array" | "object"

			// (Optional) A boolean value which if true indicates that the
			// property is required for all contributions of this type.
			required?: bool

			// (Optional) A string describing what the property is used for.
			description?: string
			...
		}]
		...
	}

	// A contribution that is part of this extension
	#contribution_definition: {
		// Referencing contributions and types =>
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#contributionIds
		//
		// A reference ID (string) for the contribution. Each
		// contribution's ID must be unique within an extension.
		id!: string

		// The ID of the contributionType of this contribution.
		type!: string

		// (Optional) A string describing what the contribution is
		// providing.
		description?: string

		// Targeting Contributions:
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/manifest?view=azure-devops#targeting-contributions
		//
		// An array of contribution IDs that the contribution is targeting
		// (contributing to).
		targets!: [...string]

		// Contribution visibility: By default, contributions are only
		// visible to organization members. To give non-member users
		// visibility to a contribution, set the restrictedTo attribute
		// on that contribution. The value is a string array that lists
		// which types of users should have visibility to the
		// contribution
		//
		// Valid Values:
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/public-project?view=azure-devops#contribution-visibility
		restrictedTo?: [..."member" | "public" | "anonymous"]

		// For more information, see the contribution model overview =>
		// https://docs.microsoft.com/en-us/azure/devops/extend/develop/contributions-overview?view=azure-devops
		//
		// (Optional) An object that includes properties for the
		// contribution as defined in the contribution type.
		properties?: {
			...
		}
		...
	}

	#demand_pattern: null | bool | number | =~"^((environment/cloud|environment/onprem)|(api-version|extension|contribution|contributionType)/.+)$" | [...] | {
		...
	}

	#id_pattern: null | bool | number | =~"^[a-zA-Z0-9][a-zA-Z0-9-]+$" | [...] | {
		...
	}

	#link_definition: {
		// Valid URI
		uri!: net.AbsURL
		...
	}
	...
}
