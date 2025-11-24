// JSON schema for Azure IoT EdgeAgent Deployment version 1.0
package mypackage

#Azure_iot_edgeagent_deployment_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edgeagent-deployment-1.0.json")
	close({
		// Configuration for the edgeAgent module
		$edgeAgent!: {
			"properties.desired"!: {
				schemaVersion!: =~"1.0"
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
}
