// JSON schema for Web-Types
package mypackage

#Web_types: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/web-types.json")
	close({
		$schema?: string

		// Framework, for which the components are provided by the
		// library. If the library is not enabled in a particular
		// context, all symbols from this file will not be available as
		// well. If you want symbols to be always available do not
		// specify framework.
		framework?:          string
		"required-context"?: #."required-context"
		context?:            #."required-context"

		// Name of the library.
		name!: string

		// Version of the library, for which Web-Types are provided.
		version!:              string
		"js-types-syntax"?:    #."js-types-syntax"
		"description-markup"?: #."description-markup"
		"framework-config"?:   #."framework-config"
		"contexts-config"?:    #."contexts-config"
		"default-icon"?:       #icon

		// Symbol can be contributed to one of the 3 namespaces - HTML,
		// CSS and JS. Within a particular namespace there can be
		// different kinds of symbols. In each of the namespaces, there
		// are several predefined kinds, which integrate directly with
		// IDE, but providers are free to define their own.
		contributions?: close({
			html?: #html
			css?:  #css
			js?:   #."js-global"
		})
	})

	// The base for any contributions.
	#: "base-contribution": {
		name?:                      #name
		description?:               #description
		"description-sections"?:    #."description-sections"
		"required-context"?:        #."required-context"
		"doc-url"?:                 #."doc-url"
		icon?:                      #icon
		source?:                    #source
		since?:                     #since
		deprecated?:                #deprecated
		"deprecated-since"?:        #."deprecated-since"
		obsolete?:                  #obsolete
		"obsolete-since"?:          #."obsolete-since"
		experimental?:              #experimental
		priority?:                  #priority
		proximity?:                 #proximity
		virtual?:                   #virtual
		abstract?:                  #abstract
		extension?:                 #extension
		extends?:                   #extends
		pattern?:                   #."name-pattern-root"
		html?:                      #html
		css?:                       #css
		js?:                        #js
		"exclusive-contributions"?: #."exclusive-contributions"
		...
	}

	// Since 2024.2. Provide rules for setting a particular name for
	// particular context kind. This allows to contribute additional
	// Web Types for example if a particular library is present in
	// the project.
	#: "context-config": close({
		"enable-when"?:  #."enablement-rules"
		"disable-when"?: #."disablement-rules"
	})

	#: "context-kind-config": {
		// Context kind. Only a single context of the particular kind will
		// be enabled. An example of context kind is framework, which has
		// dedicated support in Web Types.
		kind?:           string
		"enable-when"?:  #."enablement-rules"
		"disable-when"?: #."disablement-rules"
		{[!~"^(kind|enable-when|disable-when)$"]: #."context-config"}
	}

	// Provide configuration for Web Types contexts. This allows to
	// contribute additional Web Types for example if a particular
	// library is present in the project.
	#: "contexts-config": [string]: #."context-kind-config"

	#: "css-contributions-host": {
		// CSS properties
		properties?: [...#."css-property"]

		// CSS pseudo-elements
		"pseudo-elements"?: [...#."css-pseudo-element"]

		// CSS pseudo-classes
		"pseudo-classes"?: [...#."css-pseudo-class"]

		// CSS functions
		functions?: [...#."css-generic-item"]

		// CSS classes
		classes?: [...#."css-generic-item"]

		// CSS parts
		parts?: [...#."css-generic-item"]
		...
	}

	#: "css-generic-item": matchN(2, [#."base-contribution" & {
		...
	}, #."css-contributions-host" & {
		...
	}])

	#: "css-property": matchN(2, [#."base-contribution" & {
		...
	}, #."css-contributions-host" & {
		...
	}]) & {
		values?: [...string]
		...
	}

	#: "css-pseudo-class": matchN(2, [#."base-contribution" & {
		...
	}, #."css-contributions-host" & {
		...
	}]) & {
		// Specify whether the pseudo-class requires arguments.
		arguments?: bool
		...
	}

	#: "css-pseudo-element": matchN(2, [#."base-contribution" & {
		...
	}, #."css-contributions-host" & {
		...
	}]) & {
		// Specify whether the pseudo-element requires arguments.
		arguments?: bool
		...
	}

	// Since 2024.2. Custom package manager dependencies, which would
	// enable context according to the rules of custom provider.
	#: "custom-enablement-rules": [...string]

	// Deprecated, use top-level property.
	#: "deprecated-description-markup": #."description-markup"

	// Deprecated vue-specific property - contribute Vue directives to
	// /contributions/html/vue-directives
	#: "deprecated-html-attribute-vue-argument": close({
		pattern?:     #."name-pattern-root"
		description?: #description
		"doc-url"?:   #."doc-url"

		// Whether directive requires an argument
		required?: bool
	})

	#: "deprecated-html-attribute-vue-modifier": close({
		name!:        #name
		pattern?:     #."name-pattern-root"
		description?: #description
		"doc-url"?:   #."doc-url"
	})

	// Version in which this symbol was first deprecated.
	#: "deprecated-since": string

	// Deprecated, use top-level js-types-syntax property.
	#: "deprecated-types-syntax": #."js-types-syntax"

	// Markup language in which descriptions are formatted.
	#: "description-markup": "html" | "markdown" | "none"

	// Custom sections to be shown below description in the
	// documentation popup.
	#: "description-sections": [string]: string

	// Specify rules for disabling web framework support. These rules
	// take precedence over enable-when rules. They allow to turn off
	// framework support in case of some conflicts between frameworks
	// priority.
	#: "disablement-rules": close({
		// Extensions of files, which should have the framework support
		// disabled
		"file-extensions"?: [...string]

		// RegExp patterns to match file names, which should have the
		// framework support disabled
		"file-name-patterns"?: [...#pattern]
	})

	// Link to online documentation.
	#: "doc-url": string

	// Specify rules for enabling web framework support. Only one
	// framework can be enabled in a particular file. If you need
	// your contributions to be enabled in all files, regardless of
	// the context, do not specify the framework.
	#: "enablement-rules": {
		// Node.js package names, which enable framework support within
		// the folder containing the package.json.
		"node-packages"?: [...string]

		// Since 2024.2. Ruby gem names, which enable framework support
		// within the particular Ruby module.
		"ruby-gems"?: [...string]

		// Extensions of files, which should have the framework support
		// enabled. Use this to support custom file extensions like
		// '.vue' or '.svelte'. Never specify generic extensions like
		// '.html', '.js' or '.ts'. If you need your contributions to be
		// present in every file don't specify the framework at all
		"file-extensions"?: [...string]

		// RegExp patterns to match file names, which should have the
		// framework support enabled. Use carefully as broken pattern may
		// even freeze IDE.
		"file-name-patterns"?: [...#pattern]

		// Global JavaScript libraries names enabled within the IDE, which
		// enable framework support in the whole project
		"ide-libraries"?: [...string]

		// List of tool executables (without extension), which presence
		// should be checked in the project. In case of Node projects,
		// such tools will be searched in node_modules/.bin/
		"project-tool-executables"?: [...string]
		{[!~"^(node-packages|ruby-gems|file-extensions|file-name-patterns|ide-libraries|project-tool-executables)$"]: #."custom-enablement-rules"}
	}

	// Specify list of contribution kinds qualified with a namespace,
	// for which during reference resolution this will be the final
	// contribution host. E.g. if a special HTML element does not
	// accept standard attributes, add:
	// "exclusive-contributions": ["/html/attributes"].
	#: "exclusive-contributions": [...=~"/[^/\\n\\r]+/[^/\\n\\r]+"]

	// Provide configuration for the specified web framework. This is
	// an advanced feature, which is used to provide support for
	// templating frameworks like Angular, Vue, Svelte, etc.
	#: "framework-config": close({
		"enable-when"?:     #."enablement-rules"
		"disable-when"?:    #."disablement-rules"
		"canonical-names"?: #."name-conversion-rules-single"
		"match-names"?:     #."name-conversion-rules-multiple"
		"name-variants"?:   #."name-conversion-rules-multiple"
	})

	// A generic contribution. All contributions are of this type,
	// except for HTML attributes and elements, as well as predefined
	// CSS contribution kinds.
	#: "generic-contribution": #."typed-contribution" & {
		...
	} & {
		default?:           #default
		required?:          #required
		"attribute-value"?: #."html-attribute-value"
		...
	}

	#: "generic-css-contribution": matchN(2, [#."generic-contribution" & {
		...
	}, #."css-contributions-host" & {
		...
	}])

	#: "generic-css-contribution-or-property": matchN(1, [string, number, bool, #."generic-css-contribution"])

	#: "generic-css-contributions": matchN(1, [#."generic-css-contribution-or-property", [...#."generic-css-contribution-or-property"]])

	#: "generic-html-contribution": matchN(2, [#."generic-contribution" & {
		...
	}, #."html-contributions-host" & {
		...
	}])

	#: "generic-html-contribution-or-property": matchN(1, [#."generic-html-contribution", string, number, bool])

	#: "generic-html-contributions": matchN(1, [#."generic-html-contribution-or-property", [...#."generic-html-contribution-or-property"]])

	#: "generic-js-contribution": matchN(2, [#."generic-contribution" & {
		...
	}, #."js-contributions-host" & {
		...
	}])

	#: "generic-js-contribution-or-property": matchN(1, [string, number, bool, #."generic-js-contribution"])

	#: "generic-js-contributions": matchN(1, [#."generic-js-contribution-or-property", [...#."generic-js-contribution-or-property"]])

	#: "html-attribute": matchN(2, [#."base-contribution" & {
		...
	}, #."html-contributions-host" & {
		...
	}]) & {
		value?:          #."html-attribute-value"
		default?:        string
		required?:       #required
		"vue-argument"?: #."deprecated-html-attribute-vue-argument"

		// Deprecated vue-specific property - contribute Vue directives to
		// /contributions/html/vue-directives
		"vue-modifiers"?: [...#."deprecated-html-attribute-vue-modifier"]
		...
	}

	#: "html-attribute-value": close({
		kind?:     "no-value" | "plain" | "expression"
		type?:     #."html-value-type"
		required?: bool
		default?:  string
	})

	#: "html-contributions-host": {
		// HTML elements.
		elements?: [...#."html-element"]

		// HTML attributes.
		attributes?: [...#."html-attribute"]

		// DOM events are deprecated in HTML namespace. Contribute events
		// to JS namespace: /js/events
		events?: [...#."generic-html-contribution"]
		...
	}

	#: "html-element": matchN(2, [#."base-contribution" & {
		...
	}, #."html-contributions-host" & {
		...
	}])

	#: "html-value-type": matchN(1, [string, #."type-reference", [...#type]])

	#: "js-contributions-host": {
		// DOM events
		events?: [...#."generic-js-contribution"]

		// JavaScript properties of an object, HTML tag, framework
		// component, etc.
		properties?: [...#."js-property"]

		// Symbols available for JavaScript resolve. TypeScript resolve is
		// not supported.
		symbols?: [...#."js-symbol"]
		...
	}

	// Contains contributions to JS namespace. It's property names
	// represent symbol kinds, its property values contain list of
	// contributions of particular kind. There are 2 predefined
	// kinds, which integrate directly with IDE - properties and
	// events, but only events can be contributed globally.
	#: "js-global": {
		// DOM events
		events?: [...#."generic-js-contribution"]

		// Globally available symbols for JavaScript resolve. TypeScript
		// resolve is not supported. Please note that these symbols will
		// override any normally available global JavaScript symbols.
		symbols?: [...#."js-symbol"]
		...
	}

	#: "js-property": matchN(2, [#."generic-contribution" & {
		...
	}, #."js-contributions-host" & {
		...
	}]) & {
		// Specifies whether the property is read only.
		"read-only"?: bool
		...
	}

	#: "js-symbol": matchN(2, [#."typed-contribution" & {
		...
	}, #."js-contributions-host" & {
		...
	}]) & {
		// Kind of the symbol. Default is variable.
		kind?: "Variable" | "Function" | "Namespace" | "Class" | "Interface" | "Enum" | "Alias" | "Module"
		...
	}

	// Language in which JavaScript objects types are specified.
	#: "js-types-syntax": "typescript"

	// A reference to an element in Web-Types model.
	#: "list-reference": matchN(1, [#reference, [...#reference]])

	#: "name-conversion-rules-multiple": close({
		{[=~"^/[^/\\n\\r]+/[^/\\n\\r]+$"]: #."name-converters"}
	})

	#: "name-conversion-rules-single": close({
		{[=~"^/[^/\\n\\r]+/[^/\\n\\r]+$"]: #."name-converter"}
	})

	#: "name-converter": "as-is" | "PascalCase" | "camelCase" | "lowercase" | "UPPERCASE" | "kebab-case" | "snake_case"

	#: "name-converters": [...#."name-converter"]

	#: "name-pattern": matchN(1, [close({
		required?:   #required
		unique?:     bool
		repeat?:     bool
		template?:   #."name-pattern-template"
		or?:         #."name-pattern-template"
		delegate?:   #reference
		deprecated?: #deprecated
		priority?:   #priority
		proximity?:  #proximity
		items?:      #."list-reference"
	}), close({
		regex!:            string
		"case-sensitive"?: bool
	})])

	#: "name-pattern-root": matchN(1, [#."name-pattern", string])

	#: "name-pattern-template": [_, ...] & [...matchN(1, [string, #."name-pattern-template", #."name-pattern"])]

	// Version in which this symbol was first made obsolete.
	#: "obsolete-since": string

	// Override global name conversion rules for matching symbols
	// under the path.
	#: "reference-name-conversion": {
		// Override global canonical name conversion rule against which
		// comparisons are made for the referenced symbols. When only
		// rule name is specified, it applies to the symbols of the same
		// kind as the last segment of the referenced path. Otherwise
		// format of the property names is '{namespace}/{symbol kind}'.
		// Supported by JetBrains IDEs since 2022.1.
		"canonical-names"?: matchN(1, [#."name-converter", #."name-conversion-rules-single"])

		// Override global rules, by which referenced symbols should be
		// matched against their canonical names. When only rule names
		// are specified, they applies to the symbols of the same kind as
		// the last segment of the referenced path. Otherwise format of
		// the property names is '{namespace}/{symbol kind}'. Supported
		// by JetBrains IDEs since 2022.1.
		"match-names"?: matchN(1, [#."name-converters", #."name-conversion-rules-multiple"])

		// Override global rules, by which referenced symbol names should
		// be proposed in auto completion. When only rule names are
		// specified, they applies to the symbols of the same kind as the
		// last segment of the referenced path. Otherwise format of the
		// property names is '{namespace}/{symbol kind}'. Supported by
		// JetBrains IDEs since 2022.1.
		"name-variants"?: matchN(1, [#."name-converters", #."name-conversion-rules-multiple"])
		...
	}

	#: "reference-with-props": {
		path!:              string
		includeVirtual?:    bool
		includeAbstract?:   bool
		filter?:            string
		"name-conversion"?: #."reference-name-conversion"
		...
	}

	#: "required-context": matchN(1, [close({
		kind!: string
		name!: string
	}), close({
		anyOf!: [...#."required-context"]
	}), close({
		allOf!: [...#."required-context"]
	}), close({
		not!: #."required-context"
	})])

	// Specify type according to selected language for type syntax.
	// The type can be specified by a string expression, an object
	// with list of imports and an expression, or an array of
	// possible types.
	#: "type-list": matchN(1, [#type, [...#type]])

	#: "type-reference": close({
		// Name of module, which exports the type. May be omitted, in
		// which case it's assumed to be the name of the library.
		module?: string

		// Name of the symbol to import
		name!: string
	})

	// The base for any contribution, which can possibly have a JS
	// type.
	#: "typed-contribution": #."base-contribution" & {
		...
	} & {
		type?: #."type-list"
		...
	}

	// Mark contribution as abstract. Such contributions serve only as
	// super contributions for other contributions.
	#abstract: bool

	// Contains contributions to CSS namespace. It's property names
	// represent symbol kinds, its property values contain list of
	// contributions of particular kind. There are predefined kinds,
	// which integrate directly with IDE - properties, classes,
	// functions, pseudo-elements, pseudo-classes and parts.
	#css: #."css-contributions-host" & {
		...
	}

	#default: string

	// Specifies whether the symbol is deprecated. Deprecated symbol
	// usage is discouraged, but still supported. Value can be a
	// boolean or a string message with explanation and migration
	// information.
	#deprecated: bool | string

	// Short description to be rendered in documentation popup. It
	// will be rendered according to description-markup setting.
	#description: string

	// Specifies whether the symbol is experimental. Value can be a
	// boolean or a string message with explanation. Experimental
	// symbols should be used with caution as the API might change.
	#experimental: bool | string

	#extends: #reference

	// Mark contribution as an extension. Such contributions do not
	// define a new contribution on their own, but can provide
	// additional properties or contributions to existing
	// contributions.
	#extension: bool

	// Contains contributions to HTML namespace. It's property names
	// represent symbol kinds, its property values contain list of
	// contributions of particular kind. There are 2 predefined
	// kinds, which integrate directly with IDE - HTML elements and
	// HTML attributes. There are also 2 deprecated kinds: tags
	// (which is equivalent to 'elements') and 'events' (which was
	// moved to JS namespace)
	#html: #."html-contributions-host" & {
		...
	} & {
		"types-syntax"?:       #."deprecated-types-syntax"
		"description-markup"?: #."deprecated-description-markup"

		// Deprecated, use `elements` property.
		tags?: [...#."html-element"]
		...
	}

	// Relative path to the icon representing the symbol or actual SVG
	// of the icon.
	#icon: string

	// Contains contributions to JS namespace. It's property names
	// represent symbol kinds, its property values contain list of
	// contributions of particular kind. There are 2 predefined
	// kinds, which integrate directly with IDE - properties and
	// events.
	#js: #."js-contributions-host" & {
		...
	}

	#name: string

	// Specifies whether the symbol is obsolete. Obsolete symbols are
	// no longer supported. Value can be a boolean or a string
	// message with explanation and migration information.
	#obsolete: bool | string

	// A RegEx pattern to match whole content. Syntax should work with
	// at least ECMA, Java and Python implementations.
	#pattern: matchN(1, [string, {
		regex?:            string
		"case-sensitive"?: bool
		...
	}])

	#priority: "lowest" | "low" | "normal" | "high" | "highest"

	#proximity: int

	// A reference to an element in Web-Types model.
	#reference: matchN(1, [#."reference-with-props", string])

	#required: bool

	// Version since this symbol is available.
	#since: string

	// Allows to specify the source of the entity. For Vue.js
	// component this may be for instance a class.
	#source: matchN(1, [close({
		// Path to the file, relative to the web-types JSON.
		file!: string

		// Offset in the file under which the source symbol, like class
		// name, is located.
		offset!: int
	}), close({
		// Name of module, which exports the symbol. May be omitted, in
		// which case it's assumed to be the name of the library.
		module?: string

		// Name of the exported symbol.
		symbol!: string
	})])

	#type: matchN(1, [#."type-reference", string])

	// Mark contribution as virtual. Virtual contributions can be
	// filtered out if needed in references. A virtual contribution
	// meaning may differ by framework or kind contexts, but usually
	// means something synthetic or something, which gets erased in
	// the runtime by the framework. E.g. Vue or Angular attribute
	// bindings are virtual.
	#virtual: bool
}
