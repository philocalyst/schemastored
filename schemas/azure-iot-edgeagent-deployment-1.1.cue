// JSON schema for Azure IoT EdgeAgent Deployment version 1.1
package mypackage

#Azure_iot_edgeagent_deployment_1_1: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edgeagent-deployment-1.1.json")
	close({
		// Configuration for the edgeAgent module
		$edgeAgent!: close({
			"properties.desired"!: close({
				schemaVersion!: =~"1.1"
				runtime!: close({
					type!: #moduleType
					settings!: close({
						minDockerVersion?: string
						loggingOptions?:   string
						registryCredentials?: close({
							{[=~"^[^\\.\\$# ]+$"]: close({
								username!: string, password!: string, address!: =~"^[^\\s]+$"
							})
							}
						})
					})
				})
				systemModules!: close({
					edgeAgent!: close({
						type!:            #moduleType
						settings!:        #moduleSettings
						env?:             #env
						imagePullPolicy?: #imagePullPolicy
					})

					// The Edgehub Schema
					edgeHub!: close({
						type!:            #moduleType
						settings!:        #moduleSettings
						env?:             #env
						status!:          #status
						restartPolicy!:   #restartPolicy
						imagePullPolicy?: #imagePullPolicy
						startupOrder?:    #startupOrder
					})
				})
				modules!: close({
					{[=~"^[a-zA-Z0-9_-]+$"]: close({
						version?: string, type!: #moduleType, status!: #status, restartPolicy!: #restartPolicy, env?: #env, settings!: #moduleSettings, imagePullPolicy?: #imagePullPolicy, startupOrder?: #startupOrder
					})
					}
				})
			})
		})
	})

	#createOptions: string

	#env: close({
		{[=~"^[^\\+#$\\s\\.]+$"]: close({
			value!: bool | number | string
		})
		}
	})

	#imagePullPolicy: "never" | "on-create"

	#moduleSettings: close({
		image!: string

		{[=~"^(createoptions|createOptions)[0-9]*$" & !~"^(image)$"]: #createOptions}
	})

	#moduleType: "docker"

	#restartPolicy: "never" | "on-failure" | "on-unhealthy" | "always"

	#startupOrder: int & >=0 & <=4294967295

	#status: "running" | "stopped"
}
