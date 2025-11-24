// Google Digital Assetlinks
//
// Google Digital Assetlinks Schema
package mypackage

import "list"

#Assetlinks: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/assetlinks.json")
	[...close({
		relation?: #relation

		// The target asset to whom this statement applies
		target?: matchN(1, [#android_app & {
			...
		}, #web & {
			...
		}])
	})]

	// The target asset belong to an android application
	#android_app: close({
		// Must be android_app for Android apps
		namespace!: "android_app"

		// Android application's package name
		package_name!: =~"^([A-Za-z]{1}[A-Za-z\\d_]*\\.)+[A-Za-z][A-Za-z\\d_]*$"

		// SHA256s from keystore
		sha256_cert_fingerprints!: list.UniqueItems() & [_, ...] & [...=~"^(?:[A-F0-9]{2}:){31}[A-F0-9]{2}$"]
	})

	// Describe the relation being declared about the target
	#relation: [_, ...] & [...matchN(1, ["delegate_permission/common.handle_all_urls", "delegate_permission/common.get_login_creds"])]

	// The target asset belong to a web application
	#web: close({
		// Must be web for websites
		namespace!: "web"

		// Website's uri that following the format
		// http[s]://<hostname>[:<port>]
		site!: string
	})
}
