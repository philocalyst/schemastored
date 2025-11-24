// JSON schema for .bowerrc files
package mypackage

import "net"

#Bowerrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/bowerrc.json")
	analytics?: bool

	// The directory from which bower should run. All relative paths
	// will be calculated according to this setting.
	cwd?: string

	// The directory from which bower should run. All relative paths
	// will be calculated according to this setting.
	directory?: string

	// A file path to the Bower configuration file
	json?: string

	// The registry config
	registry?: net.AbsURL | {
		// An array of URLs pointing to read-only Bower registries. A
		// string means only one. When looking into the registry for an
		// endpoint, Bower will query these registries by the specified
		// order.
		search?: net.AbsURL | [...]

		// The URL to use when registering packages.
		register?: net.AbsURL

		// The URL to use when publishing packages.
		publish?: net.AbsURL
		...
	}

	// The proxy to use for http requests.
	proxy?: net.AbsURL

	// The proxy to use for https requests.
	"https-proxy"?: net.AbsURL

	// Sets the User-Agent for each request made.
	"user-agent"?: string

	// The timeout to be used when making requests in milliseconds.
	timeout?: number

	// Whether or not to do SSL key validation when making requests
	// via https.
	"strict-ssl"?: bool

	// The CA certificates to be used, defaults to null. This is
	// similar to the registry key, specifying each CA to use for
	// each registry endpoint.
	ca?: string | {
		...
	}

	// Enable or disable use of colors in the CLI output.
	color?: bool

	// Where to store persistent data, such as cache, needed by bower.
	storage?: {
		packages?: string
		registry?: string
		links?:    string
		...
	}

	// Where to store temporary files and folders
	tmp?: string

	// Makes bower interactive, prompting whenever necessary
	interactive?: bool

	// Identifies pluggable resolvers to be used for locating and
	// fetching packages
	resolvers?: [...string]

	// Whitelists hosts which are known to support shallow cloning
	shallowCloneHosts?: [...string]

	// Contains custom hooks used to trigger other automated tools
	scripts?: {
		// A script to run before install
		preinstall?: string

		// A script to run after install
		postinstall?: string

		// A script to run before uninstall
		preuninstall?: string
		...
	}

	// Bower will ignore these dependencies when resolving packages
	ignoredDependencies?: [...string]
	...
}
