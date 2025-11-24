// deployed cli
//
// JSON schema for the deployed cli config file.
//
// See also: https://hyhello.github.io/deployed
package mypackage

import (
	"strings"
	"list"
)

#Deployed: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/deployed.json")
	close({
		// JSON Schema for deployed.
		$schema?: strings.MinRunes(1)

		// Name of project to be released.
		projectName!: strings.MinRunes(1)

		// Alias collection of environment to be deployed.
		cluster?: list.UniqueItems() & [...string]
		privateKey?:     #privateKey
		passphrase?:     #passphrase
		script?:         #script
		backupName?:     #backupName
		removeLocalDir?: #removeLocalDir
		clearRemoteDir?: #clearRemoteDir
		modeList!: list.UniqueItems() & [_, ...] & [...close({
			// Deployment environment alias.
			mode!: strings.MinRunes(1)

			// Deployment environment name.
			name!: strings.MinRunes(1)

			// Hostname or IP address of the server.
			host!: strings.MinRunes(1)

			// Port number of the server.
			port!: int & >=1

			// Username for authentication.
			username!: strings.MinRunes(1)

			// Password for password-based user authentication.
			password?: strings.MinRunes(1)

			// Deployment path.
			remotePath!: strings.MinRunes(2)

			// Local upload path.
			localPath!: strings.MinRunes(1)

			// Backup path.
			backupPath?:     strings.MinRunes(2)
			privateKey?:     #privateKey
			passphrase?:     #passphrase
			script?:         #script
			backupName?:     #backupName
			removeLocalDir?: #removeLocalDir
			clearRemoteDir?: #clearRemoteDir
		})]

		// List of plugins to load and use.
		plugin?: list.UniqueItems() & [...string | [string, {
			...
		}, ...]]
	})

	// Old version backup name.
	#backupName: strings.MinRunes(1)

	// Empty the old version before deploying the new version.
	#clearRemoteDir: bool

	// For an encrypted privateKey, this is the passphrase used to
	// decrypt it.
	#passphrase: strings.MinRunes(1)

	// Buffer or string that contains a private key for either
	// key-based or hostbased user authentication (OpenSSH format).
	#privateKey: string | {
		...
	}

	// Delete localpath after deployment.
	#removeLocalDir: bool

	// Execute script commands.
	#script: strings.MinRunes(1)
}
