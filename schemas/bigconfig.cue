// Bigconfig
//
// Bigconfig is a yaml-based declarative monitoring as code
// solution. Data engineers can deploy Bigeye metrics from the
// command-line for convenient and scalable data quality
// monitoring.
package mypackage

#Bigconfig: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/metaschema-draft-07-unofficial-strict.json")

	// Type
	type!: "BIGCONFIG_FILE" & string

	// Auto Apply On Indexing
	auto_apply_on_indexing?: bool

	// Tag Definitions
	tag_definitions?: [...#TagDefinition]

	// Row Creation Times
	row_creation_times?:       #RowCreationTimes
	saved_metric_definitions?: #SavedMetricDefinitions

	// Tag Deployments
	tag_deployments?: [...#TagDeploymentSuite]

	// Table Deployments
	table_deployments?: [...#TableDeploymentSuite]

	// ColumnMetricDeployment
	#ColumnMetricDeployment: {
		// Column Name
		column_name!: string

		// Metrics
		metrics!: [...#SimpleMetricDefinition]
		...
	}

	// ColumnSelector
	#ColumnSelector: {
		// Name
		name?: string
		type?: #SimpleFieldType

		// Exclude
		exclude?: string

		// Regex
		regex?: string
		...
	}

	// Metric Parameters
	#MetricParameters: {
		key?:          string
		string_value?: string
		column_name?:  string
		number_value?: number
		...
	}

	// Notification Channels
	#NotificationChannels: {
		slack?:                string
		email?:                string
		webhook?:              string
		webhook_header_key?:   string
		webhook_header_value?: string
		...
	}

	// RowCreationTimes
	#RowCreationTimes: {
		// Tag Ids
		tag_ids?: [...string]

		// Column Selectors
		column_selectors?: [...#ColumnSelector]
		...
	}

	// SavedMetricDefinitions
	#SavedMetricDefinitions: {
		// Metrics
		metrics!: [...#SimpleMetricDefinition]
		...
	}

	// SimpleCollection
	#SimpleCollection: {
		name!:                  string
		description!:           string
		notification_channels?: #NotificationChannels
		...
	}

	// SimpleFieldType
	#SimpleFieldType: "UNSPECIFIED" | "STRING" | "UUID" | "BINARY" | "NUMERIC" | "DATE_LIKE" | "TIMESTAMP_LIKE" | "ANY" | "BOOLEAN" | "UNKNOWN" | "ARRAY" | "STRUCT"

	// SimpleMetricDefinition
	#SimpleMetricDefinition: {
		// Saved Metric id
		saved_metric_id?: string

		// Metric Type
		metric_type?: {
			// Predefined Metric
			predefined_metric!: "PERCENT_NULL" | "COUNT_NULL" | "PERCENT_EMPTY_STRING" | "COUNT_EMPTY_STRING" | "PERCENT_UNIQUE" | "PERCENT_VALUE_IN_LIST" | "AVERAGE" | "MIN" | "MAX" | "SUM" | "COUNT_ROWS" | "COUNT_DISTINCT" | "HOURS_SINCE_MAX_DATE" | "HOURS_SINCE_MAX_TIMESTAMP" | "COUNT_TRUE" | "PERCENT_TRUE" | "COUNT_FALSE" | "PERCENT_FALSE" | "COUNT_USA_PHONE" | "PERCENT_USA_PHONE" | "COUNT_USA_ZIP_CODE" | "PERCENT_USA_ZIP_CODE" | "PERCENT_UUID" | "COUNT_TIMESTAMP_STRING" | "PERCENT_TIMESTAMP_STRING" | "COUNT_DUPLICATES" | "COUNT_USA_STATE_CODE" | "PERCENT_USA_STATE_CODE" | "VARIANCE" | "SKEW" | "KURTOSIS" | "GEOMETRIC_MEAN" | "HARMONIC_MEAN" | "COUNT_UUID" | "COUNT_CUSIP" | "PERCENT_CUSIP" | "COUNT_SEDOL" | "PERCENT_SEDOL" | "COUNT_ISIN" | "PERCENT_ISIN" | "COUNT_LEI" | "PERCENT_LEI" | "COUNT_FIGI" | "PERCENT_FIGI" | "COUNT_PERM_ID" | "PERCENT_PERM_ID" | "COUNT_NAN" | "PERCENT_NAN" | "COUNT_LONGITUDE" | "PERCENT_LONGITUDE" | "COUNT_LATITUDE" | "PERCENT_LATITUDE" | "COUNT_NOT_IN_FUTURE" | "PERCENT_NOT_IN_FUTURE" | "COUNT_DATE_NOT_IN_FUTURE" | "PERCENT_DATE_NOT_IN_FUTURE" | "MEDIAN" | "PERCENTILE" | "COUNT_NOT_NULL" | "STRING_LENGTH_AVERAGE" | "STRING_LENGTH_MIN" | "STRING_LENGTH_MAX" | "COUNT_SSN" | "PERCENT_SSN" | "COUNT_EMAIL" | "PERCENT_EMAIL" | "ROWS_INSERTED" | "HOURS_SINCE_LAST_LOAD" | "COUNT_READ_QUERIES" | "PERCENT_NOT_NULL" | "FRESHNESS" | "VOLUME"
			type?:              "PREDEFINED" | "TEMPLATE"
			template_id?:       number
			aggregation_type?:  "COUNT" | "PERCENT"
			...
		}
		metric_name?: string
		description?: string
		schedule_frequency?: {
			interval_type!:  "HOURS" | "MINUTES"
			interval_value!: number
			...
		}
		conditions?: [...string]
		group_by?: [...string]
		threshold?: {
			type!: "AUTO" | "RELATIVE" | "STDDEV" | "CONSTANT"

			// Only valid for autothreshold metrics
			sensitivity?: "NARROW" | "MEDIUM" | "WIDE" | "XWIDE"

			// Only valid for constant, relative, and standard deviation
			// metrics
			upper_bound?: number

			// Only valid for constant, relative, and standard deviation
			// metrics
			lower_bound?: number

			// Only valid for autothreshold metrics
			upper_bound_only?: bool

			// Only valid for autothreshold metrics
			lower_bound_only?: bool

			// Only valid for relative and standard deviation metrics
			reference_point?: {
				interval_type!:  "DAYS"
				interval_value!: number
				...
			}
			...
		}
		notification_channels?: [...#NotificationChannels]
		parameters?: [...#MetricParameters]
		lookback?: {
			lookback_type!: "DATA_TIME" | "METRIC_TIME" | "CLOCK_TIME"
			lookback_window!: {
				interval_type!:  "DAYS"
				interval_value!: number
				...
			}

			// Only valid for data time window metrics
			bucket_size?: "DAY" | "HOUR"
			...
		}
		metric_schedule?: {
			named_schedule!: {
				name!: string
				cron?: string
				id?:   number
				...
			}
			...
		}
		...
	}

	// TableDeployment
	#TableDeployment: {
		// Fq Table Name
		fq_table_name!: string

		// Columns
		columns?: [...#ColumnMetricDeployment]

		// Table Metrics
		table_metrics?: [...#SimpleMetricDefinition]

		// Row Creation Time
		row_creation_time?: string
		...
	}

	// TableDeploymentSuite
	#TableDeploymentSuite: {
		collection?: #SimpleMetricDefinition

		// Deployments
		deployments!: [...#TableDeployment]
		...
	}

	// TagDefinition
	#TagDefinition: {
		// Tag Id
		tag_id!: string

		// Column Selectors
		column_selectors!: [...#ColumnSelector]
		...
	}

	// TagDeployment
	#TagDeployment: {
		// Column Selectors
		column_selectors?: [...#ColumnSelector]

		// Metrics
		metrics!: [...#SimpleMetricDefinition]

		// Tag Id
		tag_id?: string
		...
	}

	// TagDeploymentSuite
	#TagDeploymentSuite: {
		collection?: #SimpleCollection

		// Deployments
		deployments?: [...#TagDeployment]
		...
	}
	...
}
