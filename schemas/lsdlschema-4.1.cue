// LSDL Schema
//
// Linguistic Schema Definition Language schema
package mypackage

import (
	"struct"
	"list"
	"time"
	"strings"
)

#Lsdlschema_4_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/lsdlschema-4.1.json")
	close({
		// Version of LSDL
		Version!: "4.1.0"

		// Target language for the linguistic schema
		Language!:           =~"^[A-Za-z][A-Za-z]+(-[A-Za-z0-9][A-Za-z0-9]+)*$"
		DynamicImprovement?: #dynamicImprovement

		// Indicates the confidence score required for an interpretation
		// of an utterance to be returned.
		MinResultConfidence?: "Default" | "VeryHigh" | "High" | "Medium" | "Low"
		Namespaces?:          #namespaces
		Entities?:            #entities
		Relationships?:       #relationships
		GlobalSubstitutions?: #globalSubstitutions
		Examples?:            #examples
		Agents?:              #agents
	})

	// An adjective phrasing on a linguistic relationship
	#adjectivePhrasing: matchN(2, [{
		[matchN(>=1, ["Adjective", #phrasingPropertyNames & string])]: _
	} & {
		Adjective!: #adjectivePhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of an adjective phrasing
	#adjectivePhrasingProperties: matchN(1, [#adjectivePhrasingProperty, #antonymPhrasingProperty])

	#adjectivePhrasingProperty: close({
		Subject!:              #roleReference
		Adjectives!:           #terms
		Antonyms?:             #terms
		Measurement?:          #roleReference
		AdverbPhrases?:        #adverbPhrases
		PrepositionalPhrases?: #prepPhrases
	})

	#adverbAntonymPhraseProperty: close({
		Antonyms!:    #terms
		Measurement?: #roleReference
	})

	// An adverb phrase in a linguistic relationship
	#adverbPhrase: matchN(1, [#adverbPhraseProperty, #adverbAntonymPhraseProperty])

	#adverbPhraseProperty: close({
		Adverbs!:     #terms
		Antonyms?:    #terms
		Measurement?: #roleReference
	})

	// Adverb phrases used in a phrasing
	#adverbPhrases: [...#adverbPhrase] & [_, ...]

	// Properties of an agent in the linguistic schema
	#agentProperties: close({
		LastModified?: #dateTime
		State?:        #agentState
		Version?:      #nonEmptyString
	})

	// Indicates whether a modeling environment should use the agent
	// to improve the linguistic schema.
	#agentState: "Enabled" | "Disabled"

	// A list of agents that have modified this linguistic schema
	#agents: struct.MinFields(1) & {
		[#nonEmptyString & string]: _
	} & {
		[string]: #agentProperties
	}

	#antonymPhrasingProperty: close({
		Subject!:              #roleReference
		Antonyms!:             #terms
		Measurement?:          #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// An attribute phrasing on a linguistic relationship
	#attributePhrasing: matchN(2, [{
		[matchN(>=1, ["Attribute", #phrasingPropertyNames & string])]: _
	} & {
		Attribute!: #attributePhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of an attribute phrasing
	#attributePhrasingProperties: close({
		Subject!:              #roleReference
		Object!:               #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	#bindingEntityDefinition: close({
		Binding!: #entityBinding
	})

	// One or more Boolean values to use in a condition
	#booleanValues: matchN(1, [#nullableBooleanValue, list.MaxItems(1) & [...#nullableBooleanValue] & [_, ...]])

	// A conceptual entity or table in the conceptual model to which a
	// linguistic schema object is bound
	#conceptualEntityBinding: matchN(1, [close({
		Table!: #modelItemReference
	}), close({
		ConceptualEntity!: #modelItemReference
	})])

	// A conceptual property, column, or measure in the conceptual
	// model to which a linguistic schema object is bound.
	#conceptualPropertyBinding: matchN(1, [close({
		Table!:           #modelItemReference
		VariationSource?: #modelItemReference
		VariationSet?:    #modelItemReference
		Column!:          #modelItemReference
	}), close({
		Table!:           #modelItemReference
		VariationSource?: #modelItemReference
		VariationSet?:    #modelItemReference
		Measure!:         #modelItemReference
	}), close({
		ConceptualEntity!:   #modelItemReference
		VariationSource?:    #modelItemReference
		VariationSet?:       #modelItemReference
		ConceptualProperty!: #modelItemReference
	})])

	// A filter on a relationship that defines the circumstances under
	// which a row in the semantic model represents an instance of
	// the relationship
	#condition: close({
		Target!: #roleReference

		// An aggregate function applied to the role
		Aggregation?: "None" | "Sum" | "Average" | "Count" | "Min" | "Max" | "Median" | "Variance" | "StandardDeviation"

		// The operator with which to compare the value and the role
		Operator!: "Equals" | "NotEquals" | "GreaterThan" | "LessThan" | "GreaterThanOrEquals" | "LessThanOrEquals" | "Contains" | "NotContains" | "StartsWith" | "NotStartsWith"
		Value!:    #value
	})

	// The conditions on a relationship
	#conditions: list.MaxItems(1) & [...#condition] & [_, ...]

	// Date and time in UTC
	#dateTime: time.Time

	// A dynamic adjective phrasing on a linguistic relationship
	#dynamicAdjectivePhrasing: matchN(2, [{
		[matchN(>=1, ["DynamicAdjective", #phrasingPropertyNames & string])]: _
	} & {
		DynamicAdjective!: #dynamicAdjectivePhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a dynamic adjective phrasing
	#dynamicAdjectivePhrasingProperties: close({
		Subject!:              #roleReference
		Adjective!:            #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// Dynamic improvement settings for the linguistic schema.
	#dynamicImprovement: close({
		// Indicates which heuristics should be run to automatically
		// improve the linguistic schema.
		Schema?: "Default" | "Full" | "None"

		// Indicates which heuristics and external data should be used to
		// interpret parts of the user utterance that are not understood.
		RuntimeUnderstanding?: "Default" | "Full" | "None"
	})

	// A dynamic noun phrasing on a linguistic relationship
	#dynamicNounPhrasing: matchN(2, [{
		[matchN(>=1, ["DynamicNoun", #phrasingPropertyNames & string])]: _
	} & {
		DynamicNoun!: #dynamicNounPhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a dynamic noun phrasing
	#dynamicNounPhrasingProperties: close({
		Subject!:              #roleReference
		Noun!:                 #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// The entities in the linguistic schema
	#entities: struct.MinFields(1) & {
		[#identifier & string]: _
	} & {
		[string]: #entity
	}

	// An entity in the linguistic schema
	#entity: close({
		Definition!:     #entityDefinition
		State?:          #state
		Visibility?:     #visibilityProperty
		Weight?:         #weight
		TemplateSchema?: #templateSchema
		Terms?:          #terms

		// The overall semantic category of the entity
		SemanticType?: "Person" | "Animate" | "Inanimate" | "Location" | "Time" | "Duration"

		// Indicates whether this entity represents the Name or ID of
		// something
		NameType?:          "None" | "Name" | "Identifier"
		Units?:             #terms
		Instances?:         #instances
		ImplicitGroupings?: #entityReferences
	})

	// The conceptual model object binding for an entity
	#entityBinding: matchN(1, [#conceptualEntityBinding, #conceptualPropertyBinding, #hierarchyBinding, #hierarchyLevelBinding])

	// The definition for an entity
	#entityDefinition: matchN(1, [#bindingEntityDefinition, #textEntityDefinition])

	// A reference to an entity in a linguistic relationship
	#entityReference: matchN(1, [#identifier, #fullEntityReference])

	// The list of entity references
	#entityReferences: [...#entityReference] & [_, ...]

	// An example utterance associated with the linguistic schema
	#example: matchN(1, [#nonEmptyString, #fullExample])

	// Metadata properties about an example utterance
	#exampleProperties: close({
		TemplateSchema?: #templateSchema
	})

	// Examples associated with the linguistic schema
	#examples: [...#example] & [_, ...]

	// A reference to an entity in a linguistic relationship
	#fullEntityReference: close({
		Entity!:    #identifier
		Namespace?: #identifier
	})

	// An example utterance associated with the linguistic schema
	#fullExample: struct.MinFields(1) & struct.MaxFields(1) & {
		[#nonEmptyString & string]: _
	} & {
		[string]: #exampleProperties
	}

	#fullGlobalSubstitutionProperties: close({
		// The sequence of words to substitute into the utterance.
		Substitute!:     string
		State?:          #state
		TemplateSchema?: #templateSchema
	})

	// A role in a linguistic relationship.
	#fullRole: close({
		Target!:   #entityReference
		Nouns?:    #terms
		Quantity?: #roleReference
		Amount?:   #roleReference
	})

	// A reference to a role in a linguistic relationship
	#fullRoleReference: close({
		Role!: #identifier
	})

	// Indicates who/what created the object in the linguistic schema.
	#fullSource: {
		Type?: #sourceType

		// Specific name of the agent that created the object.
		Agent?: string
		...
	}

	// A term in the linguistic schema
	#fullTerm: struct.MinFields(1) & struct.MaxFields(1) & {
		[#nonEmptyString & string]: _
	} & {
		[string]: #termProperties
	}

	// Indicates whether the entity is hidden.
	#fullVisibilityProperty: {
		Value!: #visibility
		State?: #propertyState
		...
	}

	// A global text substitution in the linguistic schema.
	#globalSubstitution: struct.MinFields(1) & struct.MaxFields(1) & {
		[#nonEmptyString & string]: _
	} & {
		[string]: #globalSubstitutionProperties
	}

	#globalSubstitutionProperties: matchN(1, [string, #fullGlobalSubstitutionProperties])

	// Global text substitutions in the linguistic schema.
	#globalSubstitutions: [...#globalSubstitution] & [_, ...]

	// A hierarchy in the conceptual model to which a linguistic
	// schema object is bound
	#hierarchyBinding: matchN(1, [close({
		Table!:           #modelItemReference
		VariationSource?: #modelItemReference
		VariationSet?:    #modelItemReference
		Hierarchy!:       #modelItemReference
	}), close({
		ConceptualEntity!: #modelItemReference
		VariationSource?:  #modelItemReference
		VariationSet?:     #modelItemReference
		Hierarchy!:        #modelItemReference
	})])

	// A hierarchy level in the conceptual model to which a linguistic
	// schema object is bound
	#hierarchyLevelBinding: matchN(1, [close({
		Table!:           #modelItemReference
		VariationSource?: #modelItemReference
		VariationSet?:    #modelItemReference
		Hierarchy!:       #modelItemReference
		HierarchyLevel!:  #modelItemReference
	}), close({
		ConceptualEntity!: #modelItemReference
		VariationSource?:  #modelItemReference
		VariationSet?:     #modelItemReference
		Hierarchy!:        #modelItemReference
		HierarchyLevel!:   #modelItemReference
	})])

	// Identifier for a linguistic schema object
	#identifier: =~"^.+$"

	// A pair of properties that contain synonyms for the instances of
	// an entity.
	#instanceSynonyms: close({
		SynonymBinding!: #conceptualPropertyBinding
		ValueBinding!:   #conceptualPropertyBinding
		State?:          #state
	})

	// A reference to column in the model that contains the weight to
	// apply to instances of this entity when selecting between
	// ambiguous alternative instances. A higher weight is a stronger
	// preference for selecting this instance of this entity.
	#instanceWeights: close({
		Binding!: #conceptualPropertyBinding
	})

	// Defines how instance values from the model are recognized
	#instances: close({
		// Indicates whether the values of this entity should be available
		// in the term index, enabling recognition, completion, and
		// suggestions.
		Index?: "Default" | "All" | "None"

		// Indicates whether values that appear to be plural should match
		// singular words in the utterance.
		PluralNormalization?: "Default" | "Normalized" | "None"
		Synonyms?:            #instanceSynonyms
		Weights?:             #instanceWeights
	})

	// A reference to an additional linguistic schema.
	#lsdlReference: close({})

	// Name of the conceptual model object to which the linguistic
	// schema object is bound
	#modelItemReference: string

	// A name phrasing on a linguistic relationship
	#namePhrasing: matchN(2, [{
		[matchN(>=1, ["Name", #phrasingPropertyNames & string])]: _
	} & {
		Name!: #namePhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a name phrasing
	#namePhrasingProperties: close({
		Subject!: #roleReference
		Name!:    #roleReference
	})

	// A set of references to additional linguistic schemas that may
	// be referenced by objects in this linguistic schema
	#namespaces: {
		[#identifier & string]: _
	} & {
		[string]: #lsdlReference
	}

	#nonEmptyString: strings.MinRunes(1)

	// A noun phrasing on a linguistic relationship
	#nounPhrasing: matchN(2, [{
		[matchN(>=1, ["Noun", #phrasingPropertyNames & string])]: _
	} & {
		Noun!: #nounPhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a noun phrasing
	#nounPhrasingProperties: close({
		Subject!:              #roleReference
		Nouns!:                #terms
		PrepositionalPhrases?: #prepPhrases
	})

	#nullableBooleanValue: null | bool

	#nullableNumberValue: null | number

	#nullableTextValue: null | string

	// One or more number values to use in a condition
	#numberValues: matchN(1, [#nullableNumberValue, list.MaxItems(1) & [...#nullableNumberValue] & [_, ...]])

	// The phrasings on a linguistic relationship
	#phrasing: matchN(1, [#attributePhrasing, #namePhrasing, #adjectivePhrasing, #dynamicAdjectivePhrasing, #nounPhrasing, #dynamicNounPhrasing, #prepositionPhrasing, #verbPhrasing])

	#phrasingProperties: {
		State?:          #state
		Weight?:         #weight
		TemplateSchema?: #templateSchema
		LastModified?:   #dateTime
		ID?:             #identifier
		Source?:         #source
		...
	}

	#phrasingPropertyNames: "State" | "Weight" | "TemplateSchema" | "LastModified" | "ID" | "Source"

	#phrasings: [...#phrasing] & [_, ...]

	// A prepositional phrase used in a phrasing
	#prepPhrase: close({
		Prepositions!: #terms
		Object!:       #roleReference
	})

	// Prepositional phrases used in a phrasing
	#prepPhrases: [...#prepPhrase] & [_, ...]

	// A preposition phrasing on a linguistic relationship
	#prepositionPhrasing: matchN(2, [{
		[matchN(>=1, ["Preposition", #phrasingPropertyNames & string])]: _
	} & {
		Preposition!: #prepositionPhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a preposition phrasing
	#prepositionPhrasingProperties: close({
		Subject!:              #roleReference
		Prepositions!:         #terms
		Object!:               #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// Indicates the state of a property on a linguistic schema item.
	#propertyState: "Default" | "Authored" | "Generated" | "Suggested"

	// A relationship in the linguistic schema
	#relationship: close({
		// The conceptual model object which embodies the relationship
		Binding?:        #conceptualEntityBinding
		State?:          #state
		Weight?:         #weight
		TemplateSchema?: #templateSchema
		LastModified?:   #dateTime
		Roles?:          #roles
		SemanticSlots?:  #semanticSlots
		Conditions?:     #conditions
		Phrasings?:      #phrasings
	})

	// The relationships in the linguistic schema
	#relationships: struct.MinFields(1) & {
		[#identifier & string]: _
	} & {
		[string]: #relationship
	}

	// A role in a linguistic relationship.
	#role: matchN(1, [#identifier, #fullRole])

	// A reference to a role in a linguistic relationship
	#roleReference: matchN(1, [#identifier, #fullRoleReference])

	// The roles in a linguistic relationship
	#roles: struct.MinFields(1) & {
		[#identifier & string]: _
	} & {
		[string]: #role
	}

	// Defines how roles fill certain common semantic slots (aka
	// thematic relations) in the relationship
	#semanticSlots: close({
		Where?:       #roleReference
		When?:        #roleReference
		Duration?:    #roleReference
		Occurrences?: #roleReference
	})

	// Indicates who/what created the object in the linguistic schema.
	#source: matchN(1, [#sourceType, #fullSource])

	// Indicates the type of the creator of the object
	#sourceType: "Default" | "User" | "Internal" | "External"

	// Indicates the state of an object in the linguistic schema.
	#state: "Authored" | "Generated" | "Suggested" | "Deleted"

	// Identifies the shared template schema from which an object in
	// the linguistic schema is derived
	#templateSchema: string

	// A term in the linguistic schema
	#term: matchN(1, [#nonEmptyString, #fullTerm])

	// Properties of a term in the linguistic schema
	#termProperties: close({
		// The part of speech of the term
		Type?:           "Noun" | "Verb" | "Adverb" | "Adjective" | "Preposition"
		State?:          #state
		Source?:         #source
		Weight?:         #weight
		TemplateSchema?: #templateSchema
		LastModified?:   #dateTime
	})

	// A list of terms in the linguistic schema
	#terms: [...#term] & [_, ...]

	#textEntityDefinition: close({
		Text!: #nonEmptyString
	})

	// One or more text values to use in a condition
	#textValues: matchN(1, [#nullableTextValue, list.MaxItems(1) & [...#nullableTextValue] & [_, ...]])

	// A literal value to use in a condition
	#value: matchN(>=1, [close({
		Text!: #textValues
	}), close({
		Number!: #numberValues
	}), close({
		Boolean!: #booleanValues
	}), #textValues, #numberValues, #booleanValues, null])

	// A verb phrasing on a linguistic relationship
	#verbPhrasing: matchN(2, [{
		[matchN(>=1, ["Verb", #phrasingPropertyNames & string])]: _
	} & {
		Verb!: #verbPhrasingProperties
		...
	}, #phrasingProperties & {
		...
	}])

	// Properties of a verb phrasing
	#verbPhrasingProperties: close({
		Subject?:              #roleReference
		Verbs!:                #terms
		IndirectObject?:       #roleReference
		Object?:               #roleReference
		AdverbPhrases?:        #adverbPhrases
		PrepositionalPhrases?: #prepPhrases
	})

	// Indicates whether the entity is hidden.
	#visibility: "Visible" | "Hidden" | "Children"

	// Indicates whether the entity is hidden.
	#visibilityProperty: matchN(1, [#visibility, #fullVisibilityProperty])

	// Indicates a weight to apply to an object when selecting between
	// ambiguous alternatives. A higher weight is a stronger
	// preference for selecting the object.
	#weight: >=0 & <=1
}
