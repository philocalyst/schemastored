// Hayagriva
//
// A bibliography management format for the modern age.
package mypackage

import "list"

#Hayagriva: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/hayagriva.json")
	{
		...
	} & {
		[string]: #topLevelEntry
	}

	// Affiliated People
	#affiliatedList: list.UniqueItems() & [...close({
		role!:  #roleType
		names!: #personOrList
	})]

	// A calendar date in ISO 8601 format.
	#date: matchN(>=1, [int & >=0, =~"^([+-~]?\\d{4,})(-(0[1-9]|1[0-2])(-(0[1-9]|[12][0-9]|3[01]))?)?$"])

	// Bibliography Entry
	//
	// A single bibliography entry.
	#entry: close({
		type?:          #entryType
		title?:         #formattableString
		author?:        #personOrList
		date?:          #date
		parent?:        #parentOrArray
		abstract?:      #formattableString
		genre?:         #formattableString
		editor?:        #personOrList
		affiliated?:    #affiliatedList
		"call-number"?: #formattableString
		publisher?:     #publisher
		location?:      #formattableString
		organization?:  #formattableString
		issue?:         #numericOrString
		volume?:        #numericOrString

		// Volume Total
		//
		// The total number of volumes, parts, seasons, etc., in the
		// series that contains this entry.
		"volume-total"?: int
		edition?:        #numericOrString
		"page-range"?:   #numericOrString

		// Page Total
		//
		// The total number of pages in the entry.
		"page-total"?:       int
		"time-range"?:       #timestampRange
		runtime?:            #timestamp
		url?:                #url
		"serial-number"?:    #serialNumber
		language?:           #language
		archive?:            #formattableString
		"archive-location"?: #formattableString
		note?:               #formattableString
	})

	// Entry Type
	//
	// The media type of the entry. Often determines the structure of
	// references.
	#entryType: =~"^([Aa]rticle|[Cc]hapter|[Ee]ntry|[Aa]nthos|[Rr]eport|[Tt]hesis|[Ww]eb|[Ss]cene|[Aa]rtwork|[Pp]atent|[Cc]ase|[Nn]ewspaper|[Ll]egislation|[Mm]anuscript|[Oo]riginal|[Pp]ost|[Mm]isc|Performance|performance|[Pp]eriodical|[Pp]roceedings|[Bb]ook|[Bb]log|reference|Reference|[Cc]onference|[Aa]nthology|[Rr]epository|[Tt]hread|[Vv]ideo|[Aa]udio|[Ee]xhibition)$"

	#formattableString: matchN(1, [string, close({
		// Value
		value!: string

		// Verbatim
		//
		// If true, disables text case transformations.
		"verbatim"?: bool

		// Short Form
		//
		// A short form that a citation style can choose to render over
		// the longer form.
		"short"?:  string
		verbatim?: _
		if verbatim != _|_ {
			value!: _
		}
		short?: _
		if short != _|_ {
			value!: _
		}
		{}
	})])

	// The Language of the entry.
	#language: =~"^[a-z]{2,3}(-[A-Z][a-z]{3,4})?(-[A-Z]{2})?$"

	// A numeric or string value.
	#numericOrString: number | string

	#parentOrArray: matchN(1, [#entry, list.UniqueItems() & [...#entry]])

	#person: matchN(1, [string, close({
		// Name
		//
		// The family name of the person.
		name!: string

		// Given Name
		//
		// The given name of the person.
		"given-name"?: string

		// Prefix
		//
		// The prefix of the person's name.
		prefix?: string

		// Suffix
		//
		// The suffix of the person's name.
		suffix?: string

		// Alias
		//
		// An alias for the person.
		alias?: string
	})])

	// Person or List
	#personOrList: matchN(1, [#person, list.UniqueItems() & [...#person]])

	#publisher: matchN(1, [string, close({
		// Publisher Name
		//
		// The name of the publisher.
		name!: string

		// Publisher Location
		//
		// The location of the publisher.
		location?: string
	})])

	#roleType: "translator" | "afterword" | "foreword" | "introduction" | "annotator" | "commentator" | "holder" | "compiler" | "founder" | "collaborator" | "organizer" | "cast-member" | "composer" | "producer" | "executive-producer" | "writer" | "cinematography" | "director" | "illustrator" | "narrator"

	// Any serial number, including article numbers. If you have
	// serial numbers of well-known schemes like `doi`, you should
	// put them into the serial number as a dictionary. Hayagriva
	// will recognize and specially treat `doi`, `isbn`, `issn`,
	// `pmid`, `pmcid`, and `arxiv`. You can also include `serial`
	// for the serial number when you provide other formats as well.
	#serialNumber: matchN(1, [string, number, {
		// DOI
		//
		// Digital Object Identifier.
		doi?: string

		// ISBN
		//
		// International Standard Book Number.
		isbn?: string

		// ISSN
		//
		// International Standard Serial Number.
		issn?: string

		// PMID
		//
		// PubMed Identifier.
		pmid?: string

		// PMCID
		//
		// PubMed Central Identifier.
		pmcid?: string

		// arXiv
		//
		// arXiv Identifier.
		arxiv?: string

		// Serial Number
		//
		// Serial number.
		serial?: string
		{[!~"^(doi|isbn|issn|pmid|pmcid|arxiv|serial)$"]: string}
	}])

	// A timestamp represents some time in a piece of media. It is
	// given as a string of the form DD:HH:MM:SS,msms but everything
	// except MM:SS can be omitted. The left-most time denomination
	// allows values that could overflow into the next-largest
	// denomination if that is not specified.
	#timestamp: =~"^(\\d+:[0-5]\\d|\\d{1,2}:[0-5]?\\d:[0-5]\\d|\\d{1,2}:[0-2]?\\d:[0-5]?\\d:[0-5]\\d)(,\\d+)?$"

	// A range of timestamps is a string containing two timestamps
	// separated by a hyphen. The left-most time denomination in each
	// timestamp allows values that could overflow into the
	// next-largest denomination if that is not specified.
	#timestampRange: =~"^(\\d+:[0-5]\\d|\\d{1,2}:[0-5]?\\d:[0-5]\\d|\\d{1,2}:[0-2]?\\d:[0-5]?\\d:[0-5]\\d)(,\\d+)?-(\\d+:[0-5]\\d|\\d{1,2}:[0-5]?\\d:[0-5]\\d|\\d{1,2}:[0-2]?\\d:[0-5]?\\d:[0-5]\\d)(,\\d+)?$"

	#topLevelEntry: matchN(2, [#entry, {
		type!: #entryType
		...
	}]) & {
		...
	}

	// Canonical public URL of the entry, can have access date.
	#url: matchN(1, [string, close({
		// URL Value
		//
		// The URL value.
		value!: string
		date?:  #date
	})])
}
