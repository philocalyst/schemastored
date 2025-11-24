// Azure IoT Operations Wasm Graph Config
package mypackage

#Aio_wasm_graph_config_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://www.schemastore.org/aio-wasm-graph-config-1.0.0.json")
	close({
		connections!: [...#WasmGraphConfigConnection]
		metadata!: #WasmGraphMetadata
		moduleConfigurations?: [...#ModuleConfiguration]
		moduleRequirements!: #ModuleVersions
		operations!: [...#WasmGraphConfigModule]
		schemas?: [...#SchemaConfiguration]
	})

	#BranchOutputArm: "False" | "True"

	#ConfigParameters: {
		default?:     null | string
		description?: null | string
		name!:        string
		required?:    bool
		...
	}

	#ModuleConfiguration: {
		name!: string
		parameters!: [string]: #ConfigParameters
		...
	}

	#ModuleVersionFeature: close({
		name!:  string
		value?: null | string
	})

	#ModuleVersions: close({
		apiVersion!: string
		features?: null | [...#ModuleVersionFeature]
		runtimeVersion!: string
	})

	#SchemaConfiguration: {
		format!: string
		name!:   string
		schema!: string
		...
	}

	#WasmGraphConfigConnection: close({
		from!: #WasmGraphConfigConnectionFromPoint
		to!:   #WasmGraphConfigConnectionToPoint
	})

	#WasmGraphConfigConnectionFromPoint: close({
		arm?: matchN(>=1, [#BranchOutputArm, null])
		name!:       string
		schemaName?: null | string
	})

	#WasmGraphConfigConnectionOperator: "source" | "map" | "filter" | "branch" | "concatenate" | "accumulate" | "delay" | "sink"

	#WasmGraphConfigConnectionToPoint: close({
		name!: string
	})

	#WasmGraphConfigModule: close({
		module?:        null | string
		name!:          string
		operationType!: #WasmGraphConfigConnectionOperator
	})

	#WasmGraphMetadata: close({
		$schema!:     string
		description?: null | string
		name!:        string
		vendor?:      null | string
		version!:     string
	})
}
