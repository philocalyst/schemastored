package mypackage

import (
	"net"
	"list"
)

#Vega_lite: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")

	#TopLevelExtendedSpec

	#: "Conditional<MarkPropFieldDef>": close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// An object defining properties of the legend.
		// If `null`, the legend for the encoding channel will be removed.
		//
		// __Default value:__ If undefined, default [legend
		// properties](legend.html) are applied.
		legend?: matchN(>=1, [#Legend, null])

		// An object defining properties of the channel's scale, which is
		// the function that transforms values in the data domain
		// (numbers, dates, strings, etc) to visual values (pixels,
		// colors, sizes) of the encoding channels.
		//
		// __Default value:__ If undefined, default [scale
		// properties](scale.html) are applied.
		scale?: #Scale

		// A [selection name](selection.html), or a series of [composed
		// selections](selection.html#compose).
		selection!: #SelectionOperand

		// Sort order for the encoded field.
		// Supported `sort` values include `"ascending"`, `"descending"`
		// and `null` (no sorting).
		// For fields with discrete domains, `sort` can also be a [sort
		// field definition object](sort.html#sort-field).
		//
		// __Default value:__ `"ascending"`
		sort?: matchN(>=1, [#SortOrder, #SortField, null])

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#: "Conditional<TextFieldDef>": close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// The [formatting pattern](format.html) for a text field. If not
		// defined, this will be determined automatically.
		format?: string

		// A [selection name](selection.html), or a series of [composed
		// selections](selection.html#compose).
		selection!: #SelectionOperand

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#: "Conditional<ValueDef>": close({
		// A [selection name](selection.html), or a series of [composed
		// selections](selection.html#compose).
		selection!: #SelectionOperand

		// A constant value in visual domain (e.g., `"red"` / "#0099ff"
		// for color, values between `0` to `1` for opacity).
		value!: bool | number | string
	})

	#: "TopLevel<FacetSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// An object that describes mappings between `row` and `column`
		// channels and their field definitions.
		facet!: #FacetMapping

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// Scale, axis, and legend resolutions for facets.
		resolve?: #Resolve

		// A specification of the view that gets faceted.
		spec!: matchN(>=1, [#LayerSpec, #CompositeUnitSpec])

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	#: "TopLevel<FacetedUnitSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// A key-value mapping between encoding channels and definition of
		// fields.
		encoding!: #EncodingWithFacet

		// The height of a visualization.
		//
		// __Default value:__
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its y-channel has a [continuous
		// scale](scale.html#continuous), the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - For y-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the height is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// y-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - If no field is mapped to `y` channel, the `height` will be
		// the value of `rangeStep`.
		//
		// __Note__: For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the height of
		// a single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		height?: number

		// A string describing the mark type (one of `"bar"`, `"circle"`,
		// `"square"`, `"tick"`, `"line"`,
		// `"area"`, `"point"`, `"rule"`, and `"text"`) or a [mark
		// definition object](mark.html#mark-def).
		mark!: #AnyMark

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// A key-value mapping between selection names and definitions.
		selection?: [string]: #SelectionDef

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// The width of a visualization.
		//
		// __Default value:__ This will be determined by the following
		// rules:
		//
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its x-channel has a [continuous
		// scale](scale.html#continuous), the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - For x-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the width is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// x-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - If no field is mapped to `x` channel, the `width` will be the
		// value of
		// [`config.scale.textXRangeStep`](size.html#default-width-and-height)
		// for `text` mark and the value of `rangeStep` for other marks.
		//
		// __Note:__ For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the width of a
		// single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		width?: number
	})

	#: "TopLevel<HConcatSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// A list of views that should be concatenated and put into a row.
		hconcat!: [...#Spec]

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// Scale, axis, and legend resolutions for horizontally
		// concatenated charts.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	#: "TopLevel<LayerSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// The height of a visualization.
		//
		// __Default value:__
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its y-channel has a [continuous
		// scale](scale.html#continuous), the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - For y-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the height is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// y-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - If no field is mapped to `y` channel, the `height` will be
		// the value of `rangeStep`.
		//
		// __Note__: For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the height of
		// a single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		height?: number

		// Layer or single view specifications to be layered.
		//
		// __Note__: Specifications inside `layer` cannot use `row` and
		// `column` channels as layering facet specifications is not
		// allowed.
		layer!: [...matchN(>=1, [#LayerSpec, #CompositeUnitSpec])]

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// Scale, axis, and legend resolutions for layers.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// The width of a visualization.
		//
		// __Default value:__ This will be determined by the following
		// rules:
		//
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its x-channel has a [continuous
		// scale](scale.html#continuous), the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - For x-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the width is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// x-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - If no field is mapped to `x` channel, the `width` will be the
		// value of
		// [`config.scale.textXRangeStep`](size.html#default-width-and-height)
		// for `text` mark and the value of `rangeStep` for other marks.
		//
		// __Note:__ For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the width of a
		// single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		width?: number
	})

	#: "TopLevel<RepeatSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// An object that describes what fields should be repeated into
		// views that are laid out as a `row` or `column`.
		repeat!: #Repeat

		// Scale and legend resolutions for repeated charts.
		resolve?: #Resolve
		spec!:    #Spec

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	#: "TopLevel<VConcatSpec>": close({
		// URL to [JSON schema](http://json-schema.org/) for a Vega-Lite
		// specification. Unless you have a reason to change this, use
		// `https://vega.github.io/schema/vega-lite/v2.json`. Setting the
		// `$schema` property allows automatic validation and
		// autocomplete in editors that support JSON schema.
		$schema?: net.AbsURL

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Vega-Lite configuration object. This property can only be
		// defined at the top-level of a specification.
		config?: #Config

		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// Name of the visualization for later reference.
		name?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// Scale, axis, and legend resolutions for vertically concatenated
		// charts.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// A list of views that should be concatenated and put into a
		// column.
		vconcat!: [...#Spec]
	})

	#Aggregate: #AggregateOp

	#AggregateOp: "argmax" | "argmin" | "average" | "count" | "distinct" | "max" | "mean" | "median" | "min" | "missing" | "q1" | "q3" | "ci0" | "ci1" | "stdev" | "stdevp" | "sum" | "valid" | "values" | "variance" | "variancep"

	#AggregateTransform: close({
		// Array of objects that define fields to aggregate.
		aggregate!: [...#AggregatedFieldDef]

		// The data fields to group by. If not specified, a single group
		// containing all data objects will be used.
		groupby?: [...string]
	})

	#AggregatedFieldDef: close({
		// The output field names to use for each aggregated field.
		as!: string

		// The data field for which to compute aggregate function.
		field!: string

		// The aggregation operations to apply to the fields, such as sum,
		// average or count.
		// See the [full list of supported aggregation
		// operations](https://vega.github.io/vega-lite/docs/aggregate.html#supported-aggregation-operations)
		// for more information.
		op!: #AggregateOp
	})

	#Anchor: "start" | "middle" | "end"

	#AndFilter: close({
		and!: [...#FilterOperand]
	})

	#AnyMark: matchN(>=1, [#Mark, #MarkDef])

	#AutoSizeParams: close({
		// Determines how size calculation should be performed, one of
		// `"content"` or `"padding"`. The default setting (`"content"`)
		// interprets the width and height settings as the data rectangle
		// (plotting) dimensions, to which padding is then added. In
		// contrast, the `"padding"` setting includes the padding within
		// the view size calculations, such that the width and height
		// settings indicate the **total** intended size of the view.
		//
		// __Default value__: `"content"`
		contains?: "content" | "padding"

		// A boolean flag indicating if autosize layout should be
		// re-calculated on every view update.
		//
		// __Default value__: `false`
		resize?: bool

		// The sizing format type. One of `"pad"`, `"fit"` or `"none"`.
		// See the [autosize
		// type](https://vega.github.io/vega-lite/docs/size.html#autosize)
		// documentation for descriptions of each.
		//
		// __Default value__: `"pad"`
		type?: #AutosizeType
	})

	#AutosizeType: "pad" | "fit" | "none"

	#Axis: close({
		// A boolean flag indicating if the domain (the axis baseline)
		// should be included as part of the axis.
		//
		// __Default value:__ `true`
		domain?: bool

		// The formatting pattern for labels. This is D3's [number format
		// pattern](https://github.com/d3/d3-format#locale_format) for
		// quantitative fields and D3's [time format
		// pattern](https://github.com/d3/d3-time-format#locale_format)
		// for time field.
		//
		// See the [format documentation](format.html) for more
		// information.
		//
		// __Default value:__ derived from
		// [numberFormat](config.html#format) config for quantitative
		// fields and from [timeFormat](config.html#format) config for
		// temporal fields.
		format?: string

		// A boolean flag indicating if grid lines should be included as
		// part of the axis
		//
		// __Default value:__ `true` for [continuous
		// scales](scale.html#continuous) that are not binned; otherwise,
		// `false`.
		grid?: bool

		// The rotation angle of the axis labels.
		//
		// __Default value:__ `-90` for nominal and ordinal fields; `0`
		// otherwise.
		labelAngle?: <=360 & >=-360

		// Indicates if labels should be hidden if they exceed the axis
		// range. If `false `(the default) no bounds overlap analysis is
		// performed. If `true`, labels will be hidden if they exceed the
		// axis range by more than 1 pixel. If this property is a number,
		// it specifies the pixel tolerance: the maximum amount by which
		// a label bounding box may exceed the axis range.
		//
		// __Default value:__ `false`.
		labelBound?: bool | number

		// Indicates if the first and last axis labels should be aligned
		// flush with the scale range. Flush alignment for a horizontal
		// axis will left-align the first label and right-align the last
		// label. For vertical axes, bottom and top text baselines are
		// applied instead. If this property is a number, it also
		// indicates the number of pixels by which to offset the first
		// and last labels; for example, a value of 2 will flush-align
		// the first and last labels and also push them 2 pixels outward
		// from the center of the axis. The additional adjustment can
		// sometimes help the labels better visually group with
		// corresponding axis ticks.
		//
		// __Default value:__ `true` for axis of a continuous x-scale.
		// Otherwise, `false`.
		labelFlush?: bool | number

		// The strategy to use for resolving overlap of axis labels. If
		// `false` (the default), no overlap reduction is attempted. If
		// set to `true` or `"parity"`, a strategy of removing every
		// other label is used (this works well for standard linear
		// axes). If set to `"greedy"`, a linear scan of the labels is
		// performed, removing any labels that overlaps with the last
		// visible label (this often works better for log-scaled axes).
		//
		// __Default value:__ `true` for non-nominal fields with non-log
		// scales; `"greedy"` for log scales; otherwise `false`.
		labelOverlap?: matchN(>=1, [bool, "parity", "greedy"])

		// The padding, in pixels, between axis and text labels.
		labelPadding?: number

		// A boolean flag indicating if labels should be included as part
		// of the axis.
		//
		// __Default value:__ `true`.
		labels?: bool

		// The maximum extent in pixels that axis ticks and labels should
		// use. This determines a maximum offset value for axis titles.
		//
		// __Default value:__ `undefined`.
		maxExtent?: number

		// The minimum extent in pixels that axis ticks and labels should
		// use. This determines a minimum offset value for axis titles.
		//
		// __Default value:__ `30` for y-axis; `undefined` for x-axis.
		minExtent?: number

		// The offset, in pixels, by which to displace the axis from the
		// edge of the enclosing group or data rectangle.
		//
		// __Default value:__ derived from the [axis
		// config](config.html#facet-scale-config)'s `offset` (`0` by
		// default)
		offset?: number

		// The orientation of the axis. One of `"top"`, `"bottom"`,
		// `"left"` or `"right"`. The orientation can be used to further
		// specialize the axis type (e.g., a y axis oriented for the
		// right edge of the chart).
		//
		// __Default value:__ `"bottom"` for x-axes and `"left"` for
		// y-axes.
		orient?: #AxisOrient

		// The anchor position of the axis in pixels. For x-axis with top
		// or bottom orientation, this sets the axis group x coordinate.
		// For y-axis with left or right orientation, this sets the axis
		// group y coordinate.
		//
		// __Default value__: `0`
		position?: number

		// A desired number of ticks, for axes visualizing quantitative
		// scales. The resulting number may be different so that values
		// are "nice" (multiples of 2, 5, 10) and lie within the
		// underlying scale's range.
		tickCount?: number

		// The size in pixels of axis ticks.
		tickSize?: >=0

		// Boolean value that determines whether the axis should include
		// ticks.
		ticks?: bool

		// A title for the field. If `null`, the title will be removed.
		//
		// __Default value:__ derived from the field's name and
		// transformation function (`aggregate`, `bin` and `timeUnit`).
		// If the field has an aggregate function, the function is
		// displayed as a part of the title (e.g., `"Sum of Profit"`). If
		// the field is binned or has a time unit applied, the applied
		// function will be denoted in parentheses (e.g., `"Profit
		// (binned)"`, `"Transaction Date (year-month)"`). Otherwise, the
		// title is simply the field name.
		//
		// __Note__: You can customize the default field title format by
		// providing the [`fieldTitle` property in the
		// [config](config.html) or [`fieldTitle` function via the
		// `compile` function's options](compile.html#field-title).
		title?: null | string

		// Max length for axis title if the title is automatically
		// generated from the field's description.
		titleMaxLength?: number

		// The padding, in pixels, between title and axis.
		titlePadding?: number

		// Explicitly set the visible axis tick values.
		values?: matchN(>=1, [[...number], [...#DateTime]])

		// A non-positive integer indicating z-index of the axis.
		// If zindex is 0, axes should be drawn behind all chart elements.
		// To put them in front, use `"zindex = 1"`.
		//
		// __Default value:__ `1` (in front of the marks) for actual axis
		// and `0` (behind the marks) for grids.
		zindex?: >=0
	})

	#AxisConfig: close({
		// An interpolation fraction indicating where, for `band` scales,
		// axis ticks should be positioned. A value of `0` places ticks
		// at the left edge of their bands. A value of `0.5` places ticks
		// in the middle of their bands.
		bandPosition?: number

		// A boolean flag indicating if the domain (the axis baseline)
		// should be included as part of the axis.
		//
		// __Default value:__ `true`
		domain?: bool

		// Color of axis domain line.
		//
		// __Default value:__ (none, using Vega default).
		domainColor?: string

		// Stroke width of axis domain line
		//
		// __Default value:__ (none, using Vega default).
		domainWidth?: number

		// A boolean flag indicating if grid lines should be included as
		// part of the axis
		//
		// __Default value:__ `true` for [continuous
		// scales](scale.html#continuous) that are not binned; otherwise,
		// `false`.
		grid?: bool

		// Color of gridlines.
		gridColor?: string

		// The offset (in pixels) into which to begin drawing with the
		// grid dash array.
		gridDash?: [...number]

		// The stroke opacity of grid (value between [0,1])
		//
		// __Default value:__ (`1` by default)
		gridOpacity?: <=1 & >=0

		// The grid width, in pixels.
		gridWidth?: >=0

		// The rotation angle of the axis labels.
		//
		// __Default value:__ `-90` for nominal and ordinal fields; `0`
		// otherwise.
		labelAngle?: <=360 & >=-360

		// Indicates if labels should be hidden if they exceed the axis
		// range. If `false `(the default) no bounds overlap analysis is
		// performed. If `true`, labels will be hidden if they exceed the
		// axis range by more than 1 pixel. If this property is a number,
		// it specifies the pixel tolerance: the maximum amount by which
		// a label bounding box may exceed the axis range.
		//
		// __Default value:__ `false`.
		labelBound?: bool | number

		// The color of the tick label, can be in hex color code or
		// regular color name.
		labelColor?: string

		// Indicates if the first and last axis labels should be aligned
		// flush with the scale range. Flush alignment for a horizontal
		// axis will left-align the first label and right-align the last
		// label. For vertical axes, bottom and top text baselines are
		// applied instead. If this property is a number, it also
		// indicates the number of pixels by which to offset the first
		// and last labels; for example, a value of 2 will flush-align
		// the first and last labels and also push them 2 pixels outward
		// from the center of the axis. The additional adjustment can
		// sometimes help the labels better visually group with
		// corresponding axis ticks.
		//
		// __Default value:__ `true` for axis of a continuous x-scale.
		// Otherwise, `false`.
		labelFlush?: bool | number

		// The font of the tick label.
		labelFont?: string

		// The font size of the label, in pixels.
		labelFontSize?: >=0

		// Maximum allowed pixel width of axis tick labels.
		labelLimit?: number

		// The strategy to use for resolving overlap of axis labels. If
		// `false` (the default), no overlap reduction is attempted. If
		// set to `true` or `"parity"`, a strategy of removing every
		// other label is used (this works well for standard linear
		// axes). If set to `"greedy"`, a linear scan of the labels is
		// performed, removing any labels that overlaps with the last
		// visible label (this often works better for log-scaled axes).
		//
		// __Default value:__ `true` for non-nominal fields with non-log
		// scales; `"greedy"` for log scales; otherwise `false`.
		labelOverlap?: matchN(>=1, [bool, "parity", "greedy"])

		// The padding, in pixels, between axis and text labels.
		labelPadding?: number

		// A boolean flag indicating if labels should be included as part
		// of the axis.
		//
		// __Default value:__ `true`.
		labels?: bool

		// The maximum extent in pixels that axis ticks and labels should
		// use. This determines a maximum offset value for axis titles.
		//
		// __Default value:__ `undefined`.
		maxExtent?: number

		// The minimum extent in pixels that axis ticks and labels should
		// use. This determines a minimum offset value for axis titles.
		//
		// __Default value:__ `30` for y-axis; `undefined` for x-axis.
		minExtent?: number

		// Whether month names and weekday names should be abbreviated.
		//
		// __Default value:__ `false`
		shortTimeLabels?: bool

		// The color of the axis's tick.
		tickColor?: string

		// Boolean flag indicating if pixel position values should be
		// rounded to the nearest integer.
		tickRound?: bool

		// The size in pixels of axis ticks.
		tickSize?: >=0

		// The width, in pixels, of ticks.
		tickWidth?: >=0

		// Boolean value that determines whether the axis should include
		// ticks.
		ticks?: bool

		// Horizontal text alignment of axis titles.
		titleAlign?: string

		// Angle in degrees of axis titles.
		titleAngle?: number

		// Vertical text baseline for axis titles.
		titleBaseline?: string

		// Color of the title, can be in hex color code or regular color
		// name.
		titleColor?: string

		// Font of the title. (e.g., `"Helvetica Neue"`).
		titleFont?: string

		// Font size of the title.
		titleFontSize?: >=0

		// Font weight of the title. (e.g., `"bold"`).
		titleFontWeight?: number | string

		// Maximum allowed pixel width of axis titles.
		titleLimit?: number

		// Max length for axis title if the title is automatically
		// generated from the field's description.
		titleMaxLength?: number

		// The padding, in pixels, between title and axis.
		titlePadding?: number

		// X-coordinate of the axis title relative to the axis group.
		titleX?: number

		// Y-coordinate of the axis title relative to the axis group.
		titleY?: number
	})

	#AxisOrient: "top" | "right" | "left" | "bottom"

	#AxisResolveMap: close({
		x?: #ResolveMode
		y?: #ResolveMode
	})

	#BarConfig: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// Offset between bar for binned field. Ideal value for this is
		// either 0 (Preferred by statisticians) or 1 (Vega-Lite Default,
		// D3 example style).
		//
		// __Default value:__ `1`
		binSpacing?: >=0

		// Default color. Note that `fill` and `stroke` have higher
		// precedence than `color` and will override `color`.
		//
		// __Default value:__ <span style="color: #4682b4;">&#9632;</span>
		// `"#4682b4"`
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		color?: string

		// The default size of the bars on continuous scales.
		//
		// __Default value:__ `5`
		continuousBandSize?: >=0

		// The size of the bars. If unspecified, the default size is
		// `bandSize-1`,
		// which provides 1 pixel offset between bars.
		discreteBandSize?: >=0

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// Whether the mark's color should be used as fill color instead
		// of stroke color.
		//
		// __Default value:__ `true` for all marks except `point` and
		// `false` for `point`.
		//
		// __Applicable for:__ `bar`, `point`, `circle`, `square`, and
		// `area` marks.
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		filled?: bool

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number
	})

	// Binning properties or boolean flag for determining whether to
	// bin data or not.
	#BinParams: close({
		// The number base to use for automatic bin determination (default
		// is base 10).
		//
		// __Default value:__ `10`
		base?: number

		// Scale factors indicating allowable subdivisions. The default
		// value is [5, 2], which indicates that for base 10 numbers (the
		// default base), the method may consider dividing bin sizes by 5
		// and/or 2. For example, for an initial step size of 10, the
		// method can check if bin sizes of 2 (= 10/5), 5 (= 10/2), or 1
		// (= 10/(5*2)) might also satisfy the given constraints.
		//
		// __Default value:__ `[5, 2]`
		divide?: [...number] & [_, ...]

		// A two-element (`[min, max]`) array indicating the range of
		// desired bin values.
		extent?: list.MaxItems(2) & [...number] & [_, _, ...]

		// Maximum number of bins.
		//
		// __Default value:__ `6` for `row`, `column` and `shape`
		// channels; `10` for other channels
		maxbins?: >=2

		// A minimum allowable step size (particularly useful for integer
		// values).
		minstep?: number

		// If true (the default), attempts to make the bin boundaries use
		// human-friendly boundaries, such as multiples of ten.
		nice?: bool

		// An exact step size to use between bins.
		//
		// __Note:__ If provided, options such as maxbins will be ignored.
		step?: number

		// An array of allowable step sizes to choose from.
		steps?: [...number] & [_, ...]
	})

	#BinTransform: close({
		// The output fields at which to write the start and end bin
		// values.
		as!: string

		// An object indicating bin properties, or simply `true` for using
		// default bin parameters.
		bin!: matchN(>=1, [bool, #BinParams])

		// The data field to bin.
		field!: string
	})

	#BrushConfig: close({
		// The fill color of the interval mark.
		//
		// __Default value:__ `#333333`
		fill?: string

		// The fill opacity of the interval mark (a value between 0 and
		// 1).
		//
		// __Default value:__ `0.125`
		fillOpacity?: number

		// The stroke color of the interval mark.
		//
		// __Default value:__ `#ffffff`
		stroke?: string

		// An array of alternating stroke and space lengths,
		// for creating dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) with which to begin drawing the stroke
		// dash array.
		strokeDashOffset?: number

		// The stroke opacity of the interval mark (a value between 0 and
		// 1).
		strokeOpacity?: number

		// The stroke width of the interval mark.
		strokeWidth?: number
	})

	#CalculateTransform: close({
		// The field for storing the computed formula value.
		as!: string

		// A string containing a Vega Expression. Use the variable `datum`
		// to refer to the current data object.
		calculate!: string
	})

	// Unit spec that can have a composite mark.
	#CompositeUnitSpec: #CompositeUnitSpecAlias

	#CompositeUnitSpecAlias: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// A key-value mapping between encoding channels and definition of
		// fields.
		encoding!: #Encoding

		// The height of a visualization.
		//
		// __Default value:__
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its y-channel has a [continuous
		// scale](scale.html#continuous), the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - For y-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the height is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// y-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - If no field is mapped to `y` channel, the `height` will be
		// the value of `rangeStep`.
		//
		// __Note__: For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the height of
		// a single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		height?: number

		// A string describing the mark type (one of `"bar"`, `"circle"`,
		// `"square"`, `"tick"`, `"line"`,
		// `"area"`, `"point"`, `"rule"`, and `"text"`) or a [mark
		// definition object](mark.html#mark-def).
		mark!: #AnyMark

		// Name of the visualization for later reference.
		name?: string

		// A key-value mapping between selection names and definitions.
		selection?: [string]: #SelectionDef

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// The width of a visualization.
		//
		// __Default value:__ This will be determined by the following
		// rules:
		//
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its x-channel has a [continuous
		// scale](scale.html#continuous), the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - For x-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the width is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// x-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - If no field is mapped to `x` channel, the `width` will be the
		// value of
		// [`config.scale.textXRangeStep`](size.html#default-width-and-height)
		// for `text` mark and the value of `rangeStep` for other marks.
		//
		// __Note:__ For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the width of a
		// single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		width?: number
	})

	#Config: close({
		// Area-Specific Config
		area?: #MarkConfig

		// Sets how the visualization size should be determined. If a
		// string, should be one of `"pad"`, `"fit"` or `"none"`.
		// Object values can additionally specify parameters for content
		// sizing and automatic resizing.
		// `"fit"` is only supported for single and layered views that
		// don't use `rangeStep`.
		//
		// __Default value__: `pad`
		autosize?: matchN(>=1, [#AutosizeType, #AutoSizeParams])

		// Axis configuration, which determines default properties for all
		// `x` and `y` [axes](axis.html). For a full list of axis
		// configuration options, please see the [corresponding section
		// of the axis documentation](axis.html#config).
		axis?: #AxisConfig

		// Specific axis config for axes with "band" scales.
		axisBand?: #VgAxisConfig

		// Specific axis config for x-axis along the bottom edge of the
		// chart.
		axisBottom?: #VgAxisConfig

		// Specific axis config for y-axis along the left edge of the
		// chart.
		axisLeft?: #VgAxisConfig

		// Specific axis config for y-axis along the right edge of the
		// chart.
		axisRight?: #VgAxisConfig

		// Specific axis config for x-axis along the top edge of the
		// chart.
		axisTop?: #VgAxisConfig

		// X-axis specific config.
		axisX?: #VgAxisConfig

		// Y-axis specific config.
		axisY?: #VgAxisConfig

		// CSS color property to use as the background of visualization.
		//
		// __Default value:__ none (transparent)
		background?: string

		// Bar-Specific Config
		bar?: #BarConfig

		// Circle-Specific Config
		circle?: #MarkConfig

		// Default axis and legend title for count fields.
		//
		// __Default value:__ `'Number of Records'`.
		countTitle?: string

		// Defines how Vega-Lite generates title for fields. There are
		// three possible styles:
		// - `"verbal"` (Default) - displays function in a verbal style
		// (e.g., "Sum of field", "Year-month of date", "field
		// (binned)").
		// - `"function"` - displays function using parentheses and
		// capitalized texts (e.g., "SUM(field)", "YEARMONTH(date)",
		// "BIN(field)").
		// - `"plain"` - displays only the field name without functions
		// (e.g., "field", "date", "field").
		fieldTitle?: "verbal" | "functional" | "plain"

		// Defines how Vega-Lite should handle invalid values (`null` and
		// `NaN`).
		// - If set to `"filter"` (default), all data items with null
		// values are filtered.
		// - If `null`, all data items are included. In this case, invalid
		// values will be interpreted as zeroes.
		invalidValues?: "filter"

		// Legend configuration, which determines default properties for
		// all [legends](legend.html). For a full list of legend
		// configuration options, please see the [corresponding section
		// of in the legend documentation](legend.html#config).
		legend?: #LegendConfig

		// Line-Specific Config
		line?: #MarkConfig

		// Mark Config
		mark?: #MarkConfig

		// D3 Number format for axis labels and text tables. For example
		// "s" for SI units. Use [D3's number format
		// pattern](https://github.com/d3/d3-format#locale_format).
		numberFormat?: string

		// The default visualization padding, in pixels, from the edge of
		// the visualization canvas to the data rectangle. If a number,
		// specifies padding for all sides.
		// If an object, the value should have the format `{"left": 5,
		// "top": 5, "right": 5, "bottom": 5}` to specify padding for
		// each side of the visualization.
		//
		// __Default value__: `5`
		padding?: #Padding

		// Point-Specific Config
		point?: #MarkConfig

		// An object hash that defines default range arrays or schemes for
		// using with scales.
		// For a full list of scale range configuration options, please
		// see the [corresponding section of the scale
		// documentation](scale.html#config).
		range?: #RangeConfig

		// Rect-Specific Config
		rect?: #MarkConfig

		// Rule-Specific Config
		rule?: #MarkConfig

		// Scale configuration determines default properties for all
		// [scales](scale.html). For a full list of scale configuration
		// options, please see the [corresponding section of the scale
		// documentation](scale.html#config).
		scale?: #ScaleConfig

		// An object hash for defining default properties for each type of
		// selections.
		selection?: #SelectionConfig

		// Square-Specific Config
		square?: #MarkConfig

		// Default stack offset for stackable mark.
		stack?: #StackOffset

		// An object hash that defines key-value mappings to determine
		// default properties for marks with a given
		// [style](mark.html#mark-def). The keys represent styles names;
		// the value are valid [mark configuration
		// objects](mark.html#config).
		style?: #StyleConfigIndex

		// Text-Specific Config
		text?: #TextConfig

		// Tick-Specific Config
		tick?: #TickConfig

		// Default datetime format for axis and legend labels. The format
		// can be set directly on each axis and legend. Use [D3's time
		// format
		// pattern](https://github.com/d3/d3-time-format#locale_format).
		//
		// __Default value:__ `'%b %d, %Y'`.
		timeFormat?: string

		// Title configuration, which determines default properties for
		// all [titles](title.html). For a full list of title
		// configuration options, please see the [corresponding section
		// of the title documentation](title.html#config).
		title?: #VgTitleConfig

		// Default properties for [single view plots](spec.html#single).
		view?: #ViewConfig
	})

	#CsvDataFormat: close({
		// If set to auto (the default), perform automatic type inference
		// to determine the desired data types.
		// Alternatively, a parsing directive object can be provided for
		// explicit data types. Each property of the object corresponds
		// to a field name, and the value to the desired data type (one
		// of `"number"`, `"boolean"` or `"date"`).
		// For example, `"parse": {"modified_on": "date"}` parses the
		// `modified_on` field in each input record a Date value.
		//
		// For `"date"`, we parse data based using Javascript's
		// [`Date.parse()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date/parse).
		// For Specific date formats can be provided (e.g., `{foo:
		// 'date:"%m%d%Y"'}`), using the [d3-time-format
		// syntax](https://github.com/d3/d3-time-format#locale_format).
		// UTC date format parsing is supported similarly (e.g., `{foo:
		// 'utc:"%m%d%Y"'}`). See more about [UTC
		// time](timeunit.html#utc)
		parse?: matchN(>=1, ["auto", {
			...
		}])

		// Type of input data: `"json"`, `"csv"`, `"tsv"`.
		// The default format type is determined by the extension of the
		// file URL.
		// If no extension is detected, `"json"` will be used by default.
		type?: "csv" | "tsv"
	})

	#Data: matchN(>=1, [#UrlData, #InlineData, #NamedData])

	#DataFormat: matchN(>=1, [#CsvDataFormat, #JsonDataFormat, #TopoDataFormat])

	// Object for defining datetime in Vega-Lite Filter.
	// If both month and quarter are provided, month has higher
	// precedence.
	// `day` cannot be combined with other date.
	// We accept string for month and day names.
	#DateTime: close({
		// Integer value representing the date from 1-31.
		date?: <=31 & >=1

		// Value representing the day of a week. This can be one of: (1)
		// integer value -- `1` represents Monday; (2) case-insensitive
		// day name (e.g., `"Monday"`); (3) case-insensitive, 3-character
		// short day name (e.g., `"Mon"`). <br/> **Warning:** A DateTime
		// definition object with `day`** should not be combined with
		// `year`, `quarter`, `month`, or `date`.
		day?: matchN(>=1, [#Day, string])

		// Integer value representing the hour of a day from 0-23.
		hours?: <=23 & >=0

		// Integer value representing the millisecond segment of time.
		milliseconds?: <=999 & >=0

		// Integer value representing the minute segment of time from
		// 0-59.
		minutes?: <=59 & >=0

		// One of: (1) integer value representing the month from `1`-`12`.
		// `1` represents January; (2) case-insensitive month name (e.g.,
		// `"January"`); (3) case-insensitive, 3-character short month
		// name (e.g., `"Jan"`).
		month?: matchN(>=1, [#Month, string])

		// Integer value representing the quarter of the year (from 1-4).
		quarter?: <=4 & >=1

		// Integer value representing the second segment (0-59) of a time
		// value
		seconds?: <=59 & >=0

		// A boolean flag indicating if date time is in utc time. If
		// false, the date time is in local time
		utc?: bool

		// Integer value representing the year.
		year?: number
	})

	#Day: <=7 & >=1

	#Encoding: close({
		// Color of the marks – either fill or stroke color based on mark
		// type.
		// By default, `color` represents fill color for `"area"`,
		// `"bar"`, `"tick"`,
		// `"text"`, `"circle"`, and `"square"` / stroke color for
		// `"line"` and `"point"`.
		//
		// __Default value:__ If undefined, the default color depends on
		// [mark config](config.html#mark)'s `color` property.
		//
		// _Note:_ See the scale documentation for more information about
		// customizing [color scheme](scale.html#scheme).
		color?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Additional levels of detail for grouping data in aggregate
		// views and
		// in line and area marks without mapping data to a specific
		// visual channel.
		detail?: matchN(>=1, [#FieldDef, [...#FieldDef]])

		// Opacity of the marks – either can be a value or a range.
		//
		// __Default value:__ If undefined, the default opacity depends on
		// [mark config](config.html#mark)'s `opacity` property.
		opacity?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Stack order for stacked marks or order of data points in line
		// marks for connected scatter plots.
		//
		// __Note__: In aggregate plots, `order` field should be
		// `aggregate`d to avoid creating additional aggregation
		// grouping.
		order?: matchN(>=1, [#OrderFieldDef, [...#OrderFieldDef]])

		// The symbol's shape (only for `point` marks). The supported
		// values are
		// `"circle"` (default), `"square"`, `"cross"`, `"diamond"`,
		// `"triangle-up"`,
		// or `"triangle-down"`, or else a custom SVG path string.
		// __Default value:__ If undefined, the default shape depends on
		// [mark config](config.html#point-config)'s `shape` property.
		shape?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Size of the mark.
		// - For `"point"`, `"square"` and `"circle"`, – the symbol size,
		// or pixel area of the mark.
		// - For `"bar"` and `"tick"` – the bar and tick's size.
		// - For `"text"` – the text's font size.
		// - Size is currently unsupported for `"line"`, `"area"`, and
		// `"rect"`.
		size?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Text of the `text` mark.
		text?: matchN(>=1, [#TextFieldDefWithCondition, #TextValueDefWithCondition])

		// The tooltip text to show upon mouse hover.
		tooltip?: matchN(>=1, [#TextFieldDefWithCondition, #TextValueDefWithCondition])

		// X coordinates of the marks, or width of horizontal `"bar"` and
		// `"area"`.
		x?: matchN(>=1, [#PositionFieldDef, #ValueDef])

		// X2 coordinates for ranged `"area"`, `"bar"`, `"rect"`, and
		// `"rule"`.
		x2?: matchN(>=1, [#FieldDef, #ValueDef])

		// Y coordinates of the marks, or height of vertical `"bar"` and
		// `"area"`.
		y?: matchN(>=1, [#PositionFieldDef, #ValueDef])

		// Y2 coordinates for ranged `"area"`, `"bar"`, `"rect"`, and
		// `"rule"`.
		y2?: matchN(>=1, [#FieldDef, #ValueDef])
	})

	#EncodingWithFacet: close({
		// Color of the marks – either fill or stroke color based on mark
		// type.
		// By default, `color` represents fill color for `"area"`,
		// `"bar"`, `"tick"`,
		// `"text"`, `"circle"`, and `"square"` / stroke color for
		// `"line"` and `"point"`.
		//
		// __Default value:__ If undefined, the default color depends on
		// [mark config](config.html#mark)'s `color` property.
		//
		// _Note:_ See the scale documentation for more information about
		// customizing [color scheme](scale.html#scheme).
		color?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Horizontal facets for trellis plots.
		column?: #FacetFieldDef

		// Additional levels of detail for grouping data in aggregate
		// views and
		// in line and area marks without mapping data to a specific
		// visual channel.
		detail?: matchN(>=1, [#FieldDef, [...#FieldDef]])

		// Opacity of the marks – either can be a value or a range.
		//
		// __Default value:__ If undefined, the default opacity depends on
		// [mark config](config.html#mark)'s `opacity` property.
		opacity?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Stack order for stacked marks or order of data points in line
		// marks for connected scatter plots.
		//
		// __Note__: In aggregate plots, `order` field should be
		// `aggregate`d to avoid creating additional aggregation
		// grouping.
		order?: matchN(>=1, [#OrderFieldDef, [...#OrderFieldDef]])

		// Vertical facets for trellis plots.
		row?: #FacetFieldDef

		// The symbol's shape (only for `point` marks). The supported
		// values are
		// `"circle"` (default), `"square"`, `"cross"`, `"diamond"`,
		// `"triangle-up"`,
		// or `"triangle-down"`, or else a custom SVG path string.
		// __Default value:__ If undefined, the default shape depends on
		// [mark config](config.html#point-config)'s `shape` property.
		shape?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Size of the mark.
		// - For `"point"`, `"square"` and `"circle"`, – the symbol size,
		// or pixel area of the mark.
		// - For `"bar"` and `"tick"` – the bar and tick's size.
		// - For `"text"` – the text's font size.
		// - Size is currently unsupported for `"line"`, `"area"`, and
		// `"rect"`.
		size?: matchN(>=1, [#MarkPropFieldDefWithCondition, #MarkPropValueDefWithCondition])

		// Text of the `text` mark.
		text?: matchN(>=1, [#TextFieldDefWithCondition, #TextValueDefWithCondition])

		// The tooltip text to show upon mouse hover.
		tooltip?: matchN(>=1, [#TextFieldDefWithCondition, #TextValueDefWithCondition])

		// X coordinates of the marks, or width of horizontal `"bar"` and
		// `"area"`.
		x?: matchN(>=1, [#PositionFieldDef, #ValueDef])

		// X2 coordinates for ranged `"area"`, `"bar"`, `"rect"`, and
		// `"rule"`.
		x2?: matchN(>=1, [#FieldDef, #ValueDef])

		// Y coordinates of the marks, or height of vertical `"bar"` and
		// `"area"`.
		y?: matchN(>=1, [#PositionFieldDef, #ValueDef])

		// Y2 coordinates for ranged `"area"`, `"bar"`, `"rect"`, and
		// `"rule"`.
		y2?: matchN(>=1, [#FieldDef, #ValueDef])
	})

	#EqualFilter: close({
		// The value that the field should be equal to.
		equal!: matchN(>=1, [string, number, bool, #DateTime])

		// Field to be filtered.
		field!: string

		// Time unit for the field to be filtered.
		timeUnit?: #TimeUnit
	})

	#FacetFieldDef: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// An object defining properties of a facet's header.
		header?: #Header

		// Sort order for a facet field.
		// This can be `"ascending"`, `"descending"`.
		sort?: #SortOrder

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#FacetMapping: close({
		// Horizontal facets for trellis plots.
		column?: #FacetFieldDef

		// Vertical facets for trellis plots.
		row?: #FacetFieldDef
	})

	#FacetSpec: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// An object that describes mappings between `row` and `column`
		// channels and their field definitions.
		facet!: #FacetMapping

		// Name of the visualization for later reference.
		name?: string

		// Scale, axis, and legend resolutions for facets.
		resolve?: #Resolve

		// A specification of the view that gets faceted.
		spec!: matchN(>=1, [#LayerSpec, #CompositeUnitSpec])

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	// Definition object for a data field, its type and transformation
	// of an encoding channel.
	#FieldDef: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#Filter: matchN(>=1, [#EqualFilter, #RangeFilter, #OneOfFilter, #SelectionFilter, string])

	#FilterOperand: matchN(>=1, [#NotFilter, #AndFilter, #OrFilter, #Filter])

	#FilterTransform: close({
		// The `filter` property must be either (1) a filter object for
		// [equal-filters](filter.html#equalfilter),
		// [range-filters](filter.html#rangefilter), [one-of
		// filters](filter.html#oneoffilter), or [selection
		// filters](filter.html#selectionfilter);
		// (2) a [Vega Expression](filter.html#expression) string,
		// where `datum` can be used to refer to the current data object;
		// or (3) an array of filters (either objects or expression
		// strings) that must all be true for a datum to pass the filter
		// and be included.
		filter!: #FilterOperand
	})

	#FontStyle: "normal" | "italic"

	#FontWeight: "normal" | "bold"

	#FontWeightNumber: <=900 & >=100

	#HConcatSpec: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// A list of views that should be concatenated and put into a row.
		hconcat!: [...#Spec]

		// Name of the visualization for later reference.
		name?: string

		// Scale, axis, and legend resolutions for horizontally
		// concatenated charts.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	// Headers of row / column channels for faceted plots.
	#Header: close({
		// The formatting pattern for labels. This is D3's [number format
		// pattern](https://github.com/d3/d3-format#locale_format) for
		// quantitative fields and D3's [time format
		// pattern](https://github.com/d3/d3-time-format#locale_format)
		// for time field.
		//
		// __Default value:__ derived from
		// [numberFormat](config.html#format) config for quantitative
		// fields and from [timeFormat](config.html#format) config for
		// temporal fields.
		format?: string

		// A title for the axis. Shows field name and its function by
		// default.
		//
		// __Default value:__ derived from the field's name and
		// transformation function applied e.g, "field_name",
		// "SUM(field_name)", "BIN(field_name)", "YEAR(field_name)".
		title?: string
	})

	#HorizontalAlign: "left" | "right" | "center"

	#InlineData: close({
		// An object that specifies the format for parsing the data
		// values.
		format?: #DataFormat

		// The full data set, included inline. This can be an array of
		// objects or primitive values or a string.
		// Arrays of primitive values are ingested as objects with a
		// `data` property. Strings are parsed according to the specified
		// format type.
		values!: matchN(>=1, [[...number], [...string], [...bool], [...{
			...
		}], string, {
			...
		}])
	})

	#Interpolate: "linear" | "linear-closed" | "step" | "step-before" | "step-after" | "basis" | "basis-open" | "basis-closed" | "cardinal" | "cardinal-open" | "cardinal-closed" | "bundle" | "monotone"

	#InterpolateParams: close({
		gamma?: number
		type!:  "rgb" | "cubehelix" | "cubehelix-long"
	})

	#IntervalSelection: close({
		// Establishes a two-way binding between the interval selection
		// and the scales
		// used within the same view. This allows a user to interactively
		// pan and
		// zoom the view.
		bind?: "scales"

		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// An interval selection also adds a rectangle mark to depict the
		// extents of the interval. The `mark` property can be used to
		// customize the
		// appearance of the mark.
		mark?: #BrushConfig

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution

		// When truthy, allows a user to interactively move an interval
		// selection
		// back-and-forth. Can be `true`, `false` (to disable panning), or
		// a
		// [Vega event stream
		// definition](https://vega.github.io/vega/docs/event-streams/)
		// which must include a start and end event to trigger continuous
		// panning.
		//
		// __Default value:__ `true`, which corresponds to
		// `[mousedown, window:mouseup] > window:mousemove!` which
		// corresponds to
		// clicks and dragging within an interval selection to reposition
		// it.
		translate?: bool | string
		type!:      "interval"

		// When truthy, allows a user to interactively resize an interval
		// selection.
		// Can be `true`, `false` (to disable zooming), or a [Vega event
		// stream
		// definition](https://vega.github.io/vega/docs/event-streams/).
		// Currently,
		// only `wheel` events are supported.
		//
		//
		// __Default value:__ `true`, which corresponds to `wheel!`.
		zoom?: bool | string
	})

	#IntervalSelectionConfig: close({
		// Establishes a two-way binding between the interval selection
		// and the scales
		// used within the same view. This allows a user to interactively
		// pan and
		// zoom the view.
		bind?: "scales"

		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// An interval selection also adds a rectangle mark to depict the
		// extents of the interval. The `mark` property can be used to
		// customize the
		// appearance of the mark.
		mark?: #BrushConfig

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution

		// When truthy, allows a user to interactively move an interval
		// selection
		// back-and-forth. Can be `true`, `false` (to disable panning), or
		// a
		// [Vega event stream
		// definition](https://vega.github.io/vega/docs/event-streams/)
		// which must include a start and end event to trigger continuous
		// panning.
		//
		// __Default value:__ `true`, which corresponds to
		// `[mousedown, window:mouseup] > window:mousemove!` which
		// corresponds to
		// clicks and dragging within an interval selection to reposition
		// it.
		translate?: bool | string

		// When truthy, allows a user to interactively resize an interval
		// selection.
		// Can be `true`, `false` (to disable zooming), or a [Vega event
		// stream
		// definition](https://vega.github.io/vega/docs/event-streams/).
		// Currently,
		// only `wheel` events are supported.
		//
		//
		// __Default value:__ `true`, which corresponds to `wheel!`.
		zoom?: bool | string
	})

	#JsonDataFormat: close({
		// If set to auto (the default), perform automatic type inference
		// to determine the desired data types.
		// Alternatively, a parsing directive object can be provided for
		// explicit data types. Each property of the object corresponds
		// to a field name, and the value to the desired data type (one
		// of `"number"`, `"boolean"` or `"date"`).
		// For example, `"parse": {"modified_on": "date"}` parses the
		// `modified_on` field in each input record a Date value.
		//
		// For `"date"`, we parse data based using Javascript's
		// [`Date.parse()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date/parse).
		// For Specific date formats can be provided (e.g., `{foo:
		// 'date:"%m%d%Y"'}`), using the [d3-time-format
		// syntax](https://github.com/d3/d3-time-format#locale_format).
		// UTC date format parsing is supported similarly (e.g., `{foo:
		// 'utc:"%m%d%Y"'}`). See more about [UTC
		// time](timeunit.html#utc)
		parse?: matchN(>=1, ["auto", {
			...
		}])

		// The JSON property containing the desired data.
		// This parameter can be used when the loaded JSON file may have
		// surrounding structure or meta-data.
		// For example `"property": "values.features"` is equivalent to
		// retrieving `json.values.features`
		// from the loaded JSON object.
		property?: string

		// Type of input data: `"json"`, `"csv"`, `"tsv"`.
		// The default format type is determined by the extension of the
		// file URL.
		// If no extension is detected, `"json"` will be used by default.
		type?: "json"
	})

	#LayerSpec: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// The height of a visualization.
		//
		// __Default value:__
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its y-channel has a [continuous
		// scale](scale.html#continuous), the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - For y-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the height is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// y-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the height will be the value of
		// [`config.view.height`](spec.html#config).
		// - If no field is mapped to `y` channel, the `height` will be
		// the value of `rangeStep`.
		//
		// __Note__: For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the height of
		// a single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		height?: number

		// Layer or single view specifications to be layered.
		//
		// __Note__: Specifications inside `layer` cannot use `row` and
		// `column` channels as layering facet specifications is not
		// allowed.
		layer!: [...matchN(>=1, [#LayerSpec, #CompositeUnitSpec])]

		// Name of the visualization for later reference.
		name?: string

		// Scale, axis, and legend resolutions for layers.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// The width of a visualization.
		//
		// __Default value:__ This will be determined by the following
		// rules:
		//
		// - If a view's [`autosize`](size.html#autosize) type is `"fit"`
		// or its x-channel has a [continuous
		// scale](scale.html#continuous), the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - For x-axis with a band or point scale: if
		// [`rangeStep`](scale.html#band) is a numeric value or
		// unspecified, the width is [determined by the range step,
		// paddings, and the cardinality of the field mapped to
		// x-channel](scale.html#band). Otherwise, if the `rangeStep` is
		// `null`, the width will be the value of
		// [`config.view.width`](spec.html#config).
		// - If no field is mapped to `x` channel, the `width` will be the
		// value of
		// [`config.scale.textXRangeStep`](size.html#default-width-and-height)
		// for `text` mark and the value of `rangeStep` for other marks.
		//
		// __Note:__ For plots with [`row` and `column`
		// channels](encoding.html#facet), this represents the width of a
		// single view.
		//
		// __See also:__ The documentation for [width and
		// height](size.html) contains more examples.
		width?: number
	})

	// Properties of a legend or boolean flag for determining whether
	// to show it.
	#Legend: close({
		// Padding (in pixels) between legend entries in a symbol legend.
		entryPadding?: number

		// The formatting pattern for labels. This is D3's [number format
		// pattern](https://github.com/d3/d3-format#locale_format) for
		// quantitative fields and D3's [time format
		// pattern](https://github.com/d3/d3-time-format#locale_format)
		// for time field.
		//
		// See the [format documentation](format.html) for more
		// information.
		//
		// __Default value:__ derived from
		// [numberFormat](config.html#format) config for quantitative
		// fields and from [timeFormat](config.html#format) config for
		// temporal fields.
		format?: string

		// The offset, in pixels, by which to displace the legend from the
		// edge of the enclosing group or data rectangle.
		//
		// __Default value:__ `0`
		offset?: number

		// The orientation of the legend, which determines how the legend
		// is positioned within the scene. One of "left", "right",
		// "top-left", "top-right", "bottom-left", "bottom-right",
		// "none".
		//
		// __Default value:__ `"right"`
		orient?: #LegendOrient

		// The padding, in pixels, between the legend and axis.
		padding?: number

		// The desired number of tick values for quantitative legends.
		tickCount?: number

		// A title for the field. If `null`, the title will be removed.
		//
		// __Default value:__ derived from the field's name and
		// transformation function (`aggregate`, `bin` and `timeUnit`).
		// If the field has an aggregate function, the function is
		// displayed as a part of the title (e.g., `"Sum of Profit"`). If
		// the field is binned or has a time unit applied, the applied
		// function will be denoted in parentheses (e.g., `"Profit
		// (binned)"`, `"Transaction Date (year-month)"`). Otherwise, the
		// title is simply the field name.
		//
		// __Note__: You can customize the default field title format by
		// providing the [`fieldTitle` property in the
		// [config](config.html) or [`fieldTitle` function via the
		// `compile` function's options](compile.html#field-title).
		title?: null | string

		// The type of the legend. Use `"symbol"` to create a discrete
		// legend and `"gradient"` for a continuous color gradient.
		//
		// __Default value:__ `"gradient"` for non-binned quantitative
		// fields and temporal fields; `"symbol"` otherwise.
		type?: "symbol" | "gradient"

		// Explicitly set the visible legend values.
		values?: matchN(>=1, [[...number], [...string], [...#DateTime]])

		// A non-positive integer indicating z-index of the legend.
		// If zindex is 0, legend should be drawn behind all chart
		// elements.
		// To put them in front, use zindex = 1.
		zindex?: >=0
	})

	#LegendConfig: close({
		// Corner radius for the full legend.
		cornerRadius?: number

		// Padding (in pixels) between legend entries in a symbol legend.
		entryPadding?: number

		// Background fill color for the full legend.
		fillColor?: string

		// The height of the gradient, in pixels.
		gradientHeight?: >=0

		// Text baseline for color ramp gradient labels.
		gradientLabelBaseline?: string

		// The maximum allowed length in pixels of color ramp gradient
		// labels.
		gradientLabelLimit?: number

		// Vertical offset in pixels for color ramp gradient labels.
		gradientLabelOffset?: number

		// The color of the gradient stroke, can be in hex color code or
		// regular color name.
		gradientStrokeColor?: string

		// The width of the gradient stroke, in pixels.
		gradientStrokeWidth?: >=0

		// The width of the gradient, in pixels.
		gradientWidth?: >=0

		// The alignment of the legend label, can be left, middle or
		// right.
		labelAlign?: string

		// The position of the baseline of legend label, can be top,
		// middle or bottom.
		labelBaseline?: string

		// The color of the legend label, can be in hex color code or
		// regular color name.
		labelColor?: string

		// The font of the legend label.
		labelFont?: string

		// The font size of legend label.
		//
		// __Default value:__ `10`.
		labelFontSize?: >=0

		// Maximum allowed pixel width of axis tick labels.
		labelLimit?: number

		// The offset of the legend label.
		labelOffset?: >=0

		// The offset, in pixels, by which to displace the legend from the
		// edge of the enclosing group or data rectangle.
		//
		// __Default value:__ `0`
		offset?: number

		// The orientation of the legend, which determines how the legend
		// is positioned within the scene. One of "left", "right",
		// "top-left", "top-right", "bottom-left", "bottom-right",
		// "none".
		//
		// __Default value:__ `"right"`
		orient?: #LegendOrient

		// The padding, in pixels, between the legend and axis.
		padding?: number

		// Whether month names and weekday names should be abbreviated.
		//
		// __Default value:__ `false`
		shortTimeLabels?: bool

		// Border stroke color for the full legend.
		strokeColor?: string

		// Border stroke dash pattern for the full legend.
		strokeDash?: [...number]

		// Border stroke width for the full legend.
		strokeWidth?: number

		// The color of the legend symbol,
		symbolColor?: string

		// The size of the legend symbol, in pixels.
		symbolSize?: >=0

		// The width of the symbol's stroke.
		symbolStrokeWidth?: >=0

		// Default shape type (such as "circle") for legend symbols.
		symbolType?: string

		// Horizontal text alignment for legend titles.
		titleAlign?: string

		// Vertical text baseline for legend titles.
		titleBaseline?: string

		// The color of the legend title, can be in hex color code or
		// regular color name.
		titleColor?: string

		// The font of the legend title.
		titleFont?: string

		// The font size of the legend title.
		titleFontSize?: number

		// The font weight of the legend title.
		titleFontWeight?: number | string

		// Maximum allowed pixel width of axis titles.
		titleLimit?: number

		// The padding, in pixels, between title and legend.
		titlePadding?: number
	})

	#LegendOrient: "left" | "right" | "top-left" | "top-right" | "bottom-left" | "bottom-right" | "none"

	#LegendResolveMap: close({
		color?:   #ResolveMode
		opacity?: #ResolveMode
		shape?:   #ResolveMode
		size?:    #ResolveMode
	})

	#LocalMultiTimeUnit: "yearquarter" | "yearquartermonth" | "yearmonth" | "yearmonthdate" | "yearmonthdatehours" | "yearmonthdatehoursminutes" | "yearmonthdatehoursminutesseconds" | "quartermonth" | "monthdate" | "hoursminutes" | "hoursminutesseconds" | "minutesseconds" | "secondsmilliseconds"

	#LocalSingleTimeUnit: "year" | "quarter" | "month" | "day" | "date" | "hours" | "minutes" | "seconds" | "milliseconds"

	#LookupData: close({
		// Secondary data source to lookup in.
		data!: #Data

		// Fields in foreign data to lookup.
		// If not specified, the entire object is queried.
		fields?: [...string]

		// Key in data to lookup.
		key!: string
	})

	#LookupTransform: close({
		// The field or fields for storing the computed formula value.
		// If `from.fields` is specified, the transform will use the same
		// names for `as`.
		// If `from.fields` is not specified, `as` has to be a string and
		// we put the whole object into the data under the specified
		// name.
		as?: matchN(>=1, [string, [...string]])

		// The default value to use if lookup fails.
		//
		// __Default value:__ `null`
		default?: string

		// Secondary data reference.
		from!: #LookupData

		// Key in primary data source.
		lookup!: string
	})

	// All types of primitive marks.
	#Mark: "area" | "bar" | "line" | "point" | "text" | "tick" | "rect" | "rule" | "circle" | "square"

	#MarkConfig: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// Default color. Note that `fill` and `stroke` have higher
		// precedence than `color` and will override `color`.
		//
		// __Default value:__ <span style="color: #4682b4;">&#9632;</span>
		// `"#4682b4"`
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		color?: string

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// Whether the mark's color should be used as fill color instead
		// of stroke color.
		//
		// __Default value:__ `true` for all marks except `point` and
		// `false` for `point`.
		//
		// __Applicable for:__ `bar`, `point`, `circle`, `square`, and
		// `area` marks.
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		filled?: bool

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number
	})

	#MarkDef: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// Whether a mark be clipped to the enclosing group's width and
		// height.
		clip?: bool

		// Default color. Note that `fill` and `stroke` have higher
		// precedence than `color` and will override `color`.
		//
		// __Default value:__ <span style="color: #4682b4;">&#9632;</span>
		// `"#4682b4"`
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		color?: string

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// Whether the mark's color should be used as fill color instead
		// of stroke color.
		//
		// __Default value:__ `true` for all marks except `point` and
		// `false` for `point`.
		//
		// __Applicable for:__ `bar`, `point`, `circle`, `square`, and
		// `area` marks.
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		filled?: bool

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// A string or array of strings indicating the name of custom
		// styles to apply to the mark. A style is a named collection of
		// mark property defaults defined within the [style
		// configuration](mark.html#style-config). If style is an array,
		// later styles will override earlier styles. Any [mark
		// properties](encoding.html#mark-prop) explicitly defined within
		// the `encoding` will override a style default.
		//
		// __Default value:__ The mark's name. For example, a bar mark
		// will have style `"bar"` by default.
		// __Note:__ Any specified style will augment the default style.
		// For example, a bar mark with `"style": "foo"` will receive
		// from `config.style.bar` and `config.style.foo` (the specified
		// style `"foo"` has higher precedence).
		style?: matchN(>=1, [string, [...string]])

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number

		// The mark type.
		// One of `"bar"`, `"circle"`, `"square"`, `"tick"`, `"line"`,
		// `"area"`, `"point"`, `"rule"`, and `"text"`.
		type!: #Mark
	})

	// A FieldDef with Condition<ValueDef>
	// {
	// condition: {value: ...},
	// field: ...,
	// ...
	// }
	#MarkPropFieldDefWithCondition: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// One or more value definition(s) with a selection predicate.
		//
		// __Note:__ A field definition's `condition` property can only
		// contain [value definitions](encoding.html#value)
		// since Vega-Lite only allows at mostly one encoded field per
		// encoding channel.
		condition?: matchN(>=1, [#."Conditional<ValueDef>", [...#."Conditional<ValueDef>"]])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// An object defining properties of the legend.
		// If `null`, the legend for the encoding channel will be removed.
		//
		// __Default value:__ If undefined, default [legend
		// properties](legend.html) are applied.
		legend?: matchN(>=1, [#Legend, null])

		// An object defining properties of the channel's scale, which is
		// the function that transforms values in the data domain
		// (numbers, dates, strings, etc) to visual values (pixels,
		// colors, sizes) of the encoding channels.
		//
		// __Default value:__ If undefined, default [scale
		// properties](scale.html) are applied.
		scale?: #Scale

		// Sort order for the encoded field.
		// Supported `sort` values include `"ascending"`, `"descending"`
		// and `null` (no sorting).
		// For fields with discrete domains, `sort` can also be a [sort
		// field definition object](sort.html#sort-field).
		//
		// __Default value:__ `"ascending"`
		sort?: matchN(>=1, [#SortOrder, #SortField, null])

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	// A ValueDef with Condition<ValueDef | FieldDef>
	// {
	// condition: {field: ...} | {value: ...},
	// value: ...,
	// }
	#MarkPropValueDefWithCondition: close({
		// A field definition or one or more value definition(s) with a
		// selection predicate.
		condition?: matchN(>=1, [#."Conditional<MarkPropFieldDef>", #."Conditional<ValueDef>", [...#."Conditional<ValueDef>"]])

		// A constant value in visual domain.
		value?: bool | number | string
	})

	#Month: <=12 & >=1

	#MultiSelection: close({
		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// When true, an invisible voronoi diagram is computed to
		// accelerate discrete
		// selection. The data value _nearest_ the mouse cursor is added
		// to the selection.
		//
		// See the [nearest transform](nearest.html) documentation for
		// more information.
		nearest?: bool

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution

		// Controls whether data values should be toggled or only ever
		// inserted into
		// multi selections. Can be `true`, `false` (for insertion only),
		// or a
		// [Vega
		// expression](https://vega.github.io/vega/docs/expressions/).
		//
		// __Default value:__ `true`, which corresponds to
		// `event.shiftKey` (i.e.,
		// data values are toggled when a user interacts with the
		// shift-key pressed).
		//
		// See the [toggle transform](toggle.html) documentation for more
		// information.
		toggle?: bool | string
		type!:   "multi"
	})

	#MultiSelectionConfig: close({
		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// When true, an invisible voronoi diagram is computed to
		// accelerate discrete
		// selection. The data value _nearest_ the mouse cursor is added
		// to the selection.
		//
		// See the [nearest transform](nearest.html) documentation for
		// more information.
		nearest?: bool

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution

		// Controls whether data values should be toggled or only ever
		// inserted into
		// multi selections. Can be `true`, `false` (for insertion only),
		// or a
		// [Vega
		// expression](https://vega.github.io/vega/docs/expressions/).
		//
		// __Default value:__ `true`, which corresponds to
		// `event.shiftKey` (i.e.,
		// data values are toggled when a user interacts with the
		// shift-key pressed).
		//
		// See the [toggle transform](toggle.html) documentation for more
		// information.
		toggle?: bool | string
	})

	#MultiTimeUnit: matchN(>=1, [#LocalMultiTimeUnit, #UtcMultiTimeUnit])

	#NamedData: close({
		// An object that specifies the format for parsing the data.
		format?: #DataFormat

		// Provide a placeholder name and bind data at runtime.
		name!: string
	})

	#NiceTime: "second" | "minute" | "hour" | "day" | "week" | "month" | "year"

	#NotFilter: close({
		not!: #FilterOperand
	})

	#OneOfFilter: close({
		// Field to be filtered
		field!: string

		// A set of values that the `field`'s value should be a member of,
		// for a data item included in the filtered data.
		oneOf!: matchN(>=1, [[...string], [...number], [...bool], [...#DateTime]])

		// time unit for the field to be filtered.
		timeUnit?: #TimeUnit
	})

	#OrFilter: close({
		or!: [...#FilterOperand]
	})

	#OrderFieldDef: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// The sort order. One of `"ascending"` (default) or
		// `"descending"`.
		sort?: #SortOrder

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#Orient: "horizontal" | "vertical"

	#Padding: matchN(>=1, [number, close({
		bottom?: number
		left?:   number
		right?:  number
		top?:    number
	})]) & (>=0 | {
		...
	})

	#PositionFieldDef: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// An object defining properties of axis's gridlines, ticks and
		// labels.
		// If `null`, the axis for the encoding channel will be removed.
		//
		// __Default value:__ If undefined, default [axis
		// properties](axis.html) are applied.
		axis?: matchN(>=1, [#Axis, null])

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// An object defining properties of the channel's scale, which is
		// the function that transforms values in the data domain
		// (numbers, dates, strings, etc) to visual values (pixels,
		// colors, sizes) of the encoding channels.
		//
		// __Default value:__ If undefined, default [scale
		// properties](scale.html) are applied.
		scale?: #Scale

		// Sort order for the encoded field.
		// Supported `sort` values include `"ascending"`, `"descending"`
		// and `null` (no sorting).
		// For fields with discrete domains, `sort` can also be a [sort
		// field definition object](sort.html#sort-field).
		//
		// __Default value:__ `"ascending"`
		sort?: matchN(>=1, [#SortOrder, #SortField, null])

		// Type of stacking offset if the field should be stacked.
		// `stack` is only applicable for `x` and `y` channels with
		// continuous domains.
		// For example, `stack` of `y` can be used to customize stacking
		// for a vertical bar chart.
		//
		// `stack` can be one of the following values:
		// - `"zero"`: stacking with baseline offset at zero value of the
		// scale (for creating typical stacked [bar](stack.html#bar) and
		// [area](stack.html#area) chart).
		// - `"normalize"` - stacking with normalized domain (for creating
		// [normalized stacked bar and area
		// charts](stack.html#normalized). <br/>
		// -`"center"` - stacking with center baseline (for
		// [streamgraph](stack.html#streamgraph)).
		// - `null` - No-stacking. This will produce layered
		// [bar](stack.html#layered-bar-chart) and area chart.
		//
		// __Default value:__ `zero` for plots with all of the following
		// conditions are true:
		// (1) the mark is `bar` or `area`;
		// (2) the stacked measure channel (x or y) has a linear scale;
		// (3) At least one of non-position channels mapped to an
		// unaggregated field that is different from x and y. Otherwise,
		// `null` by default.
		stack?: matchN(>=1, [#StackOffset, null])

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	#RangeConfig: {
		// Default range for _nominal_ (categorical) fields.
		category?: matchN(>=1, [[...string], #VgScheme])

		// Default range for diverging _quantitative_ fields.
		diverging?: matchN(>=1, [[...string], #VgScheme])

		// Default range for _quantitative_ heatmaps.
		heatmap?: matchN(>=1, [[...string], #VgScheme])

		// Default range for _ordinal_ fields.
		ordinal?: matchN(>=1, [[...string], #VgScheme])

		// Default range for _quantitative_ and _temporal_ fields.
		ramp?: matchN(>=1, [[...string], #VgScheme])

		// Default range palette for the `shape` channel.
		symbol?: [...string]
		{[!~"^(category|diverging|heatmap|ordinal|ramp|symbol)$"]: #RangeConfigValue}
	}

	#RangeConfigValue: matchN(>=1, [[...number | string], #VgScheme, close({
		step!: number
	})])

	#RangeFilter: close({
		// Field to be filtered
		field!: string

		// An array of inclusive minimum and maximum values
		// for a field value of a data item to be included in the filtered
		// data.
		range!: list.MaxItems(2) & [...matchN(>=1, [number, #DateTime])] & [_, _, ...]

		// time unit for the field to be filtered.
		timeUnit?: #TimeUnit
	})

	#Repeat: close({
		// Horizontal repeated views.
		column?: [...string]

		// Vertical repeated views.
		row?: [...string]
	})

	// Reference to a repeated value.
	#RepeatRef: close({
		repeat!: "row" | "column"
	})

	#RepeatSpec: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// Name of the visualization for later reference.
		name?: string

		// An object that describes what fields should be repeated into
		// views that are laid out as a `row` or `column`.
		repeat!: #Repeat

		// Scale and legend resolutions for repeated charts.
		resolve?: #Resolve
		spec!:    #Spec

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]
	})

	// Defines how scales, axes, and legends from different specs
	// should be combined. Resolve is a mapping from `scale`, `axis`,
	// and `legend` to a mapping from channels to resolutions.
	#Resolve: close({
		axis?:   #AxisResolveMap
		legend?: #LegendResolveMap
		scale?:  #ScaleResolveMap
	})

	#ResolveMode: "independent" | "shared"

	#Scale: close({
		// The logarithm base of the `log` scale (default `10`).
		base?: number

		// If `true`, values that exceed the data domain are clamped to
		// either the minimum or maximum range value
		//
		// __Default value:__ derived from the [scale
		// config](config.html#scale-config)'s `clamp` (`true` by
		// default).
		clamp?: bool

		// Customized domain values.
		//
		// For _quantitative_ fields, `domain` can take the form of a
		// two-element array with minimum and maximum values. [Piecewise
		// scales](scale.html#piecewise) can be created by providing a
		// `domain` with more than two entries.
		// If the input field is aggregated, `domain` can also be a string
		// value `"unaggregated"`, indicating that the domain should
		// include the raw data values prior to the aggregation.
		//
		// For _temporal_ fields, `domain` can be a two-element array
		// minimum and maximum values, in the form of either timestamps
		// or the [DateTime definition objects](types.html#datetime).
		//
		// For _ordinal_ and _nominal_ fields, `domain` can be an array
		// that lists valid input values.
		//
		// The `selection` property can be used to [interactively
		// determine](selection.html#scale-domains) the scale domain.
		domain?: matchN(>=1, [[...number], [...string], [...bool], [...#DateTime], "unaggregated", #SelectionDomain])

		// The exponent of the `pow` scale.
		exponent?: number

		// The interpolation method for range values. By default, a
		// general interpolator for numbers, dates, strings and colors
		// (in RGB space) is used. For color ranges, this property allows
		// interpolation in alternative color spaces. Legal values
		// include `rgb`, `hsl`, `hsl-long`, `lab`, `hcl`, `hcl-long`,
		// `cubehelix` and `cubehelix-long` ('-long' variants use longer
		// paths in polar coordinate spaces). If object-valued, this
		// property accepts an object with a string-valued _type_
		// property and an optional numeric _gamma_ property applicable
		// to rgb and cubehelix interpolators. For more, see the
		// [d3-interpolate
		// documentation](https://github.com/d3/d3-interpolate).
		interpolate?: matchN(>=1, [#Interpolate, #InterpolateParams])

		// Extending the domain so that it starts and ends on nice round
		// values. This method typically modifies the scale's domain, and
		// may only extend the bounds to the nearest round value. Nicing
		// is useful if the domain is computed from data and may be
		// irregular. For example, for a domain of _[0.201479…,
		// 0.996679…]_, a nice domain might be _[0.2, 1.0]_.
		//
		// For quantitative scales such as linear, `nice` can be either a
		// boolean flag or a number. If `nice` is a number, it will
		// represent a desired tick count. This allows greater control
		// over the step size used to extend the bounds, guaranteeing
		// that the returned ticks will exactly cover the domain.
		//
		// For temporal fields with time and utc scales, the `nice` value
		// can be a string indicating the desired time interval. Legal
		// values are `"millisecond"`, `"second"`, `"minute"`, `"hour"`,
		// `"day"`, `"week"`, `"month"`, and `"year"`. Alternatively,
		// `time` and `utc` scales can accept an object-valued interval
		// specifier of the form `{"interval": "month", "step": 3}`,
		// which includes a desired number of interval steps. Here, the
		// domain would snap to quarter (Jan, Apr, Jul, Oct) boundaries.
		//
		// __Default value:__ `true` for unbinned _quantitative_ fields;
		// `false` otherwise.
		nice?: matchN(>=1, [bool, number, #NiceTime, close({
			interval!: string
			step!:     number
		})])

		// For _[continuous](scale.html#continuous)_ scales, expands the
		// scale domain to accommodate the specified number of pixels on
		// each of the scale range. The scale range must represent pixels
		// for this parameter to function as intended. Padding adjustment
		// is performed prior to all other adjustments, including the
		// effects of the zero, nice, domainMin, and domainMax
		// properties.
		//
		// For _[band](scale.html#band)_ scales, shortcut for setting
		// `paddingInner` and `paddingOuter` to the same value.
		//
		// For _[point](scale.html#point)_ scales, alias for
		// `paddingOuter`.
		//
		// __Default value:__ For _continuous_ scales, derived from the
		// [scale config](scale.html#config)'s `continuousPadding`.
		// For _band and point_ scales, see `paddingInner` and
		// `paddingOuter`.
		padding?: >=0

		// The inner padding (spacing) within each band step of band
		// scales, as a fraction of the step size. This value must lie in
		// the range [0,1].
		//
		// For point scale, this property is invalid as point scales do
		// not have internal band widths (only step sizes between bands).
		//
		// __Default value:__ derived from the [scale
		// config](scale.html#config)'s `bandPaddingInner`.
		paddingInner?: <=1 & >=0

		// The outer padding (spacing) at the ends of the range of band
		// and point scales,
		// as a fraction of the step size. This value must lie in the
		// range [0,1].
		//
		// __Default value:__ derived from the [scale
		// config](scale.html#config)'s `bandPaddingOuter` for band
		// scales and `pointPadding` for point scales.
		paddingOuter?: <=1 & >=0

		// The range of the scale. One of:
		//
		// - A string indicating a [pre-defined named scale
		// range](scale.html#range-config) (e.g., example, `"symbol"`, or
		// `"diverging"`).
		//
		// - For [continuous scales](scale.html#continuous), two-element
		// array indicating minimum and maximum values, or an array with
		// more than two entries for specifying a [piecewise
		// scale](scale.html#piecewise).
		//
		// - For [discrete](scale.html#discrete) and
		// [discretizing](scale.html#discretizing) scales, an array of
		// desired output values.
		//
		// __Notes:__
		//
		// 1) For [sequential](scale.html#sequential),
		// [ordinal](scale.html#ordinal), and discretizing color scales,
		// you can also specify a color [`scheme`](scale.html#scheme)
		// instead of `range`.
		//
		// 2) Any directly specified `range` for `x` and `y` channels will
		// be ignored. Range can be customized via the view's
		// corresponding [size](size.html) (`width` and `height`) or via
		// [range steps and paddings properties](#range-step) for
		// [band](#band) and [point](#point) scales.
		range?: matchN(>=1, [[...number], [...string], string])

		// The distance between the starts of adjacent bands or points in
		// [band](scale.html#band) and [point](scale.html#point) scales.
		//
		// If `rangeStep` is `null` or if the view contains the scale's
		// corresponding [size](size.html) (`width` for `x` scales and
		// `height` for `y` scales), `rangeStep` will be automatically
		// determined to fit the size of the view.
		//
		// __Default value:__ derived the [scale
		// config](config.html#scale-config)'s `textXRangeStep` (`90` by
		// default) for x-scales of `text` marks and `rangeStep` (`21` by
		// default) for x-scales of other marks and y-scales.
		//
		// __Warning__: If `rangeStep` is `null` and the cardinality of
		// the scale's domain is higher than `width` or `height`, the
		// rangeStep might become less than one pixel and the mark might
		// not appear correctly.
		rangeStep?: null | >=0

		// If `true`, rounds numeric output values to integers. This can
		// be helpful for snapping to the pixel grid.
		//
		// __Default value:__ `false`.
		round?: bool

		// A string indicating a color [scheme](scale.html#scheme) name
		// (e.g., `"category10"` or `"viridis"`) or a [scheme parameter
		// object](scale.html#scheme-params).
		//
		// Discrete color schemes may be used with
		// [discrete](scale.html#discrete) or
		// [discretizing](scale.html#discretizing) scales. Continuous
		// color schemes are intended for use with
		// [sequential](scales.html#sequential) scales.
		//
		// For the full list of supported scheme, please refer to the
		// [Vega
		// Scheme](https://vega.github.io/vega/docs/schemes/#reference)
		// reference.
		scheme?: matchN(>=1, [string, #SchemeParams])

		// The type of scale. Vega-Lite supports the following categories
		// of scale types:
		//
		// 1) [**Continuous Scales**](scale.html#continuous) -- mapping
		// continuous domains to continuous output ranges
		// ([`"linear"`](scale.html#linear), [`"pow"`](scale.html#pow),
		// [`"sqrt"`](scale.html#sqrt), [`"log"`](scale.html#log),
		// [`"time"`](scale.html#time), [`"utc"`](scale.html#utc),
		// [`"sequential"`](scale.html#sequential)).
		//
		// 2) [**Discrete Scales**](scale.html#discrete) -- mapping
		// discrete domains to discrete
		// ([`"ordinal"`](scale.html#ordinal)) or continuous
		// ([`"band"`](scale.html#band) and
		// [`"point"`](scale.html#point)) output ranges.
		//
		// 3) [**Discretizing Scales**](scale.html#discretizing) --
		// mapping continuous domains to discrete output ranges
		// ([`"bin-linear"`](scale.html#bin-linear) and
		// [`"bin-ordinal"`](scale.html#bin-ordinal)).
		//
		// __Default value:__ please see the [scale type
		// table](scale.html#type).
		type?: #ScaleType

		// If `true`, ensures that a zero baseline value is included in
		// the scale domain.
		//
		// __Default value:__ `true` for x and y channels if the
		// quantitative field is not binned and no custom `domain` is
		// provided; `false` otherwise.
		//
		// __Note:__ Log, time, and utc scales do not support `zero`.
		zero?: bool
	})

	#ScaleConfig: close({
		// Default inner padding for `x` and `y` band-ordinal scales.
		//
		// __Default value:__ `0.1`
		bandPaddingInner?: <=1 & >=0

		// Default outer padding for `x` and `y` band-ordinal scales.
		// If not specified, by default, band scale's paddingOuter is
		// paddingInner/2.
		bandPaddingOuter?: <=1 & >=0

		// If true, values that exceed the data domain are clamped to
		// either the minimum or maximum range value
		clamp?: bool

		// Default padding for continuous scales.
		//
		// __Default:__ `5` for continuous x-scale of a vertical bar and
		// continuous y-scale of a horizontal bar.; `0` otherwise.
		continuousPadding?: >=0

		// The default max value for mapping quantitative fields to bar's
		// size/bandSize.
		//
		// If undefined (default), we will use the scale's `rangeStep` -
		// 1.
		maxBandSize?: >=0

		// The default max value for mapping quantitative fields to text's
		// size/fontSize.
		//
		// __Default value:__ `40`
		maxFontSize?: >=0

		// Default max opacity for mapping a field to opacity.
		//
		// __Default value:__ `0.8`
		maxOpacity?: <=1 & >=0

		// Default max value for point size scale.
		maxSize?: >=0

		// Default max strokeWidth for strokeWidth (or rule/line's size)
		// scale.
		//
		// __Default value:__ `4`
		maxStrokeWidth?: >=0

		// The default min value for mapping quantitative fields to bar
		// and tick's size/bandSize scale with zero=false.
		//
		// __Default value:__ `2`
		minBandSize?: >=0

		// The default min value for mapping quantitative fields to tick's
		// size/fontSize scale with zero=false
		//
		// __Default value:__ `8`
		minFontSize?: >=0

		// Default minimum opacity for mapping a field to opacity.
		//
		// __Default value:__ `0.3`
		minOpacity?: <=1 & >=0

		// Default minimum value for point size scale with zero=false.
		//
		// __Default value:__ `9`
		minSize?: >=0

		// Default minimum strokeWidth for strokeWidth (or rule/line's
		// size) scale with zero=false.
		//
		// __Default value:__ `1`
		minStrokeWidth?: >=0

		// Default outer padding for `x` and `y` point-ordinal scales.
		//
		// __Default value:__ `0.5`
		pointPadding?: <=1 & >=0

		// Default range step for band and point scales of (1) the `y`
		// channel
		// and (2) the `x` channel when the mark is not `text`.
		//
		// __Default value:__ `21`
		rangeStep?: null | >=0

		// If true, rounds numeric output values to integers.
		// This can be helpful for snapping to the pixel grid.
		// (Only available for `x`, `y`, and `size` scales.)
		round?: bool

		// Default range step for `x` band and point scales of text marks.
		//
		// __Default value:__ `90`
		textXRangeStep?: >=0

		// Use the source data range before aggregation as scale domain
		// instead of aggregated data for aggregate axis.
		//
		// This is equivalent to setting `domain` to `"unaggregate"` for
		// aggregated _quantitative_ fields by default.
		//
		// This property only works with aggregate functions that produce
		// values within the raw data domain (`"mean"`, `"average"`,
		// `"median"`, `"q1"`, `"q3"`, `"min"`, `"max"`). For other
		// aggregations that produce values outside of the raw data
		// domain (e.g. `"count"`, `"sum"`), this property is ignored.
		//
		// __Default value:__ `false`
		useUnaggregatedDomain?: bool
	})

	#ScaleResolveMap: close({
		color?:   #ResolveMode
		opacity?: #ResolveMode
		shape?:   #ResolveMode
		size?:    #ResolveMode
		x?:       #ResolveMode
		y?:       #ResolveMode
	})

	#ScaleType: "linear" | "bin-linear" | "log" | "pow" | "sqrt" | "time" | "utc" | "sequential" | "ordinal" | "bin-ordinal" | "point" | "band"

	#SchemeParams: close({
		// For sequential and diverging schemes only, determines the
		// extent of the color range to use. For example `[0.2, 1]` will
		// rescale the color scheme such that color values in the range
		// _[0, 0.2)_ are excluded from the scheme.
		extent?: [...number]

		// A color scheme name for sequential/ordinal scales (e.g.,
		// `"category10"` or `"viridis"`).
		//
		// For the full list of supported scheme, please refer to the
		// [Vega
		// Scheme](https://vega.github.io/vega/docs/schemes/#reference)
		// reference.
		name!: string
	})

	#SelectionAnd: close({
		and!: [...#SelectionOperand]
	})

	#SelectionConfig: close({
		// The default definition for an [`interval`](selection.html#type)
		// selection. All properties and transformations
		// for an interval selection definition (except `type`) may be
		// specified here.
		//
		// For instance, setting `interval` to `{"translate": false}`
		// disables the ability to move
		// interval selections by default.
		interval?: #IntervalSelectionConfig

		// The default definition for a [`multi`](selection.html#type)
		// selection. All properties and transformations
		// for a multi selection definition (except `type`) may be
		// specified here.
		//
		// For instance, setting `multi` to `{"toggle": "event.altKey"}`
		// adds additional values to
		// multi selections when clicking with the alt-key pressed by
		// default.
		multi?: #MultiSelectionConfig

		// The default definition for a [`single`](selection.html#type)
		// selection. All properties and transformations
		// for a single selection definition (except `type`) may be
		// specified here.
		//
		// For instance, setting `single` to `{"on": "dblclick"}`
		// populates single selections on double-click by default.
		single?: #SingleSelectionConfig
	})

	#SelectionDef: matchN(>=1, [#SingleSelection, #MultiSelection, #IntervalSelection])

	#SelectionDomain: matchN(>=1, [close({
		// The field name to extract selected values for, when a selection
		// is [projected](project.html)
		// over multiple fields or encodings.
		field?: string

		// The name of a selection.
		selection!: string
	}), close({
		// The encoding channel to extract selected values for, when a
		// selection is [projected](project.html)
		// over multiple fields or encodings.
		encoding?: string

		// The name of a selection.
		selection!: string
	})])

	#SelectionFilter: close({
		// Filter using a selection name.
		selection!: #SelectionOperand
	})

	#SelectionNot: close({
		not!: #SelectionOperand
	})

	#SelectionOperand: matchN(>=1, [#SelectionNot, #SelectionAnd, #SelectionOr, string])

	#SelectionOr: close({
		or!: [...#SelectionOperand]
	})

	#SelectionResolution: "global" | "union" | "intersect"

	#SingleDefChannel: "x" | "y" | "x2" | "y2" | "row" | "column" | "size" | "shape" | "color" | "opacity" | "text" | "tooltip"

	#SingleSelection: close({
		// Establish a two-way binding between a single selection and
		// input elements
		// (also known as dynamic query widgets). A binding takes the form
		// of
		// Vega's [input element binding
		// definition](https://vega.github.io/vega/docs/signals/#bind)
		// or can be a mapping between projected field/encodings and
		// binding definitions.
		//
		// See the [bind transform](bind.html) documentation for more
		// information.
		bind?: matchN(>=1, [#VgBinding, {
			[string]: #VgBinding
		}])

		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// When true, an invisible voronoi diagram is computed to
		// accelerate discrete
		// selection. The data value _nearest_ the mouse cursor is added
		// to the selection.
		//
		// See the [nearest transform](nearest.html) documentation for
		// more information.
		nearest?: bool

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution
		type!:    "single"
	})

	#SingleSelectionConfig: close({
		// Establish a two-way binding between a single selection and
		// input elements
		// (also known as dynamic query widgets). A binding takes the form
		// of
		// Vega's [input element binding
		// definition](https://vega.github.io/vega/docs/signals/#bind)
		// or can be a mapping between projected field/encodings and
		// binding definitions.
		//
		// See the [bind transform](bind.html) documentation for more
		// information.
		bind?: matchN(>=1, [#VgBinding, {
			[string]: #VgBinding
		}])

		// By default, all data values are considered to lie within an
		// empty selection.
		// When set to `none`, empty selections contain no data values.
		empty?: "all" | "none"

		// An array of encoding channels. The corresponding data field
		// values
		// must match for a data tuple to fall within the selection.
		encodings?: [...#SingleDefChannel]

		// An array of field names whose values must match for a data
		// tuple to
		// fall within the selection.
		fields?: [...string]

		// When true, an invisible voronoi diagram is computed to
		// accelerate discrete
		// selection. The data value _nearest_ the mouse cursor is added
		// to the selection.
		//
		// See the [nearest transform](nearest.html) documentation for
		// more information.
		nearest?: bool

		// A [Vega event
		// stream](https://vega.github.io/vega/docs/event-streams/)
		// (object or selector) that triggers the selection.
		// For interval selections, the event stream must specify a [start
		// and
		// end](https://vega.github.io/vega/docs/event-streams/#between-filters).
		on?: #VgEventStream

		// With layered and multi-view displays, a strategy that
		// determines how
		// selections' data queries are resolved when applied in a filter
		// transform,
		// conditional encoding rule, or scale domain.
		resolve?: #SelectionResolution
	})

	#SingleTimeUnit: matchN(>=1, [#LocalSingleTimeUnit, #UtcSingleTimeUnit])

	#SortField: close({
		// The data [field](field.html) to sort by.
		//
		// __Default value:__ If unspecified, defaults to the field
		// specified in the outer data reference.
		field?: matchN(>=1, [string, #RepeatRef])

		// An [aggregate operation](aggregate.html#ops) to perform on the
		// field prior to sorting (e.g., `"count"`, `"mean"` and
		// `"median"`).
		// This property is required in cases where the sort field and the
		// data reference field do not match.
		// The input data objects will be aggregated, grouped by the
		// encoded data field.
		//
		// For a full list of operations, please see the documentation for
		// [aggregate](aggregate.html#ops).
		op!: #AggregateOp

		// The sort order. One of `"ascending"` (default) or
		// `"descending"`.
		order?: #SortOrder
	})

	#SortOrder: matchN(>=1, ["ascending", "descending", null])

	#Spec: matchN(>=1, [#CompositeUnitSpec, #LayerSpec, #FacetSpec, #RepeatSpec, #VConcatSpec, #HConcatSpec])

	#StackOffset: "zero" | "center" | "normalize"

	#StyleConfigIndex: [string]: #VgMarkConfig

	#TextConfig: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// Default color. Note that `fill` and `stroke` have higher
		// precedence than `color` and will override `color`.
		//
		// __Default value:__ <span style="color: #4682b4;">&#9632;</span>
		// `"#4682b4"`
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		color?: string

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// Whether the mark's color should be used as fill color instead
		// of stroke color.
		//
		// __Default value:__ `true` for all marks except `point` and
		// `false` for `point`.
		//
		// __Applicable for:__ `bar`, `point`, `circle`, `square`, and
		// `area` marks.
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		filled?: bool

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// Whether month names and weekday names should be abbreviated.
		shortTimeLabels?: bool

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number
	})

	// A FieldDef with Condition<ValueDef>
	// {
	// condition: {value: ...},
	// field: ...,
	// ...
	// }
	#TextFieldDefWithCondition: close({
		// Aggregation function for the field
		// (e.g., `mean`, `sum`, `median`, `min`, `max`, `count`).
		//
		// __Default value:__ `undefined` (None)
		aggregate?: #Aggregate

		// A flag for binning a `quantitative` field, or [an object
		// defining binning parameters](bin.html#params).
		// If `true`, default [binning parameters](bin.html) will be
		// applied.
		//
		// __Default value:__ `false`
		bin?: matchN(>=1, [bool, #BinParams])

		// One or more value definition(s) with a selection predicate.
		//
		// __Note:__ A field definition's `condition` property can only
		// contain [value definitions](encoding.html#value)
		// since Vega-Lite only allows at mostly one encoded field per
		// encoding channel.
		condition?: matchN(>=1, [#."Conditional<ValueDef>", [...#."Conditional<ValueDef>"]])

		// __Required.__ A string defining the name of the field from
		// which to pull a data value
		// or an object defining iterated values from the
		// [`repeat`](repeat.html) operator.
		//
		// __Note:__ `field` is not required if `aggregate` is `count`.
		field?: matchN(>=1, [string, #RepeatRef])

		// The [formatting pattern](format.html) for a text field. If not
		// defined, this will be determined automatically.
		format?: string

		// Time unit (e.g., `year`, `yearmonth`, `month`, `hours`) for a
		// temporal field.
		// or [a temporal field that gets casted as
		// ordinal](type.html#cast).
		//
		// __Default value:__ `undefined` (None)
		timeUnit?: #TimeUnit

		// The encoded field's type of measurement (`"quantitative"`,
		// `"temporal"`, `"ordinal"`, or `"nominal"`).
		type!: #Type
	})

	// A ValueDef with Condition<ValueDef | FieldDef>
	// {
	// condition: {field: ...} | {value: ...},
	// value: ...,
	// }
	#TextValueDefWithCondition: close({
		// A field definition or one or more value definition(s) with a
		// selection predicate.
		condition?: matchN(>=1, [#."Conditional<TextFieldDef>", #."Conditional<ValueDef>", [...#."Conditional<ValueDef>"]])

		// A constant value in visual domain.
		value?: bool | number | string
	})

	#TickConfig: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The width of the ticks.
		//
		// __Default value:__ 2/3 of rangeStep.
		bandSize?: >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// Default color. Note that `fill` and `stroke` have higher
		// precedence than `color` and will override `color`.
		//
		// __Default value:__ <span style="color: #4682b4;">&#9632;</span>
		// `"#4682b4"`
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		color?: string

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// Whether the mark's color should be used as fill color instead
		// of stroke color.
		//
		// __Default value:__ `true` for all marks except `point` and
		// `false` for `point`.
		//
		// __Applicable for:__ `bar`, `point`, `circle`, `square`, and
		// `area` marks.
		//
		// __Note:__ This property cannot be used in a [style
		// config](mark.html#style-config).
		filled?: bool

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number

		// Thickness of the tick mark.
		//
		// __Default value:__ `1`
		thickness?: >=0
	})

	#TimeUnit: matchN(>=1, [#SingleTimeUnit, #MultiTimeUnit])

	#TimeUnitTransform: close({
		// The output field to write the timeUnit value.
		as!: string

		// The data field to apply time unit.
		field!: string

		// The timeUnit.
		timeUnit!: #TimeUnit
	})

	#TitleOrient: "top" | "bottom" | "left" | "right"

	#TitleParams: close({
		// The anchor position for placing the title. One of `"start"`,
		// `"middle"`, or `"end"`. For example, with an orientation of
		// top these anchor positions map to a left-, center-, or
		// right-aligned title.
		//
		// __Default value:__ `"middle"` for [single](spec.html) and
		// [layered](layer.html) views.
		// `"start"` for other composite views.
		//
		// __Note:__ [For
		// now](https://github.com/vega/vega-lite/issues/2875), `anchor`
		// is only customizable only for [single](spec.html) and
		// [layered](layer.html) views. For other composite views,
		// `anchor` is always `"start"`.
		anchor?: #Anchor

		// The orthogonal offset in pixels by which to displace the title
		// from its position along the edge of the chart.
		offset?: number

		// The orientation of the title relative to the chart. One of
		// `"top"` (the default), `"bottom"`, `"left"`, or `"right"`.
		orient?: #TitleOrient

		// A [mark style property](config.html#style) to apply to the
		// title text mark.
		//
		// __Default value:__ `"group-title"`.
		style?: matchN(>=1, [string, [...string]])

		// The title text.
		text!: string
	})

	#TopLevelExtendedSpec: matchN(>=1, [#."TopLevel<FacetedUnitSpec>", #."TopLevel<LayerSpec>", #."TopLevel<FacetSpec>", #."TopLevel<RepeatSpec>", #."TopLevel<VConcatSpec>", #."TopLevel<HConcatSpec>"])

	#TopoDataFormat: close({
		// The name of the TopoJSON object set to convert to a GeoJSON
		// feature collection.
		// For example, in a map of the world, there may be an object set
		// named `"countries"`.
		// Using the feature property, we can extract this set and
		// generate a GeoJSON feature object for each country.
		feature?: string

		// The name of the TopoJSON object set to convert to mesh.
		// Similar to the `feature` option, `mesh` extracts a named
		// TopoJSON object set.
		// Unlike the `feature` option, the corresponding geo data is
		// returned as a single, unified mesh instance, not as individual
		// GeoJSON features.
		// Extracting a mesh is useful for more efficiently drawing
		// borders or other geographic elements that you do not need to
		// associate with specific regions such as individual countries,
		// states or counties.
		mesh?: string

		// If set to auto (the default), perform automatic type inference
		// to determine the desired data types.
		// Alternatively, a parsing directive object can be provided for
		// explicit data types. Each property of the object corresponds
		// to a field name, and the value to the desired data type (one
		// of `"number"`, `"boolean"` or `"date"`).
		// For example, `"parse": {"modified_on": "date"}` parses the
		// `modified_on` field in each input record a Date value.
		//
		// For `"date"`, we parse data based using Javascript's
		// [`Date.parse()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date/parse).
		// For Specific date formats can be provided (e.g., `{foo:
		// 'date:"%m%d%Y"'}`), using the [d3-time-format
		// syntax](https://github.com/d3/d3-time-format#locale_format).
		// UTC date format parsing is supported similarly (e.g., `{foo:
		// 'utc:"%m%d%Y"'}`). See more about [UTC
		// time](timeunit.html#utc)
		parse?: matchN(>=1, ["auto", {
			...
		}])

		// Type of input data: `"json"`, `"csv"`, `"tsv"`.
		// The default format type is determined by the extension of the
		// file URL.
		// If no extension is detected, `"json"` will be used by default.
		type?: "topojson"
	})

	#Transform: matchN(>=1, [#FilterTransform, #CalculateTransform, #LookupTransform, #BinTransform, #TimeUnitTransform, #AggregateTransform])

	// Constants and utilities for data type
	// Data type based on level of measurement
	#Type: "quantitative" | "ordinal" | "temporal" | "nominal"

	#UrlData: close({
		// An object that specifies the format for parsing the data file.
		format?: #DataFormat

		// An URL from which to load the data set. Use the `format.type`
		// property
		// to ensure the loaded data is correctly parsed.
		url!: string
	})

	#UtcMultiTimeUnit: "utcyearquarter" | "utcyearquartermonth" | "utcyearmonth" | "utcyearmonthdate" | "utcyearmonthdatehours" | "utcyearmonthdatehoursminutes" | "utcyearmonthdatehoursminutesseconds" | "utcquartermonth" | "utcmonthdate" | "utchoursminutes" | "utchoursminutesseconds" | "utcminutesseconds" | "utcsecondsmilliseconds"

	#UtcSingleTimeUnit: "utcyear" | "utcquarter" | "utcmonth" | "utcday" | "utcdate" | "utchours" | "utcminutes" | "utcseconds" | "utcmilliseconds"

	#VConcatSpec: close({
		// An object describing the data source
		data?: #Data

		// Description of this mark for commenting purpose.
		description?: string

		// Name of the visualization for later reference.
		name?: string

		// Scale, axis, and legend resolutions for vertically concatenated
		// charts.
		resolve?: #Resolve

		// Title for the plot.
		title?: matchN(>=1, [string, #TitleParams])

		// An array of data transformations such as filter and new field
		// calculation.
		transform?: [...#Transform]

		// A list of views that should be concatenated and put into a
		// column.
		vconcat!: [...#Spec]
	})

	// Definition object for a constant value of an encoding channel.
	#ValueDef: close({
		// A constant value in visual domain (e.g., `"red"` / "#0099ff"
		// for color, values between `0` to `1` for opacity).
		value!: bool | number | string
	})

	#VerticalAlign: "top" | "middle" | "bottom"

	#VgAxisConfig: close({
		// An interpolation fraction indicating where, for `band` scales,
		// axis ticks should be positioned. A value of `0` places ticks
		// at the left edge of their bands. A value of `0.5` places ticks
		// in the middle of their bands.
		bandPosition?: number

		// A boolean flag indicating if the domain (the axis baseline)
		// should be included as part of the axis.
		//
		// __Default value:__ `true`
		domain?: bool

		// Color of axis domain line.
		//
		// __Default value:__ (none, using Vega default).
		domainColor?: string

		// Stroke width of axis domain line
		//
		// __Default value:__ (none, using Vega default).
		domainWidth?: number

		// A boolean flag indicating if grid lines should be included as
		// part of the axis
		//
		// __Default value:__ `true` for [continuous
		// scales](scale.html#continuous) that are not binned; otherwise,
		// `false`.
		grid?: bool

		// Color of gridlines.
		gridColor?: string

		// The offset (in pixels) into which to begin drawing with the
		// grid dash array.
		gridDash?: [...number]

		// The stroke opacity of grid (value between [0,1])
		//
		// __Default value:__ (`1` by default)
		gridOpacity?: <=1 & >=0

		// The grid width, in pixels.
		gridWidth?: >=0

		// The rotation angle of the axis labels.
		//
		// __Default value:__ `-90` for nominal and ordinal fields; `0`
		// otherwise.
		labelAngle?: <=360 & >=-360

		// Indicates if labels should be hidden if they exceed the axis
		// range. If `false `(the default) no bounds overlap analysis is
		// performed. If `true`, labels will be hidden if they exceed the
		// axis range by more than 1 pixel. If this property is a number,
		// it specifies the pixel tolerance: the maximum amount by which
		// a label bounding box may exceed the axis range.
		//
		// __Default value:__ `false`.
		labelBound?: bool | number

		// The color of the tick label, can be in hex color code or
		// regular color name.
		labelColor?: string

		// Indicates if the first and last axis labels should be aligned
		// flush with the scale range. Flush alignment for a horizontal
		// axis will left-align the first label and right-align the last
		// label. For vertical axes, bottom and top text baselines are
		// applied instead. If this property is a number, it also
		// indicates the number of pixels by which to offset the first
		// and last labels; for example, a value of 2 will flush-align
		// the first and last labels and also push them 2 pixels outward
		// from the center of the axis. The additional adjustment can
		// sometimes help the labels better visually group with
		// corresponding axis ticks.
		//
		// __Default value:__ `true` for axis of a continuous x-scale.
		// Otherwise, `false`.
		labelFlush?: bool | number

		// The font of the tick label.
		labelFont?: string

		// The font size of the label, in pixels.
		labelFontSize?: >=0

		// Maximum allowed pixel width of axis tick labels.
		labelLimit?: number

		// The strategy to use for resolving overlap of axis labels. If
		// `false` (the default), no overlap reduction is attempted. If
		// set to `true` or `"parity"`, a strategy of removing every
		// other label is used (this works well for standard linear
		// axes). If set to `"greedy"`, a linear scan of the labels is
		// performed, removing any labels that overlaps with the last
		// visible label (this often works better for log-scaled axes).
		//
		// __Default value:__ `true` for non-nominal fields with non-log
		// scales; `"greedy"` for log scales; otherwise `false`.
		labelOverlap?: matchN(>=1, [bool, "parity", "greedy"])

		// The padding, in pixels, between axis and text labels.
		labelPadding?: number

		// A boolean flag indicating if labels should be included as part
		// of the axis.
		//
		// __Default value:__ `true`.
		labels?: bool

		// The maximum extent in pixels that axis ticks and labels should
		// use. This determines a maximum offset value for axis titles.
		//
		// __Default value:__ `undefined`.
		maxExtent?: number

		// The minimum extent in pixels that axis ticks and labels should
		// use. This determines a minimum offset value for axis titles.
		//
		// __Default value:__ `30` for y-axis; `undefined` for x-axis.
		minExtent?: number

		// The color of the axis's tick.
		tickColor?: string

		// Boolean flag indicating if pixel position values should be
		// rounded to the nearest integer.
		tickRound?: bool

		// The size in pixels of axis ticks.
		tickSize?: >=0

		// The width, in pixels, of ticks.
		tickWidth?: >=0

		// Boolean value that determines whether the axis should include
		// ticks.
		ticks?: bool

		// Horizontal text alignment of axis titles.
		titleAlign?: string

		// Angle in degrees of axis titles.
		titleAngle?: number

		// Vertical text baseline for axis titles.
		titleBaseline?: string

		// Color of the title, can be in hex color code or regular color
		// name.
		titleColor?: string

		// Font of the title. (e.g., `"Helvetica Neue"`).
		titleFont?: string

		// Font size of the title.
		titleFontSize?: >=0

		// Font weight of the title. (e.g., `"bold"`).
		titleFontWeight?: number | string

		// Maximum allowed pixel width of axis titles.
		titleLimit?: number

		// Max length for axis title if the title is automatically
		// generated from the field's description.
		titleMaxLength?: number

		// The padding, in pixels, between title and axis.
		titlePadding?: number

		// X-coordinate of the axis title relative to the axis group.
		titleX?: number

		// Y-coordinate of the axis title relative to the axis group.
		titleY?: number
	})

	#VgBinding: matchN(>=1, [#VgCheckboxBinding, #VgRadioBinding, #VgSelectBinding, #VgRangeBinding, #VgGenericBinding])

	#VgCheckboxBinding: close({
		element?: string
		input!:   "checkbox"
	})

	#VgEventStream: _

	#VgGenericBinding: close({
		element?: string
		input!:   string
	})

	#VgMarkConfig: close({
		// The horizontal alignment of the text. One of `"left"`,
		// `"right"`, `"center"`.
		align?: #HorizontalAlign

		// The rotation angle of the text, in degrees.
		angle?: <=360 & >=0

		// The vertical alignment of the text. One of `"top"`, `"middle"`,
		// `"bottom"`.
		//
		// __Default value:__ `"middle"`
		baseline?: #VerticalAlign

		// The horizontal offset, in pixels, between the text label and
		// its anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dx?: number

		// The vertical offset, in pixels, between the text label and its
		// anchor point. The offset is applied after rotation by the
		// _angle_ property.
		dy?: number

		// Default Fill Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		fillOpacity?: <=1 & >=0

		// The typeface to set the text in (e.g., `"Helvetica Neue"`).
		font?: string

		// The font size, in pixels.
		fontSize?: >=0

		// The font style (e.g., `"italic"`).
		fontStyle?: #FontStyle

		// The font weight (e.g., `"bold"`).
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The line interpolation method to use for line and area marks.
		// One of the following:
		// - `"linear"`: piecewise linear segments, as in a polyline.
		// - `"linear-closed"`: close the linear segments to form a
		// polygon.
		// - `"step"`: alternate between horizontal and vertical segments,
		// as in a step function.
		// - `"step-before"`: alternate between vertical and horizontal
		// segments, as in a step function.
		// - `"step-after"`: alternate between horizontal and vertical
		// segments, as in a step function.
		// - `"basis"`: a B-spline, with control point duplication on the
		// ends.
		// - `"basis-open"`: an open B-spline; may not intersect the start
		// or end.
		// - `"basis-closed"`: a closed B-spline, as in a loop.
		// - `"cardinal"`: a Cardinal spline, with control point
		// duplication on the ends.
		// - `"cardinal-open"`: an open Cardinal spline; may not intersect
		// the start or end, but will intersect other control points.
		// - `"cardinal-closed"`: a closed Cardinal spline, as in a loop.
		// - `"bundle"`: equivalent to basis, except the tension parameter
		// is used to straighten the spline.
		// - `"monotone"`: cubic interpolation that preserves monotonicity
		// in y.
		interpolate?: #Interpolate

		// The maximum length of the text mark in pixels (default 0,
		// indicating no limit). The text value will be automatically
		// truncated if the rendered size exceeds the limit.
		limit?: number

		// The overall opacity (value between [0,1]).
		//
		// __Default value:__ `0.7` for non-aggregate plots with `point`,
		// `tick`, `circle`, or `square` marks or layered `bar` charts
		// and `1` otherwise.
		opacity?: <=1 & >=0

		// The orientation of a non-stacked bar, tick, area, and line
		// charts.
		// The value is either horizontal (default) or vertical.
		// - For bar, rule and tick, this determines whether the size of
		// the bar and tick
		// should be applied to x or y dimension.
		// - For area, this property determines the orient property of the
		// Vega output.
		// - For line, this property determines the sort order of the
		// points in the line
		// if `config.sortLineBy` is not specified.
		// For stacked charts, this is always determined by the
		// orientation of the stack;
		// therefore explicitly specified value will be ignored.
		orient?: #Orient

		// Polar coordinate radial offset, in pixels, of the text label
		// from the origin determined by the `x` and `y` properties.
		radius?: >=0

		// The default symbol shape to use. One of: `"circle"` (default),
		// `"square"`, `"cross"`, `"diamond"`, `"triangle-up"`, or
		// `"triangle-down"`, or a custom SVG path.
		//
		// __Default value:__ `"circle"`
		shape?: string

		// The pixel area each the point/circle/square.
		// For example: in the case of circles, the radius is determined
		// in part by the square root of the size value.
		//
		// __Default value:__ `30`
		size?: >=0

		// Default Stroke Color. This has higher precedence than
		// config.color
		//
		// __Default value:__ (None)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ `1`
		strokeOpacity?: <=1 & >=0

		// The stroke width, in pixels.
		strokeWidth?: >=0

		// Depending on the interpolation type, sets the tension parameter
		// (for line and area marks).
		tension?: <=1 & >=0

		// Placeholder text if the `text` channel is not specified
		text?: string

		// Polar coordinate angle, in radians, of the text label from the
		// origin determined by the `x` and `y` properties. Values for
		// `theta` follow the same convention of `arc` mark `startAngle`
		// and `endAngle` properties: angles are measured in radians,
		// with `0` indicating "north".
		theta?: number
	})

	#VgRadioBinding: close({
		element?: string
		input!:   "radio"
		options!: [...string]
	})

	#VgRangeBinding: close({
		element?: string
		input!:   "range"
		max?:     number
		min?:     number
		step?:    number
	})

	#VgScheme: close({
		count?: number
		extent?: [...number]
		scheme!: string
	})

	#VgSelectBinding: close({
		element?: string
		input!:   "select"
		options!: [...string]
	})

	#VgTitleConfig: close({
		// The anchor position for placing the title. One of `"start"`,
		// `"middle"`, or `"end"`. For example, with an orientation of
		// top these anchor positions map to a left-, center-, or
		// right-aligned title.
		//
		// __Default value:__ `"middle"` for [single](spec.html) and
		// [layered](layer.html) views.
		// `"start"` for other composite views.
		//
		// __Note:__ [For
		// now](https://github.com/vega/vega-lite/issues/2875), `anchor`
		// is only customizable only for [single](spec.html) and
		// [layered](layer.html) views. For other composite views,
		// `anchor` is always `"start"`.
		anchor?: #Anchor

		// Angle in degrees of title text.
		angle?: number

		// Vertical text baseline for title text.
		baseline?: #VerticalAlign

		// Text color for title text.
		color?: string

		// Font name for title text.
		font?: string

		// Font size in pixels for title text.
		//
		// __Default value:__ `10`.
		fontSize?: >=0

		// Font weight for title text.
		fontWeight?: matchN(>=1, [#FontWeight, #FontWeightNumber])

		// The maximum allowed length in pixels of legend labels.
		limit?: >=0

		// Offset in pixels of the title from the chart body and axes.
		offset?: number

		// Default title orientation ("top", "bottom", "left", or "right")
		orient?: #TitleOrient
	})

	#ViewConfig: close({
		// Whether the view should be clipped.
		clip?: bool

		// The fill color.
		//
		// __Default value:__ (none)
		fill?: string

		// The fill opacity (value between [0,1]).
		//
		// __Default value:__ (none)
		fillOpacity?: number

		// The default height of the single plot or each plot in a trellis
		// plot when the visualization has a continuous (non-ordinal)
		// y-scale with `rangeStep` = `null`.
		//
		// __Default value:__ `200`
		height?: number

		// The stroke color.
		//
		// __Default value:__ (none)
		stroke?: string

		// An array of alternating stroke, space lengths for creating
		// dashed or dotted lines.
		//
		// __Default value:__ (none)
		strokeDash?: [...number]

		// The offset (in pixels) into which to begin drawing with the
		// stroke dash array.
		//
		// __Default value:__ (none)
		strokeDashOffset?: number

		// The stroke opacity (value between [0,1]).
		//
		// __Default value:__ (none)
		strokeOpacity?: number

		// The stroke width, in pixels.
		//
		// __Default value:__ (none)
		strokeWidth?: number

		// The default width of the single plot or each plot in a trellis
		// plot when the visualization has a continuous (non-ordinal)
		// x-scale or ordinal x-scale with `rangeStep` = `null`.
		//
		// __Default value:__ `200`
		width?: number
	})
}
