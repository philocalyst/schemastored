// UI Test Automation Model Page Object
package mypackage

import "list"

#Utam_page_object: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/utam-page-object.json")
	matchN(2, [matchIf({
		interface?: false
		...
	}, #pageObject & {
		...
	}, _) & {
		...
	}, matchIf({
		interface!: true
		...
	}, #pageObjectInterface & {
		...
	}, _) & {
		...
	}]) & {
		interface?: bool
		...
	}

	// Element Action
	//
	// An action to be performed on an element.
	#action: matchN(2, [matchIf({
		apply!: _
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		applyExternal!: _
		...
	}]) & {
		...
	}, _) & {
		...
	}, matchIf({
		applyExternal!: _
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		apply!: _
		...
	}]) & {
		applyExternal!: close({
			type!:   string
			invoke!: string
			args?: [...#arg]
		})
		...
	}, _) & {
		...
	}]) & close({
		element?: string
		apply?:   string
		applyExternal?: {
			...
		}
		args?: [...#arg]
		matcher?:    #matcher
		chain?:      bool
		returnType?: string
		returnAll?:  bool
	})

	#arg: matchN(1, [{
		type!: "string" | "boolean" | "number" | "locator" | "pageObject" | "rootPageObject" | "frame" | "argumentReference"
		name!: string
		...
	}, {
		type?: "locator" | "elementReference" | "pageObject" | "rootPageObject"
		value!: matchN(>=1, [bool | int | string, #selector, #pageObjectType])
		...
	}, {
		type!: "function"
		name?: string
		predicate!: [...#predicateStatement]
		...
	}]) & close({
		name?: string
		type?: "string" | "boolean" | "number" | "elementReference" | "argumentReference" | "function" | "locator" | "frame" | "pageObject" | "rootPageObject"
		value?: bool | int | string | {
			...
		}
		predicate?: [...]

		// element reference can have nested literal args (hardcoded
		// values for its getter)
		args?: [...#arg]
		description?: string
	})

	// Method
	//
	// A method definition, composed of element actions.
	#composeMethod: close({
		name!: string
		args?: [...#arg]
		compose!: [...#action]
		description?: #methodDescription
	})

	// Element
	//
	// An interface to abstract page object APIs for page objects with
	// similar structure and function.
	#element: close({
		name!: string
		type?: string | ["actionable" | "clickable" | "editable" | "draggable" | "touchable", ...]
		selector?: #selector
		nullable?: bool
		shadow?: {
			elements?: #elementsArray
			...
		}
		elements?:    #elementsArray
		public?:      bool
		filter?:      #filter
		description?: #methodDescription
		wait?:        bool
		load?:        bool
	})

	#elements: [...#element]

	// Elements
	//
	// A nested tree of element objects.
	#elementsArray: [...#element]

	#exposeRootElement: bool

	#filter: close({
		args?: [...#arg]
		apply?:   string
		matcher?: #matcher

		// Return only the first match result.
		findFirst?: bool
	})

	// Interface Method
	//
	// A declarative, interface method definition.
	#interfaceMethod: close({
		name!: string
		args?: [...#arg]
		returnType?: string | ["actionable" | "clickable" | "editable" | "draggable" | "touchable", ...]
		"returnAll"?: bool
		description?: #methodDescription
		returnAll?:   _
		if returnAll != _|_ {
			returnType!: _
		}
		{}
	})

	#matcher: close({
		type?: "isTrue" | "isFalse" | "notNull" | "stringContains" | "stringEquals"
		args?: [...#arg]
	})

	// Page Object Metadata
	//
	// track miscellaneous information for the page object
	#metadata: close({
		status?:    string
		teamOwner?: string
	})

	// Method description
	//
	// summary at the method or element level
	#methodDescription: string | close({
		text!: [...string]
		return?:     string
		throws?:     string
		deprecated?: string
	})

	#methods: [...]

	#name: string

	// Page Object
	//
	// An object representing a page or a UI element in a web page
	#pageObject: close({
		description?:       #rootDescription
		"root"?:            #root
		"selector"?:        #selector
		exposeRootElement?: #exposeRootElement
		type?:              #type

		// reference to the interface implemented by the page object
		implements?: string

		// Page Object Profile
		//
		// list of profiles that can use this page object implementation.
		"profile"?: [...{
			[string]: list.MatchN(>=1, string)
		}]

		// Page Object Platform
		//
		// Declares the page context type (WebView or native).
		platform?: "web" | "native"

		// Preload Criteria
		//
		// The beforeLoad array sets the criteria to be satisfied before
		// the load method completes. If you don't specify a beforeLoad
		// array, the load method finds a root element for a regular page
		// object, or waits for the root element to be present for a root
		// page object), by default.
		beforeLoad?: [...matchN(2, [#predicateStatement, null | bool | number | string | [...] | {
			element?: "document" | "root" | "navigation"
			...
		}])]
		elements?: #elementsArray

		// Methods
		//
		// An array of methods performing actions on this page object's
		// elements.
		methods?: [...#composeMethod]

		// Shadow Boundary
		//
		// A shadow boundary at the root of the page object.
		shadow?: {
			elements?: #elementsArray
			...
		}
		metadata?: #metadata
		selector?: _
		if selector != _|_ {
			root!: _
		}
		root?: _
		if root != _|_ {
			selector!: _
		}
		profile?: _
		if profile != _|_ {
			implements!: _
		}
		{}
	})

	// Page Object Interface
	//
	// An interface to abstract page object APIs for page objects with
	// similar structure and function.
	#pageObjectInterface: close({
		// Indicates that this page object describes an interface.
		interface?:         bool
		root?:              #root
		exposeRootElement?: #exposeRootElement
		type?:              #type

		// Interface Methods
		//
		// An array of method declarations that page objects implementing
		// this interface must define.
		methods?: [...#interfaceMethod]
		description?: #rootDescription
		metadata?:    #metadata
	})

	#pageObjectType: close({
		// URI-like type value of the page object
		type!: string
	})

	#predicateStatement: #action

	#root: bool

	// Root element description
	//
	// summary of the functionality and use cases
	#rootDescription: string | close({
		text!: [...string]
		author?:     string
		deprecated?: string
	})

	// Selector
	//
	// An object that locates an element or a list of elements at run
	// time.
	#selector: matchN(1, [close({
		// Standard CSS selector.
		css!:       string
		args?:      _#defs."/definitions/selector/$defs/args"
		returnAll?: _#defs."/definitions/selector/$defs/returnAll"
	}), close({
		// Accessibility ID selector, a unique identifier for a UI element
		// for Mobile Platform only.
		accessid!:  string
		args?:      _#defs."/definitions/selector/$defs/args"
		returnAll?: _#defs."/definitions/selector/$defs/returnAll"
	}), close({
		// Class chain selector, a unique identifier for a window element
		// from the root of the page for iOS platform only.
		classchain!: string
		args?:       _#defs."/definitions/selector/$defs/args"
		returnAll?:  _#defs."/definitions/selector/$defs/returnAll"
	}), close({
		// A UIAutomator selector to enable search through UiSelectors for
		// Android platform only
		uiautomator!: string
		args?:        _#defs."/definitions/selector/$defs/args"
		returnAll?:   _#defs."/definitions/selector/$defs/returnAll"
	})])

	// Shadow Root
	//
	// A shadow boundary at the root of the page object.
	#shadow: {
		elements?: [...#element]
		...
	}

	#type: string | ["actionable" | "clickable" | "editable" | "draggable" | "touchable", ...]

	// Parameters to the methods that access this element or its
	// nested elements.
	_#defs: "/definitions/selector/$defs/args": [...#arg]

	// Returns a list of elements
	_#defs: "/definitions/selector/$defs/returnAll": bool
}
