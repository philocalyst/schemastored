// ZEIT Now project configuration file
package mypackage

import (
	"strings"
	"list"
)

#Now: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/now.json")

	// name for the deployment
	name?: strings.MaxRunes(52)

	// the Now Platform version that the deployment should use and is
	// known to work with
	version?: 1 | 2
	alias?: matchN(1, [list.MaxItems(64) & [...#alias], #alias])

	// an ID or slug for teams, or an email address, username, or ID
	// for users
	scope?: string
	env?:   #env
	build?: {
		env?: #env
		...
	}

	// a list of build descriptions whose src references valid source
	// files
	builds?: [...{
		// A glob expression or pathname. If more than one file is
		// resolved, one build will be created per matched file. It can
		// include `*` and `**`.
		src!: string

		// A npm module to be installed by the build process. It can
		// include a semver compatible version (e.g.: `@org/proj@1`).
		use!: string

		// An object including arbitrary metadata to be passed to the
		// Builder.
		config?: {
			...
		}
		...
	}]

	// a list of route definitions
	routes?: [...matchN(1, [{
		src!: _
		...
	}, {
		handle!: _
		...
	}]) & {
		// A PCRE-compatible regular expression that matches each incoming
		// pathname (excluding querystring).
		src?: string

		// A set of HTTP method types. If no method is provided, requests
		// with any HTTP method will be a candidate for the route.
		methods?: [..."GET" | "HEAD" | "POST" | "PUT" | "DELETE" | "CONNECT" | "OPTIONS" | "TRACE" | "PATCH"]

		// A destination pathname or full URL, including querystring, with
		// the ability to embed capture groups as $1, $2…
		dest?: string

		// A set of headers to apply for responses.
		headers?: [string]: string

		// A status code to respond with. Can be used in tandem with
		// `Location:` header to implement redirects.
		status?: int & >=100 & <=599

		// A boolean to change matching behavior. If true, routing will
		// continue even when the src is matched.
		continue?: bool
		handle?:   "filesystem"
		...
	}]

	// the deployment regions of the Serverless Functions that get
	// created as a result of the build steps
	regions?: [...string]

	// When set to true, both the source view and logs view will be
	// publicly accessible (when the user is authenticated with
	// ZEIT).
	public?: bool

	// Git integration options
	github?: {
		// When set to false, Now for GitHub will not deploy the given
		// project regardless of the GitHub app being installed.
		enabled?: bool

		// When set to false, Now for GitHub will not apply the alias upon
		// merge.
		autoAlias?: bool

		// When set to true, Now for GitHub will stop commenting on pull
		// requests and commits.
		silent?: bool

		// When set to false, Now for GitHub will always build pushes in
		// sequence without cancelling a build for the most recent
		// commit.
		autoJobCancelation?: bool
		...
	}

	// domain names (optionally including subdomains) added to the
	// account, or a string for a suffixed URL using .now.sh or a
	// Custom Deployment Suffix
	#alias: string

	// environment keys and values
	#env: [string]: string
	...
}
