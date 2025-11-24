// Configuration for Actions Label Commenter, for posting messages
// triggered by labels.
package mypackage

#Label_commenter_config: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/label-commenter-config.json")

	// Comment
	comment?: {
		// Header
		header?: string

		// Footer
		footer?: string
		...
	}

	// Labels
	labels?: [...#labelType]

	#labelFor: {
		issue?: #labelItem
		pr?:    #labelItem
		...
	}

	#labelItem: {
		// Body
		body?: string

		// Action
		action?: string

		// Locking
		locking?: "lock" | "unlock"

		// Lock Reason
		lock_reason?: string
		...
	}

	#labelType: {
		labeled?:   #labelFor
		unlabeled?: #labelFor
		...
	}
	...
}
