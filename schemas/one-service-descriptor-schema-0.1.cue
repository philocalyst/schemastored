package mypackage

#One_service_descriptor_schema_0_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#ServiceDescriptor

	// Consumes
	#Consumes: [...string]

	// Events
	#Events: close({
		produces!: #Consumes
		consumes!: #Produces
	})

	// Produces
	#Produces: [...string]

	// Require
	#Require: close({
		service!: string
		version!: string
		uses!: [...#Use]
	})

	// ServiceDescriptor
	#ServiceDescriptor: close({
		description!: string
		requires!: [...#Require]
		events!: #Events
	})

	// Use
	#Use: close({
		api!:  "internal" | "external" | "integration"
		type!: "REST" | "library"
	})
}
