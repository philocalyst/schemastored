// Sourcehut Build Manifest
//
// A recipe for Sourcehut CI service
package mypackage

#Sourcehut_build_0_41_2: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sourcehut-build-0.41.2.json")

	// Which OS image to build in
	image!: string

	// A list of packages to install on the image
	packages?: [...string]

	// A list of extra repositories to enable with the image's package
	// manager
	repositories?: {
		...
	}

	// A list of repositories to clone into the home directory of the
	// build user in the build environment
	sources?: [...string]

	// A list of scripts to execute in the build environment
	tasks?: _

	// A list of triggers to execute post-build, which can be used to
	// send emails or do other post-build tasks
	triggers?: [...{
		action!:    "email" | "webhook"
		condition!: "always" | "failure" | "success"
		...
	}]

	// A list of key/value pairs for options to set in the build
	// environment via ~/.buildenv
	environment?: {
		...
	}

	// List of secret UUIDs to be added to the guest during the build
	secrets?: [...string]
	...
}
