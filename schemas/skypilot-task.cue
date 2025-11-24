package mypackage

import "struct"

#Skypilot_task: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/skypilot-task.json")
	close({
		name?:           string
		workdir?:        string
		event_callback?: string
		num_nodes?:      int
		resources?: {
			...
		}
		file_mounts?: {
			"/datasets-storage"?: close({
				// Name of storage, optional when source is bucket URI
				name?: string

				// Source path, can be local or s3/gcs URL. Optional, do not
				// specify to create an empty bucket.
				source?: string

				// Could be either 's3' or 'gcs'; default: None. Optional.
				store?: "s3" | "gcs"

				// Defaults to True; can be set to false. Optional.
				persistent?: bool

				// Either MOUNT or COPY. Optional.
				mode?: "MOUNT" | "COPY"
			})
			...
		}
		service?: {
			...
		}
		setup?: string
		run?:   string
		envs?: close({
			{[=~"^[a-zA-Z_][a-zA-Z0-9_]*$"]: string}
		})
		inputs?: struct.MaxFields(1) & {
			[string]: number
		}
		outputs?: struct.MaxFields(1) & {
			[string]: number
		}
	})
}
