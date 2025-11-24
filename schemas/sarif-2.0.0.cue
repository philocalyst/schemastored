// Static Analysis Results Format (SARIF) Version 2.0.0 JSON
// Schema
//
// Static Analysis Results Format (SARIF) Version 2.0.0 JSON
// Schema: a standard format for the output of static analysis
// tools.
package mypackage

import (
	"net"
	"list"
	"time"
)

#Sarif_2_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sarif-2.0.0.json")
	close({
		// The URI of the JSON schema corresponding to the version.
		$schema?: net.AbsURL

		// The SARIF format version of this log file.
		version!: "2.0.0"

		// The set of runs contained in this log file.
		runs!: [_, ...] & [...#run]
	})

	// A file relevant to a tool invocation or to a result.
	#attachment: close({
		description?:  #message
		fileLocation!: #fileLocation

		// An array of regions of interest within the attachment.
		regions?: list.UniqueItems() & [_, ...] & [...#region]

		// An array of rectangles specifying areas of interest within the
		// image.
		rectangles?: list.UniqueItems() & [_, ...] & [...#rectangle]
	})

	// A set of threadFlows which together describe a pattern of code
	// execution relevant to detecting a result.
	#codeFlow: close({
		message?: #message

		// An array of one or more unique threadFlow objects, each of
		// which describes the progress of a program through a thread of
		// execution.
		threadFlows!: list.UniqueItems() & [_, ...] & [...#threadFlow]

		// Key/value pairs that provide additional information about the
		// code flow.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Describes how a converter transformed the output of a static
	// analysis tool from the analysis tool's native output format
	// into the SARIF format.
	#conversion: close({
		tool!:       #tool
		invocation?: #invocation

		// The locations of the analysis tool's per-run log files.
		analysisToolLogFiles?: list.UniqueItems() & [_, ...] & [...#fileLocation]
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

		// Key/value pairs that provide additional information about the
		// edge.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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

		// Key/value pairs that provide additional information about the
		// edge traversal.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	#exception: {
		// A string that identifies the kind of exception, for example,
		// the fully qualified type name of an object that was thrown, or
		// the symbolic name of a signal.
		kind?: string

		// A plain text message that describes the exception.
		message?: string
		stack?:   #stack

		// An array of exception objects each of which is considered a
		// cause of this exception.
		innerExceptions?: [...#exception]
		...
	}

	// References to external files that should be inlined with the
	// content of a root log file.
	#externalFiles: close({
		conversion?: #fileLocation
		files?:      #fileLocation
		graphs?:     #fileLocation

		// An array of locations of files containing arrays of
		// run.invocation objects to be merged with the root log file.
		invocations?: list.UniqueItems() & [_, ...] & [...#fileLocation]
		logicalLocations?: #fileLocation
		resources?:        #fileLocation

		// An array of locations of files containing arrays of run.result
		// objects to be merged with the root log file.
		results?: list.UniqueItems() & [_, ...] & [...#fileLocation]
	})

	// A single file. In some cases, this file might be nested within
	// another file.
	#file: close({
		fileLocation?: #fileLocation

		// Identifies the key of the immediate parent of the file, if this
		// file is nested.
		parentKey?: string

		// The offset in bytes of the file within its containing file.
		offset?: int

		// The length of the file in bytes.
		length?: int

		// The role or roles played by the file in the analysis.
		roles?: list.UniqueItems() & [_, ...] & [..."analysisTarget" | "attachment" | "responseFile" | "resultFile" | "standardStream" | "traceFile" | "unmodifiedFile" | "modifiedFile" | "addedFile" | "deletedFile" | "renamedFile" | "uncontrolledFile"]

		// The MIME type (RFC 2045) of the file.
		mimeType?: =~"[^/]+/.+"
		contents?: #fileContent

		// Specifies the encoding for a file object that refers to a text
		// file.
		encoding?: string

		// An array of hash objects, each of which specifies a hashed
		// value for the file, along with the name of the hash function
		// used to compute the hash.
		hashes?: list.UniqueItems() & [_, ...] & [...#hash]

		// The date and time at which the file was most recently modified.
		// See "Date/time properties" in the SARIF spec for the required
		// format.
		lastModifiedTime?: time.Time

		// Key/value pairs that provide additional information about the
		// file.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// A change to a single file.
	#fileChange: close({
		fileLocation!: #fileLocation

		// An array of replacement objects, each of which represents the
		// replacement of a single region in a single file specified by
		// 'fileLocation'.
		replacements!: [_, ...] & [...#replacement]
	})

	// Represents content from an external file.
	#fileContent: close({
		// UTF-8-encoded content from a text file.
		text?: string

		// MIME Base64-encoded content from a binary file, or from a text
		// file in its original encoding.
		binary?: string
	})

	// Specifies the location of a file.
	#fileLocation: close({
		// A string containing a valid relative or absolute URI.
		uri!: string

		// A string which indirectly specifies the absolute URI with
		// respect to which a relative URI in the "uri" property is
		// interpreted.
		uriBaseId?: string
	})

	// A proposed fix for the problem represented by a result object.
	// A fix specifies a set of file to modify. For each file, it
	// specifies a set of bytes to remove, and provides a set of new
	// bytes to replace them.
	#fix: close({
		description?: #message

		// One or more file changes that comprise a fix for a result.
		fileChanges!: [...#fileChange]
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
		nodes!: [...#node]

		// An array of edge objects representing the edges of the graph.
		edges!: [...#edge]

		// Key/value pairs that provide additional information about the
		// graph.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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
		edgeTraversals!: [...#edgeTraversal]

		// Key/value pairs that provide additional information about the
		// graph traversal.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// A hash value of some file or collection of files, together with
	// the hash function used to compute the hash.
	#hash: close({
		// The hash value of some file or collection of files, computed by
		// the hash function named in the 'algorithm' property.
		value!: string

		// The name of the hash function used to compute the hash value
		// specified in the 'value' property.
		algorithm!: string
	})

	// The runtime environment of the analysis tool run.
	#invocation: close({
		// The command line used to invoke the tool.
		commandLine?: string

		// An array of strings, containing in order the command line
		// arguments passed to the tool from the operating system.
		arguments?: [...string]

		// The locations of any response files specified on the tool's
		// command line.
		responseFiles?: [...#fileLocation]

		// A set of files relevant to the invocation of the tool.
		attachments?: list.UniqueItems() & [_, ...] & [...#attachment]

		// The date and time at which the run started. See "Date/time
		// properties" in the SARIF spec for the required format.
		startTime?: time.Time

		// The date and time at which the run ended. See "Date/time
		// properties" in the SARIF spec for the required format.
		endTime?: time.Time

		// The process exit code.
		exitCode?: int

		// A list of runtime conditions detected by the tool during the
		// analysis.
		toolNotifications?: [...#notification]

		// A list of conditions detected by the tool that are relevant to
		// the tool's configuration.
		configurationNotifications?: [...#notification]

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
		environmentVariables?: {
			...
		}
		stdin?:        #fileLocation
		stdout?:       #fileLocation
		stderr?:       #fileLocation
		stdoutStderr?: #fileLocation

		// Key/value pairs that provide additional information about the
		// invocation.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// A location within a programming artifact.
	#location: close({
		physicalLocation?: #physicalLocation

		// The human-readable fully qualified name of the logical
		// location. If run.logicalLocations is present, this value
		// matches a property name within that object, from which further
		// information about the logical location can be obtained.
		fullyQualifiedLogicalName?: string
		message?:                   #message

		// A set of regions relevant to the location.
		annotations?: list.UniqueItems() & [_, ...] & [...#region]

		// Key/value pairs that provide additional information about the
		// location.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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

		// Identifies the key of the immediate parent of the construct in
		// which the result was detected. For example, this property
		// might point to a logical location that represents the
		// namespace that holds a type.
		parentKey?: string

		// The type of construct this logicalLocationComponent refers to.
		// Should be one of 'function', 'member', 'module', 'namespace',
		// 'package', 'parameter', 'resource', 'returnType', 'type', or
		// 'variable', if any of those accurately describe the construct.
		kind?: string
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
		arguments?: [...string]
	})

	// Represents a node in a graph.
	#node: close({
		// A string that uniquely identifies the node within its graph.
		id!:       string
		label?:    #message
		location?: #location

		// Array of child nodes.
		children?: list.UniqueItems() & [...#node]

		// Key/value pairs that provide additional information about the
		// node.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Describes a condition relevant to the tool itself, as opposed
	// to being relevant to a target being analyzed by the tool.
	#notification: close({
		// An identifier for the condition that was encountered.
		id?: string

		// The stable, unique identifier of the rule (if any) to which
		// this notification is relevant. This member can be used to
		// retrieve rule metadata from the rules dictionary, if it
		// exists.
		ruleId?:           string
		physicalLocation?: #physicalLocation
		message!:          #message

		// A value specifying the severity level of the notification.
		level?: "note" | "warning" | "error"

		// The thread identifier of the code that generated the
		// notification.
		threadId?: int

		// The date and time at which the analysis tool generated the
		// notification.
		"time"?:    time.Time
		exception?: #exception

		// Key/value pairs that provide additional information about the
		// notification.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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
	})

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
		right?:   number
		message?: #message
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
	})

	// The replacement of a single region of a file.
	#replacement: close({
		deletedRegion!:   #region
		insertedContent?: #fileContent
	})

	// Container for items that require localization.
	#resources: {
		// A dictionary, each of whose keys is a resource identifier and
		// each of whose values is a localized string.
		messageStrings?: [string]: string

		// A dictionary, each of whose keys is a string and each of whose
		// values is a 'rule' object, that describe all rules associated
		// with an analysis tool or a specific run of an analysis tool.
		rules?: [string]: #rule
		...
	}

	// A result produced by an analysis tool.
	#result: close({
		// The stable, unique identifier of the rule (if any) to which
		// this notification is relevant. This member can be used to
		// retrieve rule metadata from the rules dictionary, if it
		// exists.
		ruleId?: string

		// A value specifying the severity level of the result.
		level?:          "notApplicable" | "pass" | "note" | "warning" | "error" | "open"
		message?:        #message
		analysisTarget?: #fileLocation

		// One or more locations where the result occurred. Specify only
		// one location unless the problem indicated by the result can
		// only be corrected by making a change at every specified
		// location.
		locations?: list.UniqueItems() & [_, ...] & [...#location]

		// A stable, unique identifier for the result in the form of a
		// GUID.
		instanceGuid?: string

		// A stable, unique identifier for the equivalence class of
		// logically identical results to which this result belongs, in
		// the form of a GUID.
		correlationGuid?: string

		// A set of strings that contribute to the stable, unique identity
		// of the result.
		partialFingerprints?: [string]: string

		// A set of strings each of which individually defines a stable,
		// unique identity for the result.
		fingerprints?: [string]: string

		// An array of 'stack' objects relevant to the result.
		stacks?: list.UniqueItems() & [_, ...] & [...#stack]

		// An array of 'codeFlow' objects relevant to the result.
		codeFlows?: list.UniqueItems() & [_, ...] & [...#codeFlow]

		// An array of one or more unique 'graph' objects.
		graphs?: list.UniqueItems() & [_, ...] & [...#graph]

		// An array of one or more unique 'graphTraversal' objects.
		graphTraversals?: list.UniqueItems() & [_, ...] & [...#graphTraversal]

		// A set of locations relevant to this result.
		relatedLocations?: list.UniqueItems() & [_, ...] & [...#location]

		// A set of flags indicating one or more suppression conditions.
		suppressionStates?: [..."suppressedInSource" | "suppressedExternally"]

		// The state of a result relative to a baseline of a previous run.
		baselineState?: "new" | "existing" | "absent"

		// A set of files relevant to the result.
		attachments?: list.UniqueItems() & [_, ...] & [...#attachment]

		// The URIs of the work items associated with this result
		workItemUris?: list.UniqueItems() & [_, ...] & [...net.AbsURL]

		// An array of physicalLocation objects which specify the portions
		// of an analysis tool's output that a converter transformed into
		// the result object.
		conversionProvenance?: list.UniqueItems() & [_, ...] & [...#physicalLocation]

		// An array of 'fix' objects, each of which represents a proposed
		// fix to the problem indicated by the result.
		fixes?: list.UniqueItems() & [_, ...] & [...#fix]

		// Key/value pairs that provide additional information about the
		// result.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Describes an analysis rule.
	#rule: close({
		// A stable, opaque identifier for the rule.
		id!:               string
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
		helpUri?: net.AbsURL
		help?:    #message

		// Key/value pairs that provide additional information about the
		// rule.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Information about a rule that can be configured at runtime.
	#ruleConfiguration: close({
		// Specifies whether the rule will be evaluated during the scan.
		enabled?: bool

		// Specifies the default severity level of the result.
		defaultLevel?: "note" | "warning" | "error" | "open"

		// Contains configuration information specific to this rule.
		parameters?: {
			// A set of distinct strings that provide additional configuration
			// information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Describes a single run of an analysis tool, and contains the
	// output of that run.
	#run: close({
		tool!: #tool

		// Describes the invocation of the analysis tool.
		invocations?: list.UniqueItems() & [_, ...] & [...#invocation]
		conversion?: #conversion

		// Specifies the revision in version control of the files that
		// were scanned.
		versionControlProvenance?: list.UniqueItems() & [_, ...] & [...#versionControlDetails]

		// The absolute URI specified by each uriBaseId symbol on the
		// machine where the tool originally ran.
		originalUriBaseIds?: [string]: net.AbsURL

		// A dictionary, each of whose keys is a URI and each of whose
		// values is a file object.
		files?: [string]: #file

		// A dictionary, each of whose keys specifies a logical location
		// such as a namespace, type or function.
		logicalLocations?: [string]: #logicalLocation

		// An array of one or more unique 'graph' objects.
		graphs?: list.UniqueItems() & [_, ...] & [...#graph]

		// The set of results contained in an SARIF log. The results array
		// can be omitted when a run is solely exporting rules metadata.
		// It must be present (but may be empty) if a log file represents
		// an actual scan.
		results?: [...] & [...#result]
		resources?: #resources

		// A stable, unique identifier for the run, in the form of a GUID.
		instanceGuid?: string

		// A stable, unique identifier for the class of related runs to
		// which this run belongs, in the form of a GUID.
		correlationGuid?: string

		// A logical identifier for a run, for example, 'nightly Clang
		// analyzer run'. Multiple runs of the same type can have the
		// same logical id.
		logicalId?:   string
		description?: #message

		// A global identifier that allows the run to be correlated with
		// other artifacts produced by a larger automation process.
		automationLogicalId?: string

		// The 'instanceGuid' property of a previous SARIF 'run' that
		// comprises the baseline that was used to compute result
		// 'baselineState' properties for the run.
		baselineInstanceGuid?: string

		// The hardware architecture for which the run was targeted.
		architecture?: string

		// The MIME type of all rich text message properties in the run.
		// Default: "text/markdown;variant=GFM"
		richMessageMimeType?: string

		// The string used to replace sensitive information in a
		// redaction-aware property.
		redactionToken?: string

		// Specifies the default encoding for any file object that refers
		// to a text file.
		defaultFileEncoding?: string

		// Specifies the unit in which the tool measures columns.
		columnKind?: "utf16CodeUnits" | "unicodeCodePoints"

		// Key/value pairs that provide additional information about the
		// run.
		properties?: {
			// A set of distinct strings that provide additional information
			// about the run.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// A call stack that is relevant to a result.
	#stack: close({
		message?: #message

		// An array of stack frames that represent a sequence of calls,
		// rendered in reverse chronological order, that comprise the
		// call stack.
		frames!: [_, ...] & [...#stackFrame]

		// Key/value pairs that provide additional information about the
		// stack.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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
		parameters?: [...string]

		// Key/value pairs that provide additional information about the
		// stack frame.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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

		// Key/value pairs that provide additional information about the
		// thread flow.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
		...
	}

	// A location visited by an analysis tool while simulating or
	// monitoring the execution of a program.
	#threadFlowLocation: close({
		// The 0-based sequence number of the location in the code flow
		// within which it occurs.
		step?:     int & >=0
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
		state?: {
			...
		}

		// An integer representing a containment hierarchy within the
		// thread flow
		nestingLevel?: int

		// An integer representing the temporal order in which execution
		// reached this location.
		executionOrder?: int

		// The time at which this location was executed.
		timestamp?: time.Time

		// Specifies the importance of this location in understanding the
		// code flow in which it occurs. The order from most to least
		// important is "essential", "important", "unimportant". Default:
		// "important".
		importance?: "important" | "essential" | "unimportant"

		// Key/value pairs that provide additional information about the
		// code location.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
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

		// The binary version of the tool's primary executable file (for
		// operating systems such as Windows that provide that
		// information).
		fileVersion?: =~"[0-9]+(\\.[0-9]+){3}"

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
		language?: string

		// Key/value pairs that provide additional information about the
		// tool.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Specifies the information necessary to retrieve a desired
	// revision from a version control system.
	#versionControlDetails: close({
		// The absolute URI of the repository.
		uri!: net.AbsURL

		// A string that uniquely and permanently identifies the revision
		// within the repository.
		revisionId?: string

		// The name of a branch containing the revision.
		branch?: string

		// A tag that has been applied to the revision.
		tag?: string

		// The date and time at which the revision was created.
		timestamp?: time.Time

		// Key/value pairs that provide additional information about the
		// revision.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})
}
