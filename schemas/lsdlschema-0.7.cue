// LSDL Schema
//
// Linguistic Schema Definition Language schema
package mypackage

import (
	"list"
	"struct"
	"strings"
)

#Lsdlschema_0_7: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/lsdlschema-0.7.json")
	close({
		// Version of LSDL
		Version!: "0.7.0"

		// Target language for the linguistic schema
		Language!: =~"^[A-Za-z][A-Za-z]+-[A-Za-z][A-Za-z]+$"

		// Indicates which heuristics should be run to automatically
		// improve the linguistic schema.
		DynamicImprovement?:  "Default" | "Full" | "HighConfidence" | "None"
		Namespaces?:          #namespaces
		Entities?:            #entities
		Relationships?:       #relationships
		GlobalSubstitutions?: #globalSubstitutions
	})

	// An adjective phrasing on a linguistic relationship
	#adjectivePhrasing: close({
		Adjective!: #adjectivePhrasingProperties
		State?:     _
		Weight?:    _
	})

	// Properties of an adjective phrasing
	#adjectivePhrasingProperties: matchN(1, [close({
		Subject!:              #roleReference
		Adjectives!:           #words
		Antonyms?:             #words
		Measurement?:          #roleReference
		PrepositionalPhrases?: #prepPhrases
	}), close({
		Subject!:              #roleReference
		Antonyms!:             #words
		Measurement?:          #roleReference
		PrepositionalPhrases?: #prepPhrases
	})])

	// An attribute phrasing on a linguistic relationship
	#attributePhrasing: close({
		Attribute!: #attributePhrasingProperties
		State?:     _
		Weight?:    _
	})

	// Properties of an attribute phrasing
	#attributePhrasingProperties: close({
		Subject!:              #roleReference
		Object!:               #roleReference
		PrepositionalPhrases?: #prepPhrases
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

		// The operator with which to compare the value and the role
		Operator!: "Equals" | "GreaterThan" | "LessThan" | "GreaterThanOrEquals" | "LessThanOrEquals"
		Value!:    #value
	})

	// The conditions on a relationship
	#conditions: list.MaxItems(1) & [...#condition] & [_, ...]

	// A dynamic adjective phrasing on a linguistic relationship
	#dynamicAdjectivePhrasing: close({
		DynamicAdjective!: #dynamicAdjectivePhrasingProperties
		State?:            _
		Weight?:           _
	})

	// Properties of a dynamic adjective phrasing
	#dynamicAdjectivePhrasingProperties: close({
		Subject!:              #roleReference
		Adjective!:            #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// A dynamic noun phrasing on a linguistic relationship
	#dynamicNounPhrasing: close({
		DynamicNoun!: #dynamicNounPhrasingProperties
		State?:       _
		Weight?:      _
	})

	// Properties of a dynamic noun phrasing
	#dynamicNounPhrasingProperties: close({
		Subject!:              #roleReference
		Noun!:                 #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// The entities in the linguistic schema
	#entities: struct.MinFields(1) & close({
		{[=~"^.+$"]: #entity}
	})

	// An entity in the linguistic schema
	#entity: close({
		// The conceptual model object which represents the entity
		Binding!: matchN(1, [#conceptualEntityBinding, #conceptualPropertyBinding, #hierarchyBinding, #hierarchyLevelBinding])
		State?:  #state
		Weight?: #weight
		Words?:  #words

		// The overall semantic category of the entity
		SemanticType?: "Person" | "Animate" | "Inanimate" | "Location" | "Time"
		Instances?:    #instances
	})

	// A reference to an entity in a linguistic relationship
	#entityReference: matchN(1, [#identifier, #fullEntityReference])

	// A reference to an entity in a linguistic relationship
	#fullEntityReference: close({
		Entity!:    #identifier
		Namespace?: #identifier
	})

	#fullGlobalSubstitutionProperties: close({
		// The sequence of words to substitute into the utterance.
		Substitute!: string
		State?:      #state
	})

	// A role in a linguistic relationship.
	#fullRole: close({
		Target!:   #entityReference
		Nouns?:    #words
		Quantity?: #roleReference
		Amount?:   #roleReference
	})

	// A reference to a role in a linguistic relationship
	#fullRoleReference: close({
		Role!: #identifier
	})

	// A term in the linguistic schema
	#fullWord: struct.MinFields(1) & struct.MaxFields(1) & close({
		{[=~"^.+$"]: #wordProperties}
	})

	// A global text substitution in the linguistic schema.
	#globalSubstitution: struct.MinFields(1) & struct.MaxFields(1) & close({
		{[=~"^.+$"]: #globalSubstitutionProperties}
	})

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
		Synonyms?: #instanceSynonyms
		Weights?:  #instanceWeights
	})

	// A reference to an additional linguistic schema.
	#lsdlReference: close({})

	// Name of the conceptual model object to which the linguistic
	// schema object is bound
	#modelItemReference: string

	// A name phrasing on a linguistic relationship
	#namePhrasing: close({
		Name!:   #namePhrasingProperties
		State?:  _
		Weight?: _
	})

	// Properties of a name phrasing
	#namePhrasingProperties: close({
		Subject!: #roleReference
		Name!:    #roleReference
	})

	// A set of references to additional linguistic schemas that may
	// be referenced by objects in this linguistic schema
	#namespaces: close({
		{[=~"^.+$"]: #lsdlReference}
	})

	#nonEmptyString: strings.MinRunes(1)

	// A noun phrasing on a linguistic relationship
	#nounPhrasing: close({
		Noun!:   #nounPhrasingProperties
		State?:  _
		Weight?: _
	})

	// Properties of a noun phrasing
	#nounPhrasingProperties: close({
		Subject!:              #roleReference
		Nouns!:                #words
		PrepositionalPhrases?: #prepPhrases
	})

	#nullableBooleanValue: null | bool

	#nullableNumberValue: null | number

	#nullableTextValue: null | string

	// One or more number values to use in a condition
	#numberValues: matchN(1, [#nullableNumberValue, list.MaxItems(1) & [...#nullableNumberValue] & [_, ...]])

	// The phrasings on a linguistic relationship
	#phrasing: matchN(2, [matchN(1, [#attributePhrasing, #namePhrasing, #adjectivePhrasing, #dynamicAdjectivePhrasing, #nounPhrasing, #dynamicNounPhrasing, #prepositionPhrasing, #verbPhrasing]), #sharedPhrasingProperties])

	#phrasings: [...#phrasing] & [_, ...]

	// A prepositional phrase used in a phrasing
	#prepPhrase: close({
		Prepositions!: #words
		Object!:       #roleReference
	})

	// Prepositional phrases used in a phrasing
	#prepPhrases: [...#prepPhrase] & [_, ...]

	// A preposition phrasing on a linguistic relationship
	#prepositionPhrasing: close({
		Preposition!: #prepositionPhrasingProperties
		State?:       _
		Weight?:      _
	})

	// Properties of a preposition phrasing
	#prepositionPhrasingProperties: close({
		Subject!:              #roleReference
		Prepositions!:         #words
		Object!:               #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// A relationship in the linguistic schema
	#relationship: close({
		// The conceptual model object which embodies the relationship
		Binding?:       #conceptualEntityBinding
		State?:         #state
		Weight?:        #weight
		Roles?:         #roles
		SemanticSlots?: #semanticSlots
		Conditions?:    #conditions
		Phrasings?:     #phrasings
	})

	// The relationships in the linguistic schema
	#relationships: struct.MinFields(1) & close({
		{[=~"^.+$"]: #relationship}
	})

	// A role in a linguistic relationship.
	#role: matchN(1, [#identifier, #fullRole])

	// A reference to a role in a linguistic relationship
	#roleReference: matchN(1, [#identifier, #fullRoleReference])

	// The roles in a linguistic relationship
	#roles: struct.MinFields(1) & close({
		{[=~"^.+$"]: #role}
	})

	// Defines how roles fill certain common semantic slots (aka
	// thematic relations) in the relationship
	#semanticSlots: close({
		Where?:       #roleReference
		When?:        #roleReference
		Occurrences?: #roleReference
	})

	#sharedPhrasingProperties: {
		State?:  #state
		Weight?: #weight
		...
	}

	// Indicates the state of an object in the linguistic schema.
	#state: "UserAuthored" | "Generated" | "Deleted"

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
	#verbPhrasing: close({
		Verb!:   #verbPhrasingProperties
		State?:  _
		Weight?: _
	})

	// Properties of a verb phrasing
	#verbPhrasingProperties: close({
		Subject?:              #roleReference
		Verbs!:                #words
		IndirectObject?:       #roleReference
		Object?:               #roleReference
		PrepositionalPhrases?: #prepPhrases
	})

	// Indicates a weight to apply to an object when selecting between
	// ambiguous alternatives. A higher weight is a stronger
	// preference for selecting the object.
	#weight: >=0 & <=1

	// A term in the linguistic schema
	#word: matchN(1, [#nonEmptyString, #fullWord])

	// Properties of a term in the linguistic schema
	#wordProperties: close({
		// The part of speech of the term
		Type?:   "Noun"
		State?:  #state
		Weight?: #weight
	})

	// A list of terms in the linguistic schema
	#words: [...#word] & [_, ...]
}
