package mypackage

import "net"

#Samt: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/samt.json")
	close({
		// Path to the source directory, defaults to ./src
		source?: net.URL

		// The default repositories to use if no repository is specified
		// for a plugin
		repositories?: close({
			// The url to the maven repository to use, defaults to
			// https://repo.maven.apache.org/maven2
			maven?: net.AbsURL
		})
		plugins?: [...matchN(1, [close({
			type!: "local"
			path!: net.URL
		}), close({
			type!:       "maven"
			groupId!:    string
			artifactId!: string
			version!:    string
			repository?: net.AbsURL
		}), close({
			type!:       "gradle"
			dependency!: string
			repository?: net.AbsURL
		})])]

		// Which SAMT generators to use
		generators?: [...close({
			name!:   string
			output?: net.URL
			options?: [string]: string
		})]
	})
}
