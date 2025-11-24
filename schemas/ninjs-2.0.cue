// IPTC ninjs - News in JSON - version 2.0 (approved at IPTC
// Standards Committee October 2021)
//
// A news item as JSON object -- copyright 2021 IPTC -
// International Press Telecommunications Council - www.iptc.org
// - This document is published under the Creative Commons
// Attribution 4.0 license, see
// http://creativecommons.org/licenses/by/4.0/
package mypackage

import (
	"net"
	"time"
)

#Ninjs_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	_schema
	_schema: {
		@jsonschema(id="http://www.iptc.org/std/ninjs/ninjs-schema_2.0.json")
		close({
			// Uniform Resource Identifier
			//
			// The global unique identifier for this news object. This is the
			// only required property and should identify the ninjs object,
			// not be used for links to external resources etc.
			// nar:newsItem@guid
			uri!: net.AbsURL

			// Type
			//
			// The generic news type of this news object. (Value 'component'
			// added in version 1.2 as issue #21.). See:
			// http://cv.iptc.org/newscodes/ninature/ nar:itemClass
			type?: "text" | "audio" | "video" | "picture" | "graphic" | "composite" | "component"

			// Representation type
			//
			// Indicates how complete this representation of a news item is.
			// No mapping to nar. Specific for ninjs.
			representationtype?: "full" | "partial"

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
			// Indicates when the first version of this ninjs object was
			// created. (Added in version 1.2 from issue #5).
			// nar:firstCreated
			firstcreated?: time.Time

			// Version created
			//
			// The date and time when this version of this ninjs object was
			// created. nar:versionCreated
			versioncreated?: time.Time

			// Content created
			//
			// The date and time when the content of this ninjs object was
			// originally created. For example and old photo that is now
			// handled as a ninjs object. nar:contentCreated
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
			// The editorial urgency of the content. Values from 1 to 9. 1
			// represents the highest urgency, 9 the lowest. nar:urgency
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
			// receiving organisation, but not intended to be published.
			// (Added in version 1.2 from issue #6.). (Consider using this
			// before using the descriptions array.) ednote: nar:edNote
			ednote?: string

			// Language
			//
			// The human language used by the content. The value should follow
			// IETF BCP47. nar:language
			language?: string

			// Descriptions
			//
			// An array of one or more descriptions of the ninjs object. See
			// also ednote for information from provider to receiver.
			// Descriptions are seen as metadata. For a simple description
			// use an array with one object only containing the value
			// property. Role and contenttype are then undefined and it is up
			// to the provider.
			descriptions?: [...close({
				// Role
				//
				// The role of this description
				role?: string

				// Content Type
				//
				// The IANA (Internet Assigned Numbers Authority) MIME type of the
				// content of this description.
				contenttype?: string

				// Value
				//
				// The descriptive text identified with the above role (and
				// contenttype).
				value!: string
			})]

			// Bodies
			//
			// An array of body objects with the content as text or with
			// markup. For a simple body use an array with one object only
			// containing the value property. Role and contenttype are then
			// undefined and it is up to the provider.
			bodies?: [...close({
				// Role
				//
				// The role of this body
				role?: string

				// Content Type
				//
				// The IANA (Internet Assigned Numbers Authority) MIME type of the
				// content of this body.
				contenttype?: string

				// Character count
				//
				// The total character count in this body excluding figure
				// captions. (Added in version 1.2 according to issue #27.).
				// nar:charcount
				charcount?: number

				// Word count
				//
				// The total number of words in this body excluding figure
				// captions. (Added in version 1.2 according to issue #27.).
				// nar:wordcount
				wordcount?: number

				// Value
				//
				// The body text identified with the above role and contenttype.
				value!: string
			})]

			// Headlines
			//
			// An array of objects containing various types of headlines. For
			// a simple headline use an array with one object only containing
			// the value property. Role and contenttype are then undefined
			// and it is up to the provider.
			headlines?: [...close({
				// Role
				//
				// The role of this headline
				role?: string

				// Content Type
				//
				// The IANA (Internet Assigned Numbers Authority) MIME type of the
				// content of this headline.
				contenttype?: string

				// Value
				//
				// The headline identified with the above role and contenttype.
				value!: string
			})]

			// People
			//
			// An array of objects describing individual human beings.
			// nar:subject
			people?: [...close({
				// Name
				//
				// The name of a person
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// person
				rel?: string

				// URI
				//
				// The identifier for the person as a complete uri with the code.
				uri?: net.AbsURL

				// Literal
				//
				// The code for the person as a literal value.
				literal?: string
			})]

			// Organisations
			//
			// An array of objects describing administrative and functional
			// structures which may, for example, act as as a business, as a
			// political party or not-for-profit party. nar:subject
			organisations?: [...close({
				// Name
				//
				// The name of the organisation
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// organisation
				rel?: string

				// URI
				//
				// The identifier of the organisation as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the organisation as a literal
				literal?: string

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

			// Places
			//
			// An array of named locations. nar:subject
			places?: [...{
				// Name
				//
				// The name of the place
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the place
				rel?: string

				// URI
				//
				// The identifier for the place as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the place as a literal
				literal?: string
				...
			} & {
				...
			}]

			// Subjects
			//
			// An array of objects holding concepts with a relationship to the
			// content. nar:subject
			subjects?: [...close({
				// Name
				//
				// The name of the subject
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// subject
				rel?: string

				// URI
				//
				// The identifier of the subject as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the subject as a string literal
				literal?: string
			})]

			// Events
			//
			// An array of objects describing something which happens in a
			// planned or unplanned manner. nar:?
			events?: [...close({
				// Name
				//
				// The name of the event
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the event
				rel?: string

				// URI
				//
				// The identifier for the event as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the event as a string literal
				literal?: string
			})]

			// Objects
			//
			// An array of objects describing something material, excluding
			// persons. nar:subject
			objects?: [...close({
				// Name
				//
				// The name of the object
				name?: string

				// Relationship
				//
				// The relationship of the content of the news object to the
				// object
				rel?: string

				// URI
				//
				// The identifier for the object as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the object as a string literal
				literal?: string
			})]

			// Info sources
			//
			// An array of parties (person or organisation) which originated,
			// modified, enhanced, distributed, aggregated or supplied the
			// content or provided some information used to create or enhance
			// the content. (Added in version 1.2 according to issue #15.) .
			// infosource: nar:infoSource
			infosources?: [...close({
				// Name
				//
				// The name of the infosource
				name?: string

				// Role
				//
				// The role the infosource in relationship to the content as a
				// uri.
				role?: net.AbsURL

				// URI
				//
				// The identifier of the infosource as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the infosource as a string literal
				literal?: string
			})]

			// Title
			//
			// A short natural-language name for the item. Title is metadata,
			// use headlines for publishable headlines. (Added in version 1.2
			// according to issue #9). nar:itemMeta/title
			title?: string

			// By
			//
			// A natural-language statement about the creator (author,
			// photographer etc.) of the content. nar:by
			by?: string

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

			// Renditions
			//
			// An array of objects with different renditions of the news
			// object. nar:remoteContent
			renditions?: [...close({
				// Name
				//
				// The name of this object in the array of renditions. For example
				// 'thumbnail'
				name!: string

				// href
				//
				// The URL for accessing the rendition as a resource.
				// nar:remoteContent@ref
				href?: net.AbsURL

				// Content Type
				//
				// A MIME type which applies to this rendition.
				// nar:remoteContent@contenttype
				contenttype?: string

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
				// Binary format name. (Added in version 1.2. Issue #18).
				// nar:remoteContent@format
				format?: string
			})]

			// Associations
			//
			// An array of objects with content of news objects which are
			// associated with this news object.
			associations?: [...matchN(>=1, [{
				// The name of this object in the array of associations. For
				// example 'logo'
				name!: string
				...
			}, _schema & {
				...
			}])]

			// Alternative ids
			//
			// Alternative identifiers assigned to the content. Each
			// alternative id can have a role and a value. nar:altId issue
			// #3.
			altids?: [...close({
				// Role
				//
				// The role of the alternative id
				role?: string

				// Value
				//
				// The alternative id value
				value?: string
			})]

			// Trust indicators
			//
			// An array of objects to allow links to documents about trust
			// indicators. issue #44. (Added in version 1.3)
			trustindicators?: [...close({
				// Role
				//
				// The role of the trust indicator as a complete uri
				role?: net.AbsURL

				// Title
				//
				// The title of the resource being referenced.
				title?: string

				// href
				//
				// The URL for accessing the trust indicator resource.
				href?: net.AbsURL
			})]

			// Standard
			//
			// An object with information about standard, version and schema
			// this instance is valid against. nar:standard,
			// nar:standardversion and xml:schema issue #43. (Added in
			// version 1.3)
			standard?: close({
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

			// Genres
			//
			// A nature, intellectual or journalistic form of the content.
			// nar:genre. (Added in version 1.3)
			genres?: [...close({
				// Name
				//
				// The name of the genre
				name?: string

				// URI
				//
				// The identifier of the genre as a complete uri
				uri?: net.AbsURL

				// Literal
				//
				// The code for the genre as a string literal
				literal?: string
			})]

			// Rights information
			//
			// Expression of rights to be applied to content. nar:rightsInfo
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
		})
	}
}
