// Dofigen
//
// Dofigen is a Dockerfile generator using a simplified
// description in YAML or JSON format
package mypackage

import "net"

#Dofigen: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/dofigen.json")
	matchN(>=1, [#FromContext, {
		arg?: matchN(>=1, [#."HashMapPatch<String, String>", null])
		bind?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Bind>>", null])
		builders?: matchN(>=1, [#."HashMapDeepPatch<String, Stage>", null])
		cache?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Cache>>", null])
		cmd?: matchN(>=1, [#."VecPatch<String>", null])
		context?: matchN(>=1, [#."VecPatch<String>", null])
		copy?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<CopyResourcePatch>>", null])
		entrypoint?: matchN(>=1, [#."VecPatch<String>", null])
		env?: matchN(>=1, [#."HashMapPatch<String, String>", null])
		expose?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Port>>", null])
		extend?: #."OneOrMany<Resource>"
		healthcheck?: matchN(>=1, [matchN(>=1, [#Healthcheck, null]), null])
		ignore?: matchN(>=1, [#."VecPatch<String>", null])
		label?: matchN(>=1, [#NestedMap_for_String, null])
		root?: matchN(>=1, [matchN(>=1, [#Run, null]), null])
		run?: matchN(>=1, [#."VecPatch<String>", null])
		user?: matchN(>=1, [matchN(>=1, [#."ParsableStruct<User>", null]), null])
		volume?: matchN(>=1, [#."VecPatch<String>", null])
		workdir?: null | string
		...
	}])

	// HashMapDeepPatch<String, Stage>
	#: "HashMapDeepPatch<String, Stage>": {
		{[=~"^.+$"]: matchN(>=1, [#Stage, null])}
		...
	}

	// HashMapPatch<String, String>
	#: "HashMapPatch<String, String>": {
		{[=~"^.+$"]: null | string}
		...
	}

	// OneOrMany<Resource>
	#: "OneOrMany<Resource>": matchN(1, [#Resource, [...#Resource]])

	// ParsableStruct<Bind>
	#: "ParsableStruct<Bind>": matchN(1, [#Bind, string])

	// ParsableStruct<Cache>
	#: "ParsableStruct<Cache>": matchN(1, [#Cache, string])

	// ParsableStruct<CopyResourcePatch>
	#: "ParsableStruct<CopyResourcePatch>": matchN(1, [#CopyResourcePatch, string])

	// ParsableStruct<ImageName>
	#: "ParsableStruct<ImageName>": matchN(1, [#ImageName, string])

	// ParsableStruct<Port>
	#: "ParsableStruct<Port>": matchN(1, [#Port, string])

	// ParsableStruct<User>
	#: "ParsableStruct<User>": matchN(1, [#User, string])

	// VecDeepPatch<ParsableStruct<Bind>>
	#: "VecDeepPatch<ParsableStruct<Bind>>": matchN(1, [#."ParsableStruct<Bind>", [...#."ParsableStruct<Bind>"], {
		{[=~"^\\+$"]: [...#."ParsableStruct<Bind>"]}

		{[=~"^\\+\\d+$"]: [...#."ParsableStruct<Bind>"]}

		{[=~"^\\d+$"]: #."ParsableStruct<Bind>"}

		{[=~"^\\d+<$"]: #."ParsableStruct<Bind>"}

		{[=~"^\\d+\\+$"]: [...#."ParsableStruct<Bind>"]}

		{[=~"_"]: [...#."ParsableStruct<Bind>"]}
		...
	}])

	// VecDeepPatch<ParsableStruct<Cache>>
	#: "VecDeepPatch<ParsableStruct<Cache>>": matchN(1, [#."ParsableStruct<Cache>", [...#."ParsableStruct<Cache>"], {
		{[=~"^\\+$"]: [...#."ParsableStruct<Cache>"]}

		{[=~"^\\+\\d+$"]: [...#."ParsableStruct<Cache>"]}

		{[=~"^\\d+$"]: #."ParsableStruct<Cache>"}

		{[=~"^\\d+<$"]: #."ParsableStruct<Cache>"}

		{[=~"^\\d+\\+$"]: [...#."ParsableStruct<Cache>"]}

		{[=~"_"]: [...#."ParsableStruct<Cache>"]}
		...
	}])

	// VecDeepPatch<ParsableStruct<CopyResourcePatch>>
	#: "VecDeepPatch<ParsableStruct<CopyResourcePatch>>": matchN(1, [#."ParsableStruct<CopyResourcePatch>", [...#."ParsableStruct<CopyResourcePatch>"], {
		{[=~"^\\+$"]: [...#."ParsableStruct<CopyResourcePatch>"]}

		{[=~"^\\+\\d+$"]: [...#."ParsableStruct<CopyResourcePatch>"]}

		{[=~"^\\d+$"]: #."ParsableStruct<CopyResourcePatch>"}

		{[=~"^\\d+<$"]: #."ParsableStruct<CopyResourcePatch>"}

		{[=~"^\\d+\\+$"]: [...#."ParsableStruct<CopyResourcePatch>"]}

		{[=~"_"]: [...#."ParsableStruct<CopyResourcePatch>"]}
		...
	}])

	// VecDeepPatch<ParsableStruct<Port>>
	#: "VecDeepPatch<ParsableStruct<Port>>": matchN(1, [#."ParsableStruct<Port>", [...#."ParsableStruct<Port>"], {
		{[=~"^\\+$"]: [...#."ParsableStruct<Port>"]}

		{[=~"^\\+\\d+$"]: [...#."ParsableStruct<Port>"]}

		{[=~"^\\d+$"]: #."ParsableStruct<Port>"}

		{[=~"^\\d+<$"]: #."ParsableStruct<Port>"}

		{[=~"^\\d+\\+$"]: [...#."ParsableStruct<Port>"]}

		{[=~"_"]: [...#."ParsableStruct<Port>"]}
		...
	}])

	// VecPatch<Resource>
	#: "VecPatch<Resource>": matchN(1, [#Resource, [...#Resource], {
		{[=~"^\\+$"]: [...#Resource]}

		{[=~"^\\+\\d+$"]: [...#Resource]}

		{[=~"^\\d+$"]: #Resource}

		{[=~"^\\d+\\+$"]: [...#Resource]}

		{[=~"_"]: [...#Resource]}
		...
	}])

	// VecPatch<String>
	#: "VecPatch<String>": matchN(1, [string, [...string], {
		{[=~"^\\+$"]: [...string]}

		{[=~"^\\+\\d+$"]: [...string]}

		{[=~"^\\d+$"]: string}

		{[=~"^\\d+\\+$"]: [...string]}

		{[=~"_"]: [...string]}
		...
	}])

	// Add
	#Add: {
		checksum?: null | string
		chmod?:    null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		files?: matchN(>=1, [#."VecPatch<Resource>", null])
		link?:   null | bool
		target?: null | string
		...
	}

	// AddGitRepo
	#AddGitRepo: {
		chmod?: null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		exclude?: matchN(>=1, [#."VecPatch<String>", null])
		keepGitDir?: null | bool
		link?:       null | bool
		repo?:       null | string
		target?:     null | string
		...
	}

	// Bind
	#Bind: matchN(>=1, [#FromContext, {
		readwrite?: null | bool
		source?:    null | string
		target?:    null | string
		...
	}])

	// Cache
	#Cache: matchN(>=1, [#FromContext, {
		chmod?: null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		id?:       null | string
		readonly?: null | bool
		sharing?: matchN(>=1, [matchN(>=1, [#CacheSharing, null]), null])
		source?: null | string
		target?: null | string
		...
	}])

	// Represents a cache sharing strategy
	#CacheSharing: "shared" | "private" | "locked"

	// Copy
	#Copy: matchN(>=1, [#FromContext, {
		chmod?: null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		exclude?: matchN(>=1, [#."VecPatch<String>", null])
		link?:    null | bool
		parents?: null | bool
		paths?: matchN(>=1, [#."VecPatch<String>", null])
		target?: null | string
		...
	}])

	// CopyContent
	#CopyContent: close({
		chmod?: null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		content?:    null | string
		link?:       null | bool
		substitute?: null | bool
		target?:     null | string
	})

	#CopyResourcePatch: matchN(>=1, [#Copy, #CopyContent, #AddGitRepo, #Add, #UnknownPatch])

	// FromContext
	#FromContext: matchN(1, [{
		fromImage!: #."ParsableStruct<ImageName>"
		...
	}, {
		fromBuilder!: string
		...
	}, {
		fromContext!: null | string
		...
	}])

	// Healthcheck
	#Healthcheck: {
		cmd?:      null | string
		interval?: null | string
		retries?:  null | int & >=0.0
		start?:    null | string
		timeout?:  null | string
		...
	}

	// ImageName
	//
	// Represents a Docker image version
	#ImageName: matchN(1, [{
		tag!: string
		...
	}, {
		digest!: string
		...
	}]) & {
		host?: null | string
		path?: null | string
		port?: null | int & >=0.0
		...
	}

	#NestedMapValue_for_String: matchN(>=1, [string, #NestedMap_for_String, null])

	// A multilevel key map
	#NestedMap_for_String: [string]: #NestedMapValue_for_String

	// Port
	#Port: {
		port?: null | int & >=0.0
		protocol?: matchN(>=1, [matchN(>=1, [#PortProtocol, null]), null])
		...
	}

	// Represents a port protocol
	#PortProtocol: "tcp" | "udp"

	// Represents a resource
	#Resource: matchN(>=1, [net.AbsURL, string])

	// Run
	#Run: {
		bind?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Bind>>", null])
		cache?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Cache>>", null])
		run?: matchN(>=1, [#."VecPatch<String>", null])
		...
	}

	// Stage
	#Stage: matchN(>=1, [#FromContext, {
		arg?: matchN(>=1, [#."HashMapPatch<String, String>", null])
		bind?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Bind>>", null])
		cache?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<Cache>>", null])
		copy?: matchN(>=1, [#."VecDeepPatch<ParsableStruct<CopyResourcePatch>>", null])
		env?: matchN(>=1, [#."HashMapPatch<String, String>", null])
		root?: matchN(>=1, [matchN(>=1, [#Run, null]), null])
		run?: matchN(>=1, [#."VecPatch<String>", null])
		user?: matchN(>=1, [matchN(>=1, [#."ParsableStruct<User>", null]), null])
		workdir?: null | string
		...
	}])

	// CopyOptions
	#UnknownPatch: {
		chmod?: null | number | string
		chown?: matchN(>=1, [matchN(>=1, [#User, null]), null])
		exclude?: matchN(>=1, [#."VecPatch<String>", null])
		link?:   null | bool
		target?: null | string
		...
	}

	// User
	#User: {
		group?: null | string
		user?:  null | string
		...
	}
}
