// JSON schema for Azure IoT EdgeHub Deployment version 1.2
package mypackage

#Azure_iot_edgehub_deployment_1_2: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edgehub-deployment-1.2.json")
	close({
		// Configuration for the edgeHub module
		$edgeHub!: close({
			"properties.desired"!: close({
				schemaVersion!: =~"1.2"
				routes!: close({
					{[=~"^[^\\.\\$# ]+$"]: matchN(>=1, [close({
						route!: =~"^.+$", priority?: int & >=0 & <=9, timeToLiveSecs?: int & >=0 & <=4294967295
					}), =~"^.+$"])
					}
				})
				storeAndForwardConfiguration?: close({
					timeToLiveSecs!: int
				})
				mqttBroker?: close({
					bridges?: [...close({
						endpoint?: =~"\\$upstream"
						settings?: [...close({
							direction?: =~"^in$|^out$"
							topic?:     =~"^.*$"
							inPrefix?:  =~"^.*$"
							outPrefix?: =~"^.*$"
						})]
					})]
					authorizations?: [...close({
						identities?: [...=~"^.+$"]
						allow?: #policy
						deny?:  #policy
					})]
				})
			})
		})
	})

	#policy: [...close({
		operations?: [...=~"^mqtt:connect$|^mqtt:subscribe$|^mqtt:publish$"]
		resources?: [...=~"^.+$"]
	})]
}
