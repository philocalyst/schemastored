// Bun.lock file
//
// Schema definition for Bun's `bun.lock` file (package manager
// lockfile). See https://bun.sh/docs/install/lockfile
package mypackage

import "list"

#Bun_lock: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bun-lock.json")

	// Specifies the version of the lockfile format. Currently only
	// sypporting 0 or 1.
	lockfileVersion!: (0 | 1) & int

	// Defines the project workspaces and their corresponding
	// packages.
	workspaces!: {
		{[=~".*"]: #BunLockFileWorkspacePackage}
		...
	}

	// Defines custom dependency resolutions for specific packages.
	overrides?: {
		{[=~".*"]: string}
		...
	}

	// Lists dependencies that have been patched to modify their
	// behavior.
	patchedDependencies?: {
		{[=~".*"]: string}
		...
	}

	// An array of dependencies explicitly marked as trusted.
	trustedDependencies?: [...string]

	// Contains information about all the packages used in the
	// project.
	packages!: {
		{[=~".*"]: #BunLockFilePackageArray}
		...
	}

	// Base information about a package, including dependencies and
	// peer relationships.
	#BunLockFileBasePackageInfo: {
		// A map of dependencies required by this package.
		dependencies?: {
			{[=~".*"]: string}
			...
		}

		// A map of development-only dependencies.
		devDependencies?: {
			{[=~".*"]: string}
			...
		}

		// A map of optional dependencies for this package.
		optionalDependencies?: {
			{[=~".*"]: string}
			...
		}

		// A map of peer dependencies for this package.
		peerDependencies?: {
			{[=~".*"]: string}
			...
		}

		// An array of optional peer dependencies.
		optionalPeers?: [...string]

		// Executable binaries provided by the package.
		bin?: matchN(1, [{
			{[=~".*"]: string}
			...
		}, string])

		// Directory where the package's binaries are located.
		binDir?: string
		...
	}

	// An array representing a package in the lockfile.
	#BunLockFilePackageArray: matchN(1, [list.MaxItems(4) & [string, string, #BunLockFilePackageInfo, string, ...] & [_, _, _, _, ...], list.MaxItems(2) & [string, #BunLockFilePackageInfo, ...] & [_, _, ...], list.MaxItems(1) & [string, ...] & [_, ...], list.MaxItems(3) & [string, #BunLockFilePackageInfo, string, ...] & [_, _, _, ...], list.MaxItems(2) & [string, close({
		// Executable binaries provided by the root package.
		bin?: matchN(1, [{
			{[=~".*"]: string}
			...
		}, string])

		// Directory where the root package's binaries are located.
		binDir?: string
	}), ...] & [_, _, ...]])

	#BunLockFilePackageInfo: matchN(2, [#BunLockFileBasePackageInfo, {
		// Specifies operating systems supported by this package.
		os?: matchN(>=1, [string, [...string]])

		// Specifies CPU architectures supported by this package.
		cpu?: matchN(>=1, [string, [...string]])

		// Indicates if the package is bundled.
		bundled?: true
		...
	}]) & {
		...
	}

	#BunLockFileWorkspacePackage: matchN(2, [#BunLockFileBasePackageInfo, {
		// The name of the workspace package.
		name?: string

		// The version of the workspace package.
		version?: string
		...
	}]) & {
		...
	}
	...
}
