// com.sap.xsapp.schema_8.2
//
// Application Router Configuration Schema
package mypackage

import (
	"strings"
	"net"
	"list"
	"struct"
	"regexp"
)

#Xs_app: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/xs-app.json")
	welcomeFile?:            strings.MinRunes(1)
	authenticationMethod?:   "none" | "route"
	sessionTimeout?:         int & >=1
	pluginMetadataEndpoint?: strings.MinRunes(1)
	routes?: [...close({
		source!: #sourceSchema
		httpMethods?: [_, ...] & [..."DELETE" | "GET" | "HEAD" | "OPTIONS" | "POST" | "PUT" | "TRACE" | "PATCH"]
		target?:             strings.MinRunes(1)
		destination?:        strings.MinRunes(1)
		localDir?:           strings.MinRunes(1)
		csrfProtection?:     bool
		service?:            string
		endpoint?:           string
		authenticationType?: "xsuaa" | "basic" | "ias" | "none"
		identityProvider?:   strings.MinRunes(1)
		scope?:              #scopesSchema
		replace?: close({
			pathSuffixes!: [...strings.MinRunes(1)]
			vars?: [...strings.MinRunes(1)]
			services?: {
				...
			}
		})
		cacheControl?: strings.MinRunes(1)
	})]
	destinations?: [string]: close({
		logoutPath?:   strings.MinRunes(1)
		logoutMethod?: "PUT" | "POST" | "GET"
	})
	services?: [string]: close({
		endpoint?:     strings.MinRunes(1)
		logoutPath?:   strings.MinRunes(1)
		logoutMethod?: "PUT" | "POST" | "GET"
	})
	logout?: close({
		logoutEndpoint?: strings.MinRunes(1)
		logoutPage?:     net.AbsURL & strings.MinRunes(1)
	})
	login?: close({
		callbackEndpoint!: strings.MinRunes(1)
	})
	whitelistService?: close({
		endpoint!: strings.MinRunes(1)
	})
	compression?: close({
		enabled?: bool
		minSize?: int & >=1
	})
	websockets?: close({
		enabled!: bool
	})
	errorPage?: [...{
		status!: int & >=1 | list.UniqueItems() & [_, ...] & [...int & >=1]
		file!: strings.MinRunes(1)
		...
	}]

	#scopeTemplate: strings.MinRunes(1) | [_, ...] & [...strings.MinRunes(1)]

	#scopesSchema: strings.MinRunes(1) | [_, ...] & [...strings.MinRunes(1)] | struct.MinFields(1) & close({
		GET?:     #scopeTemplate
		POST?:    #scopeTemplate
		HEAD?:    #scopeTemplate
		PUT?:     #scopeTemplate
		DELETE?:  #scopeTemplate
		TRACE?:   #scopeTemplate
		PATCH?:   #scopeTemplate
		OPTIONS?: #scopeTemplate
		CONNECT?: #scopeTemplate
		default?: #scopeTemplate
	})

	#sourceSchema: regexp.Valid & strings.MinRunes(1) | close({
		path!:      regexp.Valid & strings.MinRunes(1)
		matchCase?: bool
	})
	...
}
