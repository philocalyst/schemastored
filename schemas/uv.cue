// CombinedOptions
//
// Metadata and configuration for uv.
package mypackage

import "net"

#Uv: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/uv.json")

	// Allow insecure connections to host.
	//
	// Expects to receive either a hostname (e.g., `localhost`), a
	// host-port pair (e.g., `localhost:8080`), or a URL (e.g.,
	// `https://localhost`).
	//
	// WARNING: Hosts included in this list will not be verified
	// against the system's certificate store. Only use
	// `--allow-insecure-host` in a secure network with verified
	// sources, as it bypasses SSL verification and could expose you
	// to MITM attacks.
	"allow-insecure-host"?: null | [...#TrustedHost]

	// Path to the cache directory.
	//
	// Defaults to `$HOME/Library/Caches/uv` on macOS,
	// `$XDG_CACHE_HOME/uv` or `$HOME/.cache/uv` on Linux, and
	// `%LOCALAPPDATA%\uv\cache` on Windows.
	"cache-dir"?: null | string

	// The keys to consider when caching builds for the project.
	//
	// Cache keys enable you to specify the files or directories that
	// should trigger a rebuild when modified. By default, uv will
	// rebuild a project whenever the `pyproject.toml`, `setup.py`,
	// or `setup.cfg` files in the project directory are modified,
	// i.e.:
	//
	// ```toml cache-keys = [{ file = "pyproject.toml" }, { file =
	// "setup.py" }, { file = "setup.cfg" }] ```
	//
	// As an example: if a project uses dynamic metadata to read its
	// dependencies from a `requirements.txt` file, you can specify
	// `cache-keys = [{ file = "requirements.txt" }, { file =
	// "pyproject.toml" }]` to ensure that the project is rebuilt
	// whenever the `requirements.txt` file is modified (in addition
	// to watching the `pyproject.toml`).
	//
	// Globs are supported, following the syntax of the
	// [`glob`](https://docs.rs/glob/0.3.1/glob/struct.Pattern.html)
	// crate. For example, to invalidate the cache whenever a `.toml`
	// file in the project directory or any of its subdirectories is
	// modified, you can specify `cache-keys = [{ file = "**/*.toml"
	// }]`. Note that the use of globs can be expensive, as uv may
	// need to walk the filesystem to determine whether any files
	// have changed.
	//
	// Cache keys can also include version control information. For
	// example, if a project uses `setuptools_scm` to read its
	// version from a Git commit, you can specify `cache-keys = [{
	// git = { commit = true }, { file = "pyproject.toml" }]` to
	// include the current Git commit hash in the cache key (in
	// addition to the `pyproject.toml`). Git tags are also supported
	// via `cache-keys = [{ git = { commit = true, tags = true } }]`.
	//
	// Cache keys can also include environment variables. For example,
	// if a project relies on `MACOSX_DEPLOYMENT_TARGET` or other
	// environment variables to determine its behavior, you can
	// specify `cache-keys = [{ env = "MACOSX_DEPLOYMENT_TARGET" }]`
	// to invalidate the cache whenever the environment variable
	// changes.
	//
	// Cache keys only affect the project defined by the
	// `pyproject.toml` in which they're specified (as opposed to,
	// e.g., affecting all members in a workspace), and all paths and
	// globs are interpreted as relative to the project directory.
	"cache-keys"?: null | [...#CacheKey]

	// Check an index URL for existing files to skip duplicate
	// uploads.
	//
	// This option allows retrying publishing that failed after only
	// some, but not all files have been uploaded, and handles error
	// due to parallel uploads of the same file.
	//
	// Before uploading, the index is checked. If the exact same file
	// already exists in the index, the file will not be uploaded. If
	// an error occurred during the upload, the index is checked
	// again, to handle cases where the identical file was uploaded
	// twice in parallel.
	//
	// The exact behavior will vary based on the index. When uploading
	// to PyPI, uploading the same file succeeds even without
	// `--check-url`, while most other indexes error.
	//
	// The index must provide one of the supported hashes (SHA-256,
	// SHA-384, or SHA-512).
	"check-url"?: matchN(>=1, [#IndexUrl, null])

	// Compile Python files to bytecode after installation.
	//
	// By default, uv does not compile Python (`.py`) files to
	// bytecode (`__pycache__/*.pyc`); instead, compilation is
	// performed lazily the first time a module is imported. For
	// use-cases in which start time is critical, such as CLI
	// applications and Docker containers, this option can be enabled
	// to trade longer installation times for faster start times.
	//
	// When enabled, uv will process the entire site-packages
	// directory (including packages that are not being modified by
	// the current operation) for consistency. Like pip, it will also
	// ignore errors.
	"compile-bytecode"?: null | bool

	// The maximum number of source distributions that uv will build
	// concurrently at any given time.
	//
	// Defaults to the number of available CPU cores.
	"concurrent-builds"?: null | int & >=1.0

	// The maximum number of in-flight concurrent downloads that uv
	// will perform at any given time.
	"concurrent-downloads"?: null | int & >=1.0

	// The number of threads used when installing and unzipping
	// packages.
	//
	// Defaults to the number of available CPU cores.
	"concurrent-installs"?: null | int & >=1.0

	// Settings to pass to the [PEP
	// 517](https://peps.python.org/pep-0517/) build backend,
	// specified as `KEY=VALUE` pairs.
	"config-settings"?: matchN(>=1, [#ConfigSettings, null])

	// A list of sets of conflicting groups or extras.
	conflicts?: matchN(>=1, [#SchemaConflicts, null])

	// PEP 508-style requirements, e.g., `ruff==0.5.0`, or `ruff @
	// https://...`.
	"constraint-dependencies"?: null | [...string]

	// The list of `dependency-groups` to install by default.
	"default-groups"?: matchN(>=1, [[...#GroupName], "all", null])

	// Pre-defined static metadata for dependencies of the project
	// (direct or transitive). When provided, enables the resolver to
	// use the specified metadata instead of querying the registry or
	// building the relevant package from source.
	//
	// Metadata should be provided in adherence with the [Metadata
	// 2.3](https://packaging.python.org/en/latest/specifications/core-metadata/)
	// standard, though only the following fields are respected:
	//
	// - `name`: The name of the package. - (Optional) `version`: The
	// version of the package. If omitted, the metadata will be
	// applied to all versions of the package. - (Optional)
	// `requires-dist`: The dependencies of the package (e.g.,
	// `werkzeug>=0.14`). - (Optional) `requires-python`: The Python
	// version required by the package (e.g., `>=3.10`). - (Optional)
	// `provides-extras`: The extras provided by the package.
	"dependency-metadata"?: null | [...#StaticMetadata]

	// PEP 508-style requirements, e.g., `ruff==0.5.0`, or `ruff @
	// https://...`.
	"dev-dependencies"?: null | [...string]

	// A list of environment markers, e.g., `python_version >= '3.6'`.
	environments?: null | [...string]

	// Limit candidate packages to those that were uploaded prior to
	// the given date.
	//
	// Accepts both [RFC
	// 3339](https://www.rfc-editor.org/rfc/rfc3339.html) timestamps
	// (e.g., `2006-12-02T02:07:43Z`) and local dates in the same
	// format (e.g., `2006-12-02`) in your system's configured time
	// zone.
	"exclude-newer"?: matchN(>=1, [#ExcludeNewer, null])

	// Extra URLs of package indexes to use, in addition to
	// `--index-url`.
	//
	// Accepts either a repository compliant with [PEP
	// 503](https://peps.python.org/pep-0503/) (the simple repository
	// API), or a local directory laid out in the same format.
	//
	// All indexes provided via this flag take priority over the index
	// specified by [`index_url`](#index-url) or [`index`](#index)
	// with `default = true`. When multiple indexes are provided,
	// earlier values take priority.
	//
	// To control uv's resolution strategy when multiple indexes are
	// present, see [`index_strategy`](#index-strategy).
	//
	// (Deprecated: use `index` instead.)
	"extra-index-url"?: null | [...#IndexUrl]

	// Locations to search for candidate distributions, in addition to
	// those found in the registry indexes.
	//
	// If a path, the target must be a directory that contains
	// packages as wheel files (`.whl`) or source distributions
	// (e.g., `.tar.gz` or `.zip`) at the top level.
	//
	// If a URL, the page must contain a flat list of links to package
	// files adhering to the formats described above.
	"find-links"?: null | [...#IndexUrl]

	// The strategy to use when selecting multiple versions of a given
	// package across Python versions and platforms.
	//
	// By default, uv will optimize for selecting the latest version
	// of each package for each supported Python version
	// (`requires-python`), while minimizing the number of selected
	// versions across platforms.
	//
	// Under `fewest`, uv will minimize the number of selected
	// versions for each package, preferring older versions that are
	// compatible with a wider range of supported Python versions or
	// platforms.
	"fork-strategy"?: matchN(>=1, [#ForkStrategy, null])

	// The indexes to use when resolving dependencies.
	//
	// Accepts either a repository compliant with [PEP
	// 503](https://peps.python.org/pep-0503/) (the simple repository
	// API), or a local directory laid out in the same format.
	//
	// Indexes are considered in the order in which they're defined,
	// such that the first-defined index has the highest priority.
	// Further, the indexes provided by this setting are given higher
	// priority than any indexes specified via
	// [`index_url`](#index-url) or
	// [`extra_index_url`](#extra-index-url). uv will only consider
	// the first index that contains a given package, unless an
	// alternative [index strategy](#index-strategy) is specified.
	//
	// If an index is marked as `explicit = true`, it will be used
	// exclusively for the dependencies that select it explicitly via
	// `[tool.uv.sources]`, as in:
	//
	// ```toml [[tool.uv.index]] name = "pytorch" url =
	// "https://download.pytorch.org/whl/cu121" explicit = true
	//
	// [tool.uv.sources] torch = { index = "pytorch" } ```
	//
	// If an index is marked as `default = true`, it will be moved to
	// the end of the prioritized list, such that it is given the
	// lowest priority when resolving packages. Additionally, marking
	// an index as default will disable the PyPI default index.
	index?: null | [...#Index]

	// The strategy to use when resolving against multiple index URLs.
	//
	// By default, uv will stop at the first index on which a given
	// package is available, and limit resolutions to those present
	// on that first index (`first-index`). This prevents "dependency
	// confusion" attacks, whereby an attacker can upload a malicious
	// package under the same name to an alternate index.
	"index-strategy"?: matchN(>=1, [#IndexStrategy, null])

	// The URL of the Python package index (by default:
	// <https://pypi.org/simple>).
	//
	// Accepts either a repository compliant with [PEP
	// 503](https://peps.python.org/pep-0503/) (the simple repository
	// API), or a local directory laid out in the same format.
	//
	// The index provided by this setting is given lower priority than
	// any indexes specified via
	// [`extra_index_url`](#extra-index-url) or [`index`](#index).
	//
	// (Deprecated: use `index` instead.)
	"index-url"?: matchN(>=1, [#IndexUrl, null])

	// Attempt to use `keyring` for authentication for index URLs.
	//
	// At present, only `--keyring-provider subprocess` is supported,
	// which configures uv to use the `keyring` CLI to handle
	// authentication.
	"keyring-provider"?: matchN(>=1, [#KeyringProviderType, null])

	// The method to use when installing packages from the global
	// cache.
	//
	// Defaults to `clone` (also known as Copy-on-Write) on macOS, and
	// `hardlink` on Linux and Windows.
	"link-mode"?: matchN(>=1, [#LinkMode, null])

	// Whether the project is managed by uv. If `false`, uv will
	// ignore the project when `uv run` is invoked.
	managed?: null | bool

	// Whether to load TLS certificates from the platform's native
	// certificate store.
	//
	// By default, uv loads certificates from the bundled
	// `webpki-roots` crate. The `webpki-roots` are a reliable set of
	// trust roots from Mozilla, and including them in uv improves
	// portability and performance (especially on macOS).
	//
	// However, in some cases, you may want to use the platform's
	// native certificate store, especially if you're relying on a
	// corporate trust root (e.g., for a mandatory proxy) that's
	// included in your system's certificate store.
	"native-tls"?: null | bool

	// Don't install pre-built wheels.
	//
	// The given packages will be built and installed from source. The
	// resolver will still use pre-built wheels to extract package
	// metadata, if available.
	"no-binary"?: null | bool

	// Don't install pre-built wheels for a specific package.
	"no-binary-package"?: null | [...#PackageName]

	// Don't build source distributions.
	//
	// When enabled, resolving will not run arbitrary Python code. The
	// cached wheels of already-built source distributions will be
	// reused, but operations that require building distributions
	// will exit with an error.
	"no-build"?: null | bool

	// Disable isolation when building source distributions.
	//
	// Assumes that build dependencies specified by [PEP
	// 518](https://peps.python.org/pep-0518/) are already installed.
	"no-build-isolation"?: null | bool

	// Disable isolation when building source distributions for a
	// specific package.
	//
	// Assumes that the packages' build dependencies specified by [PEP
	// 518](https://peps.python.org/pep-0518/) are already installed.
	"no-build-isolation-package"?: null | [...#PackageName]

	// Don't build source distributions for a specific package.
	"no-build-package"?: null | [...#PackageName]

	// Avoid reading from or writing to the cache, instead using a
	// temporary directory for the duration of the operation.
	"no-cache"?: null | bool

	// Ignore all registry indexes (e.g., PyPI), instead relying on
	// direct URL dependencies and those provided via `--find-links`.
	"no-index"?: null | bool

	// Ignore the `tool.uv.sources` table when resolving dependencies.
	// Used to lock against the standards-compliant, publishable
	// package metadata, as opposed to using any local or Git
	// sources.
	"no-sources"?: null | bool

	// Disable network access, relying only on locally cached data and
	// locally available files.
	offline?: null | bool

	// PEP 508-style requirements, e.g., `ruff==0.5.0`, or `ruff @
	// https://...`.
	"override-dependencies"?: null | [...string]

	// Whether the project should be considered a Python package, or a
	// non-package ("virtual") project.
	//
	// Packages are built and installed into the virtual environment
	// in editable mode and thus require a build backend, while
	// virtual projects are _not_ built or installed; instead, only
	// their dependencies are included in the virtual environment.
	//
	// Creating a package requires that a `build-system` is present in
	// the `pyproject.toml`, and that the project adheres to a
	// structure that adheres to the build backend's expectations
	// (e.g., a `src` layout).
	package?: null | bool
	pip?: matchN(>=1, [#PipOptions, null])

	// The strategy to use when considering pre-release versions.
	//
	// By default, uv will accept pre-releases for packages that
	// _only_ publish pre-releases, along with first-party
	// requirements that contain an explicit pre-release marker in
	// the declared specifiers (`if-necessary-or-explicit`).
	prerelease?: matchN(>=1, [#PrereleaseMode, null])

	// Whether to enable experimental, preview features.
	preview?: null | bool

	// The URL for publishing packages to the Python package index (by
	// default: <https://upload.pypi.org/legacy/>).
	"publish-url"?: null | net.AbsURL

	// Mirror URL to use for downloading managed PyPy installations.
	//
	// By default, managed PyPy installations are downloaded from
	// [downloads.python.org](https://downloads.python.org/). This
	// variable can be set to a mirror URL to use a different source
	// for PyPy installations. The provided URL will replace
	// `https://downloads.python.org/pypy` in, e.g.,
	// `https://downloads.python.org/pypy/pypy3.8-v7.3.7-osx64.tar.bz2`.
	//
	// Distributions can be read from a local directory by using the
	// `file://` URL scheme.
	"pypy-install-mirror"?: null | string

	// Whether to allow Python downloads.
	"python-downloads"?: matchN(>=1, [#PythonDownloads, null])

	// Mirror URL for downloading managed Python installations.
	//
	// By default, managed Python installations are downloaded from
	// [`python-build-standalone`](https://github.com/astral-sh/python-build-standalone).
	// This variable can be set to a mirror URL to use a different
	// source for Python installations. The provided URL will replace
	// `https://github.com/astral-sh/python-build-standalone/releases/download`
	// in, e.g.,
	// `https://github.com/astral-sh/python-build-standalone/releases/download/20240713/cpython-3.12.4%2B20240713-aarch64-apple-darwin-install_only.tar.gz`.
	//
	// Distributions can be read from a local directory by using the
	// `file://` URL scheme.
	"python-install-mirror"?: null | string

	// Whether to prefer using Python installations that are already
	// present on the system, or those that are downloaded and
	// installed by uv.
	"python-preference"?: matchN(>=1, [#PythonPreference, null])

	// Reinstall all packages, regardless of whether they're already
	// installed. Implies `refresh`.
	reinstall?: null | bool

	// Reinstall a specific package, regardless of whether it's
	// already installed. Implies `refresh-package`.
	"reinstall-package"?: null | [...#PackageName]

	// Enforce a requirement on the version of uv.
	//
	// If the version of uv does not meet the requirement at runtime,
	// uv will exit with an error.
	//
	// Accepts a [PEP 440](https://peps.python.org/pep-0440/)
	// specifier, like `==0.5.0` or `>=0.5.0`.
	"required-version"?: matchN(>=1, [#RequiredVersion, null])

	// The strategy to use when selecting between the different
	// compatible versions for a given package requirement.
	//
	// By default, uv will use the latest compatible version of each
	// package (`highest`).
	resolution?: matchN(>=1, [#ResolutionMode, null])

	// The sources to use when resolving dependencies.
	//
	// `tool.uv.sources` enriches the dependency metadata with
	// additional sources, incorporated during development. A
	// dependency source can be a Git repository, a URL, a local
	// path, or an alternative registry.
	//
	// See
	// [Dependencies](https://docs.astral.sh/uv/concepts/projects/dependencies/)
	// for more.
	sources?: matchN(>=1, [#ToolUvSources, null])

	// Configure trusted publishing via GitHub Actions.
	//
	// By default, uv checks for trusted publishing when running in
	// GitHub Actions, but ignores it if it isn't configured or the
	// workflow doesn't have enough permissions (e.g., a pull request
	// from a fork).
	"trusted-publishing"?: matchN(>=1, [#TrustedPublishing, null])

	// Allow package upgrades, ignoring pinned versions in any
	// existing output file.
	upgrade?: null | bool

	// Allow upgrades for a specific package, ignoring pinned versions
	// in any existing output file.
	//
	// Accepts both standalone package names (`ruff`) and version
	// specifiers (`ruff<0.5.0`).
	"upgrade-package"?: null | [...#Requirement]

	// The workspace definition for the project, if any.
	workspace?: matchN(>=1, [#ToolUvWorkspace, null])

	// Indicate the style of annotation comments, used to indicate the
	// dependencies that requested each package.
	#AnnotationStyle: matchN(1, ["line", "split"])

	#CacheKey: matchN(>=1, [string, close({
		file!: string
	}), close({
		git!: #GitPattern
	}), close({
		env!: string
	})])

	#ConfigSettingValue: matchN(1, [string, [...string]])

	// Settings to pass to a PEP 517 build backend, structured as a
	// map from (string) key to string or list of strings.
	//
	// See: <https://peps.python.org/pep-0517/#config-settings>
	#ConfigSettings: [string]: #ConfigSettingValue

	// Exclude distributions uploaded after the given timestamp.
	//
	// Accepts both RFC 3339 timestamps (e.g., `2006-12-02T02:07:43Z`)
	// and local dates in the same format (e.g., `2006-12-02`).
	#ExcludeNewer: =~"^\\d{4}-\\d{2}-\\d{2}(T\\d{2}:\\d{2}:\\d{2}(Z|[+-]\\d{2}:\\d{2}))?$"

	// The normalized name of an extra dependency.
	//
	// Converts the name to lowercase and collapses runs of `-`, `_`,
	// and `.` down to a single `-`. For example, `---`, `.`, and
	// `__` are all converted to a single `-`.
	//
	// See: - <https://peps.python.org/pep-0685/#specification/> -
	// <https://packaging.python.org/en/latest/specifications/name-normalization/>
	#ExtraName: string

	#ForkStrategy: matchN(1, ["fewest", "requires-python"])

	#GitPattern: matchN(>=1, [bool, #GitSet])

	#GitSet: close({
		commit?: null | bool
		tags?:   null | bool
	})

	// The normalized name of a dependency group.
	//
	// See: - <https://peps.python.org/pep-0735/> -
	// <https://packaging.python.org/en/latest/specifications/name-normalization/>
	#GroupName: string

	#Index: {
		// Mark the index as the default index.
		//
		// By default, uv uses PyPI as the default index, such that even
		// if additional indexes are defined via `[[tool.uv.index]]`,
		// PyPI will still be used as a fallback for packages that aren't
		// found elsewhere. To disable the PyPI default, set `default =
		// true` on at least one other index.
		//
		// Marking an index as default will move it to the front of the
		// list of indexes, such that it is given the highest priority
		// when resolving packages.
		default?: bool

		// Mark the index as explicit.
		//
		// Explicit indexes will _only_ be used when explicitly requested
		// via a `[tool.uv.sources]` definition, as in:
		//
		// ```toml [[tool.uv.index]] name = "pytorch" url =
		// "https://download.pytorch.org/whl/cu121" explicit = true
		//
		// [tool.uv.sources] torch = { index = "pytorch" } ```
		explicit?: bool

		// The name of the index.
		//
		// Index names can be used to reference indexes elsewhere in the
		// configuration. For example, you can pin a package to a
		// specific index by name:
		//
		// ```toml [[tool.uv.index]] name = "pytorch" url =
		// "https://download.pytorch.org/whl/cu121"
		//
		// [tool.uv.sources] torch = { index = "pytorch" } ```
		name?: matchN(>=1, [#IndexName, null])

		// The URL of the upload endpoint.
		//
		// When using `uv publish --index <name>`, this URL is used for
		// publishing.
		//
		// A configuration for the default index PyPI would look as
		// follows:
		//
		// ```toml [[tool.uv.index]] name = "pypi" url =
		// "https://pypi.org/simple" publish-url =
		// "https://upload.pypi.org/legacy/" ```
		"publish-url"?: null | net.AbsURL

		// The URL of the index.
		//
		// Expects to receive a URL (e.g., `https://pypi.org/simple`) or a
		// local path.
		url!: #IndexUrl
		...
	}

	// The normalized name of an index.
	//
	// Index names may contain letters, digits, hyphens, underscores,
	// and periods, and must be ASCII.
	#IndexName: string

	#IndexStrategy: matchN(1, ["first-index", "unsafe-first-match", "unsafe-best-match"])

	// The URL of an index to use for fetching packages (e.g.,
	// `https://pypi.org/simple`).
	#IndexUrl: string

	// Keyring provider type to use for credential lookup.
	#KeyringProviderType: matchN(1, ["disabled", "subprocess"])

	#LinkMode: matchN(1, ["clone", "copy", "hardlink", "symlink"])

	// A PEP 508-compliant marker expression, e.g., `sys_platform ==
	// 'Darwin'`
	#MarkerTree: string

	// The normalized name of a package.
	//
	// Converts the name to lowercase and collapses runs of `-`, `_`,
	// and `.` down to a single `-`. For example, `---`, `.`, and
	// `__` are all converted to a single `-`.
	//
	// See:
	// <https://packaging.python.org/en/latest/specifications/name-normalization/>
	#PackageName: string

	// The name of a package, or `:all:` or `:none:` to select or omit
	// all packages, respectively.
	#PackageNameSpecifier: =~"^(:none:|:all:|([a-zA-Z0-9]|[a-zA-Z0-9][a-zA-Z0-9._-]*[a-zA-Z0-9]))$"

	// Settings that are specific to the `uv pip` command-line
	// interface.
	//
	// These values will be ignored when running commands outside the
	// `uv pip` namespace (e.g., `uv lock`, `uvx`).
	#PipOptions: close({
		// Include all optional dependencies.
		//
		// Only applies to `pyproject.toml`, `setup.py`, and `setup.cfg`
		// sources.
		"all-extras"?: null | bool

		// Allow `uv pip sync` with empty requirements, which will clear
		// the environment of all packages.
		"allow-empty-requirements"?: null | bool

		// The style of the annotation comments included in the output
		// file, used to indicate the source of each package.
		"annotation-style"?: matchN(>=1, [#AnnotationStyle, null])

		// Allow uv to modify an `EXTERNALLY-MANAGED` Python installation.
		//
		// WARNING: `--break-system-packages` is intended for use in
		// continuous integration (CI) environments, when installing into
		// Python installations that are managed by an external package
		// manager, like `apt`. It should be used with caution, as such
		// Python installations explicitly recommend against
		// modifications by other package managers (like uv or pip).
		"break-system-packages"?: null | bool

		// Compile Python files to bytecode after installation.
		//
		// By default, uv does not compile Python (`.py`) files to
		// bytecode (`__pycache__/*.pyc`); instead, compilation is
		// performed lazily the first time a module is imported. For
		// use-cases in which start time is critical, such as CLI
		// applications and Docker containers, this option can be enabled
		// to trade longer installation times for faster start times.
		//
		// When enabled, uv will process the entire site-packages
		// directory (including packages that are not being modified by
		// the current operation) for consistency. Like pip, it will also
		// ignore errors.
		"compile-bytecode"?: null | bool

		// Settings to pass to the [PEP
		// 517](https://peps.python.org/pep-0517/) build backend,
		// specified as `KEY=VALUE` pairs.
		"config-settings"?: matchN(>=1, [#ConfigSettings, null])

		// The header comment to include at the top of the output file
		// generated by `uv pip compile`.
		//
		// Used to reflect custom build scripts and commands that wrap `uv
		// pip compile`.
		"custom-compile-command"?: null | string

		// Pre-defined static metadata for dependencies of the project
		// (direct or transitive). When provided, enables the resolver to
		// use the specified metadata instead of querying the registry or
		// building the relevant package from source.
		//
		// Metadata should be provided in adherence with the [Metadata
		// 2.3](https://packaging.python.org/en/latest/specifications/core-metadata/)
		// standard, though only the following fields are respected:
		//
		// - `name`: The name of the package. - (Optional) `version`: The
		// version of the package. If omitted, the metadata will be
		// applied to all versions of the package. - (Optional)
		// `requires-dist`: The dependencies of the package (e.g.,
		// `werkzeug>=0.14`). - (Optional) `requires-python`: The Python
		// version required by the package (e.g., `>=3.10`). - (Optional)
		// `provides-extras`: The extras provided by the package.
		"dependency-metadata"?: null | [...#StaticMetadata]

		// Include `--no-binary` and `--only-binary` entries in the output
		// file generated by `uv pip compile`.
		"emit-build-options"?: null | bool

		// Include `--find-links` entries in the output file generated by
		// `uv pip compile`.
		"emit-find-links"?: null | bool

		// Include comment annotations indicating the index used to
		// resolve each package (e.g., `# from https://pypi.org/simple`).
		"emit-index-annotation"?: null | bool

		// Include `--index-url` and `--extra-index-url` entries in the
		// output file generated by `uv pip compile`.
		"emit-index-url"?: null | bool

		// Whether to emit a marker string indicating the conditions under
		// which the set of pinned dependencies is valid.
		//
		// The pinned dependencies may be valid even when the marker
		// expression is false, but when the expression is true, the
		// requirements are known to be correct.
		"emit-marker-expression"?: null | bool

		// Limit candidate packages to those that were uploaded prior to a
		// given point in time.
		//
		// Accepts a superset of [RFC
		// 3339](https://www.rfc-editor.org/rfc/rfc3339.html) (e.g.,
		// `2006-12-02T02:07:43Z`). A full timestamp is required to
		// ensure that the resolver will behave consistently across
		// timezones.
		"exclude-newer"?: matchN(>=1, [#ExcludeNewer, null])

		// Include optional dependencies from the specified extra; may be
		// provided more than once.
		//
		// Only applies to `pyproject.toml`, `setup.py`, and `setup.cfg`
		// sources.
		extra?: null | [...#ExtraName]

		// Extra URLs of package indexes to use, in addition to
		// `--index-url`.
		//
		// Accepts either a repository compliant with [PEP
		// 503](https://peps.python.org/pep-0503/) (the simple repository
		// API), or a local directory laid out in the same format.
		//
		// All indexes provided via this flag take priority over the index
		// specified by [`index_url`](#index-url). When multiple indexes
		// are provided, earlier values take priority.
		//
		// To control uv's resolution strategy when multiple indexes are
		// present, see [`index_strategy`](#index-strategy).
		"extra-index-url"?: null | [...#IndexUrl]

		// Locations to search for candidate distributions, in addition to
		// those found in the registry indexes.
		//
		// If a path, the target must be a directory that contains
		// packages as wheel files (`.whl`) or source distributions
		// (e.g., `.tar.gz` or `.zip`) at the top level.
		//
		// If a URL, the page must contain a flat list of links to package
		// files adhering to the formats described above.
		"find-links"?: null | [...#IndexUrl]

		// The strategy to use when selecting multiple versions of a given
		// package across Python versions and platforms.
		//
		// By default, uv will optimize for selecting the latest version
		// of each package for each supported Python version
		// (`requires-python`), while minimizing the number of selected
		// versions across platforms.
		//
		// Under `fewest`, uv will minimize the number of selected
		// versions for each package, preferring older versions that are
		// compatible with a wider range of supported Python versions or
		// platforms.
		"fork-strategy"?: matchN(>=1, [#ForkStrategy, null])

		// Include distribution hashes in the output file.
		"generate-hashes"?: null | bool

		// The strategy to use when resolving against multiple index URLs.
		//
		// By default, uv will stop at the first index on which a given
		// package is available, and limit resolutions to those present
		// on that first index (`first-index`). This prevents "dependency
		// confusion" attacks, whereby an attacker can upload a malicious
		// package under the same name to an alternate index.
		"index-strategy"?: matchN(>=1, [#IndexStrategy, null])

		// The URL of the Python package index (by default:
		// <https://pypi.org/simple>).
		//
		// Accepts either a repository compliant with [PEP
		// 503](https://peps.python.org/pep-0503/) (the simple repository
		// API), or a local directory laid out in the same format.
		//
		// The index provided by this setting is given lower priority than
		// any indexes specified via
		// [`extra_index_url`](#extra-index-url).
		"index-url"?: matchN(>=1, [#IndexUrl, null])

		// Attempt to use `keyring` for authentication for index URLs.
		//
		// At present, only `--keyring-provider subprocess` is supported,
		// which configures uv to use the `keyring` CLI to handle
		// authentication.
		"keyring-provider"?: matchN(>=1, [#KeyringProviderType, null])

		// The method to use when installing packages from the global
		// cache.
		//
		// Defaults to `clone` (also known as Copy-on-Write) on macOS, and
		// `hardlink` on Linux and Windows.
		"link-mode"?: matchN(>=1, [#LinkMode, null])

		// Exclude comment annotations indicating the source of each
		// package from the output file generated by `uv pip compile`.
		"no-annotate"?: null | bool

		// Don't install pre-built wheels.
		//
		// The given packages will be built and installed from source. The
		// resolver will still use pre-built wheels to extract package
		// metadata, if available.
		//
		// Multiple packages may be provided. Disable binaries for all
		// packages with `:all:`. Clear previously specified packages
		// with `:none:`.
		"no-binary"?: null | [...#PackageNameSpecifier]

		// Don't build source distributions.
		//
		// When enabled, resolving will not run arbitrary Python code. The
		// cached wheels of already-built source distributions will be
		// reused, but operations that require building distributions
		// will exit with an error.
		//
		// Alias for `--only-binary :all:`.
		"no-build"?: null | bool

		// Disable isolation when building source distributions.
		//
		// Assumes that build dependencies specified by [PEP
		// 518](https://peps.python.org/pep-0518/) are already installed.
		"no-build-isolation"?: null | bool

		// Disable isolation when building source distributions for a
		// specific package.
		//
		// Assumes that the packages' build dependencies specified by [PEP
		// 518](https://peps.python.org/pep-0518/) are already installed.
		"no-build-isolation-package"?: null | [...#PackageName]

		// Ignore package dependencies, instead only add those packages
		// explicitly listed on the command line to the resulting
		// requirements file.
		"no-deps"?: null | bool

		// Specify a package to omit from the output resolution. Its
		// dependencies will still be included in the resolution.
		// Equivalent to pip-compile's `--unsafe-package` option.
		"no-emit-package"?: null | [...#PackageName]

		// Exclude the specified optional dependencies if `all-extras` is
		// supplied.
		"no-extra"?: null | [...#ExtraName]

		// Exclude the comment header at the top of output file generated
		// by `uv pip compile`.
		"no-header"?: null | bool

		// Ignore all registry indexes (e.g., PyPI), instead relying on
		// direct URL dependencies and those provided via `--find-links`.
		"no-index"?: null | bool

		// Ignore the `tool.uv.sources` table when resolving dependencies.
		// Used to lock against the standards-compliant, publishable
		// package metadata, as opposed to using any local or Git
		// sources.
		"no-sources"?: null | bool

		// Include extras in the output file.
		//
		// By default, uv strips extras, as any packages pulled in by the
		// extras are already included as dependencies in the output file
		// directly. Further, output files generated with
		// `--no-strip-extras` cannot be used as constraints files in
		// `install` and `sync` invocations.
		"no-strip-extras"?: null | bool

		// Include environment markers in the output file generated by `uv
		// pip compile`.
		//
		// By default, uv strips environment markers, as the resolution
		// generated by `compile` is only guaranteed to be correct for
		// the target environment.
		"no-strip-markers"?: null | bool

		// Only use pre-built wheels; don't build source distributions.
		//
		// When enabled, resolving will not run code from the given
		// packages. The cached wheels of already-built source
		// distributions will be reused, but operations that require
		// building distributions will exit with an error.
		//
		// Multiple packages may be provided. Disable binaries for all
		// packages with `:all:`. Clear previously specified packages
		// with `:none:`.
		"only-binary"?: null | [...#PackageNameSpecifier]

		// Write the requirements generated by `uv pip compile` to the
		// given `requirements.txt` file.
		//
		// If the file already exists, the existing versions will be
		// preferred when resolving dependencies, unless `--upgrade` is
		// also specified.
		"output-file"?: null | string

		// Install packages into `lib`, `bin`, and other top-level folders
		// under the specified directory, as if a virtual environment
		// were present at that location.
		//
		// In general, prefer the use of `--python` to install into an
		// alternate environment, as scripts and other artifacts
		// installed via `--prefix` will reference the installing
		// interpreter, rather than any interpreter added to the
		// `--prefix` directory, rendering them non-portable.
		prefix?: null | string

		// The strategy to use when considering pre-release versions.
		//
		// By default, uv will accept pre-releases for packages that
		// _only_ publish pre-releases, along with first-party
		// requirements that contain an explicit pre-release marker in
		// the declared specifiers (`if-necessary-or-explicit`).
		prerelease?: matchN(>=1, [#PrereleaseMode, null])

		// The Python interpreter into which packages should be installed.
		//
		// By default, uv installs into the virtual environment in the
		// current working directory or any parent directory. The
		// `--python` option allows you to specify a different
		// interpreter, which is intended for use in continuous
		// integration (CI) environments or other automated workflows.
		//
		// Supported formats: - `3.10` looks for an installed Python 3.10
		// in the registry on Windows (see `py --list-paths`), or
		// `python3.10` on Linux and macOS. - `python3.10` or
		// `python.exe` looks for a binary with the given name in `PATH`.
		// - `/home/ferris/.local/bin/python3.10` uses the exact Python
		// at the given path.
		python?: null | string

		// The platform for which requirements should be resolved.
		//
		// Represented as a "target triple", a string that describes the
		// target platform in terms of its CPU, vendor, and operating
		// system name, like `x86_64-unknown-linux-gnu` or
		// `aarch64-apple-darwin`.
		"python-platform"?: matchN(>=1, [#TargetTriple, null])

		// The minimum Python version that should be supported by the
		// resolved requirements (e.g., `3.8` or `3.8.17`).
		//
		// If a patch version is omitted, the minimum patch version is
		// assumed. For example, `3.8` is mapped to `3.8.0`.
		"python-version"?: matchN(>=1, [#PythonVersion, null])

		// Reinstall all packages, regardless of whether they're already
		// installed. Implies `refresh`.
		reinstall?: null | bool

		// Reinstall a specific package, regardless of whether it's
		// already installed. Implies `refresh-package`.
		"reinstall-package"?: null | [...#PackageName]

		// Require a matching hash for each requirement.
		//
		// Hash-checking mode is all or nothing. If enabled, _all_
		// requirements must be provided with a corresponding hash or set
		// of hashes. Additionally, if enabled, _all_ requirements must
		// either be pinned to exact versions (e.g., `==1.0.0`), or be
		// specified via direct URL.
		//
		// Hash-checking mode introduces a number of additional
		// constraints:
		//
		// - Git dependencies are not supported. - Editable installs are
		// not supported. - Local dependencies are not supported, unless
		// they point to a specific wheel (`.whl`) or source archive
		// (`.zip`, `.tar.gz`), as opposed to a directory.
		"require-hashes"?: null | bool

		// The strategy to use when selecting between the different
		// compatible versions for a given package requirement.
		//
		// By default, uv will use the latest compatible version of each
		// package (`highest`).
		resolution?: matchN(>=1, [#ResolutionMode, null])

		// Validate the Python environment, to detect packages with
		// missing dependencies and other issues.
		strict?: null | bool

		// Install packages into the system Python environment.
		//
		// By default, uv installs into the virtual environment in the
		// current working directory or any parent directory. The
		// `--system` option instructs uv to instead use the first Python
		// found in the system `PATH`.
		//
		// WARNING: `--system` is intended for use in continuous
		// integration (CI) environments and should be used with caution,
		// as it can modify the system Python installation.
		system?: null | bool

		// Install packages into the specified directory, rather than into
		// the virtual or system Python environment. The packages will be
		// installed at the top-level of the directory.
		target?: null | string

		// Perform a universal resolution, attempting to generate a single
		// `requirements.txt` output file that is compatible with all
		// operating systems, architectures, and Python implementations.
		//
		// In universal mode, the current Python version (or user-provided
		// `--python-version`) will be treated as a lower bound. For
		// example, `--universal --python-version 3.7` would produce a
		// universal resolution for Python 3.7 and later.
		universal?: null | bool

		// Allow package upgrades, ignoring pinned versions in any
		// existing output file.
		upgrade?: null | bool

		// Allow upgrades for a specific package, ignoring pinned versions
		// in any existing output file.
		//
		// Accepts both standalone package names (`ruff`) and version
		// specifiers (`ruff<0.5.0`).
		"upgrade-package"?: null | [...#Requirement]

		// Validate any hashes provided in the requirements file.
		//
		// Unlike `--require-hashes`, `--verify-hashes` does not require
		// that all requirements have hashes; instead, it will limit
		// itself to verifying the hashes of those requirements that do
		// include them.
		"verify-hashes"?: null | bool
	})

	#PrereleaseMode: matchN(1, ["disallow", "allow", "if-necessary", "explicit", "if-necessary-or-explicit"])

	#PythonDownloads: matchN(1, ["automatic", "manual", "never"])

	#PythonPreference: matchN(1, ["only-managed", "managed", "system", "only-system"])

	// A Python version specifier, e.g. `3.11` or `3.12.4`.
	#PythonVersion: =~"^3\\.\\d+(\\.\\d+)?$"

	// A version specifier, e.g. `>=0.5.0` or `==0.5.0`.
	#RequiredVersion: string

	// A PEP 508 dependency specifier, e.g., `ruff >= 0.6.0`
	#Requirement: string

	#ResolutionMode: matchN(1, ["highest", "lowest", "lowest-direct"])

	// A single item in a conflicting set.
	//
	// Each item is a pair of an (optional) package and a
	// corresponding extra or group name for that package.
	#SchemaConflictItem: {
		extra?: matchN(>=1, [#ExtraName, null])
		group?: matchN(>=1, [#GroupName, null])
		package?: matchN(>=1, [#PackageName, null])
		...
	}

	// Like [`ConflictSet`], but for deserialization in
	// `pyproject.toml`.
	//
	// The schema format is different from the in-memory format.
	// Specifically, the schema format does not allow specifying the
	// package name (or will make it optional in the future), where
	// as the in-memory format needs the package name.
	#SchemaConflictSet: [...#SchemaConflictItem]

	// Like [`Conflicts`], but for deserialization in
	// `pyproject.toml`.
	//
	// The schema format is different from the in-memory format.
	// Specifically, the schema format does not allow specifying the
	// package name (or will make it optional in the future), where
	// as the in-memory format needs the package name.
	//
	// N.B. `Conflicts` is still used for (de)serialization.
	// Specifically, in the lock file, where the package name is
	// required.
	#SchemaConflicts: [...#SchemaConflictSet]

	// A `tool.uv.sources` value.
	#Source: matchN(>=1, [close({
		branch?: null | string
		extra?: matchN(>=1, [#ExtraName, null])

		// The repository URL (without the `git+` prefix).
		git!: net.AbsURL
		group?: matchN(>=1, [#GroupName, null])
		marker?: #MarkerTree
		rev?:    null | string

		// The path to the directory with the `pyproject.toml`, if it's
		// not in the archive root.
		subdirectory?: matchN(>=1, [#String, null])
		tag?: null | string
	}), close({
		extra?: matchN(>=1, [#ExtraName, null])
		group?: matchN(>=1, [#GroupName, null])
		marker?: #MarkerTree

		// For source distributions, the path to the directory with the
		// `pyproject.toml`, if it's not in the archive root.
		subdirectory?: matchN(>=1, [#String, null])
		url!: net.AbsURL
	}), close({
		// `false` by default.
		editable?: null | bool
		extra?: matchN(>=1, [#ExtraName, null])
		group?: matchN(>=1, [#GroupName, null])
		marker?: #MarkerTree
		path!:   #String
	}), close({
		extra?: matchN(>=1, [#ExtraName, null])
		group?: matchN(>=1, [#GroupName, null])
		index!:  #IndexName
		marker?: #MarkerTree
	}), close({
		extra?: matchN(>=1, [#ExtraName, null])
		group?: matchN(>=1, [#GroupName, null])
		marker?: #MarkerTree

		// When set to `false`, the package will be fetched from the
		// remote index, rather than included as a workspace package.
		workspace!: bool
	})])

	#Sources: #SourcesWire

	#SourcesWire: matchN(>=1, [#Source, [...#Source]])

	// A subset of the Python Package Metadata 2.3 standard as
	// specified in
	// <https://packaging.python.org/specifications/core-metadata/>.
	#StaticMetadata: {
		name!: #PackageName
		"provides-extras"?: [...#ExtraName]
		"requires-dist"?: [...#Requirement]

		// PEP 508-style Python requirement, e.g., `>=3.10`
		"requires-python"?: null | string

		// PEP 440-style package version, e.g., `1.2.3`
		version?: null | string
		...
	}

	#String: string

	// The supported target triples. Each triple consists of an
	// architecture, vendor, and operating system.
	//
	// See:
	// <https://doc.rust-lang.org/nightly/rustc/platform-support.html>
	#TargetTriple: matchN(1, ["windows", "linux", "macos", "x86_64-pc-windows-msvc", "i686-pc-windows-msvc", "x86_64-unknown-linux-gnu", "aarch64-apple-darwin", "x86_64-apple-darwin", "aarch64-unknown-linux-gnu", "aarch64-unknown-linux-musl", "x86_64-unknown-linux-musl", "x86_64-manylinux2014", "x86_64-manylinux_2_17", "x86_64-manylinux_2_28", "x86_64-manylinux_2_31", "x86_64-manylinux_2_32", "x86_64-manylinux_2_33", "x86_64-manylinux_2_34", "x86_64-manylinux_2_35", "x86_64-manylinux_2_36", "x86_64-manylinux_2_37", "x86_64-manylinux_2_38", "x86_64-manylinux_2_39", "x86_64-manylinux_2_40", "aarch64-manylinux2014", "aarch64-manylinux_2_17", "aarch64-manylinux_2_28", "aarch64-manylinux_2_31", "aarch64-manylinux_2_32", "aarch64-manylinux_2_33", "aarch64-manylinux_2_34", "aarch64-manylinux_2_35", "aarch64-manylinux_2_36", "aarch64-manylinux_2_37", "aarch64-manylinux_2_38", "aarch64-manylinux_2_39", "aarch64-manylinux_2_40"])

	#ToolUvSources: [string]: #Sources

	#ToolUvWorkspace: close({
		// Packages to exclude as workspace members. If a package matches
		// both `members` and `exclude`, it will be excluded.
		//
		// Supports both globs and explicit paths.
		//
		// For more information on the glob syntax, refer to the [`glob`
		// documentation](https://docs.rs/glob/latest/glob/struct.Pattern.html).
		exclude?: null | [...#String]

		// Packages to include as workspace members.
		//
		// Supports both globs and explicit paths.
		//
		// For more information on the glob syntax, refer to the [`glob`
		// documentation](https://docs.rs/glob/latest/glob/struct.Pattern.html).
		members?: null | [...#String]
	})

	// A host or host-port pair.
	#TrustedHost: string

	#TrustedPublishing: matchN(1, ["always" | "never", "automatic"])
	...
}
