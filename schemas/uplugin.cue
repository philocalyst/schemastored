// JSON schema for Unreal Engine uplugin
//
// Descriptor for plugins. Contains all the information contained
// within a `.uplugin` file.
package mypackage

import "list"

#Uplugin: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/uplugin.json")
	close({
		// Can this plugin contain content?
		CanContainContent?: bool

		// Can this plugin contain Verse code?
		CanContainVerse?: bool

		// When true, this plugin's modules will not be loaded
		// automatically nor will it's content be mounted automatically.
		ExplicitlyLoaded?: bool

		// When true, an empty SupportedTargetPlatforms is interpreted as
		// 'no platforms' with the expectation that explicit platforms
		// will be added in plugin platform extensions
		HasExplicitPlatforms?: bool

		// Signifies that the plugin was installed on top of the engine
		Installed?: bool

		// Marks the plugin as beta in the UI
		IsBetaVersion?: bool

		// Marks the plugin as experimental in the UI
		IsExperimentalVersion?: bool

		// For auto-generated plugins that should not be listed in the
		// plugin browser for users to disable freely.
		IsHidden?: bool

		// If true, this plugin from a platform extension extending
		// another plugin
		bIsPluginExtension?: bool

		// For plugins that are under a platform folder (eg. /PS4/),
		// determines whether compiling the plugin requires the build
		// platform and/or SDK to be available
		RequiresBuildPlatform?: bool

		// The name of the category this plugin
		Category?: string

		// The company or individual who created this plugin.
		CreatedBy?: string

		// Hyperlink URL string for the company or individual who created
		// this plugin. This is optional.
		CreatedByURL?: string

		// Description of the plugin
		Description?: string

		// Documentation URL string.
		DocsURL?: string

		// Optional custom virtual path to display in editor to better
		// organize.
		EditorCustomVirtualPath?: string

		// Whether this plugin should be enabled by default for all
		// projects
		EnabledByDefault?: bool

		// Version of the engine that this plugin is compatible with
		EngineVersion?: string

		// Descriptor version number.
		FileVersion!: number

		// Friendly name of the plugin
		FriendlyName?: string

		// List of all localization targets associated with this plugin
		LocalizationTargets?: list.UniqueItems() & [...{
			// When should the localization data associated with a target
			// should be loaded?
			LoadingPolicy!: "Never" | "Always" | "Editor" | "Game" | "PropertyNames" | "ToolTips" | "Max"

			// Name of this target
			Name!: string
			...
		}]

		// Marketplace URL for this plugin.
		MarketplaceURL?: string

		// List of all modules associated with this plugin
		Modules?: list.UniqueItems() & [...#ModuleDescriptor]

		// If specified, this is the real plugin that this one is just
		// extending
		ParentPluginName?: string

		// Plugins used by this plugin
		Plugins?: list.UniqueItems() & [...#PluginReferenceDescriptor]

		// Post-build steps for each host platform
		PostBuildSteps?: {
			...
		}

		// Pre-build steps for each host platform
		PreBuildSteps?: {
			...
		}

		// List of programs that are supported by this plugin.
		SupportedPrograms?: list.UniqueItems() & [...string]

		// Controls a subset of platforms that can use this plugin, and
		// which ones will stage the `.uplugin` file and content files.
		SupportedTargetPlatforms?: list.UniqueItems() & [...string]

		// Support URL/email for this plugin.
		SupportURL?: string

		// Version number for the plugin.
		Version?: number

		// Name of the version for this plugin.
		VersionName?: string
	})

	// Available build configurations. Mirrored from
	// `UnrealTargetConfiguration`.
	#BuildConfiguration: "Unknown" | "Debug" | "DebugGame" | "Development" | "Shipping" | "Test"

	// Enumerates build target types.
	#BuildTargetType: "Unknown" | "Game" | "Server" | "Client" | "Editor" | "Program"

	// Description of a loadable module.
	#ModuleDescriptor: {
		// List of additional dependencies for building this module.
		AdditionalDependencies?: list.UniqueItems() & [...string]

		// When true, an empty PlatformAllowList is interpreted as 'no
		// platforms' with the expectation that explicit platforms will
		// be added in plugin extensions
		HasExplicitPlatforms?: bool

		// When should the module be loaded during the startup sequence?
		// This is sort of an advanced setting.
		LoadingPhase?: "EarliestPossible" | "PostConfigInit" | "PostSplashScreen" | "PreEarlyLoadingScreen" | "PreLoadingScreen" | "PreDefault" | "Default" | "PostDefault" | "PostEngineInit" | "None" | "Max"

		// Name of this module
		Name?: string

		// List of allowed platforms
		PlatformAllowList?: list.UniqueItems() & [...string]

		// List of disallowed platforms
		PlatformDenyList?: list.UniqueItems() & [...string]

		// List of allowed programs
		ProgramAllowList?: list.UniqueItems() & [...string]

		// List of disallowed programs
		ProgramDenyList?: list.UniqueItems() & [...string]

		// List of allowed targets
		TargetAllowList?: list.UniqueItems() & [...#BuildTargetType]

		// List of allowed target configurations
		TargetConfigurationAllowList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed target configurations
		TargetConfigurationDenyList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed targets
		TargetDenyList?: list.UniqueItems() & [...#BuildTargetType]

		// Usage type of module
		Type?: "Runtime" | "RuntimeNoCommandlet" | "RuntimeAndProgram" | "CookedOnly" | "UncookedOnly" | "Developer" | "DeveloperTool" | "Editor" | "EditorNoCommandlet" | "EditorAndProgram" | "Program" | "ServerOnly" | "ClientOnly" | "ClientOnlyNoCommandlet" | "Max"
		...
	}

	// Descriptor for a plugin reference.
	#PluginReferenceDescriptor: {
		// Whether it should be enabled by default
		Enabled!: bool

		// When true, empty `SupportedTargetPlatforms` and
		// `PlatformAllowList` are interpreted as *no platforms* with the
		// expectation that explicit platforms will be added in plugin
		// platform extensions
		HasExplicitPlatforms?: bool

		// Whether this plugin is optional, and the game should silently
		// ignore it not being present
		Optional?: bool

		// Description of the plugin for users that do not have it
		// installed.
		Description?: string

		// URL for this plugin on the marketplace, if the user doesn't
		// have it installed.
		MarketplaceURL?: string

		// Name of the plugin
		Name!: string

		// List of allowed platforms
		PlatformAllowList?: list.UniqueItems() & [...string]

		// List of disallowed platforms
		PlatformDenyList?: list.UniqueItems() & [...string]

		// List of allowed targets
		TargetAllowList?: list.UniqueItems() & [...#BuildTargetType]

		// List of allowed target configurations
		TargetConfigurationAllowList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed target configurations
		TargetConfigurationDenyList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed targets
		TargetDenyList?: list.UniqueItems() & [...#BuildTargetType]
		...
	}
}
