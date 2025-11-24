// ABCSupplyPlan JSON Schema
//
// Schema defining the structure of ABCSupplyPlan used for
// managing plan data in ABC-Plan's MasterPlanner.
package mypackage

import (
	"time"
	"strings"
)

#Abc_supply_plan_4_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/abc-supply-plan-4.0.0.json")
	close({
		// Link to https://www.schemastore.org/abc-supply-plan-4.0.0.json
		$schema!: "https://www.schemastore.org/abc-supply-plan-4.0.0.json"

		// Plan Date
		//
		// The start date for the plan. Format: first day of a month.
		planDate!: time.Format("2006-01-02")

		// Organization ID
		//
		// The identifier for the organization to which the plan belongs.
		organizationID?: string

		// Plan Notes
		//
		// Notes or comments about the plan in a specified format. Since
		// there is no JSON Schema for draft-js, the underlying component
		// for mui-rte, format abc-draft-js_RawDraftContentState is
		// enforced by calling
		// https://draftjs.org/docs/api-reference-data-conversion/#convertfromraw.
		// see also:
		// https://github.com/facebookarchive/draft-js/issues/2071 and
		// https://github.com/facebookarchive/draft-js/issues/1544
		planNotes!: string

		// ABC Materials Map
		//
		// A mapping of material IDs to their respective states within the
		// ABC system.
		abcMaterialsMap!: close({
			{[=~"^\\d+$"]: #ABCMaterialState}
		})

		// Recipe Map
		//
		// A mapping of recipes, representing the acyclic relationships
		// among materials. abcAreAllocationMethodsHomogeneous requires
		// no mixing of Allocation Methods. A downstream material cannot
		// have mixed upstream recipes. An upstream material cannot have
		// mixed downstream recipes.
		recipeMap!: close({
			{[=~"^\\d+-\\d+$"]: #RecipeState}
		})
	})

	// ABC Material State
	//
	// Represents the state of a material in the system including its
	// attributes and planning parameters.
	#ABCMaterialState: close({
		// X Coordinate
		//
		// The X coordinate position of the material in a graphical
		// representation.
		x!: number

		// Y Coordinate
		//
		// The Y coordinate position of the material in a graphical
		// representation.
		y!: number

		// Ordering
		//
		// Numeric value representing the order or sequence of the
		// material.
		ordering!: number

		// Material Name
		//
		// The name of the material.
		abcMaterialName!: strings.MinRunes(1)

		// Unit of Measure
		//
		// The unit of measure used for the material.
		uom!: strings.MinRunes(1)

		// Material Shape
		//
		// The shape of the material represented graphically.
		materialShape!: "circle" | "square" | "diamond" | "rectangle" | "parallelogram" | "trapezoid" | "triangle" | "pentagon" | "hexagon"
		materialColor!: #Color

		// Expiry Carryover
		//
		// Indicates whether to carry over the expiry information for the
		// material.
		doExpiryCarryover!: bool

		// Capacity Constraint Node
		//
		// Determines if the material is a node where capacity constraints
		// are applied.
		isCapacityConstraintNode!: bool

		// Inventory Method
		//
		// The method used for managing inventory levels, either target
		// months forward coverage or minimum inventory.
		inventoryMethod!: "TargetMFC" | "MinimumInventory"

		// Decimal Precision
		//
		// The precision of decimal places allowed for numerical entries
		// related to the material.
		decimalPrecision!: int & >=0 & <=5

		// Currency
		//
		// The currency used for pricing and cost calculations of the
		// material.
		currency!: strings.MinRunes(1)

		// Unit Cost
		//
		// The cost per unit of the material.
		unitCost!: >=0

		// Lot Size
		//
		// Batch size for orders. Must be greater than 0 to plan, etc. The
		// strictly non-negative requirement is a known issue being
		// addressed.
		lotSize!: int & >=0

		// Lead Time
		//
		// Delay between Manufacture Date and Release Date. Format:
		// non-negative integer.
		leadTime!: int & >=0

		// Firming Period
		//
		// Time during which no Planned Orders are allowed. Format:
		// non-negative integer.
		firmingPeriod!: int & >=0

		// Target MFC
		//
		// Target Months Forward Coverage refers to a dynamic safety stock
		// level—a buffer quantity of inventory designed to mitigate the
		// risk of stock-outs caused by variability in Demand. In
		// essence, it represents the number of months of Demand that
		// could be satisfied assuming no additional material is
		// manufactured. Format: non-negative integer.
		targetMFC!: int & >=0

		// Minimum Inventory
		//
		// Minimum Inventory denotes the lowest stock level to prevent
		// outages, triggering restock. Format: non-negative integer.
		minimumInventory!:    int & >=0
		planningFrequencies?: #PositiveIntegerTimeDependentValues
		shelfLives?:          #NonNegativeIntegerTimeDependentValues
		stopshipBuffers?:     #NonNegativeIntegerTimeDependentValues

		// Initial Inventories
		//
		// List of initial inventory records, each associated with
		// specific lot and dates.
		initialInventories?: [...#InitialInventory]

		// Firm Orders
		//
		// List of firm orders with their respective quantities and dates.
		firmOrders?: [...#FirmOrder]
		demand?:                #PositiveDateMap
		otherDemand?:           #PositiveDateMap
		otherDemandAnnotation?: #AnnotationMap
		actuals?:               #PositiveDateMap
		plannedOrders?:         #PositiveDateMap
		expiryAdjustments?:     #NegativeDateMap

		// Time Aggregate Type
		//
		// The aggregation level for planning and reporting, e.g., annual,
		// quarterly, or monthly.
		timeAggregateType?: "Annual" | "Quarterly" | "Monthly"

		// Show Quantities As
		//
		// Defines how quantities are represented, e.g., in units, lots,
		// or cost.
		showQuantitiesAs?: "Units" | "Lots" | "Cost"

		// Expiry Analysis Type
		//
		// Determines the type of analysis to be performed on expiry data,
		// focusing on expiration or stopship scenarios.
		expiryAnalysisType?: "Expiration" | "Stopship"

		// Time Dependent Planning Parameters
		//
		// Indicates whether planning parameters are dependent on time,
		// necessitating different values at different periods.
		timeDependentPlanningParameters?: bool

		// Material Number in the inventory management system
		//
		// For pulling inventory from the inventory management system into
		// Initial Inventory and Firm Orders & Releases
		inventorySystemMaterialNumber!: null | string

		// Location in the inventory management system
		//
		// For pulling inventory from the inventory management system into
		// Initial Inventory and Firm Orders & Releases and filtering it
		// by location
		inventorySystemLocationName!: null | string
	})

	// Annotation Map
	//
	// Mapping of dates to annotations, providing context or
	// explanations for numerical data entries.
	#AnnotationMap: close({
		{[=~"^\\d{4}-(0[1-9]|1[0-2])-01$"]: string}
	})

	// Color
	//
	// Colors may be specified in any string-based format supported by
	// the Color constructor documented at
	// https://www.npmjs.com/package/color
	#Color: string

	// Firm Order
	//
	// Defines a firm order within the system, including order details
	// and relevant dates.
	#FirmOrder: close({
		// Firm Order Name
		//
		// The name or identifier of the firm order.
		firmOrderName!: string

		// Firm Order Quantity
		//
		// The quantity specified in the firm order. Must be a
		// non-negative value.
		firmOrderQuantity!: >=0

		// Manufacture Date
		//
		// The date the goods are scheduled to be manufactured. Must be
		// the first day of the month and within valid date range.
		manufactureDate!: time.Format("2006-01-02")

		// Release Date
		//
		// The date the goods are scheduled to be released. Must be the
		// first day of the month and within valid date range.
		releaseDate!: time.Format("2006-01-02")

		// Expiration Date
		//
		// The expiration date of the product. Must be the last day of the
		// month and within valid date range.
		expirationDate!: time.Format("2006-01-02")
	})

	// Initial Inventory
	//
	// Defines the initial inventory of a material, including lot
	// number and associated dates.
	#InitialInventory: close({
		// Lot Number
		//
		// The identifier for the lot number of the inventory item. It
		// must be at least 1 character in length.
		lotNumber!: strings.MinRunes(1)

		// Initial Inventory Quantity
		//
		// The quantity of the inventory item when first recorded. This
		// must be a non-negative number.
		initialInventoryQuantity!: >=0

		// Manufacture Date
		//
		// The date the item was manufactured. This date must be the first
		// day of a month and fall within a valid date range.
		manufactureDate!: time.Format("2006-01-02")

		// Expiration Date
		//
		// The date the item will expire. This date must be the last day
		// of a month and fall within a valid date range.
		expirationDate!: time.Format("2006-01-02")
	})

	// Negative Date Map
	//
	// Mapping of dates to negative numerical values, typically
	// representing adjustments or reductions.
	#NegativeDateMap: close({
		{[=~"^\\d{4}-(0[1-9]|1[0-2])-01$"]: <=0}
	})

	// Non-Negative Integer Constraints
	//
	// Defines constraints for integer values to ensure they are
	// non-negative, used in various time-dependent value
	// configurations.
	#NonNegativeIntegerConstraints: {
		// Time Dependent Value
		//
		// An integer value that cannot be negative, typically
		// representing quantities or counts in a time-dependent context.
		timeDependentValue!: int & >=0
		...
	}

	// Non-Negative Integer Time Dependent Value
	//
	// Defines a time-specific integer value within a valid date
	// range, ensuring it is non-negative.
	#NonNegativeIntegerTimeDependentValue: matchN(2, [#TemplateTimeDependentValue, #NonNegativeIntegerConstraints])

	// Non-Negative Integer Time Dependent Values
	//
	// Array of time-dependent integer values, ensuring each is
	// non-negative.
	#NonNegativeIntegerTimeDependentValues: [...#NonNegativeIntegerTimeDependentValue]

	// Non-Negative Number Constraints
	//
	// Defines constraints for numbers to ensure they are
	// non-negative, used in various contexts.
	#NonNegativeNumberConstraints: {
		// Non-Negative Number
		//
		// A non-negative number, used in various contexts to represent
		// quantities or counts.
		timeDependentValue!: >=0
		...
	}

	// Non-Negative Number Time Dependent Value
	//
	// Defines a time-specific number within a valid range, ensuring
	// it is non-negative.
	#NonNegativeNumberTimeDependentValue: matchN(2, [#TemplateTimeDependentValue, #NonNegativeNumberConstraints])

	// Non-Negative Number Time Dependent Values
	//
	// Array of time-dependent non-negative numbers.
	#NonNegativeNumberTimeDependentValues: [...#NonNegativeNumberTimeDependentValue]

	// Percent Time Dependent Value
	//
	// Defines a time-specific percentage value within a valid date
	// range, adhering to percentage constraints.
	#PercentTimeDependentValue: matchN(2, [#TemplateTimeDependentValue, #PercentValueConstraints])

	// Percent Time Dependent Values
	//
	// Array of time-dependent percentage values, each specifying the
	// allocation for a given period.
	#PercentTimeDependentValues: [...#PercentTimeDependentValue]

	// Percent Value Constraints
	//
	// Constraints for percentage values, defining the valid range as
	// 0% to 100%.
	#PercentValueConstraints: {
		// During a particular period of time for this recipe, how much of
		// the downstream consumption is allocated to the upstream
		// material. Format: 0-1 which correspond to 0%-100%.
		timeDependentValue!: >=0 & <=1
		...
	}

	// Positive Date Map
	//
	// Mapping of dates to positive numerical values, typically
	// representing demand or supply quantities.
	#PositiveDateMap: close({
		{[=~"^\\d{4}-(0[1-9]|1[0-2])-01$"]: >=0}
	})

	// Positive Integer Constraints
	//
	// Defines constraints for integer values to ensure they are
	// positive, used in various configurations where a strictly
	// positive value is required.
	#PositiveIntegerConstraints: {
		// Time Dependent Value
		//
		// An integer value that must be positive, typically representing
		// quantities or counts in contexts where zero is not a valid
		// value.
		timeDependentValue!: int & >=1
		...
	}

	// Positive Integer Time Dependent Value
	//
	// Defines a time-specific integer value that must always be
	// positive, ensuring it meets the requirements of scenarios
	// where zero or negative numbers are not permitted.
	#PositiveIntegerTimeDependentValue: matchN(2, [#TemplateTimeDependentValue, #PositiveIntegerConstraints])

	// Positive Integer Time Dependent Values
	//
	// Array of time-dependent integer values, ensuring each is
	// positive. This setup is intended for scenarios where values
	// must always be greater than zero.
	#PositiveIntegerTimeDependentValues: [...#PositiveIntegerTimeDependentValue]

	// Recipe State
	//
	// Defines a recipe within the system, including its components
	// and yields.
	#RecipeState: close({
		// Recipe ID
		//
		// Unique identifier of the recipe.
		recipe!: >0

		// Consumption Allocation
		//
		// Method for allocating downstream consumption to upstream
		// materials.
		allocationMethod!:    "PercentAllocation" | "PriorityAllocation"
		percentAllocations!:  #PercentTimeDependentValues
		priorityAllocations!: #NonNegativeNumberTimeDependentValues

		// Percent Yield
		//
		// The yield percentage of the recipe, indicating efficiency.
		percentYield!: >=0
	})

	// Template Time Dependent Value
	//
	// Base template for defining time-dependent values, specifying
	// the valid date ranges for such values.
	#TemplateTimeDependentValue: {
		// Start Date
		//
		// The start date for the time-dependent value. Must be the first
		// day of a month and within a valid date range.
		startDate!: matchN(1, [time.Format("2006-01-02"), null])

		// End Date
		//
		// The end date for the time-dependent value. Must be the last day
		// of a month and within a valid date range.
		endDate!: matchN(1, [time.Format("2006-01-02"), null])
		...
	}
}
