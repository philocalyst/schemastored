// Manifest
//
// This is a JSON-Schema which can validate an 'okh.toml' file,
// which holds an Open Source Hardware (OSH) projects Open
// Know-How (OKH) meta-data.
package mypackage

import (
	"list"
	"time"
	"net"
)

#Okh: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://w3id.org/oseg/schema/okh.schema.json")
	matchN(2, [matchIf({
		tsdc!: list.MatchN(>=1, "3DP")
		...
	}, {
		material?:           string
		"printing-process"?: "FDM" | "SLA" | "SLS" | "MJF" | "DMLS"
		...
	}, _) & {
		...
	}, matchIf({
		tsdc!: list.MatchN(>=1, "PCB")
		...
	}, {
		"component-sides"?: number
		"2d-size-mm"?: list.MaxItems(2) & [_, _, ...] & [...number]
		...
	}, _) & {
		...
	}]) & close({
		// Link to OKH JSON-Schema
		$schema?:                  "https://json.schemastore.org/okh.schema.json" | "https://w3id.org/oseg/schema/okh.schema.json"
		attestation?:              #relPathOrWebUrlMulti
		auxiliary?:                #auxiliary
		bom?:                      #bom
		"contribution-guide"?:     #relPathOrWebUrl
		"cpc-patent-class"?:       #cpcId
		"documentation-language"?: #languageMulti

		// ODRL-ID representing the development stage of the
		// documentation; get it from: <https://w3id.org/oseg/ont/otrl>
		"documentation-readiness-level"?: matchN(1, ["ODRL-1", "ODRL-2", "ODRL-3", "ODRL-3*", "ODRL-4"])
		export?: #export
		forkOf?: #webUrl

		// functional description, e.g. what it actually does, what
		// problem it solves, for whom, under which conditions etc.\
		// So if you wish that someone finds & uses your OSH specifically
		// e.g. for COVID-19-crisis response, include relevant keywords
		// in this field
		function!: string
		image?:    #imageMulti
		license!:  #spdxLicenseExpression

		// organization/individual behind the hardware design (holder of
		// intellectual property)
		licensor!: matchN(>=1, [#stringMulti, [...#agent], #agent])
		"manufacturing-instructions"?: #relPathOrWebUrlMulti
		mass?:                         #mass
		name!:                         #name

		// version of OKH specification the OSH projects metadata follows
		// (different version → different data fields in this file). In
		// the past this was 'OKH-LOSHv1.0' for a long time; now it
		// should be a minor version release of the OKH spec, e.g. '2.4'.
		okhv!:               "OKH-LOSHv1.0" | "2.3" | "2.4"
		organization?:       #organizationMulti
		"outer-dimensions"?: #outerDimensions

		// physical component(s) of this open source hardware module, for
		// which technical documentation (design files etc.) is available
		// under a free/open license
		part?: [...#part]
		publication?: #doiOrWebUrlMulti
		rdf?:         #rdfNamespace
		readme?:      #relPathOrWebUrlMulti
		release?:     #relPathOrWebUrl
		repo!:        #webUrl

		// associated software package(s) used to operate this piece of
		// open source hardware
		software?: [...#software]
		source?:                #source
		"standard-compliance"?: #stringMulti

		// OTRL-ID representing the development stage of the OSH module;
		// get it from: <https://w3id.org/oseg/ont/otrl>
		"technology-readiness-level"?: matchN(1, ["OTRL-1", "OTRL-2", "OTRL-3", "OTRL-4", "OTRL-5", "OTRL-6"])
		tsdc?:          #tsdc
		"user-manual"?: #relPathOrWebUrlMulti

		// version of this Module, preferably following the [semantic
		// versioning-scheme
		// v2.0.0](https://semver.org/#semantic-versioning-200)
		version?: string
	})

	// a text and the language it is written in
	#: "lang-text": close({
		// the text content
		text!:     string
		language!: #language
	})

	// A person or organization
	#agent: matchN(>=1, [#person, #organization])

	#auxiliary: #relPathOrWebUrlMulti

	#bom: #relPathOrWebUrlMulti

	#cpcId: matchN(>=1, [=~"^[A-HY][0-9]{2}[A-HJ-NP-Z]( ?[12]?[0-9]{1,3}[/][0-9]{2,6})?$", [...=~"^[A-HY][0-9]{2}[A-HJ-NP-Z]( ?[12]?[0-9]{1,3}[/][0-9]{2,6})?$"]])

	#date: time.Format("2006-01-02")

	#doi: =~"^(doi: |DOI: |https://doi.org/)?10\\.\\d{4,9}\\/[-._;()/:a-zA-Z0-9]+$"

	#doiOrWebUrl: matchN(>=1, [#doi, #webUrl])

	#doiOrWebUrlMulti: matchN(>=1, [#doiOrWebUrl, [...#doiOrWebUrl]])

	#email: string

	#export: #relPathOrWebUrlMulti

	#image: matchN(>=1, [#relPathOrWebUrl, #imageObject])

	#imageMulti: matchN(>=1, [#image, [...#image]])

	// a single image reference (project relative path or absolute
	// URL), optionally with additional meta-data
	#imageObject: close({
		location!: #relPathOrWebUrl

		// Human oriented description of what is visible in the image.
		// This matters for example:
		// - for visually impaired or blind people
		// - in case the image is for some reason not available
		// - to put as a caption next to the image
		depicts?: matchN(>=1, [string, #."lang-text", [...#."lang-text"]])

		// Denotes the slot the image fills within the subject it belongs
		// to.
		// You may also think of it as the 'role' the image plays for its
		// parent.
		// The available slots are predefined,
		// see the [OKH image
		// slots](http://w3id.org/oseg/ont/okhimg#slots);
		// there you will also read about the ability to define custom
		// ones,
		// though you might also consider proposing a new common tag
		// [in an
		// issue](https://github.com/iop-alliance/OpenKnowHow/issues/new).
		// An image can fill multiple slots,
		// but each slot can be filled at most once.
		// This is useful for things like the projects icon,
		// or the left-side view of the 3D model.
		slots?: [...matchN(1, [=~"^c_[0-9a-z._-]+$", "icon-main" | "icon-main-bw" | "logo" | "logo-bw" | "model-3d" | "model-from-back" | "model-from-below" | "model-from-front" | "model-from-left" | "model-from-right" | "model-from-above" | "model-main" | "organization-logo" | "organization-logo-bw" | "photo-packaging" | "photo-thing-main" | "social" | "symbol"])]

		// Links to a tag fit to describe the image.
		// The available tags are predefined,
		// see the [OKH image tags](http://w3id.org/oseg/ont/okhimg#tags);
		// there you will also read about the ability to define custom
		// ones,
		// though you might also consider proposing a new common tag
		// [in an
		// issue](https://github.com/iop-alliance/OpenKnowHow/issues/new).
		// An image can have multiple tags
		// and each tag can be used by multiple images
		// even within a single project.
		tags?: [...matchN(1, [=~"^c_[0-9a-z._-]+$", "art" | "assembly" | "bw" | "color" | "diagram" | "drawing" | "gray" | "icon" | "logo" | "model" | "photo" | "screenshot"])]
	})

	// Language as a BCP 47 language tag
	#language: =~"^(((en-GB-oed|i-ami|i-bnn|i-default|i-enochian|i-hak|i-klingon|i-lux|i-mingo|i-navajo|i-pwn|i-tao|i-tay|i-tsu|sgn-BE-FR|sgn-BE-NL|sgn-CH-DE)|(art-lojban|cel-gaulish|no-bok|no-nyn|zh-guoyu|zh-hakka|zh-min|zh-min-nan|zh-xiang))|((([A-Za-z]{2,3}(-([A-Za-z]{3}(-[A-Za-z]{3}){0,2}))?)|[A-Za-z]{4}|[A-Za-z]{5,8})(-([A-Za-z]{4}))?(-([A-Za-z]{2}|[0-9]{3}))?(-([A-Za-z0-9]{5,8}|[0-9][A-Za-z0-9]{3}))*(-([0-9A-WY-Za-wy-z](-[A-Za-z0-9]{2,8})+))*(-(x(-[A-Za-z0-9]{1,8})+))?)|(x(-[A-Za-z0-9]{1,8})+))$"

	// IETF BCP 47 language tag(s)
	#languageMulti: matchN(>=1, [[...#language], #language])

	// Mass of the part in g (grams).
	#mass: >0

	// working title of the OSH Module or Part
	#name: string

	// An organization such as a school, NGO, corporation, club, etc.
	#organization: {
		email?: #email

		// Name of the organization
		name?: string
		url?:  #webUrl
		...
	}

	#organizationMulti: matchN(>=1, [#stringMulti, #organization, [...#organization]])

	// Outer dimensions of the OSH module or part in mm (millimeters),
	// which completely encompass the product.
	#outerDimensions: close({
		depth!:  >0
		height!: >0
		width!:  >0
	})

	// a physical component of an open source hardware module, for
	// which technical documentation (design files etc.) is available
	// under a free/open license
	#part: matchN(1, [{
		source!: _
		...
	}, {
		export!: _
		...
	}]) & close({
		auxiliary?:          #auxiliary
		export?:             #export
		image?:              #imageMulti
		mass?:               #mass
		name!:               #name
		"outer-dimensions"?: #outerDimensions
		source?:             #source
		tsdc?:               #tsdc
	})

	// A person (alive, dead, undead, or fictional)
	#person: {
		email?: #email

		// Full name of the person
		name?: string
		url?:  #webUrl
		...
	}

	#rdfNamespace: close({
		namespace!: string
		prefix?:    string
	})

	#relPath: matchN(0, [matchN(>=1, [null | bool | number | =~"^[a-z]*:" | [...] | {
		...
	}, null | bool | number | =~"^//" | [...] | {
		...
	}, null | bool | number | =~"(?:.*/)?\\.\\.(?:/.*)?" | [...] | {
		...
	}])]) & string

	#relPathOrWebUrl: matchN(>=1, [#webUrl & string, #relPath & string])

	#relPathOrWebUrlMulti: matchN(>=1, [#relPathOrWebUrl, [...#relPathOrWebUrl]])

	#software: close({
		"installation-guide"?: #relPathOrWebUrl
		release!:              #relPathOrWebUrl
	})

	#source: #relPathOrWebUrlMulti

	// A valid SPDX license expression
	#spdxLicenseExpression: string

	#stringMulti: matchN(>=1, [string, [...string]])

	#tsdc: #stringMulti

	#webUrl: net.AbsURL & =~"^https?://"

	#webUrlMulti: matchN(>=1, [#webUrl, [...#webUrl]])
}
