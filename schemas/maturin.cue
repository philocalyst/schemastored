// ToolMaturin
//
// The `[tool.maturin]` section of a pyproject.toml
package mypackage

#Maturin: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/maturin.json")

	// Activate all available features
	"all-features"?: null | bool

	// Audit wheel mode
	auditwheel?: matchN(>=1, [#AuditWheelMode, null])

	// Bindings type
	bindings?: null | string

	// Platform compatibility
	compatibility?: matchN(>=1, [#PlatformTag, null])

	// Override a configuration value (unstable)
	config?: null | [...string]

	// Path to the wheel directory, defaults to `<module_name>.data`
	data?: null | string

	// Exclude files matching the given glob pattern(s)
	exclude?: null | [...#GlobPattern]

	// Space or comma separated list of features to activate
	features?: null | [...string]

	// Require Cargo.lock and cache are up to date
	frozen?: null | bool

	// Include files matching the given glob pattern(s)
	include?: null | [...#GlobPattern]

	// Require Cargo.lock is up to date
	locked?: null | bool

	// Path to Cargo.toml
	"manifest-path"?: null | string

	// Module name, accepts setuptools style import name like
	// `foo.bar`
	"module-name"?: null | string

	// Do not activate the `default` feature
	"no-default-features"?: null | bool

	// Build artifacts with the specified Cargo profile
	profile?: null | string

	// Python packages to include
	"python-packages"?: null | [...string]

	// The directory with python module, contains
	// `<module_name>/__init__.py`
	"python-source"?: null | string

	// Additional rustc arguments
	"rustc-args"?: null | [...string]

	// Source distribution generator
	"sdist-generator"?: #SdistGenerator

	// Skip audit wheel
	"skip-auditwheel"?: bool

	// Strip the final binary
	strip?: bool

	// Target configuration
	target?: [string]: #TargetConfig

	// Cargo compile targets
	targets?: null | [...#CargoTarget]

	// Unstable (nightly-only) flags to Cargo, see 'cargo -Z help' for
	// details
	"unstable-flags"?: null | [...string]

	// Auditwheel mode
	#AuditWheelMode: matchN(1, ["repair", "check", "skip"])

	// Supported cargo crate types
	#CargoCrateType: matchN(1, ["bin", "cdylib", "dylib", "lib", "rlib", "staticlib"])

	// Cargo compile target
	#CargoTarget: {
		// Kind of target ("bin", "cdylib")
		kind?: matchN(>=1, [#CargoCrateType, null])

		// Name as given in the `Cargo.toml` or generated from the file
		// name
		name!: string
		...
	}

	// The target format for the include or exclude [GlobPattern].
	//
	// See [Formats].
	#Format: matchN(1, ["sdist", "wheel"])

	// A single [Format] or multiple [Format] values for a
	// [GlobPattern].
	#Formats: matchN(>=1, [#Format, [...#Format]])

	// A glob pattern for the include and exclude configuration.
	//
	// See [PyProjectToml::include] and [PyProject::exclude].
	//
	// Based on
	// <https://python-poetry.org/docs/pyproject/#include-and-exclude>.
	#GlobPattern: matchN(>=1, [string, {
		// One or more [Format] values
		format!: #Formats

		// A glob
		path!: string
		...
	}])

	// Decides how to handle manylinux and musllinux compliance
	#PlatformTag: matchN(1, [close({
		Manylinux!: {
			// GLIBC version major
			x!: int & >=0.0

			// GLIBC version minor
			y!: int & >=0.0
			...
		}
	}), close({
		Musllinux!: {
			// musl libc version major
			x!: int & >=0.0

			// musl libc version minor
			y!: int & >=0.0
			...
		}
	}), "Linux"])

	// Source distribution generator
	#SdistGenerator: matchN(1, ["cargo", "git"])

	// Target configuration
	#TargetConfig: {
		// macOS deployment target version
		"macos-deployment-target"?: null | string
		...
	}
	...
}
