// ABCSupplyPlan JSON Schema
//
// Schema defining the structure of ABCSupplyPlan used for
// managing plan data in ABC-Plan's MasterPlanner.
package mypackage

import (
	"time"
	"list"
	"strings"
)

#Abc_supply_plan_11_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/abc-supply-plan-11.0.0.json")
	close({
		// Link to
		// https://json.schemastore.org/abc-supply-plan-11.0.0.json
		$schema!: "https://json.schemastore.org/abc-supply-plan-11.0.0.json"

		// Plan Date
		//
		// The start date for the plan. Format: first day of a month.
		planDate!: time.Format("2006-01-02")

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
		analytics!: close({
			items!: [...matchN(1, [close({
				id!:       string
				name!:     string
				type!:     "TIME_SERIES"
				subtitle!: string

				// Number of months to exclude from the beginning of the time
				// series. Positive values trim, negative values add months
				// before the plan start date.
				excludeMonthsFromBeginning!: number

				// Number of months to exclude from the end of the time series.
				// Positive values trim, negative values add months after the
				// plan end date.
				excludeMonthsFromEnd!: number

				// Time Aggregate Type
				//
				// The aggregation level for time series data display
				timeAggregateType!: "Annual" | "Quarterly" | "Monthly"
				metrics!: [...matchN(9, [matchIf({
					metricType?: "mfc"
					...
				}, {
					showQuantitiesAs?: null
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "targetMFC"
					...
				}, {
					showQuantitiesAs?: null
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "otherDemand"
					...
				}, {
					showQuantitiesAs?: null
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "moh"
					...
				}, {
					showQuantitiesAs?: null
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "capacityUtilization"
					...
				}, {
					showQuantitiesAs?: null
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "demand"
					...
				}, {
					showQuantitiesAs?: "Units" | "Monetary"
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "actuals"
					...
				}, {
					showQuantitiesAs?: "Units" | "Monetary"
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "firmRelease"
					...
				}, {
					showQuantitiesAs?: "Units" | "Lots"
					...
				}, _) & {
					...
				}, matchIf({
					metricType?: "plannedRelease"
					...
				}, {
					showQuantitiesAs?: "Units" | "Lots"
					...
				}, _) & {
					...
				}]) & close({
					metricType!: "demand" | "demandDetail" | "actuals" | "otherDemand" | "firmOrders" | "plannedOrders" | "firmRelease" | "plannedRelease" | "expiryAdjustments" | "inventory" | "mfc" | "targetMFC"
					abcMaterialIDs!: [...string]
					visualization!: matchN(1, [close({
						type!:            "line"
						strokeWidth!:     number
						strokeDasharray!: string
						dotSize!:         >=0
						dotFill!:         string
					}), close({
						type!:          "bar"
						barWidth!:      number
						radius!:        number
						stackId!:       string
						showAsPercent!: bool
					}), close({
						type!:          "area"
						fillOpacity!:   number
						strokeWidth!:   number
						stackId!:       string
						showAsPercent!: bool
					})])
					yAxisIndex!: number
					color!:      string
					zIndex!:     number
					label!:      string

					// Show Quantities As
					//
					// How to display the quantities for this metric
					showQuantitiesAs!: matchN(1, ["Units" | "Lots" | "Monetary", null])

					// Comparison Plan ID
					//
					// The ID of the comparison plan to use for this metric or null if
					// no comparison plan is used
					comparisonPlanID!: null | string
				})]
			}), close({
				id!:              string
				name!:            string
				type!:            "ANALYTICS_NOTE"
				subtitle!:        string
				backgroundColor?: string
				imageUrl?:        string
				text!: close({
					content!:             string
					fontFamily!:          string
					fontSize!:            number
					color!:               string
					horizontalAlignment!: "left" | "center" | "right"
					verticalAlignment!:   "top" | "center" | "bottom"
				})
			}), close({
				id!:       string
				name!:     string
				type!:     "DEMAND_OR_CONSUMPTION_ALLOCATION"
				subtitle!: string

				// Single material ID for demand details analysis
				materialId!: string

				// Visualization type for the demand details
				visualizationType!: "PIE_CHART" | "TIME_SERIES"

				// Chart type for time series visualization (defaults to bar)
				chartType?: "line" | "bar" | "area"

				// Months to exclude from plan start (default: 0)
				excludeMonthsFromBeginning?: number

				// Months to exclude from plan end (default: 0)
				excludeMonthsFromEnd?: number

				// Time aggregation type for TIME_SERIES mode
				timeAggregateType?: "Annual" | "Quarterly" | "Monthly"
				displayConfig?: close({
					// Show top N categories
					showTopN!: number

					// Group remaining into Other
					showOther!: bool

					// Show percentages in labels
					showPercentages!: bool

					// Show legend
					showLegend!: bool

					// Min percentage to show separately
					minSlicePercentage!: number
				})

				// Optional plan ID for comparison
				planId?: string
			})])]
			layouts!: [...close({
				contentId!: string

				// Grid column position (0-11 for 12-column grid)
				x!: >=0 & <=11

				// Grid row position
				y!: >=0

				// ID of the tab this layout item belongs to
				tabID?: string

				// Width in grid units (1-12)
				w!: >=1 & <=12

				// Height in grid units
				h!: >=1

				// Minimum height in grid units
				minH?: >=1

				// Maximum height in grid units
				maxH?: >=1

				// Minimum width in grid units
				minW?: >=1

				// Maximum width in grid units
				maxW?: >=1

				// Whether the item can be dragged
				isDraggable?: bool

				// Whether the item can be resized
				isResizable?: bool
			})]
			tabs!: [...close({
				id!:       string
				name!:     string
				ordering!: number
			})]
		})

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

	// ABC Demand/Consumption Allocation Map
	//
	// Mapping of demand row IDs to their metadata including label and
	// ordering.
	#ABCDemandDetailsMap: close({
		{[=~"^.*$"]: close({
			// Label
			//
			// User-visible label for the demand row.
			label!: string

			// Ordering
			//
			// Display order of the demand row within a material.
			ordering!: number
		})
		}
	})

	// ABC Material State
	//
	// Represents the state of a material in the system including its
	// attributes and planning parameters.
	#ABCMaterialState: matchN(2, [matchIf({
		timeDependentPlanningParameters?: false
		...
	}, {
		targetMFCs?: list.MaxItems(1) & [_, ...]
		minimumInventories?: list.MaxItems(1) & [_, ...]
		planningFrequencies?: list.MaxItems(1) & [_, ...]
		shelfLives?: list.MaxItems(1) & [_, ...]
		stopshipBuffers?: list.MaxItems(1) & [_, ...]
		...
	}, _) & {
		...
	}, matchIf({
		timeDependentPlanningParameters?: true
		...
	}, {
		targetMFCs?: [_, ...]
		minimumInventories?: [_, ...]
		planningFrequencies?: [_, ...]
		shelfLives?: [_, ...]
		stopshipBuffers?: [_, ...]
		...
	}, _) & {
		...
	}]) & close({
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
		// The currency used for monetary calculations of the material.
		currency!: strings.MinRunes(1)

		// Manufacturing Cost
		//
		// The direct manufacturing cost per unit of the material.
		manufacturingCost!: >=0

		// Standard Cost
		//
		// The standard cost per unit including overhead of the material.
		standardCost!: >=0

		// Sales Price
		//
		// The sales price per unit of the material.
		salesPrice!: >=0

		// Lot Size
		//
		// Batch size for orders. Must be greater than 0 to plan, etc.
		lotSize!: int & >=1

		// Lead Time
		//
		// Delay between Manufacture Date and Release Date. Format:
		// non-negative integer.
		leadTime!: int & >=0

		// Firming Period
		//
		// Time during which no Planned Orders are allowed. Format:
		// non-negative integer.
		firmingPeriod!:       int & >=0
		targetMFCs!:          #NonNegativeIntegerTimeDependentValues
		minimumInventories!:  #NonNegativeIntegerTimeDependentValues
		planningFrequencies!: #PositiveIntegerTimeDependentValues
		shelfLives!:          #NonNegativeIntegerTimeDependentValues
		stopshipBuffers!:     #NonNegativeIntegerTimeDependentValues

		// Initial Inventories
		//
		// List of Initial Inventory records, each associated with
		// specific lot and dates.
		initialInventories!: [...#InitialInventory]

		// Firm Orders
		//
		// List of Firm Orders with their respective quantities and dates.
		firmOrders!: [...#FirmOrder]
		demand!:                #PositiveDateMapMap
		demandDetails!:         #ABCDemandDetailsMap
		otherDemand!:           #PositiveDateMap
		otherDemandAnnotation!: #AnnotationMap
		actuals!:               #PositiveDateMap
		plannedOrders!:         #PositiveDateMap
		expiryAdjustments!:     #NegativeDateMap

		// Time Aggregate Type
		//
		// The aggregation level for planning and reporting, e.g., annual,
		// quarterly, or monthly.
		timeAggregateType!: "Annual" | "Quarterly" | "Monthly"

		// Show Quantities As
		//
		// Defines how quantities are represented, e.g., in units, lots,
		// or monetary value.
		showQuantitiesAs!: "Units" | "Lots" | "Monetary"

		// Expiry Analysis Type
		//
		// Determines the type of analysis to be performed on expiry data,
		// focusing on expiration or stopship scenarios.
		expiryAnalysisType!: "Expiration" | "Stopship"

		// Time Dependent Planning Parameters
		//
		// Indicates whether planning parameters are dependent on time,
		// necessitating different values at different periods.
		timeDependentPlanningParameters!: bool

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
	// Mapping of dates to annotations or notes about specific
	// entries.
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

	// Positive Date Map Map
	//
	// Mapping of unique IDs to date maps, supporting multiple demand
	// rows per material.
	#PositiveDateMapMap: close({
		{[=~"^.*$"]: #PositiveDateMap}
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
