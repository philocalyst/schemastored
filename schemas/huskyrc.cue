// Husky configuration.
//
// Husky can prevent bad `git commit`, `git push` and more 🐶 woof!
package mypackage

#Huskyrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/huskyrc.json")
	close({
		$schema?: string

		// Skipping Git hooks installation.
		skipCI?: bool

		// Git hooks.
		hooks!: close({
			"applypatch-msg"?:     #hook
			"pre-applypatch"?:     #hook
			"post-applypatch"?:    #hook
			"pre-commit"?:         #hook
			"prepare-commit-msg"?: #hook
			"commit-msg"?:         #hook
			"post-commit"?:        #hook
			"pre-rebase"?:         #hook
			"post-checkout"?:      #hook
			"post-merge"?:         #hook
			"pre-push"?:           #hook
			"post-update"?:        #hook
			"push-to-checkout"?:   #hook
			"pre-auto-gc"?:        #hook
			"post-rewrite"?:       #hook
			"sendemail-validate"?: #hook
			"fsmonitor-watchman"?: #hook
			"p4-pre-submit"?:      #hook
		})
	})

	#hook: string
}
