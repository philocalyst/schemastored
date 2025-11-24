// JSON schema for Azure IoT EdgeHub Deployment version 1.0
package mypackage

#Azure_iot_edgehub_deployment_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-iot-edgehub-deployment-1.0.json")
	close({
		// Configuration for the edgeHub module
		$edgeHub!: {
			"properties.desired"!: {
				schemaVersion!: =~"1.0"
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
	})
}
