// Static Analysis Results Format (SARIF) Version 1.0.0 JSON
// Schema
//
// Static Analysis Results Format (SARIF) Version 1.0.0 JSON
// Schema: a standard format for the output of static analysis
// and other tools.
package mypackage

import (
	"net"
	"list"
	"time"
)

#Sarif_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sarif-1.0.0.json")
	close({
		// The URI of the JSON schema corresponding to the version.
		$schema?: net.AbsURL

		// The SARIF format version of this log file.
		version!: "1.0.0"

		// The set of runs contained in this log file.
		runs!: [_, ...] & [...#run]
	})

	// An annotation used to express code flows through a method or
	// other locations that are related to a result.
	#annotatedCodeLocation: close({
		// OBSOLETE (use "step" instead): An identifier for the location,
		// unique within the scope of the code flow within which it
		// occurs.
		id?: int & >=1 | =~"^[1-9][0-9]*$"

		// The 0-based sequence number of the location in the code flow
		// within which it occurs.
		step?:             int & >=0
		physicalLocation?: #physicalLocation

		// The fully qualified name of the method or function that is
		// executing.
		fullyQualifiedLogicalName?: string

		// A key used to retrieve the annotation's logicalLocation from
		// the logicalLocations dictionary.
		logicalLocationKey?: string

		// The name of the module that contains the code that is
		// executing.
		module?: string

		// The thread identifier of the code that is executing.
		threadId?: int

		// A message relevant to this annotation.
		message?: string

		// Categorizes the location.
		kind?: "alias" | "assignment" | "branch" | "call" | "callReturn" | "continuation" | "declaration" | "functionEnter" | "functionExit" | "functionReturn" | "usage"

		// Classifies state transitions in code locations relevant to a
		// taint analysis.
		taintKind?: "source" | "sink" | "sanitizer"

		// The fully qualified name of the target on which this location
		// operates. For an annotation of kind 'call', for example, the
		// target refers to the fully qualified logical name of the
		// function called from this location.
		target?: string

		// An ordered set of strings that comprise input or return values
		// for the current operation. For an annotation of kind 'call',
		// for example, this property may hold the ordered list of
		// arguments passed to the callee.
		values?: [...string]

		// A dictionary, each of whose keys specifies a variable or
		// expression, the associated value of which represents the
		// variable or expression value. For an annotation of kind
		// 'continuation', for example, this dictionary might hold the
		// current assumed values of a set of global variables.
		state?: {
			...
		}

		// A key used to retrieve the target's logicalLocation from the
		// logicalLocations dictionary.
		targetKey?: string

		// OBSOLETE (use "importance" instead): True if this location is
		// essential to understanding the code flow in which it occurs.
		essential?: bool

		// Specifies the importance of this location in understanding the
		// code flow in which it occurs. The order from most to least
		// important is "essential", "important", "unimportant". Default:
		// "important".
		importance?: "important" | "essential" | "unimportant"

		// The source code at the specified location.
		snippet?: string

		// A set of messages relevant to the current annotated code
		// location.
		annotations?: list.UniqueItems() & [_, ...] & [...#annotation]

		// Key/value pairs that provide additional information about the
		// code location.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	#annotation: {
		// A message relevant to a code location
		message!: string

		// An array of 'physicalLocation' objects associated with the
		// annotation.
		locations!: [_, ...] & [...#physicalLocation]
		...
	}

	#codeFlow: {
		// A message relevant to the code flow
		message?: string

		// An array of 'annotatedCodeLocation' objects, each of which
		// describes a single location visited by the tool in the course
		// of producing the result.
		locations!: [_, ...] & [...#annotatedCodeLocation]

		// Key/value pairs that provide additional information about the
		// code flow.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
		...
	}

	#exception: {
		// A string that identifies the kind of exception, for example,
		// the fully qualified type name of an object that was thrown, or
		// the symbolic name of a signal.
		kind?: string

		// A string that describes the exception.
		message?: string
		stack?:   #stack

		// An array of exception objects each of which is considered a
		// cause of this exception.
		innerExceptions?: [...#exception]
		...
	}

	// A single file. In some cases, this file might be nested within
	// another file.
	#file: close({
		// The path to the file within its containing file.
		uri?: net.AbsURL

		// A string that identifies the conceptual base for the 'uri'
		// property (if it is relative), e.g.,'$(SolutionDir)' or
		// '%SRCROOT%'.
		"uriBaseId"?: string

		// Identifies the key of the immediate parent of the file, if this
		// file is nested.
		parentKey?: string

		// The offset in bytes of the file within its containing file.
		offset?: int

		// The length of the file in bytes.
		length?: int

		// The MIME type (RFC 2045) of the file.
		mimeType?: =~"[^/]+/.+"

		// The contents of the file, expressed as a MIME Base64-encoded
		// byte sequence.
		contents?: string

		// An array of hash objects, each of which specifies a hashed
		// value for the file, along with the name of the algorithm used
		// to compute the hash.
		hashes?: list.UniqueItems() & [_, ...] & [...#hash]

		// Key/value pairs that provide additional information about the
		// file.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
		uriBaseId?: _
		if uriBaseId != _|_ {
			uri!: _
		}
		{}
	})

	// A change to a single file.
	#fileChange: close({
		// A string that represents the location of the file to change as
		// a valid URI.
		uri!: net.AbsURL

		// A string that identifies the conceptual base for the 'uri'
		// property (if it is relative), e.g.,'$(SolutionDir)' or
		// '%SRCROOT%'.
		"uriBaseId"?: string

		// An array of replacement objects, each of which represents the
		// replacement of a single range of bytes in a single file
		// specified by 'uri'.
		replacements!: [_, ...] & [...#replacement]
		uriBaseId?: _
		if uriBaseId != _|_ {
			uri!: _
		}
		{}
	})

	// A proposed fix for the problem represented by a result object.
	// A fix specifies a set of file to modify. For each file, it
	// specifies a set of bytes to remove, and provides a set of new
	// bytes to replace them.
	#fix: close({
		// A string that describes the proposed fix, enabling viewers to
		// present a proposed change to an end user.
		description!: string

		// One or more file changes that comprise a fix for a result.
		fileChanges!: [...#fileChange]
	})

	// Contains information that can be used to construct a formatted
	// message that describes a result.
	#formattedRuleMessage: close({
		// A string that identifies the message format used to format the
		// message that describes this result. The value of formatId must
		// correspond to one of the names in the set of name/value pairs
		// contained in the 'messageFormats' property of the rule object
		// whose 'id' property matches the 'ruleId' property of this
		// result.
		formatId!: string

		// An array of strings that will be used, in combination with a
		// message format, to construct a result message.
		arguments?: [...string]
	})

	// A hash value of some file or collection of files, together with
	// the algorithm used to compute the hash.
	#hash: close({
		// The hash value of some file or collection of files, computed by
		// the algorithm named in the 'algorithm' property.
		value!: string

		// The name of the algorithm used to compute the hash value
		// specified in the 'value' property.
		algorithm!: "authentihash" | "blake256" | "blake512" | "ecoh" | "fsb" | "gost" | "groestl" | "has160" | "haval" | "jh" | "md2" | "md4" | "md5" | "md6" | "radioGatun" | "ripeMD" | "ripeMD128" | "ripeMD160" | "ripeMD320" | "sdhash" | "sha1" | "sha224" | "sha256" | "sha384" | "sha512" | "sha3" | "skein" | "snefru" | "spectralHash" | "ssdeep" | "swifft" | "tiger" | "tlsh" | "whirlpool"
	})

	// The runtime environment of the analysis tool run.
	#invocation: close({
		// The command line used to invoke the tool.
		commandLine?: string

		// The contents of any response files specified on the tool's
		// command line.
		responseFiles?: {
			...
		}

		// The date and time at which the run started. See "Date/time
		// properties" in the SARIF spec for the required format.
		startTime?: time.Time

		// The date and time at which the run ended. See "Date/time
		// properties" in the SARIF spec for the required format.
		endTime?: time.Time

		// The machine that hosted the analysis tool run.
		machine?: string

		// The account that ran the analysis tool.
		account?: string

		// The process id for the analysis tool run.
		processId?: int

		// The fully qualified path to the analysis tool.
		fileName?: string

		// The working directory for the analysis rool run.
		workingDirectory?: string

		// The environment variables associated with the analysis tool
		// process, expressed as key/value pairs.
		environmentVariables?: {
			...
		}

		// Key/value pairs that provide additional information about the
		// run.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// The location where an analysis tool produced a result.
	#location: close({
		analysisTarget?: #physicalLocation
		resultFile?:     #physicalLocation

		// The human-readable fully qualified name of the logical location
		// where the analysis tool produced the result. If
		// 'logicalLocationKey' is not specified, this member is can used
		// to retrieve the location logicalLocation from the
		// logicalLocations dictionary, if one exists.
		fullyQualifiedLogicalName?: string

		// A key used to retrieve the location logicalLocation from the
		// logicalLocations dictionary, when the string specified by
		// 'fullyQualifiedLogicalName' is not unique.
		logicalLocationKey?: string

		// The machine-readable fully qualified name for the logical
		// location where the analysis tool produced the result, such as
		// the mangled function name provided by a C++ compiler that
		// encodes calling convention, return type and other details
		// along with the function name.
		decoratedName?: string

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

		// Identifies the key of the immediate parent of the construct in
		// which the result was detected. For example, this property
		// might point to a logical location that represents the
		// namespace that holds a type.
		parentKey?: string

		// The type of construct this logicalLocationComponent refers to.
		// Should be one of 'function', 'member', 'module', 'namespace',
		// 'package', 'resource', or 'type', if any of those accurately
		// describe the construct.
		kind?: string
	})

	// Describes a condition relevant to the tool itself, as opposed
	// to being relevant to a target being analyzed by the tool.
	#notification: close({
		// An identifier for the condition that was encountered.
		id?: string

		// The stable, unique identifier of the rule (if any) to which
		// this notification is relevant. If 'ruleKey' is not specified,
		// this member can be used to retrieve rule metadata from the
		// rules dictionary, if it exists.
		ruleId?: string

		// A key used to retrieve the rule metadata from the rules
		// dictionary that is relevant to the notification.
		ruleKey?:          string
		physicalLocation?: #physicalLocation

		// A string that describes the condition that was encountered.
		message!: string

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
		// The location of the file as a valid URI.
		uri?: net.AbsURL

		// A string that identifies the conceptual base for the 'uri'
		// property (if it is relative), e.g.,'$(SolutionDir)' or
		// '%SRCROOT%'.
		"uriBaseId"?: string
		region?:      #region
		uriBaseId?:   _
		if uriBaseId != _|_ {
			uri!: _
		}
		{}
	})

	// A region within a file where a result was detected.
	#region: close({
		// The line number of the first character in the region.
		startLine?: int & >=1

		// The column number of the first character in the region.
		startColumn?: int & >=1

		// The line number of the last character in the region.
		endLine?: int & >=1

		// The column number of the last character in the region.
		endColumn?: int & >=1

		// The zero-based offset from the beginning of the file of the
		// first byte or character in the region.
		offset?: int & >=0

		// The length of the region in bytes or characters.
		length?: int & >=0
	})

	// The replacement of a single range of bytes in a file. Specifies
	// the location within the file where the replacement is to be
	// made, the number of bytes to remove at that location, and a
	// sequence of bytes to insert at that location.
	#replacement: close({
		// A non-negative integer specifying the offset in bytes from the
		// beginning of the file at which bytes are to be removed,
		// inserted or both. An offset of 0 shall denote the first byte
		// in the file.
		offset!: int & >=0

		// The number of bytes to delete, starting at the byte offset
		// specified by offset, measured from the beginning of the file.
		deletedLength?: int & >=1

		// The MIME Base64-encoded byte sequence to be inserted at the
		// byte offset specified by the 'offset' property, measured from
		// the beginning of the file.
		insertedBytes?: string
	})

	// A result produced by an analysis tool.
	#result: close({
		// The stable, unique identifier of the rule (if any) to which
		// this notification is relevant. If 'ruleKey' is not specified,
		// this member can be used to retrieve rule metadata from the
		// rules dictionary, if it exists.
		ruleId?: string

		// A key used to retrieve the rule metadata from the rules
		// dictionary that is relevant to the notification.
		ruleKey?: string

		// A value specifying the severity level of the result. If this
		// property is not present, its implied value is 'warning'.
		level?: "notApplicable" | "pass" | "note" | "warning" | "error"

		// A string that describes the result. The first sentence of the
		// message only will be displayed when visible space is limited.
		message?:              string
		formattedRuleMessage?: #formattedRuleMessage

		// One or more locations where the result occurred. Specify only
		// one location unless the problem indicated by the result can
		// only be corrected by making a change at every specified
		// location.
		locations?: list.UniqueItems() & [_, ...] & [...#location]

		// A source code or other file fragment that illustrates the
		// result.
		snippet?: string

		// A unique identifier for the result.
		id?: string

		// A string that contributes to the unique identity of the result.
		toolFingerprintContribution?: string

		// An array of 'stack' objects relevant to the result.
		stacks?: list.UniqueItems() & [_, ...] & [...#stack]

		// An array of 'codeFlow' objects relevant to the result.
		codeFlows?: list.UniqueItems() & [_, ...] & [...#codeFlow]

		// A grouped set of locations and messages, if available, that
		// represent code areas that are related to this result.
		relatedLocations?: list.UniqueItems() & [_, ...] & [...#annotatedCodeLocation]
		suppressionStates?: [..."suppressedInSource" | "suppressedExternally"]

		// The state of a result relative to a baseline of a previous run.
		baselineState?: "new" | "existing" | "absent"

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
		id!: string

		// A rule identifier that is understandable to an end user.
		name?: string

		// A concise description of the rule. Should be a single sentence
		// that is understandable when visible space is limited to a
		// single line of text.
		shortDescription?: string

		// A string that describes the rule. Should, as far as possible,
		// provide details sufficient to enable resolution of any problem
		// indicated by the result.
		fullDescription?: string

		// A set of name/value pairs with arbitrary names. The value
		// within each name/value pair shall consist of plain text
		// interspersed with placeholders, which can be used to format a
		// message in combination with an arbitrary number of additional
		// string arguments.
		messageFormats?: {
			...
		}

		// A value specifying the default severity level of the result.
		defaultLevel?: "note" | "warning" | "error"

		// A URI where the primary documentation for the rule can be
		// found.
		helpUri?: net.AbsURL

		// Key/value pairs that provide additional information about the
		// rule.
		properties?: {
			// A set of distinct strings that provide additional information.
			tags?: list.UniqueItems() & [...string]
			...
		}
	})

	// Describes a single run of an analysis tool, and contains the
	// output of that run.
	#run: close({
		tool!:       #tool
		invocation?: #invocation

		// A dictionary, each of whose keys is a URI and each of whose
		// values is an array of file objects representing the location
		// of a single file scanned during the run.
		files?: [string]: #file

		// A dictionary, each of whose keys specifies a logical location
		// such as a namespace, type or function.
		logicalLocations?: [string]: #logicalLocation

		// The set of results contained in an SARIF log. The results array
		// can be omitted when a run is solely exporting rules metadata.
		// It must be present (but may be empty) in the event that a log
		// file represents an actual scan.
		results?: list.UniqueItems() & [...] & [...#result]

		// A list of runtime conditions detected by the tool in the course
		// of the analysis.
		toolNotifications?: [...#notification]

		// A list of conditions detected by the tool that are relevant to
		// the tool's configuration.
		configurationNotifications?: [...#notification]

		// A dictionary, each of whose keys is a string and each of whose
		// values is a 'rule' object, that describe all rules associated
		// with an analysis tool or a specific run of an analysis tool.
		rules?: [string]: #rule

		// An identifier for the run.
		id?: string

		// A stable identifier for a run, for example, 'nightly Clang
		// analyzer run'. Multiple runs of the same type can have the
		// same stableId.
		stableId?: string

		// A global identifier that allows the run to be correlated with
		// other artifacts produced by a larger automation process.
		automationId?: string

		// The 'id' property of a separate (potentially external) SARIF
		// 'run' instance that comprises the baseline that was used to
		// compute result 'baselineState' properties for the run.
		baselineId?: string

		// The hardware architecture for which the run was targeted.
		architecture?: string
	})

	// A call stack that is relevant to a result.
	#stack: close({
		// A message relevant to this call stack.
		message?: string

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
		// A message relevant to this stack frame.
		message?: string

		// The uri of the source code file to which this stack frame
		// refers.
		uri?: net.AbsURL

		// A string that identifies the conceptual base for the 'uri'
		// property (if it is relative), e.g.,'$(SolutionDir)' or
		// '%SRCROOT%'.
		"uriBaseId"?: string

		// The line of the location to which this stack frame refers.
		"line"?: int

		// The line of the location to which this stack frame refers.
		"column"?: int

		// The name of the module that contains the code of this stack
		// frame.
		module?: string

		// The thread identifier of the stack frame.
		threadId?: int

		// The fully qualified name of the method or function that is
		// executing.
		fullyQualifiedLogicalName!: string

		// A key used to retrieve the stack frame logicalLocation from the
		// logicalLocations dictionary, when the
		// 'fullyQualifiedLogicalName' is not unique.
		logicalLocationKey?: string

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
		uriBaseId?: _
		if uriBaseId != _|_ {
			uri!: _
		}
		line?: _
		if line != _|_ {
			uri!: _
		}
		column?: _
		if column != _|_ {
			line!: _
		}
		{}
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
}
