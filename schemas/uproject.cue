// JSON schema for Unreal Engine uproject
//
// Descriptor for projects. Contains all the information contained
// within a .uproject file.
package mypackage

import "list"

#Uproject: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/uproject.json")
	close({
		// List of additional directoreis to scan for plugins
		AdditionalPluginDirectories?: [...string]

		// Indicates that enabled by default engine plugins should not be
		// enabled unless explicitly enabled by the project or target
		// files.
		DisableEnginePluginsByDefault?: bool

		// Indicates if this project is an Enterprise project.
		IsEnterpriseProject?: bool

		// Category to show under the project browser.
		Category?: string

		// Description to show in the project browser.
		Description?: string

		// The engine to open this project with. Either <major>.<minor>
		// version (4.27, 5.4, etc), unique Engine identifier, blank for
		// directory-based discovery, or relative path.
		EngineAssociation!: =~"(^([0-9]+)\\.([0-9]+)$)|(^\\{[A-F0-9]{8}(-[A-F0-9]{4}){3}-[A-F0-9]{12}\\}$)|^$|[\\\\/]"

		// A hash that is used to determine if the project was forked from
		// a sample.
		EpicSampleNameHash?: number

		// Descriptor version number.
		FileVersion!: number

		// List of all modules associated with this project.
		Modules?: list.UniqueItems() & [...#ModuleDescriptor]

		// List of plugins for this project (may be enabled/disabled).
		Plugins?: list.UniqueItems() & [...#PluginReferenceDescriptor]

		// Custom steps to execute after building targets in this project.
		PostBuildSteps?: {
			...
		}

		// Custom steps to execute before building targets in this
		// project.
		PreBuildSteps?: {
			...
		}

		// Array of platforms that this project is targeting.
		TargetPlatforms?: list.UniqueItems() & [...string]
	})

	// Available build configurations. Mirrored from
	// UnrealTargetConfiguration.
	#BuildConfiguration: "Unknown" | "Debug" | "DebugGame" | "Development" | "Shipping" | "Test"

	// Enumerates build target types.
	#BuildTargetType: "Unknown" | "Game" | "Server" | "Client" | "Editor" | "Program"

	// Description of a loadable module.
	#ModuleDescriptor: {
		// List of additional dependencies for building this module.
		AdditionalDependencies?: [...string]

		// When true, an empty PlatformAllowList is interpreted as 'no
		// platforms' with the expectation that explicit platforms will
		// be added in plugin extensions.
		HasExplicitPlatforms?: bool

		// When should the module be loaded during the startup sequence?
		// This is sort of an advanced setting.
		LoadingPhase?: "EarliestPossible" | "PostConfigInit" | "PostSplashScreen" | "PreEarlyLoadingScreen" | "PreLoadingScreen" | "PreDefault" | "Default" | "PostDefault" | "PostEngineInit" | "None" | "Max"

		// Name of this module.
		Name?: string

		// List of allowed platforms.
		PlatformAllowList?: list.UniqueItems() & [...string]

		// List of disallowed platforms.
		PlatformDenyList?: list.UniqueItems() & [...string]

		// List of allowed programs.
		ProgramAllowList?: list.UniqueItems() & [...string]

		// List of disallowed programs.
		ProgramDenyList?: list.UniqueItems() & [...string]

		// List of allowed targets.
		TargetAllowList?: list.UniqueItems() & [...#BuildTargetType]

		// List of allowed target configurations.
		TargetConfigurationAllowList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed target configurations.
		TargetConfigurationDenyList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed targets.
		TargetDenyList?: list.UniqueItems() & [...#BuildTargetType]

		// Usage type of module.
		Type?: "Runtime" | "RuntimeNoCommandlet" | "RuntimeAndProgram" | "CookedOnly" | "UncookedOnly" | "Developer" | "DeveloperTool" | "Editor" | "EditorNoCommandlet" | "EditorAndProgram" | "Program" | "ServerOnly" | "ClientOnly" | "ClientOnlyNoCommandlet" | "Max"
		...
	}

	// Descriptor for a plugin reference.
	#PluginReferenceDescriptor: {
		// Whether it should be enabled by default.
		Enabled!: bool

		// When true, empty SupportedTargetPlatforms and PlatformAllowList
		// are interpreted as 'no platforms' with the expectation that
		// explicit platforms will be added in plugin platform
		// extensions.
		HasExplicitPlatforms?: bool

		// Whether this plugin is optional, and the game should silently
		// ignore it not being present.
		Optional?: bool

		// Description of the plugin for users that do not have it
		// installed.
		Description?: string

		// URL for this plugin on the marketplace, if the user doesn't
		// have it installed.
		MarketplaceURL?: string

		// Name of the plugin.
		Name!: string

		// List of allowed platforms.
		PlatformAllowList?: list.UniqueItems() & [...string]

		// List of disallowed platforms.
		PlatformDenyList?: list.UniqueItems() & [...string]

		// List of allowed targets.
		TargetAllowList?: list.UniqueItems() & [...#BuildTargetType]

		// List of allowed target configurations.
		TargetConfigurationAllowList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed target configurations.
		TargetConfigurationDenyList?: list.UniqueItems() & [...#BuildConfiguration]

		// List of disallowed targets.
		TargetDenyList?: list.UniqueItems() & [...#BuildTargetType]
		...
	}
}
