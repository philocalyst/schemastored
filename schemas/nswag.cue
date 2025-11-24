package mypackage

#Nswag: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/nswag.json")
	null | bool | number | string | [...] | {
		swaggerGenerator?: #swaggerGenerator
		codeGenerators?:   #codeGenerators
		...
	}

	#clientGenerator: {
		namespace?:               string
		dateTimeType?:            string
		wrapDtoExceptions?:       bool
		operationGenerationMode?: "MultipleClientsFromOperationId" | "MultipleClientsFromPathSegments" | "SingleClientFromOperationId" | "SingleClientFromPathSegments"
		generateCloneMethod?:     bool
		generateDefaultValues?:   bool
		excludedTypeNames?: [...string]
		handleReferences?:             bool
		generateConstructorInterface?: bool
		importRequiredTypes?:          string
		baseUrlTokenName?:             string
		output?:                       _
		className?:                    string
		generateDtoTypes?:             bool
		generateClientInterfaces?:     bool
		generateClientClasses?:        bool
		generateOptionalParameters?:   bool
		wrapResponses?:                bool
		wrapResponseMethods?: [...string]
		generateResponseClasses?: bool
		responseClass?:           string
		...
	}

	#codeGenerators: {
		swaggerToTypeScriptClient?: #swaggerToTypeScriptClient
		swaggerToCSharpClient?:     #swaggerToCSharpClient
		swaggerToCSharpController?: #swaggerToCSharpController
		...
	}

	#swaggerGenerator: {
		webApiToSwagger?: #webApiToSwagger
		...
	}

	#swaggerToCSharpClient: #clientGenerator & {
		...
	} & {
		...
	}

	#swaggerToCSharpController: _

	#swaggerToTypeScriptClient: #clientGenerator & {
		...
	} & {
		template?:                  "JQueryCallbacks" | "JQueryPromises" | "AngularJS" | "Angular" | "Fetch" | "Aurelia"
		promiseType?:               "Promise" | "QPromise"
		wrapDtoExceptions?:         bool
		clientBaseClass?:           string
		configurationClass?:        string
		useTransformOptionsMethod?: bool
		useTransformResultMethod?:  bool
		baseUrlTokenName?:          string
		protectedMethods?: [...string]
		importRequiredTypes?:    bool
		useGetBaseUrlMethod?:    bool
		queryNullValue?:         string
		httpClass?:              "Http" | "HttpClient"
		rxJsVersion?:            number
		useSingletonProvider?:   bool
		injectionTokenType?:     "OpaqueToken" | "InjectionToken"
		markOptionalProperties?: bool
		typeScriptVersion?:      number
		moduleName?:             string
		nullValue?:              string
		typeStyle?:              "Interface" | "Class" | "KnockoutClass"
		...
	}

	#webApiToSwagger: {
		assemblyPaths?: [...string]
		referencePaths?: [...string]
		useNuGetCache?: bool
		isAspNetCore?:  bool
		controllerNames?: [...string]
		defaultUrlTemplate?:          string
		defaultPropertyNameHandling?: "Default" | "CamelCase" | "SnakeCase"
		defaultEnumHandling?:         "Integer" | "String" | "CamelCaseString"
		flattenInheritanceHierarchy?: bool
		generateKnownTypes?:          bool
		generateXmlObjects?:          bool
		addMissingPathParameters?:    bool
		infoTitle?:                   string
		infoVersion?:                 string
		output?:                      null
		...
	}
}
