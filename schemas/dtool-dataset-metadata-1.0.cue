// DToolDataset
//
// Schema for metadata attached to a dtool dataset
package mypackage

#Dtool_dataset_metadata_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/dtool-dataset-metadata-1.0.json")
	uuid?:     string
	base_uri?: string
	uri?:      string
	name?:     string
	type?:     string
	readme?: matchN(>=1, [string, {
		...
	}])
	manifest?: {
		items?: [string]: {
			hash?:          string
			relpath?:       string
			size_in_bytes?: int
			utc_timestamp?: number
			...
		}
		hash_function?:     string
		dtoolcore_version?: string
		...
	}
	creator_username?: string
	frozen_at?: matchN(>=1, [string, number])
	created_at?: matchN(>=1, [string, number])
	annotations?: {
		...
	}
	tags?: [...string]
	number_of_items?: int
	size_in_bytes?:   int
	...
}
