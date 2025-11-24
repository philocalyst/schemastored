package mypackage

#Stale: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")

	#configuration

	#configuration: null | bool | number | string | [...] | {
		// Days Until Stale
		//
		// Number of days of inactivity before an Issue or Pull Request
		// becomes stale.
		daysUntilStale?: number

		// Days Until Close
		//
		// Number of days of inactivity before an Issue or Pull Request
		// with the stale label is closed.
		daysUntilClose?: bool | int

		// Only Labels
		//
		// Only issues or pull requests with all of these labels are check
		// if stale.
		onlyLabels?: [...string]

		// Exempt Labels
		//
		// Issues or Pull Requests with these labels will never be
		// considered stale.
		exemptLabels?: [...string]

		// Exempt Projects
		//
		// Set to true to ignore issues in a milestone.
		exemptProjects?: bool

		// Exempt Assignees
		//
		// Set to true to ignore issues with an assignee.
		exemptAssignees?: bool

		// Stale Label
		//
		// Label to use when marking as stale.
		staleLabel?: string

		// Mark Comment
		//
		// Comment to post when marking as stale.
		markComment?: bool | string

		// Unmark Comment
		//
		// Comment to post when removing the stale label.
		unmarkComment?: bool | string

		// Closed Comment
		//
		// Comment to post when closing a stale issue or pull request.
		closeComment?: bool | string

		// Limit Per Run
		//
		// Limit the number of actions per hour.
		limitPerRun?: >=1 & <=30

		// Only
		//
		// Limit to only issues or pulls requests.
		only?: "issues" | "pulls"
		...
	}
}
