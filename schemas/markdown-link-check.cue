package mypackage

#Markdown_link_check: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/markdown-link-check.json")
	close({
		ignorePatterns?: [...close({
			pattern!: string
		})]
		replacementPatterns?: [...close({
			pattern!:     string
			replacement!: string
		})]
		httpHeaders?: [...close({
			urls?: [...string]
			headers?: [string]: string
		})]
		timeout?:            string
		retryOn429?:         bool
		retryCount?:         number
		projectBaseUrl?:     string
		fallbackRetryDelay?: string
		aliveStatusCodes?: [...number]
	})
}
