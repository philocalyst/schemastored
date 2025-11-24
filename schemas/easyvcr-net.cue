// EasyVCR .NET cassette
//
// A schema for an EasyVCR .NET recording
// https://github.com/EasyPost/easyvcr-csharp
package mypackage

import "time"

#Easyvcr_net: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/easyvcr-net")
	[...{
		// Duration
		//
		// How long, in milliseconds, the recorded request took to
		// complete
		Duration?: int

		// Recorded at
		//
		// When the request was recorded
		RecordedAt?: time.Time

		// Request
		//
		// The request that was recorded
		Request?: {
			// Body
			//
			// The request body
			Body?: string

			// Body content type
			//
			// The type of content in the request body
			BodyContentType?: string

			// Content headers
			//
			// The request content headers
			ContentHeaders?: {
				...
			}

			// Method
			//
			// The HTTP method
			Method?: string

			// Request headers
			//
			// The request headers
			RequestHeaders?: {
				...
			}

			// Uri
			//
			// The request URI
			Uri?: string
			...
		}

		// Response
		//
		// The response that was recorded
		Response?: {
			// Body
			//
			// The response body
			Body?: string

			// Body content type
			//
			// The type of content in the response body
			BodyContentType?: string

			// Content headers
			//
			// The response content headers
			ContentHeaders?: {
				...
			}

			// HTTP version
			//
			// The HTTP version
			HttpVersion?: string

			// Response headers
			//
			// The response headers
			ResponseHeaders?: {
				...
			}

			// Status
			//
			// The HTTP status
			Status?: {
				// Code
				//
				// The HTTP status code
				Code?: int

				// Description
				//
				// The HTTP status code description
				Message?: string
				...
			}
			...
		}
		...
	}]
}
