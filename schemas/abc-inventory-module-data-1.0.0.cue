// ABCInventoryModuleData JSON Schema
//
// Schema defining the structure of ABCInventoryModuleData
// including Principal Data, inventory, and transaction data in
// ABC-Plan's Inventory Management Module.
package mypackage

import "time"

#Abc_inventory_module_data_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/abc-inventory-module-data-1.0.0.json")
	close({
		// Link to
		// https://www.schemastore.org/abc-inventory-module-data-1.0.0.json
		$schema!: "https://www.schemastore.org/abc-inventory-module-data-1.0.0.json"
		ABCInventoryEntries!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: #ABCInventoryEntry}
		})
		ABCLocations!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				isActive!: bool, name!: string
			})
			}
		})
		ABCMaterialCategories!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				isActive!: bool, name!: string, prefix!: string
			})
			}
		})
		ABCMaterialNumbers!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				description!: string, isActive!: bool, materialCategoryID!: string, name!: string, "number"!: number, productID!: null | string, unitOfMeasure!: string, vendorID!: null | string
			})
			}
		})
		ABCProducts!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				isActive!: bool, name!: string
			})
			}
		})
		ABCReasonCodes!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				description!: string, code!: string, isActive!: bool
			})
			}
		})
		ABCTransactions!: [...#ABCInventoryTransaction]
		ABCVendors!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				isActive!: bool, name!: string
			})
			}
		})
	})

	#ABCInventoryAdjustTransaction: close({
		timestamp!: number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			newQuantity!:      number
			notes!:            string
			productID!:        null | string
			reasonCodeID!:     string
		})
		transactionType!: "adjust"
		uid!:             string
	})

	#ABCInventoryBuildTransaction: close({
		targetLotID!: string
		timestamp!:   number
		transactionData!: close({
			cost!:              number
			dateOfExpiry!:      time.Format("2006-01-02")
			dateOfManufacture!: time.Format("2006-01-02")
			locationID!:        string
			lotNumber!:         string
			materialNumberID!:  string
			notes!:             string
			poNumber!:          string
			productID!:         null | string
			quantity!:          number
			statusID!:          #ABCStatus
			upstreamIDs!: [...string]
			upstreamLocationIDs!: [...string]
			upstreamLotNumbers!: [...string]
			upstreamMaterialNumberIDs!: [...string]
			upstreamProductIDs!: [...null | string]
			upstreamQuantities!: [...number]
			upstreams!: [...close({
				lotID!:    string
				quantity!: number
			})]
		})
		transactionType!: "build"
		uid!:             string
	})

	#ABCInventoryChangeExpiryTransaction: close({
		timestamp!: number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			newDateOfExpiry!:  string
			notes!:            string
			productID!:        null | string
		})
		transactionType!: "changeExpiry"
		uid!:             string
	})

	#ABCInventoryDestroyTransaction: close({
		timestamp!: number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			notes!:            string
			productID!:        null | string
		})
		transactionType!: "destroy"
		uid!:             string
	})

	#ABCInventoryDistributeTransaction: close({
		timestamp!: number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			notes!:            string
			productID!:        null | string
			quantity!:         number
		})
		transactionType!: "distribute"
		uid!:             string
	})

	#ABCInventoryEntry: matchN(1, [#ABCInventoryEntryWithoutUpstreams, #ABCInventoryEntryWithUpstreams])

	#ABCInventoryEntryWithUpstreams: close({
		cost!:               number
		dateOfExpiry!:       time.Format("2006-01-02")
		dateOfManufacture!:  time.Format("2006-01-02")
		hasUpstreams!:       true
		locationID!:         string
		lotNumber!:          string
		lotNumberLowercase!: string
		materialNumberID!:   string
		poNumber!:           string
		productID!:          null | string
		quantity!:           number
		statusID!:           #ABCStatus
		transactionNotes!: [...string]
		upstreamIDs!: [...string]
		upstreamLotNumbers!: [...string]
		upstreamQuantities!: [...number]
	})

	#ABCInventoryEntryWithoutUpstreams: close({
		cost!:               number
		dateOfExpiry!:       time.Format("2006-01-02")
		dateOfManufacture!:  time.Format("2006-01-02")
		hasUpstreams!:       false
		locationID!:         string
		lotNumber!:          string
		lotNumberLowercase!: string
		materialNumberID!:   string
		poNumber!:           string
		productID!:          null | string
		quantity!:           number
		statusID!:           #ABCStatus
		transactionNotes!: [...string]
	})

	#ABCInventoryReceiveTransaction: close({
		targetLotID!: string
		timestamp!:   number
		transactionData!: close({
			cost!:              number
			dateOfExpiry!:      time.Format("2006-01-02")
			dateOfManufacture!: time.Format("2006-01-02")
			locationID!:        string
			lotNumber!:         string
			materialNumberID!:  string
			notes!:             string
			poNumber!:          string
			productID!:         null | string
			quantity!:          number
			statusID!:          #ABCStatus
		})
		transactionType!: "receive"
		uid!:             string
	})

	#ABCInventorySellTransaction: close({
		timestamp!: number
		transactionData!: close({
			cost!:             number
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			notes!:            string
			productID!:        null | string
			quantity!:         number
		})
		transactionType!: "sell"
		uid!:             string
	})

	#ABCInventoryStatusChangeTransaction: close({
		targetLotID!: string
		timestamp!:   number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			newStatusID!:      #ABCStatus
			notes!:            string
			productID!:        null | string
			quantity!:         number
		})
		transactionType!: "statusChange"
		uid!:             string
	})

	#ABCInventoryTransaction: matchN(1, [#ABCInventoryReceiveTransaction, #ABCInventoryBuildTransaction, #ABCInventoryTransferTransaction, #ABCInventoryStatusChangeTransaction, #ABCInventoryDistributeTransaction, #ABCInventoryDestroyTransaction, #ABCInventorySellTransaction, #ABCInventoryAdjustTransaction, #ABCInventoryChangeExpiryTransaction])

	#ABCInventoryTransferTransaction: close({
		targetLotID!: string
		timestamp!:   number
		transactionData!: close({
			locationID!:       string
			lotID!:            string
			lotNumber!:        string
			materialNumberID!: string
			newLocationID!:    string
			notes!:            string
			productID!:        null | string
			quantity!:         number
		})
		transactionType!: "transfer"
		uid!:             string
	})

	#ABCStatus: "RELEASED" | "CONDITIONAL_RELEASED" | "QUARANTINE" | "ON_HOLD" | "EXPIRED" | "DAMAGED"
}
