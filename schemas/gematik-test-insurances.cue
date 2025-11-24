// InsurancesRepository
//
// List of all insurances
package mypackage

#Gematik_test_insurances: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/gematik-test-insurances.json")
	insurances?: {
		{[=~".*"]: #Insurance}
		...
	}

	// Fachdienste
	//
	// A list of TI service locations
	#Fachdienste: close({
		ufs!:  string
		cms!:  string
		vsdd!: string
	})

	// Insurance
	//
	// An insurance
	#Insurance: close({
		insuranceData!: close({
			name!:           string
			"telematik-id"!: string
			ik!: matchN(>=1, [string, int])
			iin!: matchN(>=1, [string, int])
		})
		ownerTestsuite?: string
		vsdServiceProvider?: close({
			name!: string
			TU!:   #Fachdienste
			RU!:   #Fachdienste
		})
	})
	...
}
