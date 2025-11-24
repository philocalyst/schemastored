// JSON Schema for Jovo language Models
//
// JSON Schema for Jovo language Models
// (https://www.jovo.tech/docs/model)
package mypackage

#Jovo_language_model: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/jovo-language-model")
	invocation!: string
	intents?: [...{
		name!: string
		phrases!: [...string]
		dialogflow?: {
			priority?:              number
			webhookForSlotFilling?: bool
			...
		}
		inputs?: [...{
			name!: string
			type!: string | {
				alexa?:      string
				dialogflow?: string
				...
			}
			dialogflow?: #dialogflowEntity
			...
		}]
		...
	}]
	inputTypes?: [...{
		name!: string
		dialogflow?: {
			automatedExpansion?: bool
			...
		}
		values?: [...{
			value!: string
			synonyms?: [...string]
			...
		}]
		...
	}]
	alexa?: {
		interactionModel?: {
			languageModel?: {
				intents?: [...{
					name!: string
					samples!: [...string]
					...
				}]
				...
			}
			...
		}
		...
	}
	dialogflow?: {
		intents?: [...{
			name!:           string
			auto?:           bool
			webhookUsed?:    bool
			fallbackIntent?: bool
			events?: [...{
				name!: string
				...
			}]
			...
		}]
		entities?: [...matchN(2, [#dialogflowEntity, {
			name!: _
			...
		}]) & {
			...
		}]
		...
	}

	#dialogflowEntity: {
		name?:               string
		isOverridable?:      bool
		isEnum?:             bool
		automatedExpansion?: bool
		isList?:             bool
		...
	}
	...
}
