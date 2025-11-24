// JSON schema for the .NET global configuration file
package mypackage

#Global: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/global.json")

	// Specify information about the SDK.
	sdk?: {
		// The version of the SDK to use.
		version?:         =~"^(?<major>0|[1-9]\\d*)\\.(?<minor>0|[1-9]\\d*)\\.(?<patch>0|[1-9]\\d*)(?:-(?<prerelease>(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+(?<buildmetadata>[0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"
		allowPrerelease?: bool

		// The roll-forward policy when selecting an SDK version, either
		// as a fallback to accommodate missing a specific SDK version or
		// as a directive to use a later version.
		rollForward?: "patch" | "feature" | "minor" | "major" | "latestPatch" | "latestFeature" | "latestMinor" | "latestMajor" | "disable"
		...
	}

	// Specify information related to testing
	test?: {
		// The test runner/platform used by 'dotnet test' command.
		runner?: "Microsoft.Testing.Platform" | "VSTest"
		...
	}
	...
}
