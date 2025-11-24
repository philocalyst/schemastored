// IPTC ninjs - News in JSON - version 1.4 (approved, 18 May 2022)
//
// A news item as JSON object -- copyright 2022 IPTC -
// International Press Telecommunications Council - www.iptc.org
// - This document is published under the Creative Commons
// Attribution 4.0 license, see
// http://creativecommons.org/licenses/by/4.0/
package mypackage

import (
	"net"
	"time"
)

#Ninjs_1_4: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	_schema
	_schema: {
		@jsonschema(id="http://www.iptc.org/std/ninjs/ninjs-schema_1.4.json")
		close({
			// Standard
			//
			// An object with information about standard, version and schema
			// this instance is valid against. nar:standard,
			// nar:standardversion and xml:schema issue #43. (Added in
			// version 1.3)
			$standard?: close({
				// Name of standard.
				//
				// For example ninjs. nar:standard
				name?: string

				// Version of standard.
				//
				// For example 1.3. nar:standardversion
				version?: string

				// Schema
				//
				// The uri of the json schema to use for validation.
				schema?: net.AbsURL
			})

			// Uniform Resource Identifier
			//
			// The identifier for this news object. nar:newsItem@guid
			uri!: net.AbsURL

			// Type
			//
			// The generic news type of this news object. (Value 'component'
			// added in version 1.2 as issue #21.). nar:itemClass
			type?: "text" | "audio" | "video" | "picture" | "graphic" | "composite" | "component"

			// MIME type
			//
			// A MIME type which applies to this news object. nar:contentType
			mimetype?: string

			// Representation type
			//
			// Indicates how complete this representation of a news item is.
			// No mapping to nar. Specific for ninjs.
			representationtype?: "complete" | "incomplete"

			// Profile
			//
			// An identifier for the structure of the news object. This can be
			// any string but we suggest something identifying the structure
			// of the content such as 'text-only' or 'text-photo'. Profiles
			// are typically provider-specific. nar:profile
			profile?: string

			// Version
			//
			// The version of the news object which is identified by the uri
			// property. nar:newsItem@version
			version?: string

			// First created
			//
			// Indicates when the first version of the item was created.
			// (Added in version 1.2 from issue #5). nar:firstCreated
			firstcreated?: time.Time

			// Version created
			//
			// The date and time when this version of the news object was
			// created. nar:versionCreated
			versioncreated?: time.Time

			// Content created
			//
			// The date and time when the content of this ninjs object was
			// originally created. For example an old photo that is now
			// handled as a ninjs object. nar:contentCreated (Added in 1.4)
			contentcreated?: time.Time

			// Embargoed
			//
			// The date and time before which all versions of the news object
			// are embargoed. If absent, this object is not embargoed.
			// nar:embargoed
			embargoed?: time.Time

			// Publication status
			//
			// The publishing status of the news object, its value is *usable*
			// by default. nar:pubStatus
			pubstatus?: "usable" | "withheld" | "canceled"

			// Urgency
			//
			// The editorial urgency of the content from 1 to 9. 1 represents
			// the highest urgency, 9 the lowest. nar:urgency
			urgency?: number

			// Copyright holder
			//
			// The person or organisation claiming the intellectual property
			// for the content. nar:copyrightHolder
			copyrightholder?: string

			// Copyright notice
			//
			// Any necessary copyright notice for claiming the intellectual
			// property for the content. nar:copyrightNotice
			copyrightnotice?: string

			// Usage terms
			//
			// A natural-language statement about the usage terms pertaining
			// to the content. nar:usageTerms
			usageterms?: string

			// Editorial note
			//
			// A note that is intended to be read by internal staff at the
			// receiving organisation, but not published to the end-user.
			// (Added in version 1.2 from issue #6.) . ednote: nar:edNote
			ednote?: string

			// Language
			//
			// The human language used by the content. The value should follow
			// IETF BCP47. nar:language
			language?: string

			// Person
			//
			// An individual human being. nar:subject
			person?: [...close({
				// Name
				//
				// The name of a person
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// person
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the person
				scheme?: net.AbsURL

				// Code
				//
				// The code for the person in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Organisation
			//
			// An administrative and functional structure which may act as as
			// a business, as a political party or not-for-profit party.
			// nar:subject
			organisation?: [...close({
				// Name
				//
				// The name of the organisation
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// organisation
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the organisation
				scheme?: net.AbsURL

				// Code
				//
				// The code for the organisation in a scheme (= controlled
				// vocabulary) which is identified by the scheme property
				code?: string

				// Symbols
				//
				// Symbols used for a financial instrument linked to the
				// organisation at a specific market place
				symbols?: [...close({
					// Ticker
					//
					// Ticker symbol used for the financial instrument
					ticker?: string

					// Exchange
					//
					// Identifier for the marketplace which uses the ticker symbols of
					// the ticker property
					exchange?: string
				})]
			})]

			// Place
			//
			// A named location. nar:subject
			place?: [...close({
				// Name
				//
				// The name of the place
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the place
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the place
				scheme?: net.AbsURL

				// Code
				//
				// The code for the place in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string

				{[=~"^geometry_[a-zA-Z0-9_]+" & !~"^(name|rel|scheme|code)$"]: {
					...
				}}
			})]

			// Subject
			//
			// A concept with a relationship to the content. nar:subject
			subject?: [...close({
				// Name
				//
				// The name of the subject
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// subject
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the subject
				scheme?: net.AbsURL

				// Code
				//
				// The code for the subject in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Event
			//
			// Something which happens in a planned or unplanned manner. nar:?
			event?: [...close({
				// Name
				//
				// The name of the event
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the event
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the event
				scheme?: net.AbsURL

				// Code
				//
				// The code for the event in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Object
			//
			// Something material, excluding persons. nar:subject
			object?: [...close({
				// Name
				//
				// The name of the object
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// object
				rel?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the object
				scheme?: net.AbsURL

				// Code
				//
				// The code for the object in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Info source
			//
			// A party (person or organisation) which originated, modified,
			// enhanced, distributed, aggregated or supplied the content or
			// provided some information used to create or enhance the
			// content. (Added in version 1.2 according to issue #15.) .
			// infosource: nar:infoSource
			infosource?: [...close({
				// Name
				//
				// The name of the infosource
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// infosource
				rel?: string

				// Schema
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the infosource
				scheme?: net.AbsURL

				// Code
				//
				// The code for the infosource in a scheme (= controlled
				// vocabulary) which is identified by the scheme property
				code?: string
			})]

			// Title
			//
			// A short natural-language name for the item. (Added in version
			// 1.2 according to issue #9). nar:itemMeta/title
			title?: string

			// Byline
			//
			// The name(s) of the creator(s) of the content. nar:by
			byline?: string

			// Headline
			//
			// A brief and snappy introduction to the content, designed to
			// catch the reader's attention. nar:headline
			headline?: string

			// Slugline
			//
			// A human-readable identifier for the item. (Added in version 1.2
			// from issue #4.). nar:slugline
			slugline?: string

			// Located
			//
			// The name of the location from which the content originates.
			// nar:located
			located?: string

			// Character count
			//
			// The total character count in the article excluding figure
			// captions. (Added in version 1.2 according to issue #27.).
			// nar:charcount
			charcount?: number

			// Word count
			//
			// The total number of words in the article excluding figure
			// captions. (Added in version 1.2 according to issue #27.).
			// nar:wordcount
			wordcount?: number

			// Renditions
			//
			// Wrapper for different renditions of the news object.
			// nar:remoteContent
			renditions?: close({
				{[=~"^[a-zA-Z0-9_]+"]: close({
					// href
					//
					// The URL for accessing the rendition as a resource.
					// nar:remoteContent@ref
					href?: net.AbsURL

					// mimetype
					//
					// A MIME type which applies to the rendition.
					// nar:remoteContent@contenttype
					mimetype?: string

					// Title
					//
					// A title for the link to the rendition resource
					title?: string

					// Height
					//
					// For still and moving images: the height of the display area
					// measured in pixels. nar:remoteContent@height
					height?: number

					// Width
					//
					// For still and moving images: the width of the display area
					// measured in pixels. nar:remoteContent@width
					width?: number

					// Size in bytes
					//
					// The size of the rendition resource in bytes
					sizeinbytes?: number

					// Duration
					//
					// The total time duration of the content in seconds. (Added in
					// version 1.2. Issue #18). nar:remoteContent@duration
					duration?: number

					// Format
					//
					// A refinement of a generic content type (i.e. IANA MIME type) by
					// a literal string value. (Added in version 1.2. Issue #18).
					// nar:remoteContent@contenttypevariant and
					// nar:remoteContent@format
					format?: string
				})
				}
			})

			// Content of news objects which are associated with this news
			// object. nar:link
			associations?: close({
				{[=~"^[a-zA-Z0-9_]+"]: _schema}
			})

			// Alternative id
			//
			// Alternative identifiers of the item. It is up to the individual
			// provider to name and set type on the alternative identifiers
			// they like to use. nar:altId issue #3. (Added in version 1.3)
			altids?: {
				...
			}

			// Trust indicator
			//
			// An array of objects to allow links to documents about trust
			// indicators. (nar:link) issue #44. (Added in version 1.3)
			trustindicator?: [...close({
				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the trust indicator
				scheme?: net.AbsURL

				// Code
				//
				// The code for the trust indicator in a scheme (= controlled
				// vocabulary) which is identified by the scheme property
				code?: string

				// Title
				//
				// The title of the resource being referenced.
				title?: string

				// href
				//
				// The URL for accessing the trust indicator resource.
				href?: net.AbsURL
			})]

			// Genre
			//
			// A nature, intellectual or journalistic form of the content.
			// nar:genre. (Added in version 1.3)
			genre?: [...close({
				// Name
				//
				// The name of the genre
				name?: string

				// Scheme
				//
				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the genre. Normally
				// http://cv.iptc.org/newscodes/genre/
				scheme?: net.AbsURL

				// Code
				//
				// The code for the genre in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Expires
			//
			// The date and time after which the Item is no longer considered
			// editorially relevant by its provider. nar:expires (Added in
			// 1.4)
			expires?: time.Time

			// Rights information
			//
			// Expression of rights to be applied to content. nar:rightsInfo
			// (Added in 1.4)
			rightsinfo?: matchN(1, [{
				linkedrights!: _
				...
			}, {
				encodedrights!: _
				...
			}]) & {
				// Language id
				//
				// Identifier for the Rights Expression language used. nar:@langid
				langid?: net.AbsURL

				// Linked rights
				//
				// A link from the current Item to Web resource with rights
				// related information. nar:link
				linkedrights?: net.AbsURL

				// Encoded Rights
				//
				// Contains a rights expression as defined by a Rights Expression
				// Language. nar:rightsExpressionXML or nar:rightsExpressionData
				encodedrights?: string
				...
			}

			{[=~"^description_[a-zA-Z0-9_]+" & !~"^(\\$standard|uri|type|mimetype|representationtype|profile|version|firstcreated|versioncreated|contentcreated|embargoed|pubstatus|urgency|copyrightholder|copyrightnotice|usageterms|ednote|language|person|organisation|place|subject|event|object|infosource|title|byline|headline|slugline|located|charcount|wordcount|renditions|associations|altids|trustindicator|genre|expires|rightsinfo)$"]: string}

			{[=~"^body_[a-zA-Z0-9_]+" & !~"^(\\$standard|uri|type|mimetype|representationtype|profile|version|firstcreated|versioncreated|contentcreated|embargoed|pubstatus|urgency|copyrightholder|copyrightnotice|usageterms|ednote|language|person|organisation|place|subject|event|object|infosource|title|byline|headline|slugline|located|charcount|wordcount|renditions|associations|altids|trustindicator|genre|expires|rightsinfo)$"]: string}

			{[=~"^headline_[a-zA-Z0-9_]+" & !~"^(\\$standard|uri|type|mimetype|representationtype|profile|version|firstcreated|versioncreated|contentcreated|embargoed|pubstatus|urgency|copyrightholder|copyrightnotice|usageterms|ednote|language|person|organisation|place|subject|event|object|infosource|title|byline|headline|slugline|located|charcount|wordcount|renditions|associations|altids|trustindicator|genre|expires|rightsinfo)$"]: string}
		})
	}
}
