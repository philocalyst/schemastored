// Static Analysis Results Format (SARIF) Version
// 2.0.0-csd.2.beta.2019-01-09 JSON Schema
//
// Static Analysis Results Format (SARIF) Version
// 2.0.0-csd.2.beta-2019-01-09 JSON Schema: a standard format for
// the output of static analysis tools.
package mypackage

import (
	"net"
	"list"
	"time"
)

#Sarif_2_0_0_csd_2_beta_2019_01_09: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sarif-2.0.0-csd.2.beta.2019-01-09.json")
	close({
		// The URI of the JSON schema corresponding to the version.
		$schema?: net.AbsURL

		// The SARIF format version of this log file.
		version!: "2.0.0-csd.2.beta.2019-01-09"

		// The set of runs contained in this log file.
		runs!: [...] & [...#run]
		properties?: #propertyBag
	})

	// A file relevant to a tool invocation or to a result.
	#attachment: close({
		description?:  #message
		fileLocation!: #fileLocation

		// An array of regions of interest within the attachment.
		regions?: list.UniqueItems() & [...] & [...#region]

		// An array of rectangles specifying areas of interest within the
		// image.
		rectangles?: list.UniqueItems() & [...] & [...#rectangle]
		properties?: #propertyBag
	})

	// A set of threadFlows which together describe a pattern of code
	// execution relevant to detecting a result.
	#codeFlow: close({
		message?: #message

		// An array of one or more unique threadFlow objects, each of
		// which describes the progress of a program through a thread of
		// execution.
		threadFlows!: [_, ...] & [...#threadFlow]
		properties?: #propertyBag
	})

	// Describes how a converter transformed the output of a static
	// analysis tool from the analysis tool's native output format
	// into the SARIF format.
	#conversion: close({
		tool!:       #tool
		invocation?: #invocation

		// The locations of the analysis tool's per-run log files.
		analysisToolLogFiles?: list.UniqueItems() & [...] & [...#fileLocation]
		properties?: #propertyBag
	})

	// Represents a directed edge in a graph.
	#edge: close({
		// A string that uniquely identifies the edge within its graph.
		id!:    string
		label?: #message

		// Identifies the source node (the node at which the edge starts).
		sourceNodeId!: string

		// Identifies the target node (the node at which the edge ends).
		targetNodeId!: string
		properties?:   #propertyBag
	})

	// Represents the traversal of a single edge during a graph
	// traversal.
	#edgeTraversal: close({
		// Identifies the edge being traversed.
		edgeId!:  string
		message?: #message

		// The values of relevant expressions after the edge has been
		// traversed.
		finalState?: [string]: string

		// The number of edge traversals necessary to return from a nested
		// graph.
		stepOverEdgeCount?: int
		properties?:        #propertyBag
	})

	#exception: {
		// A string that identifies the kind of exception, for example,
		// the fully qualified type name of an object that was thrown, or
		// the symbolic name of a signal.
		kind?:    string
		message?: #message
		stack?:   #stack

		// An array of exception objects each of which is considered a
		// cause of this exception.
		innerExceptions?: [...] & [...#exception]
		properties?: #propertyBag
		...
	}

	#externalPropertyFile: {
		fileLocation?: #fileLocation

		// A stable, unique identifier for the external property file in
		// the form of a GUID.
		instanceGuid?: string

		// A non-negative integer specifying the number of items contained
		// in the external property file.
		itemCount?:  int & >=0
		properties?: #propertyBag
		...
	}

	// References to external property files that should be inlined
	// with the content of a root log file.
	#externalPropertyFiles: close({
		conversion?: #externalPropertyFile
		graphs?:     #externalPropertyFile
		resources?:  #externalPropertyFile
		properties?: #externalPropertyFile

		// An array of external property files containing run.files arrays
		// to be merged with the root log file.
		files?: list.UniqueItems() & [_, ...] & [...#externalPropertyFile]

		// An array of external property files containing run.invocations
		// arrays to be merged with the root log file.
		invocations?: list.UniqueItems() & [_, ...] & [...#externalPropertyFile]

		// An array of external property files containing
		// run.logicalLocations arrays to be merged with the root log
		// file.
		logicalLocations?: list.UniqueItems() & [_, ...] & [...#externalPropertyFile]

		// An array of external property files containing run.results
		// arrays to be merged with the root log file.
		results?: [_, ...] & [...#externalPropertyFile]
	})

	// A single file. In some cases, this file might be nested within
	// another file.
	#file: close({
		fileLocation?: #fileLocation

		// Identifies the index of the immediate parent of the file, if
		// this file is nested.
		parentIndex?: int & >=-1

		// The offset in bytes of the file within its containing file.
		offset?: int

		// The length of the file in bytes.
		length?: int

		// The role or roles played by the file in the analysis.
		roles?: list.UniqueItems() & [...] & [..."analysisTarget" | "attachment" | "responseFile" | "resultFile" | "standardStream" | "traceFile" | "unmodifiedFile" | "modifiedFile" | "addedFile" | "deletedFile" | "renamedFile" | "uncontrolledFile"]

		// The MIME type (RFC 2045) of the file.
		mimeType?: =~"[^/]+/.+"
		contents?: #fileContent

		// Specifies the encoding for a file object that refers to a text
		// file.
		encoding?: string

		// Specifies the source language for any file object that refers
		// to a text file that contains source code.
		sourceLanguage?: string

		// A dictionary, each of whose keys is the name of a hash function
		// and each of whose values is the hashed value of the file
		// produced by the specified hash function.
		hashes?: [string]: string

		// The Coordinated Universal Time (UTC) date and time at which the
		// file was most recently modified. See "Date/time properties" in
		// the SARIF spec for the required format.
		lastModifiedTimeUtc?: time.Time
		properties?:          #propertyBag
	})

	// A change to a single file.
	#fileChange: close({
		fileLocation!: #fileLocation

		// An array of replacement objects, each of which represents the
		// replacement of a single region in a single file specified by
		// 'fileLocation'.
		replacements!: [_, ...] & [...#replacement]
		properties?: #propertyBag
	})

	// Represents content from an external file.
	#fileContent: close({
		// UTF-8-encoded content from a text file.
		text?: string

		// MIME Base64-encoded content from a binary file, or from a text
		// file in its original encoding.
		binary?:     string
		properties?: #propertyBag
	})

	// Specifies the location of a file.
	#fileLocation: close({
		// A string containing a valid relative or absolute URI.
		uri!: string

		// A string which indirectly specifies the absolute URI with
		// respect to which a relative URI in the "uri" property is
		// interpreted.
		uriBaseId?: string

		// The index within the run files array of the file object
		// associated with the file location.
		fileIndex?:  int & >=-1
		properties?: #propertyBag
	})

	// A proposed fix for the problem represented by a result object.
	// A fix specifies a set of file to modify. For each file, it
	// specifies a set of bytes to remove, and provides a set of new
	// bytes to replace them.
	#fix: close({
		description?: #message

		// One or more file changes that comprise a fix for a result.
		fileChanges!: list.UniqueItems() & [_, ...] & [...#fileChange]
		properties?: #propertyBag
	})

	// A network of nodes and directed edges that describes some
	// aspect of the structure of the code (for example, a call
	// graph).
	#graph: close({
		// A string that uniquely identifies the graph within a run.graphs
		// or result.graphs array.
		id!:          string
		description?: #message

		// An array of node objects representing the nodes of the graph.
		nodes?: list.UniqueItems() & [...] & [...#node]

		// An array of edge objects representing the edges of the graph.
		edges?: list.UniqueItems() & [...] & [...#edge]
		properties?: #propertyBag
	})

	// Represents a path through a graph.
	#graphTraversal: close({
		// A string that uniquely identifies that graph being traversed.
		graphId!:     string
		description?: #message

		// Values of relevant expressions at the start of the graph
		// traversal.
		initialState?: [string]: string

		// The sequences of edges traversed by this graph traversal.
		edgeTraversals?: [...] & [...#edgeTraversal]
		properties?: #propertyBag
	})

	// The runtime environment of the analysis tool run.
	#invocation: close({
		// The command line used to invoke the tool.
		commandLine?: string

		// An array of strings, containing in order the command line
		// arguments passed to the tool from the operating system.
		arguments?: [...] & [...string]

		// The locations of any response files specified on the tool's
		// command line.
		responseFiles?: list.UniqueItems() & [...] & [...#fileLocation]

		// A set of files relevant to the invocation of the tool.
		attachments?: list.UniqueItems() & [...] & [...#attachment]

		// The Coordinated Universal Time (UTC) date and time at which the
		// run started. See "Date/time properties" in the SARIF spec for
		// the required format.
		startTimeUtc?: time.Time

		// The Coordinated Universal Time (UTC) date and time at which the
		// run ended. See "Date/time properties" in the SARIF spec for
		// the required format.
		endTimeUtc?: time.Time

		// The process exit code.
		exitCode?: int

		// A list of runtime conditions detected by the tool during the
		// analysis.
		toolNotifications?: [...] & [...#notification]

		// A list of conditions detected by the tool that are relevant to
		// the tool's configuration.
		configurationNotifications?: [...] & [...#notification]

		// The reason for the process exit.
		exitCodeDescription?: string

		// The name of the signal that caused the process to exit.
		exitSignalName?: string

		// The numeric value of the signal that caused the process to
		// exit.
		exitSignalNumber?: int

		// The reason given by the operating system that the process
		// failed to start.
		processStartFailureMessage?: string

		// A value indicating whether the tool's execution completed
		// successfully.
		toolExecutionSuccessful?: bool

		// The machine that hosted the analysis tool run.
		machine?: string

		// The account that ran the analysis tool.
		account?: string

		// The process id for the analysis tool run.
		processId?:          int
		executableLocation?: #fileLocation
		workingDirectory?:   #fileLocation

		// The environment variables associated with the analysis tool
		// process, expressed as key/value pairs.
		environmentVariables?: [string]: string
		stdin?:        #fileLocation
		stdout?:       #fileLocation
		stderr?:       #fileLocation
		stdoutStderr?: #fileLocation
		properties?:   #propertyBag
	})

	// A location within a programming artifact.
	#location: close({
		physicalLocation?: #physicalLocation

		// The human-readable fully qualified name of the logical
		// location. If run.logicalLocations is present, this value
		// matches a property name within that object, from which further
		// information about the logical location can be obtained.
		fullyQualifiedLogicalName?: string

		// The index within the logical locations array of the logical
		// location associated with the result.
		logicalLocationIndex?: int & >=-1
		message?:              #message

		// A set of regions relevant to the location.
		annotations?: list.UniqueItems() & [...] & [...#region]
		properties?: #propertyBag
	})

	// A logical location of a construct that produced a result.
	#logicalLocation: close({
		// Identifies the construct in which the result occurred. For
		// example, this property might contain the name of a class or a
		// method.
		name?: string

		// The human-readable fully qualified name of the logical
		// location.
		fullyQualifiedName?: string

		// The machine-readable name for the logical location, such as a
		// mangled function name provided by a C++ compiler that encodes
		// calling convention, return type and other details along with
		// the function name.
		decoratedName?: string

		// Identifies the index of the immediate parent of the construct
		// in which the result was detected. For example, this property
		// might point to a logical location that represents the
		// namespace that holds a type.
		parentIndex?: int & >=-1

		// The type of construct this logical location component refers
		// to. Should be one of 'function', 'member', 'module',
		// 'namespace', 'parameter', 'resource', 'returnType', 'type', or
		// 'variable', if any of those accurately describe the construct.
		kind?:       string
		properties?: #propertyBag
	})

	// Encapsulates a message intended to be read by the end user.
	#message: close({
		// A plain text message string.
		text?: string

		// The resource id for a plain text message string.
		messageId?: string

		// A rich text message string.
		richText?: string

		// The resource id for a rich text message string.
		richMessageId?: string

		// An array of strings to substitute into the message string.
		arguments?: [...] & [...string]
		properties?: #propertyBag
	})

	// Represents a node in a graph.
	#node: close({
		// A string that uniquely identifies the node within its graph.
		id!:       string
		label?:    #message
		location?: #location

		// Array of child nodes.
		children?: list.UniqueItems() & [...] & [...#node]
		properties?: #propertyBag
	})

	// Describes a condition relevant to the tool itself, as opposed
	// to being relevant to a target being analyzed by the tool.
	#notification: close({
		// An identifier for the condition that was encountered.
		id?: string

		// The stable, unique identifier of the rule, if any, to which
		// this notification is relevant.
		ruleId?: string

		// The index within the run resources array of the rule object, if
		// any, associated with this notification.
		ruleIndex?:        int & >=-1
		physicalLocation?: #physicalLocation
		message!:          #message

		// A value specifying the severity level of the notification.
		level?: "note" | "warning" | "error"

		// The thread identifier of the code that generated the
		// notification.
		threadId?: int

		// The Coordinated Universal Time (UTC) date and time at which the
		// analysis tool generated the notification.
		timeUtc?:    time.Time
		exception?:  #exception
		properties?: #propertyBag
	})

	// A physical location relevant to a result. Specifies a reference
	// to a programming artifact together with a range of bytes or
	// characters within that artifact.
	#physicalLocation: close({
		// Value that distinguishes this physical location from all other
		// physical locations in this run object.
		id?:            int
		fileLocation!:  #fileLocation
		region?:        #region
		contextRegion?: #region
		properties?:    #propertyBag
	})

	// Key/value pairs that provide additional information about the
	// object.
	#propertyBag: {
		// A set of distinct strings that provide additional information.
		tags?: list.UniqueItems() & [...] & [...string]
		...
	}

	// An area within an image.
	#rectangle: close({
		// The Y coordinate of the top edge of the rectangle, measured in
		// the image's natural units.
		top?: number

		// The X coordinate of the left edge of the rectangle, measured in
		// the image's natural units.
		left?: number

		// The Y coordinate of the bottom edge of the rectangle, measured
		// in the image's natural units.
		bottom?: number

		// The X coordinate of the right edge of the rectangle, measured
		// in the image's natural units.
		right?:      number
		message?:    #message
		properties?: #propertyBag
	})

	// A region within a file where a result was detected.
	#region: close({
		// The line number of the first character in the region.
		startLine?: int & >=1

		// The column number of the first character in the region.
		startColumn?: int & >=1

		// The line number of the last character in the region.
		endLine?: int & >=1

		// The column number of the character following the end of the
		// region.
		endColumn?: int & >=1

		// The zero-based offset from the beginning of the file of the
		// first character in the region.
		charOffset?: int & >=0

		// The length of the region in characters.
		charLength?: int & >=0

		// The zero-based offset from the beginning of the file of the
		// first byte in the region.
		byteOffset?: int & >=0

		// The length of the region in bytes.
		byteLength?: int & >=0
		snippet?:    #fileContent
		message?:    #message

		// Specifies the source language, if any, of the portion of the
		// file specified by the region object.
		sourceLanguage?: string
		properties?:     #propertyBag
	})

	// The replacement of a single region of a file.
	#replacement: close({
		deletedRegion!:   #region
		insertedContent?: #fileContent
		properties?:      #propertyBag
	})

	// Container for items that require localization.
	#resources: {
		// A dictionary, each of whose keys is a resource identifier and
		// each of whose values is a localized string.
		messageStrings?: [string]: string

		// An array of rule objects relevant to the run.
		rules?: list.UniqueItems() & [...] & [...#rule]
		properties?: #propertyBag
		...
	}

	// A result produced by an analysis tool.
	#result: close({
		// The stable, unique identifier of the rule, if any, to which
		// this notification is relevant. This member can be used to
		// retrieve rule metadata from the rules dictionary, if it
		// exists.
		ruleId?: string

		// The index within the run resources array of the rule object
		// associated with this result.
		ruleIndex?: int & >=-1

		// A value specifying the severity level of the result.
		level?:          "notApplicable" | "pass" | "note" | "warning" | "error" | "open"
		message!:        #message
		analysisTarget?: #fileLocation

		// The set of locations where the result was detected. Specify
		// only one location unless the problem indicated by the result
		// can only be corrected by making a change at every specified
		// location.
		locations?: [...] & [...#location]

		// A stable, unique identifier for the result in the form of a
		// GUID.
		instanceGuid?: string

		// A stable, unique identifier for the equivalence class of
		// logically identical results to which this result belongs, in
		// the form of a GUID.
		correlationGuid?: string

		// A positive integer specifying the number of times this
		// logically unique result was observed in this run.
		occurrenceCount?: int & >=1

		// A set of strings that contribute to the stable, unique identity
		// of the result.
		partialFingerprints?: [string]: string

		// A set of strings each of which individually defines a stable,
		// unique identity for the result.
		fingerprints?: [string]: string

		// An array of 'stack' objects relevant to the result.
		stacks?: [...] & [...#stack]

		// An array of 'codeFlow' objects relevant to the result.
		codeFlows?: [...] & [...#codeFlow]

		// A dictionary, each of whose keys is the id of a graph and each
		// of whose values is a 'graph' object with that id.
		graphs?: [string]: #graph

		// An array of one or more unique 'graphTraversal' objects.
		graphTraversals?: list.UniqueItems() & [_, ...] & [...#graphTraversal]

		// A set of locations relevant to this result.
		relatedLocations?: [...] & [...#location]

		// A set of flags indicating one or more suppression conditions.
		suppressionStates?: list.UniqueItems() & [...] & [..."suppressedInSource" | "suppressedExternally"]

		// The state of a result relative to a baseline of a previous run.
		baselineState?: "new" | "existing" | "absent"

		// A number representing the priority or importance of the result.
		rank?: >=-1 & <=100

		// A set of files relevant to the result.
		attachments?: list.UniqueItems() & [...] & [...#attachment]

		// An absolute URI at which the result can be viewed.
		hostedViewerUri?: net.AbsURL

		// The URIs of the work items associated with this result.
		workItemUris?: list.UniqueItems() & [...] & [...net.AbsURL]
		provenance?: #resultProvenance

		// An array of 'fix' objects, each of which represents a proposed
		// fix to the problem indicated by the result.
		fixes?: list.UniqueItems() & [...] & [...#fix]
		properties?: #propertyBag
	})

	// Contains information about how and when a result was detected.
	#resultProvenance: close({
		// The Coordinated Universal Time (UTC) date and time at which the
		// result was first detected. See "Date/time properties" in the
		// SARIF spec for the required format.
		firstDetectionTimeUtc?: time.Time

		// The Coordinated Universal Time (UTC) date and time at which the
		// result was most recently detected. See "Date/time properties"
		// in the SARIF spec for the required format.
		lastDetectionTimeUtc?: time.Time

		// A GUID-valued string equal to the id.instanceGuid property of
		// the run in which the result was first detected.
		firstDetectionRunInstanceGuid?: string

		// A GUID-valued string equal to the id.instanceGuid property of
		// the run in which the result was most recently detected.
		lastDetectionRunInstanceGuid?: string

		// The index within the run.invocations array of the invocation
		// object which describes the tool invocation that detected the
		// result.
		invocationIndex?: int & >=-1

		// An array of physicalLocation objects which specify the portions
		// of an analysis tool's output that a converter transformed into
		// the result.
		conversionSources?: list.UniqueItems() & [...] & [...#physicalLocation]
		properties?: #propertyBag
	})

	// Describes an analysis rule.
	#rule: close({
		// A stable, opaque identifier for the rule.
		id?: string

		// An array of stable, opaque identifiers by which this rule was
		// known in some previous version of the analysis tool.
		deprecatedIds?: list.UniqueItems() & [...] & [...string]
		name?:             #message
		shortDescription?: #message
		fullDescription?:  #message

		// A set of name/value pairs with arbitrary names. The value
		// within each name/value pair consists of plain text
		// interspersed with placeholders, which can be used to construct
		// a message in combination with an arbitrary number of
		// additional string arguments.
		messageStrings?: [string]: string

		// A set of name/value pairs with arbitrary names. The value
		// within each name/value pair consists of rich text interspersed
		// with placeholders, which can be used to construct a message in
		// combination with an arbitrary number of additional string
		// arguments.
		richMessageStrings?: [string]: string
		configuration?: #ruleConfiguration

		// A URI where the primary documentation for the rule can be
		// found.
		helpUri?:    net.AbsURL
		help?:       #message
		properties?: #propertyBag
	})

	// Information about a rule that can be configured at runtime.
	#ruleConfiguration: close({
		// Specifies whether the rule will be evaluated during the scan.
		enabled?: bool

		// Specifies the default severity level for results generated by
		// this rule.
		defaultLevel?: "note" | "warning" | "error"

		// Specifies the default priority or importance for results
		// generated by this rule.
		defaultRank?: >=-1 & <=100
		parameters?:  #propertyBag
		properties?:  #propertyBag
	})

	// Describes a single run of an analysis tool, and contains the
	// output of that run.
	#run: close({
		tool!: #tool

		// Describes the invocation of the analysis tool.
		invocations?: [...] & [...#invocation]
		conversion?: #conversion

		// Specifies the revision in version control of the files that
		// were scanned.
		versionControlProvenance?: list.UniqueItems() & [...] & [...#versionControlDetails]

		// The file location specified by each uriBaseId symbol on the
		// machine where the tool originally ran.
		originalUriBaseIds?: [string]: #fileLocation

		// An array of file objects relevant to the run.
		files?: list.UniqueItems() & [...] & [...#file]

		// An array of logical locations such as namespaces, types or
		// functions.
		logicalLocations?: list.UniqueItems() & [...] & [...#logicalLocation]

		// A dictionary, each of whose keys is the id of a graph and each
		// of whose values is a 'graph' object with that id.
		graphs?: [string]: #graph

		// The set of results contained in an SARIF log. The results array
		// can be omitted when a run is solely exporting rules metadata.
		// It must be present (but may be empty) if a log file represents
		// an actual scan.
		results?: [...] & [...#result]
		resources?: #resources
		id?:        #runAutomationDetails

		// Automation details that describe the aggregate of runs to which
		// this run belongs.
		aggregateIds?: list.UniqueItems() & [...] & [...#runAutomationDetails]

		// The 'instanceGuid' property of a previous SARIF 'run' that
		// comprises the baseline that was used to compute result
		// 'baselineState' properties for the run.
		baselineInstanceGuid?: string

		// The MIME type of all rich text message properties in the run.
		// Default: "text/markdown;variant=GFM"
		richMessageMimeType?: string

		// The string used to replace sensitive information in a
		// redaction-aware property.
		redactionToken?: string

		// Specifies the default encoding for any file object that refers
		// to a text file.
		defaultFileEncoding?: string

		// Specifies the default source language for any file object that
		// refers to a text file that contains source code.
		defaultSourceLanguage?: string

		// An ordered list of character sequences that were treated as
		// line breaks when computing region information for the run.
		newlineSequences?: list.UniqueItems() & [_, ...] & [...string]

		// Specifies the unit in which the tool measures columns.
		columnKind?:            "utf16CodeUnits" | "unicodeCodePoints"
		externalPropertyFiles?: #externalPropertyFiles
		properties?:            #propertyBag
	})

	// Information that describes a run's identity and role within an
	// engineering system process.
	#runAutomationDetails: close({
		description?: #message

		// A hierarchical string that uniquely identifies this object's
		// containing run object.
		instanceId?: string

		// A stable, unique identifier for this object's containing run
		// object in the form of a GUID.
		instanceGuid?: string

		// A stable, unique identifier for the equivalence class of runs
		// to which this object's containing run object belongs in the
		// form of a GUID.
		correlationGuid?: string
		properties?:      #propertyBag
	})

	// A call stack that is relevant to a result.
	#stack: close({
		message?: #message

		// An array of stack frames that represents a sequence of calls,
		// rendered in reverse chronological order, that comprise the
		// call stack.
		frames!: [...] & [...#stackFrame]
		properties?: #propertyBag
	})

	// A function call within a stack trace.
	#stackFrame: close({
		location?: #location

		// The name of the module that contains the code of this stack
		// frame.
		module?: string

		// The thread identifier of the stack frame.
		threadId?: int

		// The address of the method or function that is executing.
		address?: int

		// The offset from the method or function that is executing.
		offset?: int

		// The parameters of the call that is executing.
		parameters?: [...] & [...string]
		properties?: #propertyBag
	})

	#threadFlow: {
		// An string that uniquely identifies the threadFlow within the
		// codeFlow in which it occurs.
		id?:      string
		message?: #message

		// A temporally ordered array of 'threadFlowLocation' objects,
		// each of which describes a location visited by the tool while
		// producing the result.
		locations!: [_, ...] & [...#threadFlowLocation]
		properties?: #propertyBag
		...
	}

	// A location visited by an analysis tool while simulating or
	// monitoring the execution of a program.
	#threadFlowLocation: close({
		location?: #location
		stack?:    #stack

		// A string describing the type of this location.
		kind?: string

		// The name of the module that contains the code that is
		// executing.
		module?: string

		// A dictionary, each of whose keys specifies a variable or
		// expression, the associated value of which represents the
		// variable or expression value. For an annotation of kind
		// 'continuation', for example, this dictionary might hold the
		// current assumed values of a set of global variables.
		state?: [string]: string

		// An integer representing a containment hierarchy within the
		// thread flow.
		nestingLevel?: int

		// An integer representing the temporal order in which execution
		// reached this location.
		executionOrder?: int

		// The Coordinated Universal Time (UTC) date and time at which
		// this location was executed.
		executionTimeUtc?: time.Time

		// Specifies the importance of this location in understanding the
		// code flow in which it occurs. The order from most to least
		// important is "essential", "important", "unimportant". Default:
		// "important".
		importance?: "important" | "essential" | "unimportant"
		properties?: #propertyBag
	})

	// The analysis tool that was run.
	#tool: close({
		// The name of the tool.
		name!: string

		// The name of the tool along with its version and any other
		// useful identifying information, such as its locale.
		fullName?: string

		// The tool version, in whatever format the tool natively
		// provides.
		version?: string

		// The tool version in the format specified by Semantic Versioning
		// 2.0.
		semanticVersion?: string

		// The binary version of the tool's primary executable file
		// expressed as four non-negative integers separated by a period
		// (for operating systems that express file versions in this
		// way).
		dottedQuadFileVersion?: =~"[0-9]+(\\.[0-9]+){3}"

		// The absolute URI from which the tool can be downloaded.
		downloadUri?: net.AbsURL

		// A version that uniquely identifies the SARIF logging component
		// that generated this file, if it is versioned separately from
		// the tool.
		sarifLoggerVersion?: string

		// The tool language (expressed as an ISO 649 two-letter lowercase
		// culture code) and region (expressed as an ISO 3166 two-letter
		// uppercase subculture code associated with a country or
		// region).
		language?:   string
		properties?: #propertyBag
	})

	// Specifies the information necessary to retrieve a desired
	// revision from a version control system.
	#versionControlDetails: close({
		// The absolute URI of the repository.
		repositoryUri!: net.AbsURL

		// A string that uniquely and permanently identifies the revision
		// within the repository.
		revisionId?: string

		// The name of a branch containing the revision.
		branch?: string

		// A tag that has been applied to the revision.
		revisionTag?: string

		// A Coordinated Universal Time (UTC) date and time that can be
		// used to synchronize an enlistment to the state of the
		// repository at that time.
		asOfTimeUtc?: time.Time
		mappedTo?:    #fileLocation
		properties?:  #propertyBag
	})
}
