// Unity Assembly Definition
//
// Defines an assembly in the Unity compilation pipeline
package mypackage

import (
	"list"
	"strings"
)

#Asmdef: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/asmdef.json")
	matchN(>=1, [{
		includePlatforms?: null | bool | number | string | [_, ...] | {
			...
		}
		excludePlatforms?: null | bool | number | string | list.MaxItems(0) | {
			...
		}
		...
	}, {
		includePlatforms?: null | bool | number | string | list.MaxItems(0) | {
			...
		}
		excludePlatforms?: null | bool | number | string | [_, ...] | {
			...
		}
		...
	}, {
		includePlatforms?: null | bool | number | string | list.MaxItems(0) | {
			...
		}
		excludePlatforms?: null | bool | number | string | list.MaxItems(0) | {
			...
		}
		...
	}]) & {
		// The name of the assembly being defined
		name!: strings.MinRunes(1)

		// The root namespace of the assembly. Requires Unity 2020.2
		rootNamespace?: string

		// A list of assembly names or assembly asset GUIDs to reference
		references?: list.UniqueItems() & [...strings.MinRunes(1)]
		includePlatforms?: #platformValues
		excludePlatforms?: #platformValues

		// Allow unsafe code
		allowUnsafeCode?: bool

		// When true, this assembly definition is automatically referenced
		// by predefined assemblies (Assembly-CSharp,
		// Assembly-CSharp-firstpass, etc.)
		autoReferenced?: bool

		// When true, no references to UnityEngine or UnityEditor will be
		// added to this assembly project
		noEngineReferences?: bool

		// When true, any references to precompiled assembly assets are
		// manually chosen. When false, all precompiled assembly assets
		// are automatically referenced
		overrideReferences?: bool

		// A list of precompiled assembly assets that will be referenced.
		// Only valid when overrideReferences is true
		precompiledReferences?: list.UniqueItems()

		// A list of the C# compiler define symbols that must evaluate to
		// true in order for the assembly to be compiled or referenced.
		// Absence of a symbol can be checked with a bang symbol
		// (!DEFINE)
		defineConstraints?: list.UniqueItems()

		// Additional optional Unity features to reference
		optionalUnityReferences?: list.UniqueItems() & [..."TestAssemblies"]

		// A set of expressions that will define a symbol in the C#
		// project if a package or module version matches the given
		// expression
		versionDefines?: list.UniqueItems() & [...{
			// The package or module that will provide the version to be
			// checked in the expression
			name!: string

			// The semantic version range of the chosen package or module
			expression!: string

			// The name of the define that is added to the project file when
			// expression evaluates to true
			define!: string
			...
		}]
		...
	}

	#platformValues: list.UniqueItems() & [..."Android" | "Editor" | "iOS" | "LinuxStandalone32" | "LinuxStandalone64" | "LinuxStandaloneUniversal" | "Lumin" | "macOSStandalone" | "Nintendo3DS" | "PS4" | "PSVita" | "Stadia" | "Switch" | "tvOS" | "WSA" | "WebGL" | "WindowsStandalone32" | "WindowsStandalone64" | "XboxOne"]
}
