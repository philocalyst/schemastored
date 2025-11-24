// JSON schema for Azure IoT Edge Deployment version 2.0
package mypackage

#Azure_iot_edge_deployment_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edge-deployment-2.0.json")
	close({
		// The configuration for all the modules.
		modulesContent!: close({
			// Configuration for the edgeAgent module
			$edgeAgent!: close({
				"properties.desired"!: close({
					schemaVersion!: string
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

			// Configuration for the edgeHub module
			$edgeHub!: close({
				"properties.desired"!: close({
					schemaVersion!: string
					routes!: close({
						{[=~"^[^\\.\\$# ]+$"]: matchN(>=1, [close({
							route!: =~"^.+$", priority?: int & >=0 & <=9, timeToLiveSecs?: int & >=0 & <=4294967295
						}), =~"^.+$"])
						}
					})
					storeAndForwardConfiguration?: close({
						timeToLiveSecs!: int
					})
				})
			})

			{[=~"^[a-zA-Z0-9_-]+$" & !~"^(\\$edgeAgent|\\$edgeHub)$"]: close({
				"properties.desired"!: {
					...
				}
			})
			}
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
