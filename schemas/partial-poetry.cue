package mypackage

import "net"

#Partial_poetry: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-poetry.json")

	// Whether Poetry operates in package mode or not.
	"package-mode"?: bool
	name?:           #."poetry-name"
	version?:        #."poetry-version"
	description?:    #."poetry-description"
	keywords?: [...string]

	// Homepage URL for the project.
	homepage?: net.AbsURL

	// Repository URL for the project.
	repository?: net.AbsURL

	// Documentation URL for the project.
	documentation?: net.AbsURL

	// License name.
	license?:     string
	authors?:     #."poetry-authors"
	maintainers?: #."poetry-maintainers"
	readme?: matchN(>=1, [string, [...string]])

	// A list of trove classifiers.
	classifiers?: [...string]

	// A list of packages to include in the final distribution.
	packages?: [...close({
		include!: #."poetry-include-path"

		// Where the source directory of the package resides.
		from?:   string
		format?: #."poetry-package-formats"

		// Where the package should be installed in the final
		// distribution.
		to?: string
	})]

	// A list of files and folders to include.
	include?: [...matchN(>=1, [#."poetry-include-path", close({
		path!:   #."poetry-include-path"
		format?: #."poetry-package-formats"
	})])]

	// A list of files and folders to exclude.
	exclude?: [...string]

	// This is a hash of package name (keys) and version constraints
	// (values) that are required to run this package.
	dependencies?: {
		python?: #."poetry-dependency"
		{[!~"^(python)$"]: #."poetry-dependency-any"}
	}

	// This is a hash of package name (keys) and version constraints
	// (values) that this package requires for developing it (testing
	// tools and such).
	"dev-dependencies"?: close({
		{[=~"^[a-zA-Z-_.0-9]+$"]: #."poetry-dependency-any"}
	})
	extras?: close({
		{[=~"^[a-zA-Z-_.0-9]+$"]: [...string]}
	})

	// This represents groups of dependencies
	group?: close({
		{[=~"^[a-zA-Z-_.0-9]+$"]: close({
			// Whether the dependency group is optional or not
			optional?: bool

			// The dependencies of this dependency group
			dependencies!: close({
				{[=~"^[a-zA-Z-_.0-9]+$"]: #."poetry-dependency-any"}
			})
		})
		}
	})
	build?: #."poetry-build-section"

	// A hash of scripts to be installed.
	scripts?: close({
		{[=~"^[a-zA-Z-_.0-9]+$"]: matchN(>=1, [#."poetry-script-legacy", #."poetry-script-table"])}
	})

	// A hash of hashes representing plugins
	plugins?: close({
		{[=~"^dotenv$"]: close({
			// Flag that prevents the plugin from loading the dotenv file.
			ignore?: string

			// Path to the dotenv file. It can be both absolute or relative.
			location?: string
		})
		}

		{[=~"^[a-zA-Z-_.0-9]+$"]: close({
			{[=~"^[a-zA-Z-_.0-9]+$"]: string}
		})
		}
	})
	urls?: close({
		{[=~"^.+$"]: string}
	})
	source?: [...matchN(>=1, [close({
		// The name of the source.
		name!:     "pypi"
		priority?: #."poetry-priority"
	}), close({
		// The name of the source.
		name!: matchN(0, ["pypi"]) & string

		// The url of the source.
		url!:      net.AbsURL
		priority?: #."poetry-priority"
	})])]

	// Pattern that matches `Name <email>` like 'King Arthur' or 'Miss
	// Islington &lt;miss-islington@python.org&gt;'.
	#: "poetry-author-pattern": =~"^(?:[- .,\\w\\d'’\"():&]+)(?: <(?:.+?)>)?"

	// List of authors that contributed to the package. This is
	// typically the main maintainers, not the full list.
	#: "poetry-authors": [...#."poetry-author-pattern"]

	// Build specific configurations.
	#: "poetry-build-config": close({
		// Generate and include a setup.py file in sdist.
		"generate-setup-file"?: bool
		script?:                #."poetry-build-script"
	})

	// The python script file used to build extensions.
	#: "poetry-build-script": string

	#: "poetry-build-section": matchN(>=1, [#."poetry-build-script", #."poetry-build-config"])

	#: "poetry-dependency": #."poetry-pep440-version"

	#: "poetry-dependency-any": matchN(>=1, [#."poetry-dependency", #."poetry-long-dependency", #."poetry-git-dependency", #."poetry-file-dependency", #."poetry-path-dependency", #."poetry-url-dependency", #."poetry-multiple-constraints-dependency"])

	// Short package description.
	#: "poetry-description": =~"""
		^[^
		]*$
		"""

	// A script that should be installed only if extras are activated.
	#: "poetry-extra-script-legacy": close({
		callable?: #."poetry-script-legacy"

		// The required extras for this script.
		extras?: [...string]
	})

	// Either a console entry point or a script file that'll be
	// included in the distribution package.
	#: "poetry-extra-scripts": close({
		// If type is file this is the relative path of the script file,
		// if console it is the module name.
		reference!: string

		// Value can be either file or console.
		type!: "file" | "console"

		// The required extras for this script. Only applicable if type is
		// console.
		extras?: [...string]
	})

	#: "poetry-file-dependency": close({
		// The path to the file.
		file!: string

		// The python versions for which the dependency should be
		// installed.
		python?: string

		// The platform(s) for which the dependency should be installed.
		platform?: string

		// The PEP 508 compliant environment markers for which the
		// dependency should be installed.
		markers?: string

		// Whether the dependency is optional or not.
		optional?: bool

		// The required extras for this dependency.
		extras?: [...string]
	})

	#: "poetry-git-dependency": close({
		// The url of the git repository.
		git!: matchN(>=1, [net.AbsURL, =~"^([A-Za-z0-9\\-]+@|https://|http://)[A-Za-z][A-Za-z0-9+.-]*(:|/)[A-Za-z0-9\\-\\.]+(/[A-Za-z0-9\\-_\\.]+)+\\.git$"])

		// The branch to checkout.
		branch?: string

		// The tag to checkout.
		tag?: string

		// The revision to checkout.
		rev?: string

		// The relative path to the directory where the package is
		// located.
		subdirectory?: string

		// The python versions for which the dependency should be
		// installed.
		python?: string

		// The platform(s) for which the dependency should be installed.
		platform?: string

		// The PEP 508 compliant environment markers for which the
		// dependency should be installed.
		markers?: string

		// Whether the dependency allows prereleases or not.
		"allow-prereleases"?: bool

		// Whether the dependency allows prereleases or not.
		"allows-prereleases"?: bool

		// Whether the dependency is optional or not.
		optional?: bool

		// The required extras for this dependency.
		extras?: [...string]

		// Whether to install the dependency in development mode.
		develop?: bool
	})

	// Path to file or directory to include.
	#: "poetry-include-path": string

	#: "poetry-long-dependency": close({
		version!: #."poetry-pep440-version"

		// The python versions for which the dependency should be
		// installed.
		python?: string

		// The platform(s) for which the dependency should be installed.
		platform?: string

		// The PEP 508 compliant environment markers for which the
		// dependency should be installed.
		markers?: string

		// Whether the dependency allows prereleases or not.
		"allow-prereleases"?: bool

		// Whether the dependency allows prereleases or not.
		"allows-prereleases"?: bool

		// Whether the dependency is optional or not.
		optional?: bool

		// The required extras for this dependency.
		extras?: [...string]

		// The exclusive source used to search for this dependency.
		source?: string
	})

	// List of maintainers, other than the original author(s), that
	// upkeep the package.
	#: "poetry-maintainers": [...#."poetry-author-pattern"]

	#: "poetry-multiple-constraints-dependency": [_, ...] & [...matchN(>=1, [#."poetry-dependency", #."poetry-long-dependency", #."poetry-git-dependency", #."poetry-file-dependency", #."poetry-path-dependency", #."poetry-url-dependency"])]

	// Package name.
	#: "poetry-name": string

	// A Python packaging format.
	#: "poetry-package-format": "sdist" | "wheel"

	// The format(s) for which the package must be included.
	#: "poetry-package-formats": matchN(>=1, [#."poetry-package-format", [...#."poetry-package-format"]])

	#: "poetry-path-dependency": close({
		// The path to the dependency.
		path!: string

		// The python versions for which the dependency should be
		// installed.
		python?: string

		// The platform(s) for which the dependency should be installed.
		platform?: string

		// The PEP 508 compliant environment markers for which the
		// dependency should be installed.
		markers?: string

		// Whether the dependency is optional or not.
		optional?: bool

		// The required extras for this dependency.
		extras?: [...string]

		// Whether to install the dependency in development mode.
		develop?: bool
	})

	// A version constraint. Validates against the PEP 440's version
	// pattern.
	#: "poetry-pep440-version": string

	#: "poetry-priority": "default" | "primary" | "secondary" | "supplemental" | "explicit"

	// A simple script pointing to a callable object.
	#: "poetry-script-legacy": string

	#: "poetry-script-table": matchN(>=1, [#."poetry-extra-script-legacy", #."poetry-extra-scripts"])

	#: "poetry-url-dependency": close({
		// The url to the file.
		url!: string

		// The python versions for which the dependency should be
		// installed.
		python?: string

		// The platform(s) for which the dependency should be installed.
		platform?: string

		// The PEP 508 compliant environment markers for which the
		// dependency should be installed.
		markers?: string

		// Whether the dependency is optional or not.
		optional?: bool

		// The required extras for this dependency.
		extras?: [...string]
	})

	// Version of the package. It should follow semantic versioning,
	// but it is not enforced.
	#: "poetry-version": string
	...
}
