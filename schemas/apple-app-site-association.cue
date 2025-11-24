// Apple Universal Links Config
//
// Apple Universal Links Config Schema
package mypackage

import "list"

#Apple_app_site_association: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/apple-app-site-association.json")
	close({
		// Webcredentials Config
		//
		// Apple Webcredentials Config Schema
		webcredentials?: {
			apps?: #app_ids
			...
		}

		// AppClip Config
		//
		// Apple AppClip Config Schema
		appclips?: {
			apps?: #app_ids
			...
		}

		// Universalink Configurations
		//
		// Universalink Configurations Schema
		applinks!: close({
			// Always empty [] for UniversaLink, can be omitted in later
			// versions
			apps?: []

			// AppIDs's Universalink URI Matching Configuration
			details!: [_, ...] & [...close({
				// AppIDs
				//
				// Array of AppIDs
				appIDs?: list.UniqueItems() & [_, ...] & [...#app_id]
				appID?: #app_id

				// Paths
				//
				// Array of paths to be matched against
				paths?: list.UniqueItems() & [_, ...] & [...string]

				// URI Components
				//
				// Array of path components to be matched, available in later
				// versions
				components?: [_, ...] & [...#component]
			})]
		})
	})

	// TeamID And AppID
	//
	// 10 character TeamID followed by AppID
	#app_id: =~"^[A-Z0-9]{10}\\.([A-Za-z]{1}[A-Za-z\\d_]*\\.)+[A-Za-z][A-Za-z\\d_]*$"

	// AppIDs
	//
	// Array of multiple AppIDs
	#app_ids: [...#app_id]

	// AppID component
	//
	// A component for uri matching
	#component: close({
		// Path component
		//
		// Define path matching
		"/"?: string

		// Query component
		//
		// Define Query matching
		"?"?: matchN(>=1, [{
			...
		}, string])

		// Exclusion flag
		//
		// Whether to exclude a specific match
		exclude?: bool
	})
}
