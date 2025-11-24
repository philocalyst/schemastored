// Schema for Visual Studio's test environment config
package mypackage

import "strings"

#Testenvironments: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/testenvironments.json")
	version?: string
	environments?: [...#config]

	#config: matchN(1, [#docker, #wsl, #ssh, #remote]) & (null | bool | number | string | [...] | {
		// User-friendly environment name that will appear in the
		// TestExplorer list. It must be unique within a
		// testEnvironments.json file.
		name!: strings.MinRunes(1)

		// Path on the local machine (either absolute or relative to the
		// solution directory) which is projected into the remote
		// environment. If not specified, this will default to the repo
		// root within the context of a git repo (on VS 17.1 and above).
		// Outside a git repo, this would default to the solution
		// directory.
		localRoot?: string
		type!:      _
		...
	})

	#docker: matchN(1, [null | bool | number | string | [...] | {
		// Name of a docker image to load in a docker env. dockerImage or
		// dockerFile must be specified, but not both.
		dockerImage!: string
		...
	}, null | bool | number | string | [...] | {
		// Path to a Dockerfile, relative to the solution directory, to
		// build an image and load in a docker env. dockerImage or
		// dockerFile must be specified, but not both.
		dockerFile!: string
		...
	}]) & (null | bool | number | string | [...] | {
		type?: "docker"
		...
	})

	#remote: null | bool | number | string | [...] | {
		type?: "remote"

		// A uri that specifies the connection to the remote machine. e.g.
		// tcp://hostname:2358
		remoteUri!: string
		...
	}

	#ssh: null | bool | number | string | [...] | {
		type?: "ssh"

		// A uri that specifies the connection to the remote machine. e.g.
		// ssh://user@hostname:22
		remoteUri!: string
		...
	}

	#wsl: null | bool | number | string | [...] | {
		type?: "wsl"

		// Name of the local WSL distribution in which to run the test
		// environment.
		wslDistribution!: string
		...
	}
	...
}
