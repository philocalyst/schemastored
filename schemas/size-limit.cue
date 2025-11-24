// JSON Schema for configuration for size-limit
package mypackage

import "list"

#Size_limit: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/size-limit.json")
	list.UniqueItems() & [...matchN(2, [{
		path!: matchN(1, [=~"^/?([^/]+/)*[^/]+/?$", list.UniqueItems() & [...=~"^/?([^/]+/)*[^/]+/?$"]])

		// partial import to test tree-shaking
		import?: matchN(1, [string, close({
			{[=~"^/?([^/]+/)*[^/]+/?$"]: string}
		})])

		// size or time limit for files from the path option. It should be
		// a string with a number and unit, separated by a space.
		limit?: =~"\\d+( ?(ms|s)|\\s*(B|kB|[MGTPEZY]i?B|KiB))"

		// the name of the current section. It will only be useful if you
		// have multiple sections.
		name?: string

		// when using a custom webpack config, a webpack entry could be
		// given. It could be a string or an array of strings. By
		// default, the total size of all entry points will be checked.
		entry?: matchN(1, [string, list.UniqueItems() & [...string]])

		// with false it will disable webpack.
		webpack?: bool

		// with false it will disable calculating running time.
		running?: bool

		// with false it will disable gzip compression.
		gzip?: bool

		// with true it will use brotli compression and disable gzip
		// compression.
		brotli?: bool
		ignore?: list.UniqueItems() & [...=~"^/?([^/]+/)*[^/]+/?$"]
		...
	}, matchIf(matchN(0, [null | bool | number | string | [...] | {
		webpack?: false
		...
	}]) & {
		...
	}, {
		// a path to a custom webpack config.
		config?: =~"^/?([^/]+/)*[^/]+/?$"
		...
	}, _) & {
		...
	}])]
}
