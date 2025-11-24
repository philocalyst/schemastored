// case
//
// a schema for auto api cases
package mypackage

#Case_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/case_schema.json")

	// api url info
	api?: {
		host?:   string
		uri?:    string
		method?: string
		header?: string
		...
	}

	// set up data for all request
	template?: {
		headers?: {
			authorization?: string
			...
		}
		request_body?:  #request_body
		provider_data?: #provider_datas
		...
	}

	// cases to test
	cases?: [...{
		case_id?: string

		// sleep after the case execution
		sleep?:    int
		describe?: string
		assert?: {
			...
		}
		request_body?:  #request_body
		provider_data?: #provider_datas
		set_up?:        #ready_data
		tear_down?:     #ready_data
		...
	}]

	// api or sql return data for later use
	#provider_data: {
		provider_type?: string
		provider_db?:   string
		api_id?:        string
		provider_sql?:  string
		request_body?:  #request_body
		...
	}

	#provider_datas: [...#provider_data]

	#ready_data: {
		type?:    string
		content?: string
		...
	}

	#request_body: {
		...
	}
	...
}
