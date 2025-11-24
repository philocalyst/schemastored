// PatientsRepository
//
// List of all patients used for testing by gematik
package mypackage

import "list"

#Gematik_test_patients: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/gematik-test-patients.json")
	patients?: [string]: #Patient

	#Card: close({
		iccsn!:      string
		type!:       string
		expiryDate?: =~"^\\d{4}-(0?[1-9]|1[012])-(0?[1-9]|[12][0-9]|3[01])$"
	})

	// A patient
	#Patient: close({
		alias?: list.UniqueItems() & [...string]
		personData!: close({
			name!: close({
				given!:  string
				family!: string
				alt?:    string
			})
			gender?: "w" | "m" | "d" | "x"
			birthDate?: matchN(>=1, [=~"^\\d{4}-(0?[1-9]|1[012])-(0?[1-9]|[12][0-9]|3[01])$", int])
			address?: close({
				houseNumber?: string
				streetName?:  string
				postalCode?:  string
				city?:        string
				country?:     string
			})
			deliveryAddress?: close({
				houseNumber?: string
				streetName?:  string
				postalCode?:  string
				city?:        string
				country?:     string
			})
			kvnr!:      string
			insurance!: string
		})
		ownerTestsuite?: string
		cards?: [...#Card]
		services?: {
			idp?: {
				sectIdp?: string
				...
			}
			vsdm?: {
				cardUpdate?: string
				...
			}
			...
		}
	})
	...
}
