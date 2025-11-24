// JSON schema for Azure IoT EdgeHub Deployment version 1.1
package mypackage

#Azure_iot_edgehub_deployment_1_1: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edgehub-deployment-1.1.json")
	close({
		// Configuration for the edgeHub module
		$edgeHub!: close({
			"properties.desired"!: close({
				schemaVersion!: =~"1.1"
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
	})
}
