// IPTC ninjs - News in JSON - version 1.1 (approved, 2014-03-12)
// / document revision of 2017-09-05: syntax error corrected
//
// A news item as JSON object -- copyright 2014 IPTC -
// International Press Telecommunications Council - www.iptc.org
// - This document is published under the Creative Commons
// Attribution 3.0 license, see
// http://creativecommons.org/licenses/by/3.0/ $$comment: as of
// 2014-03-13
package mypackage

import (
	"net"
	"time"
)

#Ninjs_1_1: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	_schema
	_schema: {
		@jsonschema(id="http://www.iptc.org/std/ninjs/ninjs-schema_1.1.json")
		close({
			// The identifier for this news object
			uri!: net.AbsURL

			// The generic news type of this news object
			type?: "text" | "audio" | "video" | "picture" | "graphic" | "composite"

			// A MIME type which applies to this news object
			mimetype?: string

			// Indicates how complete this representation of a news item is
			representationtype?: "complete" | "incomplete"

			// An identifier for the kind of content of this news object
			profile?: string

			// The version of the news object which is identified by the uri
			// property
			version?: string

			// The date and time when this version of the news object was
			// created
			versioncreated?: time.Time

			// The date and time before which all versions of the news object
			// are embargoed. If absent, this object is not embargoed.
			embargoed?: time.Time

			// The publishing status of the news object, its value is *usable*
			// by default.
			pubstatus?: "usable" | "withheld" | "canceled"

			// The editorial urgency of the content from 1 to 9. 1 represents
			// the highest urgency, 9 the lowest.
			urgency?: number

			// The person or organisation claiming the intellectual property
			// for the content.
			copyrightholder?: string

			// Any necessary copyright notice for claiming the intellectual
			// property for the content.
			copyrightnotice?: string

			// A natural-language statement about the usage terms pertaining
			// to the content.
			usageterms?: string

			// The human language used by the content. The value should follow
			// IETF BCP47
			language?: string

			// An individual human being
			person?: [...close({
				// The name of a person
				name?: string

				// The relationship of the content of the news object to the
				// person
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the person
				scheme?: net.AbsURL

				// The code for the person in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// An administrative and functional structure which may act as as
			// a business, as a political party or not-for-profit party
			organisation?: [...close({
				// The name of the organisation
				name?: string

				// The relationship of the content of the news object to the
				// organisation
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the organisation
				scheme?: net.AbsURL

				// The code for the organisation in a scheme (= controlled
				// vocabulary) which is identified by the scheme property
				code?: string

				// Symbols used for a financial instrument linked to the
				// organisation at a specific market place
				symbols?: [...close({
					// Ticker symbol used for the financial instrument
					ticker?: string

					// Identifier for the marketplace which uses the ticker symbols of
					// the ticker property
					exchange?: string
				})]
			})]

			// A named location
			place?: [...close({
				// The name of the place
				name?: string

				// The relationship of the content of the news object to the place
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the place
				scheme?: net.AbsURL

				// The code for the place in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string

				{[=~"^geometry_[a-zA-Z0-9_]+" & !~"^(name|rel|scheme|code)$"]: {
					...
				}}
			})]

			// A concept with a relationship to the content
			subject?: [...close({
				// The name of the subject
				name?: string

				// The relationship of the content of the news object to the
				// subject
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the subject
				scheme?: net.AbsURL

				// The code for the subject in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Something which happens in a planned or unplanned manner
			event?: [...close({
				// The name of the event
				name?: string

				// The relationship of the content of the news object to the event
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the event
				scheme?: net.AbsURL

				// The code for the event in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// Something material, excluding persons
			object?: [...close({
				// The name of the object
				name?: string

				// The relationship of the content of the news object to the
				// object
				rel?: string

				// The identifier of a scheme (= controlled vocabulary) which
				// includes a code for the object
				scheme?: net.AbsURL

				// The code for the object in a scheme (= controlled vocabulary)
				// which is identified by the scheme property
				code?: string
			})]

			// The name(s) of the creator(s) of the content
			byline?: string

			// A brief and snappy introduction to the content, designed to
			// catch the reader's attention
			headline?: string

			// The name of the location from which the content originates.
			located?: string

			// Wrapper for different renditions of non-textual content of the
			// news object
			renditions?: close({
				{[=~"^[a-zA-Z0-9]+"]: close({
					// The URL for accessing the rendition as a resource
					href?: net.AbsURL

					// A MIME type which applies to the rendition
					mimetype?: string

					// A title for the link to the rendition resource
					title?: string

					// For still and moving images: the height of the display area
					// measured in pixels
					height?: number

					// For still and moving images: the width of the display area
					// measured in pixels
					width?: number

					// The size of the rendition resource in bytes
					sizeinbytes?: number
				})
				}
			})

			// Content of news objects which are associated with this news
			// object.
			associations?: close({
				{[=~"^[a-zA-Z0-9]+"]: _schema}
			})

			{[=~"^description_[a-zA-Z0-9_]+" & !~"^(uri|type|mimetype|representationtype|profile|version|versioncreated|embargoed|pubstatus|urgency|copyrightholder|copyrightnotice|usageterms|language|person|organisation|place|subject|event|object|byline|headline|located|renditions|associations)$"]: string}

			{[=~"^body_[a-zA-Z0-9_]+" & !~"^(uri|type|mimetype|representationtype|profile|version|versioncreated|embargoed|pubstatus|urgency|copyrightholder|copyrightnotice|usageterms|language|person|organisation|place|subject|event|object|byline|headline|located|renditions|associations)$"]: string}
		})
	}
}
