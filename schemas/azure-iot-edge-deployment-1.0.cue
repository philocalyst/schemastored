// JSON schema for Azure IoT Edge Deployment version 1.0
package mypackage

#Azure_iot_edge_deployment_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edge-deployment-1.0.json")

	// The configuration for all the modules.
	modulesContent!: close({
		// Configuration for the edgeAgent module
		$edgeAgent!: {
			"properties.desired"!: {
				schemaVersion!: string
				runtime!: {
					type!: #moduleType
					settings!: {
						minDockerVersion?: string
						loggingOptions?:   string
						registryCredentials?: close({
							{[=~"^.+$"]: {
								username!: string, password!: string, address!: =~"^[^\\s]+$", ...
							}}
						})
						...
					}
					...
				}
				systemModules!: close({
					edgeAgent!: {
						type!:     #moduleType
						settings!: #moduleSettings
						env?:      #env
						...
					}

					// The Edgehub Schema
					edgeHub!: {
						type!:          #moduleType
						settings!:      #moduleSettings
						env?:           #env
						status!:        #status
						restartPolicy!: #restartPolicy
						...
					}
				})
				modules!: close({
					{[=~"^[a-zA-Z0-9_-]+$"]: {
						version?: string, type!: #moduleType, status!: #status, restartPolicy!: #restartPolicy, env?: #env, settings!: #moduleSettings, ...
					}}
				})
				...
			}
			...
		}

		// Configuration for the edgeHub module
		$edgeHub!: {
			"properties.desired"!: {
				schemaVersion!: string
				routes!: {
					{[=~"^.+$"]: =~"^.+$"}
					...
				}
				storeAndForwardConfiguration?: {
					timeToLiveSecs!: int
					...
				}
				...
			}
			...
		}

		{[=~"^[a-zA-Z0-9_-]+$" & !~"^(\\$edgeAgent|\\$edgeHub)$"]: {
			"properties.desired"!: {
				...
			}
			...
		}}
	})

	#createOptions: string

	#env: close({
		{[=~"^[^\\+#$\\s\\.]+$"]: {
			value!: bool | number | string, ...
		}}
	})

	#moduleSettings: {
		image!:         string
		createOptions?: #createOptions
		...
	}

	#moduleType: "docker"

	#restartPolicy: "never" | "on-failure" | "on-unhealthy" | "always"

	#status: "running" | "stopped"
	...
}
