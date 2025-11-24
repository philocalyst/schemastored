// Prometheus Rules Test File
//
// Prometheus rules test file. See
// https://prometheus.io/docs/prometheus/latest/configuration/unit_testing_rules/
// for details.
package mypackage

import "strings"

#Prometheus_rules_test: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/prometheus.rules.test.json")
	close({
		// The evaluation interval for the tests. [duration] format.
		evaluation_interval?: null | string

		// The order in which group names are listed below will be the
		// order of evaluation of rule groups (at a given evaluation
		// time).
		group_eval_order?: null | [...string]

		// List of rule files to consider for testing. Globs are
		// supported.
		rule_files?: [...string]
		tests?: [...#test_group]
	})

	#alert: {
		exp_annotations?: #labels
		exp_labels!:      #labels
		...
	}

	#alert_test_case: close({
		// Name of the alert to be tested.
		alertname!: string
		eval_time!: #duration

		// List of expected alerts firing under the given alertname at the
		// given evaluation time
		exp_alerts?: [...#alert]
	})

	#duration: null | strings.MinRunes(1) & =~"^([0-9]+y)?([0-9]+w)?([0-9]+d)?([0-9]+h)?([0-9]+m)?([0-9]+s)?([0-9]+ms)?$"

	#label_value: string

	#labels: null | close({
		{[=~"^[a-zA-Z_][a-zA-Z0-9_]*$"]: #label_value}
	})

	#promql_test_case: close({
		eval_time!: #duration

		// Expected samples at the given evaluation time.
		exp_samples?: [...#sample]

		// PromQL expression to evaluate
		expr!: matchN(>=1, [string, int])
	})

	#sample: {
		// Labels of the sample in the usual series notation '<metric
		// name>{<label name>=<label value>, ...}'
		labels!: string

		// Expected value of the PromQL expression.
		value!: number
		...
	}

	#series: close({
		// This follows the usual series notation '<metric name>{<label
		// name>=<label value>, ...}'.
		series!: string

		// This uses expanded notation to project time series. There are
		// also the special `_` and `stale` values to indicate missing or
		// stale samples
		values!: string
	})

	#test_group: close({
		// Unit tests for alerting rules. We only consider the alerting
		// rules from the input files.
		alert_rule_test?: [...#alert_test_case]
		external_labels?: #labels

		// External URL accessible to the alert template. Usually set
		// using --web.external-url.
		external_url?: string

		// A list of time series
		input_series!: [...#series]
		interval!: #duration

		// Name of the test group
		name?: string

		// Unit tests for PromQL expressions
		promql_expr_test?: [...#promql_test_case]
	})
}
