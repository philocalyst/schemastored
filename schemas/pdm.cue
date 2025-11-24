// JSON schema for PDM Python package manager configuration.
// https://pdm-project.org/latest/reference/configuration/
package mypackage

#Pdm: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pdm.json")
	close({
		// Isolate the build environment from the project environment
		// Env var: PDM_BUILD_ISOLATION
		build_isolation?: bool

		// Use uv for faster resolution and installation
		// Env var: PDM_USE_UV
		use_uv?: bool
		install?: close({
			// Enable caching of wheel installations
			cache?: bool

			// Specify how to create links to the caches
			cache_method?: "symlink" | "symlink_individual" | "hardlink" | "pth"

			// Whether to perform installation and uninstallation in parallel
			// Env var: PDM_PARALLEL_INSTALL
			parallel?: bool
		})
		python?: close({
			// Use the pyenv interpreter
			use_pyenv?: bool

			// Use virtual environments when available
			// Env var: PDM_USE_VENV
			use_venv?: bool

			// List of python provider names for findpython
			providers?: [...]
		})
		pypi?: {
			// The URL of PyPI mirror
			// Env var: PDM_PYPI_URL
			url?: string

			// The username to access PyPI
			// Env var: PDM_PYPI_USERNAME
			username?: string

			// The password to access PyPI
			// Env var: PDM_PYPI_PASSWORD
			password?: string

			// Ignore the configured indexes
			// Env var: PDM_IGNORE_STORED_INDEX
			ignore_stored_index?: bool

			// Verify SSL certificate when query PyPI
			verify_ssl?: bool

			// Consult PyPI's JSON API for package metadata
			// Env var: PDM_PYPI_JSON_API
			json_api?: bool
			{[!~"^(url|username|password|ignore_stored_index|verify_ssl|json_api)$"]: #."pypi-def"}
		}
		strategy?: close({
			// Specify how to save versions when a package is added
			save?: "exact" | "wildcard" | "minimum" | "compatible"

			// The default strategy for updating packages
			update?: "eager" | "reuse" | "all" | "reuse-installed"

			// Specify the max rounds of resolution process
			// Env var: PDM_RESOLVE_MAX_ROUNDS
			resolve_max_rounds?: int

			// Inherit the groups and markers from parents for each package
			inherit_metadata?: bool
		})
		venv?: close({
			// Default backend to create virtualenv
			// Env var: PDM_VENV_BACKEND
			backend?: string

			// Formatted string to be displayed in the prompt when virtualenv
			// is active
			// Env var: PDM_VENV_PROMPT
			prompt?: string

			// Create virtualenv in .venv under project root
			// Env var: PDM_VENV_IN_PROJECT
			in_project?: bool

			// Install pip when creating a new venv
			// Env var: PDM_VENV_WITH_PIP
			with_pip?: bool
		})
		repository?: [string]: #."repository-def"
	})

	#: "pypi-def": close({
		// The URL of custom package source
		url!: string

		// The username to access custom source
		username?: string

		// The password to access custom source
		password?: string

		// index or find_links
		type?: "index" | "find_links"

		// Verify SSL certificate when query custom source
		verify_ssl?: bool
	})

	#: "repository-def": close({
		// The URL of custom package source
		url?: string

		// The username to access custom repository
		username?: string

		// The password to access custom repository
		password?: string

		// Path to a PEM-encoded CA cert bundle (used for server cert
		// verification)
		ca_certs?: string

		// Verify SSL certificate when uploading to repository
		verify_ssl?: bool
	})
}
