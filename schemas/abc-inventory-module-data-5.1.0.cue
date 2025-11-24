// ABCInventoryModuleData JSON Schema
//
// Schema defining the structure of ABCInventoryModuleData
// including Principal Data, inventory, and transaction data in
// ABC-Plan's Inventory Management Module. Version 5.1.0 adds
// support for Change Attributes transactions.
package mypackage

import "time"

#Abc_inventory_module_data_5_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/abc-inventory-module-data-5.1.0.json")
	close({
		// Link to
		// https://www.schemastore.org/abc-inventory-module-data-5.1.0.json
		$schema!: "https://www.schemastore.org/abc-inventory-module-data-5.1.0.json"
		ABCProducts!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				name!: string, isActive!: bool
			})
			}
		})
		ABCVendors!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				name!: string, isActive!: bool
			})
			}
		})
		ABCMaterialCategories!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				name!: string, prefix!: string, isActive!: bool
			})
			}
		})
		ABCMaterialNumbers!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				productID!: null | string, vendorID!: null | string, materialCategoryID!: string, "number"!: number, name!: string, description!: string, unitOfMeasure!: string, isActive!: bool
			})
			}
		})
		ABCLocations!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				name!: string, isActive!: bool
			})
			}
		})
		ABCTags!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				name!: string, isActive!: bool
			})
			}
		})
		ABCReasonCodes!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: close({
				code!: string, description!: string, isActive!: bool
			})
			}
		})
		ABCTransactions!: [...#ABCInventoryTransaction]
		ABCInventoryEntries!: close({
			{[=~"^[a-zA-Z0-9_-]+$"]: #ABCInventoryEntry}
		})
	})

	#ABCInventoryAdjustTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "adjust"
		transactionData!: close({
			lotID!:              string
			newQuantity!:        number
			reasonCodeID!:       string
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
		oldQuantity!: number
	})

	#ABCInventoryBuildTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "build"
		transactionData!: close({
			lotNumber!:          string
			materialNumberID!:   string
			materialCategoryID!: string
			quantity!:           number
			dateOfExpiry!:       time.Format("2006-01-02")
			dateOfManufacture!:  time.Format("2006-01-02")
			poNumber!:           string
			statusID!:           #ABCStatus
			locationID!:         string
			tagIDs!: [...string]
			upstreams!: [...close({
				lotID!:    string
				quantity!: number
			})]
			upstreamIDs!: [...string]
			upstreamLotNumbers!: [...string]
			upstreamQuantities!: [...number]
			upstreamMaterialNumberIDs!: [...string]
			upstreamMaterialCategoryIDs!: [...string]
			upstreamLocationIDs!: [...string]
			productID!: null | string
			upstreamProductIDs!: [...null | string]
			notes!: string
		})
		targetLotID?: string
	})

	#ABCInventoryChangeAttributesTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "changeAttributes"
		transactionData!: close({
			lotID!:              string
			lotNumber!:          string
			materialNumberID!:   string
			materialCategoryID!: string
			productID!:          null | string
			locationID!:         string
			dateOfManufacture?:  time.Format("2006-01-02")
			poNumber?:           string
			tagIDs?: [...string]
			notes?: string
		})
	})

	#ABCInventoryChangeExpiryTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "changeExpiry"
		transactionData!: close({
			lotID!:              string
			newDateOfExpiry!:    string
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
	})

	#ABCInventoryDestroyTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "destroy"
		transactionData!: close({
			lotID!:              string
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
	})

	#ABCInventoryDistributeTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "distribute"
		transactionData!: close({
			lotID!:              string
			quantity!:           number
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
	})

	#ABCInventoryEntry: matchN(1, [#ABCInventoryEntryWithoutUpstreams, #ABCInventoryEntryWithUpstreams])

	#ABCInventoryEntryWithUpstreams: close({
		lotNumber!:          string
		materialNumberID!:   string
		materialCategoryID!: string
		productID!:          null | string
		quantity!:           number
		dateOfExpiry!:       time.Format("2006-01-02")
		dateOfManufacture!:  time.Format("2006-01-02")
		poNumber!:           string
		statusID!:           #ABCStatus
		locationID!:         string
		tagIDs!: [...string]
		hasUpstreams!: true
		upstreamIDs!: [...string]
		upstreamQuantities!: [...number]
		upstreamLotNumbers!: [...string]
		transactionNotes!: [...string]
		lotNumberLowercase!: string
	})

	#ABCInventoryEntryWithoutUpstreams: close({
		lotNumber!:          string
		materialNumberID!:   string
		materialCategoryID!: string
		productID!:          null | string
		quantity!:           number
		dateOfExpiry!:       time.Format("2006-01-02")
		dateOfManufacture!:  time.Format("2006-01-02")
		poNumber!:           string
		statusID!:           #ABCStatus
		locationID!:         string
		tagIDs!: [...string]
		hasUpstreams!: false
		transactionNotes!: [...string]
		lotNumberLowercase!: string
	})

	#ABCInventoryReceiveTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "receive"
		transactionData!: close({
			lotNumber!:          string
			materialNumberID!:   string
			materialCategoryID!: string
			quantity!:           number
			dateOfExpiry!:       time.Format("2006-01-02")
			dateOfManufacture!:  time.Format("2006-01-02")
			poNumber!:           string
			statusID!:           #ABCStatus
			locationID!:         string
			tagIDs!: [...string]
			productID!: null | string
			notes!:     string
		})
		targetLotID?: string
	})

	#ABCInventorySellTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "sell"
		transactionData!: close({
			lotID!:              string
			quantity!:           number
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
	})

	#ABCInventoryStatusChangeTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "statusChange"
		transactionData!: close({
			lotID!:              string
			newStatusID!:        #ABCStatus
			quantity!:           number
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
		targetLotID?: string
	})

	#ABCInventoryTransaction: matchN(1, [#ABCInventoryReceiveTransaction, #ABCInventoryBuildTransaction, #ABCInventoryTransferTransaction, #ABCInventoryStatusChangeTransaction, #ABCInventoryDistributeTransaction, #ABCInventoryDestroyTransaction, #ABCInventorySellTransaction, #ABCInventoryAdjustTransaction, #ABCInventoryChangeExpiryTransaction, #ABCInventoryChangeAttributesTransaction])

	#ABCInventoryTransferTransaction: close({
		uid!:             string
		timestamp!:       number
		transactionType!: "transfer"
		transactionData!: close({
			lotID!:              string
			newLocationID!:      string
			quantity!:           number
			lotNumber!:          string
			materialNumberID!:   string
			locationID!:         string
			productID!:          null | string
			materialCategoryID!: string
			notes!:              string
		})
		targetLotID?: string
	})

	#ABCStatus: "RELEASED" | "CONDITIONAL_RELEASED" | "QUARANTINE" | "IN_TRANSIT" | "ON_HOLD" | "EXPIRED" | "DAMAGED"
}
