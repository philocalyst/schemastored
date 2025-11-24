// A complete Vector configuration.
package mypackage

import (
	"list"
	"strings"
	"net"
)

#Vector: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/vector.json")
	matchN(2, [{
		// API options.
		api?: {
			// The socket address to listen on for the API endpoint.
			address?: matchN(1, [null, string])

			// Whether or not the API endpoint is available.
			enabled?: bool

			// Whether or not the GraphQL endpoint is enabled
			graphql?: bool

			// Whether or not to expose the GraphQL playground on the API
			// endpoint.
			playground?: bool
			...
		}

		// All configured enrichment tables.
		enrichment_tables?: [string]: matchN(1, [matchN(2, [#."vector::enrichment_tables::file::FileConfig", {
			// Exposes data from a static file as an enrichment table.
			type!: "file"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::enrichment_tables::geoip::GeoipConfig", {
			// Exposes data from a [MaxMind][maxmind] [GeoIP2][geoip2]
			// database as an enrichment table.
			//
			// [maxmind]: https://www.maxmind.com/
			// [geoip2]: https://www.maxmind.com/en/geoip2-databases
			type!: "geoip"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::enrichment_tables::mmdb::MmdbConfig", {
			// Exposes data from a [MaxMind][maxmind] database as an
			// enrichment table.
			//
			// [maxmind]: https://www.maxmind.com/
			type!: "mmdb"
			...
		}]) & {
			...
		}])

		// Healthcheck options.
		healthchecks?: {
			// Whether or not healthchecks are enabled for all sinks.
			//
			// Can be overridden on a per-sink basis.
			enabled?: bool

			// Whether or not to require a sink to report as being healthy
			// during startup.
			//
			// When enabled and a sink reports not being healthy, Vector will
			// exit during start-up.
			//
			// Can be alternatively set, and overridden by, the
			// `--require-healthy` command-line flag.
			require_healthy?: bool
			...
		}

		// Optional configuration provider to use.
		//
		// Configuration providers allow sourcing configuration
		// information from a source other than
		// the typical configuration files that must be passed to Vector.
		provider?: matchN(1, [null, matchN(2, [#."vector::providers::http::HttpConfig", {
			// HTTP.
			type!: "http"
			...
		}]) & {
			...
		}])

		// Schema options.
		schema?: {
			// Whether or not schema is enabled.
			enabled?: bool

			// Whether or not to enable log namespacing.
			log_namespace?: null | bool

			// Whether or not schema validation is enabled.
			validation?: bool
			...
		}

		// All configured secrets backends.
		secret?: [string]: matchN(1, [matchN(2, [#."vector::secrets::file::FileBackend", {
			// File.
			type!: "file"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::secrets::directory::DirectoryBackend", {
			// Directory.
			type!: "directory"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::secrets::exec::ExecBackend", {
			// Exec.
			type!: "exec"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::secrets::aws_secrets_manager::AwsSecretsManagerBackend", {
			// AWS Secrets Manager.
			type!: "aws_secrets_manager"
			...
		}]) & {
			...
		}, matchN(2, [#."vector::secrets::test::TestBackend", {
			// Test.
			type!: "test"
			...
		}]) & {
			...
		}])

		// All configured sinks.
		sinks?: [string]: #."vector::config::sink::SinkOuter<alloc::string::String>"

		// All configured sources.
		sources?: [string]: #."vector::config::source::SourceOuter"

		// All configured unit tests.
		tests?: [...{
			// A unit test input.
			//
			// An input event to test against.
			input?: matchN(1, [null, #."vector::config::TestInput"])

			// A unit test input.
			//
			// A set of input events to test against.
			inputs?: [...#."vector::config::TestInput"]

			// The name of the unit test.
			name!: string

			// A set of component outputs that should not have emitted any
			// events.
			no_outputs_from?: [...string]

			// A unit test output.
			//
			// A set of expected output events after the test has run.
			outputs?: [...{
				// The conditions to run against the output to validate that they
				// were transformed as expected.
				conditions?: null | [...#."vector::conditions::AnyCondition"]

				// The transform outputs to extract events from.
				extract_from!: matchN(1, [string, [...string]])
				...
			}]
			...
		}]

		// All configured transforms.
		transforms?: [string]: #."vector::config::transform::TransformOuter<alloc::string::String>"
		...
	}, {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		data_dir?:         #."core::option::Option<std::path::PathBuf>"

		// The amount of time, in seconds, that internal metrics will
		// persist after having not been
		// updated before they expire and are removed.
		//
		// Deprecated: use expire_metrics_secs instead
		expire_metrics?: matchN(1, [null, {
			nsecs!: int & <=4294967295.0 & >=0.0
			secs!:  int & <=9007199254740991.0 & >=0.0
			...
		}])

		// The amount of time, in seconds, that internal metrics will
		// persist after having not been
		// updated before they expire and are removed.
		//
		// Set this to a value larger than your `internal_metrics` scrape
		// interval (default 5 minutes)
		// that metrics live long enough to be emitted and captured,
		expire_metrics_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0

		// Default log schema for all events.
		//
		// This is used if a component does not have its own specific log
		// schema. All events use a log
		// schema, whether or not the default is used, to assign event
		// fields on incoming events.
		log_schema?: {
			host_key?:        #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			message_key?:     #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			metadata_key?:    #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			source_type_key?: #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			timestamp_key?:   #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			...
		}
		proxy?: #."vector_core::config::proxy::ProxyConfig"

		// Telemetry options.
		//
		// Determines whether `source` and `service` tags should be
		// emitted with the
		// `component_sent_*` and `component_received_*` events.
		telemetry?: {
			// Configures whether to emit certain tags
			tags?: {
				// True if the `service` tag should be emitted
				// in the `component_received_*` and `component_sent_*`
				// telemetry.
				emit_service?: bool

				// True if the `source` tag should be emitted
				// in the `component_received_*` and `component_sent_*`
				// telemetry.
				emit_source?: bool
				...
			}
			...
		}
		timezone?: #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		...
	}])

	// The user configuration to choose the metric tag strategy.
	#: "codecs::MetricTagValues": matchN(1, ["single", "full"])

	// Options for building a `LengthDelimitedDecoder` or
	// `LengthDelimitedEncoder`.
	#: "codecs::common::length_delimited::LengthDelimitedCoderOptions": {
		// Length field byte order (little or big endian)
		length_field_is_big_endian?: bool

		// Number of bytes representing the field length
		length_field_length?: int & <=9007199254740991.0 & >=0.0

		// Number of bytes in the header before the length field
		length_field_offset?: int & <=9007199254740991.0 & >=0.0

		// Maximum frame length
		max_frame_length?: int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configures how events are decoded from raw bytes.
	#: "codecs::decoding::DeserializerConfig": matchN(1, [{
		// Uses the raw bytes as-is.
		codec!: "bytes"
		...
	}, matchN(2, [{
		// JSON-specific decoding options.
		json?: {
			// Determines whether or not to replace invalid UTF-8 sequences
			// instead of failing.
			//
			// When true, invalid UTF-8 sequences are replaced with the
			// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
			//
			// [U+FFFD]:
			// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
			lossy?: bool
			...
		}
		...
	}, {
		// Decodes the raw bytes as [JSON][json].
		//
		// [json]: https://www.json.org/
		codec!: "json"
		...
	}]), matchN(2, [{
		// Protobuf-specific decoding options.
		protobuf?: {
			desc_file!: #."stdlib::PathBuf"

			// message type. e.g package.message
			message_type!: string
			...
		}
		...
	}, {
		// Decodes the raw bytes as [protobuf][protobuf].
		//
		// [protobuf]: https://protobuf.dev/
		codec!: "protobuf"
		...
	}]), matchN(2, [{
		// Syslog-specific decoding options.
		syslog?: {
			// Determines whether or not to replace invalid UTF-8 sequences
			// instead of failing.
			//
			// When true, invalid UTF-8 sequences are replaced with the
			// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
			//
			// [U+FFFD]:
			// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
			lossy?: bool
			...
		}
		...
	}, {
		// Decodes the raw bytes as a Syslog message.
		//
		// Decodes either as the [RFC 3164][rfc3164]-style format ("old"
		// style) or the
		// [RFC 5424][rfc5424]-style format ("new" style, includes
		// structured data).
		//
		// [rfc3164]: https://www.ietf.org/rfc/rfc3164.txt
		// [rfc5424]: https://www.ietf.org/rfc/rfc5424.txt
		codec!: "syslog"
		...
	}]), {
		// Decodes the raw bytes as [native Protocol Buffers
		// format][vector_native_protobuf].
		//
		// This codec is **[experimental][experimental]**.
		//
		// [vector_native_protobuf]:
		// https://github.com/vectordotdev/vector/blob/master/lib/vector-core/proto/event.proto
		// [experimental]:
		// https://vector.dev/highlights/2022-03-31-native-event-codecs
		codec!: "native"
		...
	}, matchN(2, [{
		// Vector's native JSON-specific decoding options.
		native_json?: {
			// Determines whether or not to replace invalid UTF-8 sequences
			// instead of failing.
			//
			// When true, invalid UTF-8 sequences are replaced with the
			// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
			//
			// [U+FFFD]:
			// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
			lossy?: bool
			...
		}
		...
	}, {
		// Decodes the raw bytes as [native JSON
		// format][vector_native_json].
		//
		// This codec is **[experimental][experimental]**.
		//
		// [vector_native_json]:
		// https://github.com/vectordotdev/vector/blob/master/lib/codecs/tests/data/native_encoding/schema.cue
		// [experimental]:
		// https://vector.dev/highlights/2022-03-31-native-event-codecs
		codec!: "native_json"
		...
	}]), matchN(2, [{
		// GELF-specific decoding options.
		gelf?: {
			// Determines whether or not to replace invalid UTF-8 sequences
			// instead of failing.
			//
			// When true, invalid UTF-8 sequences are replaced with the
			// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
			//
			// [U+FFFD]:
			// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
			lossy?: bool
			...
		}
		...
	}, {
		// Decodes the raw bytes as a [GELF][gelf] message.
		//
		// This codec is experimental for the following reason:
		//
		// The GELF specification is more strict than the actual Graylog
		// receiver.
		// Vector's decoder currently adheres more strictly to the GELF
		// spec, with
		// the exception that some characters such as `@` are allowed in
		// field names.
		//
		// Other GELF codecs such as Loki's, use a [Go
		// SDK][implementation] that is maintained
		// by Graylog, and is much more relaxed than the GELF spec.
		//
		// Going forward, Vector will use that [Go SDK][implementation] as
		// the reference implementation, which means
		// the codec may continue to relax the enforcement of
		// specification.
		//
		// [gelf]: https://docs.graylog.org/docs/gelf
		// [implementation]:
		// https://github.com/Graylog2/go-gelf/blob/v2/gelf/reader.go
		codec!: "gelf"
		...
	}]), matchN(2, [{
		// Influxdb-specific decoding options.
		influxdb?: {
			// Determines whether or not to replace invalid UTF-8 sequences
			// instead of failing.
			//
			// When true, invalid UTF-8 sequences are replaced with the
			// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
			//
			// [U+FFFD]:
			// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
			lossy?: bool
			...
		}
		...
	}, {
		// Decodes the raw bytes as an [Influxdb Line Protocol][influxdb]
		// message.
		//
		// [influxdb]:
		// https://docs.influxdata.com/influxdb/cloud/reference/syntax/line-protocol
		codec!: "influxdb"
		...
	}]), {
		// Apache Avro-specific encoder options.
		avro!: {
			// The Avro schema definition.
			// Please note that the following [`apache_avro::types::Value`]
			// variants are currently *not* supported:
			// * `Date`
			// * `Decimal`
			// * `Duration`
			// * `Fixed`
			// * `TimeMillis`
			schema!: string

			// For Avro datum encoded in Kafka messages, the bytes are
			// prefixed with the schema ID. Set this to true to strip the
			// schema ID prefix.
			// According to [Confluent Kafka's
			// document](https://docs.confluent.io/platform/current/schema-registry/fundamentals/serdes-develop/index.html#wire-format).
			strip_schema_id_prefix!: bool
			...
		}

		// Decodes the raw bytes as as an [Apache Avro][apache_avro]
		// message.
		//
		// [apache_avro]: https://avro.apache.org/
		codec!: "avro"
		...
	}, matchN(2, [{
		// VRL-specific decoding options.
		vrl!: {
			// The [Vector Remap Language][vrl] (VRL) program to execute for
			// each event.
			// Note that the final contents of the `.` target will be used as
			// the decoding result.
			// Compilation error or use of 'abort' in a program will result in
			// a decoding error.
			//
			// [vrl]: https://vector.dev/docs/reference/vrl
			source!:   string
			timezone?: #."core::option::Option<vrl::compiler::datetime::TimeZone>"
			...
		}
		...
	}, {
		// Decodes the raw bytes as a string and passes them as input to a
		// [VRL][vrl] program.
		//
		// [vrl]: https://vector.dev/docs/reference/vrl
		codec!: "vrl"
		...
	}])])

	// Framing configuration.
	//
	// Framing handles how events are separated when encoded in a raw
	// byte form, where each event is
	// a frame that must be prefixed, or delimited, in a way that
	// marks where an event begins and
	// ends within the byte stream.
	#: "codecs::decoding::FramingConfig": matchN(1, [{
		// Byte frames are passed through as-is according to the
		// underlying I/O boundaries (for example, split between messages
		// or stream segments).
		method!: "bytes"
		...
	}, matchN(2, [{
		// Options for the character delimited decoder.
		character_delimited!: {
			// The character that delimits byte sequences.
			delimiter!: int & <=255.0 & >=0.0

			// The maximum length of the byte buffer.
			//
			// This length does *not* include the trailing delimiter.
			//
			// By default, there is no maximum length enforced. If events are
			// malformed, this can lead to
			// additional resource usage as events continue to be buffered in
			// memory, and can potentially
			// lead to memory exhaustion in extreme cases.
			//
			// If there is a risk of processing malformed data, such as logs
			// with user-controlled input,
			// consider setting the maximum length to a reasonably large value
			// as a safety net. This
			// ensures that processing is not actually unbounded.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames which are delimited by a chosen character.
		method!: "character_delimited"
		...
	}]), matchN(2, [{
		length_delimited!: #."codecs::common::length_delimited::LengthDelimitedCoderOptions"
		...
	}, {
		// Byte frames which are prefixed by an unsigned big-endian 32-bit
		// integer indicating the length.
		method!: "length_delimited"
		...
	}]), matchN(2, [{
		// Options for the newline delimited decoder.
		newline_delimited?: {
			// The maximum length of the byte buffer.
			//
			// This length does *not* include the trailing delimiter.
			//
			// By default, there is no maximum length enforced. If events are
			// malformed, this can lead to
			// additional resource usage as events continue to be buffered in
			// memory, and can potentially
			// lead to memory exhaustion in extreme cases.
			//
			// If there is a risk of processing malformed data, such as logs
			// with user-controlled input,
			// consider setting the maximum length to a reasonably large value
			// as a safety net. This
			// ensures that processing is not actually unbounded.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames which are delimited by a newline character.
		method!: "newline_delimited"
		...
	}]), matchN(2, [{
		// Options for the octet counting decoder.
		octet_counting?: {
			// The maximum length of the byte buffer.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames according to the [octet counting][octet_counting]
		// format.
		//
		// [octet_counting]:
		// https://tools.ietf.org/html/rfc6587#section-3.4.1
		method!: "octet_counting"
		...
	}]), matchN(2, [{
		// Options for the chunked GELF decoder.
		chunked_gelf?: {
			// Decompression configuration for GELF messages.
			decompression?: matchN(1, ["Auto", "Gzip", "Zlib", "None"])

			// The maximum length of a single GELF message, in bytes. Messages
			// longer than this length will
			// be dropped. If this option is not set, the decoder does not
			// limit the length of messages and
			// the per-message memory is unbounded.
			//
			// Note that a message can be composed of multiple chunks and this
			// limit is applied to the whole
			// message, not to individual chunks.
			//
			// This limit takes only into account the message's payload and
			// the GELF header bytes are excluded from the calculation.
			// The message's payload is the concatenation of all the chunks'
			// payloads.
			max_length?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum number of pending incomplete messages. If this
			// limit is reached, the decoder starts
			// dropping chunks of new messages, ensuring the memory usage of
			// the decoder's state is bounded.
			// If this option is not set, the decoder does not limit the
			// number of pending messages and the memory usage
			// of its messages buffer can grow unbounded. This matches Graylog
			// Server's behavior.
			pending_messages_limit?: null | int & <=9007199254740991.0 & >=0.0

			// The timeout, in seconds, for a message to be fully received. If
			// the timeout is reached, the
			// decoder drops all the received chunks of the timed out message.
			timeout_secs?: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		// Byte frames which are chunked GELF messages.
		//
		// [chunked_gelf]:
		// https://go2docs.graylog.org/current/getting_in_log_data/gelf.html
		method!: "chunked_gelf"
		...
	}])])

	// Config used to build a `CsvSerializer`.
	#: "codecs::encoding::format::csv::CsvSerializerConfig": {
		// The CSV Serializer Options.
		csv!: {
			// Set the capacity (in bytes) of the internal buffer used in the
			// CSV writer.
			// This defaults to a reasonable setting.
			capacity?: int & <=9007199254740991.0 & >=0.0

			// The field delimiter to use when writing CSV.
			delimiter?: int & <=255.0 & >=0.0

			// Enable double quote escapes.
			//
			// This is enabled by default, but it may be disabled. When
			// disabled, quotes in
			// field data are escaped instead of doubled.
			double_quote?: bool

			// The escape character to use when writing CSV.
			//
			// In some variants of CSV, quotes are escaped using a special
			// escape character
			// like \ (instead of escaping quotes by doubling them).
			//
			// To use this, `double_quotes` needs to be disabled as well
			// otherwise it is ignored.
			escape?: int & <=255.0 & >=0.0

			// Configures the fields that will be encoded, as well as the
			// order in which they
			// appear in the output.
			//
			// If a field is not present in the event, the output will be an
			// empty string.
			//
			// Values of type `Array`, `Object`, and `Regex` are not supported
			// and the
			// output will be an empty string.
			fields!: [...#."vector_lookup::lookup_v2::ConfigTargetPath"]

			// The quote character to use when writing CSV.
			quote?: int & <=255.0 & >=0.0

			// The quoting style to use when writing CSV data.
			quote_style?: matchN(1, ["always", "necessary", "non_numeric", "never"])
			...
		}
		...
	}

	// Config used to build a `JsonSerializer`.
	#: "codecs::encoding::format::json::JsonSerializerConfig": {
		// Options for the JsonSerializer.
		json?: {
			// Whether to use pretty JSON formatting.
			pretty?: bool
			...
		}
		metric_tag_values?: #."codecs::MetricTagValues"
		...
	}

	// Framing configuration.
	//
	// Framing handles how events are separated when encoded in a raw
	// byte form, where each event is
	// a frame that must be prefixed, or delimited, in a way that
	// marks where an event begins and
	// ends within the byte stream.
	#: "core::option::Option<codecs::decoding::FramingConfig>": matchN(1, [null, matchN(1, [{
		// Byte frames are passed through as-is according to the
		// underlying I/O boundaries (for example, split between messages
		// or stream segments).
		method!: "bytes"
		...
	}, matchN(2, [{
		// Options for the character delimited decoder.
		character_delimited!: {
			// The character that delimits byte sequences.
			delimiter!: int & <=255.0 & >=0.0

			// The maximum length of the byte buffer.
			//
			// This length does *not* include the trailing delimiter.
			//
			// By default, there is no maximum length enforced. If events are
			// malformed, this can lead to
			// additional resource usage as events continue to be buffered in
			// memory, and can potentially
			// lead to memory exhaustion in extreme cases.
			//
			// If there is a risk of processing malformed data, such as logs
			// with user-controlled input,
			// consider setting the maximum length to a reasonably large value
			// as a safety net. This
			// ensures that processing is not actually unbounded.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames which are delimited by a chosen character.
		method!: "character_delimited"
		...
	}]), matchN(2, [{
		length_delimited!: #."codecs::common::length_delimited::LengthDelimitedCoderOptions"
		...
	}, {
		// Byte frames which are prefixed by an unsigned big-endian 32-bit
		// integer indicating the length.
		method!: "length_delimited"
		...
	}]), matchN(2, [{
		// Options for the newline delimited decoder.
		newline_delimited?: {
			// The maximum length of the byte buffer.
			//
			// This length does *not* include the trailing delimiter.
			//
			// By default, there is no maximum length enforced. If events are
			// malformed, this can lead to
			// additional resource usage as events continue to be buffered in
			// memory, and can potentially
			// lead to memory exhaustion in extreme cases.
			//
			// If there is a risk of processing malformed data, such as logs
			// with user-controlled input,
			// consider setting the maximum length to a reasonably large value
			// as a safety net. This
			// ensures that processing is not actually unbounded.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames which are delimited by a newline character.
		method!: "newline_delimited"
		...
	}]), matchN(2, [{
		// Options for the octet counting decoder.
		octet_counting?: {
			// The maximum length of the byte buffer.
			max_length?: null | int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}, {
		// Byte frames according to the [octet counting][octet_counting]
		// format.
		//
		// [octet_counting]:
		// https://tools.ietf.org/html/rfc6587#section-3.4.1
		method!: "octet_counting"
		...
	}]), matchN(2, [{
		// Options for the chunked GELF decoder.
		chunked_gelf?: {
			// Decompression configuration for GELF messages.
			decompression?: matchN(1, ["Auto", "Gzip", "Zlib", "None"])

			// The maximum length of a single GELF message, in bytes. Messages
			// longer than this length will
			// be dropped. If this option is not set, the decoder does not
			// limit the length of messages and
			// the per-message memory is unbounded.
			//
			// Note that a message can be composed of multiple chunks and this
			// limit is applied to the whole
			// message, not to individual chunks.
			//
			// This limit takes only into account the message's payload and
			// the GELF header bytes are excluded from the calculation.
			// The message's payload is the concatenation of all the chunks'
			// payloads.
			max_length?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum number of pending incomplete messages. If this
			// limit is reached, the decoder starts
			// dropping chunks of new messages, ensuring the memory usage of
			// the decoder's state is bounded.
			// If this option is not set, the decoder does not limit the
			// number of pending messages and the memory usage
			// of its messages buffer can grow unbounded. This matches Graylog
			// Server's behavior.
			pending_messages_limit?: null | int & <=9007199254740991.0 & >=0.0

			// The timeout, in seconds, for a message to be fully received. If
			// the timeout is reached, the
			// decoder drops all the received chunks of the timed out message.
			timeout_secs?: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		// Byte frames which are chunked GELF messages.
		//
		// [chunked_gelf]:
		// https://go2docs.graylog.org/current/getting_in_log_data/gelf.html
		method!: "chunked_gelf"
		...
	}])])])

	// A file path.
	#: "core::option::Option<std::path::PathBuf>": matchN(1, [null, #."stdlib::PathBuf"])

	// Configuration of the region/endpoint to use when interacting
	// with an AWS service.
	#: "core::option::Option<vector::aws::region::RegionOrEndpoint>": matchN(1, [null, #."vector::aws::region::RegionOrEndpoint"])

	// An event matching condition.
	//
	// Many methods exist for matching events, such as using a VRL
	// expression, a Datadog Search query string,
	// or hard-coded matchers like "must be a metric" or "fields A, B,
	// and C must match these constraints".
	//
	// As VRL is the most common way to apply conditions to events,
	// this type provides a shortcut to define VRL expressions
	// directly in the configuration by passing the VRL expression as
	// a string:
	//
	// ```toml
	// condition = '.message == "hooray"'
	// ```
	//
	// When other condition types are required, they can be specified
	// with an enum-style notation:
	//
	// ```toml
	// condition.type = 'datadog_search'
	// condition.source = 'NOT "foo"'
	// ```
	#: "core::option::Option<vector::conditions::AnyCondition>": matchN(1, [null, matchN(1, [string, matchN(1, [{
		// Matches an event if it is a log.
		type!: "is_log"
		...
	}, {
		// Matches an event if it is a metric.
		type!: "is_metric"
		...
	}, {
		// Matches an event if it is a trace.
		type!: "is_trace"
		...
	}, matchN(2, [{
		// The runtime to use for executing VRL code.
		runtime?: string

		// The VRL boolean expression.
		source!: string
		...
	}, {
		// Matches an event with a [Vector Remap
		// Language](https://vector.dev/docs/reference/vrl) (VRL)
		// [boolean
		// expression](https://vector.dev/docs/reference/vrl#boolean-expressions).
		type!: "vrl"
		...
	}]), matchN(2, [{
		// The query string.
		source!: string
		...
	}, {
		// Matches an event with a [Datadog
		// Search](https://docs.datadoghq.com/logs/explorer/search_syntax/)
		// query.
		type!: "datadog_search"
		...
	}])])])])

	// Configuration of the authentication strategy for HTTP requests.
	//
	// HTTP authentication should be used with HTTPS only, as the
	// authentication credentials are passed as an
	// HTTP header without any additional encryption beyond what is
	// provided by the transport itself.
	#: "core::option::Option<vector::http::Auth>": matchN(1, [null, matchN(1, [{
		password!: #."vector_common::sensitive_string::SensitiveString"

		// Basic authentication.
		//
		// The username and password are concatenated and encoded via
		// [base64][base64].
		//
		// [base64]: https://en.wikipedia.org/wiki/Base64
		strategy!: "basic"

		// The basic authentication username.
		user!: string
		...
	}, {
		// Bearer authentication.
		//
		// The bearer token value (OAuth2, JWT, etc.) is passed as-is.
		strategy!: "bearer"
		token!:    #."vector_common::sensitive_string::SensitiveString"
		...
	}])])

	// Configuration of the authentication strategy when interacting
	// with NATS.
	#: "core::option::Option<vector::nats::NatsAuthConfig>": matchN(1, [null, matchN(1, [{
		// Username/password authentication.
		strategy!: "user_password"

		// Username and password configuration.
		user_password!: {
			password!: #."vector_common::sensitive_string::SensitiveString"

			// Username.
			user!: string
			...
		}
		...
	}, {
		// Token authentication.
		strategy!: "token"

		// Token configuration.
		token!: {
			value!: #."vector_common::sensitive_string::SensitiveString"
			...
		}
		...
	}, {
		// Credentials file configuration.
		credentials_file!: {
			// Path to credentials file.
			path!: string
			...
		}

		// Credentials file authentication. (JWT-based)
		strategy!: "credentials_file"
		...
	}, {
		// NKeys configuration.
		nkey!: {
			// User.
			//
			// Conceptually, this is equivalent to a public key.
			nkey!: string

			// Seed.
			//
			// Conceptually, this is equivalent to a private key.
			seed!: string
			...
		}

		// NKey authentication.
		strategy!: "nkey"
		...
	}])])

	// Configuration settings for InfluxDB v0.x/v1.x.
	#: "core::option::Option<vector::sinks::influxdb::InfluxDb1Settings>": matchN(1, [null, {
		// The consistency level to use for writes.
		//
		// Only relevant when using InfluxDB v0.x/v1.x.
		consistency?: null | string

		// The name of the database to write into.
		//
		// Only relevant when using InfluxDB v0.x/v1.x.
		database!: string
		password?: #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// The target retention policy for writes.
		//
		// Only relevant when using InfluxDB v0.x/v1.x.
		retention_policy_name?: null | string

		// The username to authenticate with.
		//
		// Only relevant when using InfluxDB v0.x/v1.x.
		username?: null | string
		...
	}])

	// Configuration settings for InfluxDB v2.x.
	#: "core::option::Option<vector::sinks::influxdb::InfluxDb2Settings>": matchN(1, [null, {
		// The name of the bucket to write into.
		//
		// Only relevant when using InfluxDB v2.x and above.
		bucket!: string

		// The name of the organization to write into.
		//
		// Only relevant when using InfluxDB v2.x and above.
		org!:   string
		token!: #."vector_common::sensitive_string::SensitiveString"
		...
	}])

	// Compression configuration.
	//
	// All compression algorithms use the default compression level
	// unless otherwise specified.
	#: "core::option::Option<vector::sinks::util::buffer::compression::Compression>": matchN(1, [null, matchN(1, [matchN(1, ["none", "gzip", "zlib", "zstd", "snappy"]), {
		// Compression algorithm.
		algorithm!: matchN(1, ["none", "gzip", "zlib", "zstd", "snappy"])
		level?: #."vector::sinks::util::buffer::compression::CompressionLevel"
		...
	}])])

	// The URI component of a request.
	#: "core::option::Option<vector::sinks::util::uri::UriSerde>": matchN(1, [null, #."vector::sinks::util::uri::UriSerde"])

	// HTTP Basic authentication configuration.
	#: "core::option::Option<vector::sources::util::http::auth::HttpSourceAuthConfig>": matchN(1, [null, {
		password!: #."vector_common::sensitive_string::SensitiveString"

		// The username for basic authentication.
		username!: string
		...
	}])

	// Configuration of multi-line aggregation.
	#: "core::option::Option<vector::sources::util::multiline_config::MultilineConfig>": matchN(1, [null, {
		// Regular expression pattern that is used to determine whether or
		// not more lines should be read.
		//
		// This setting must be configured in conjunction with `mode`.
		condition_pattern!: string

		// Aggregation mode.
		//
		// This setting must be configured in conjunction with
		// `condition_pattern`.
		mode!: matchN(1, ["continue_through", "continue_past", "halt_before", "halt_with"])

		// Regular expression pattern that is used to match the start of a
		// new message.
		start_pattern!: string
		timeout_ms!:    #."serde_with::DurationMilliSeconds"
		...
	}])

	// A templated field.
	//
	// In many cases, components can be configured so that part of the
	// component's functionality can be
	// customized on a per-event basis. For example, you have a sink
	// that writes events to a file and you want to
	// specify which file an event should go to by using an event
	// field as part of the
	// input to the filename used.
	//
	// By using `Template`, users can specify either fixed strings or
	// templated strings. Templated strings use a common syntax to
	// refer to fields in an event that is used as the input data when
	// rendering the template. An example of a fixed string
	// is `my-file.log`. An example of a template string is
	// `my-file-{{key}}.log`, where `{{key}}`
	// is the key's value when the template is rendered into a string.
	#: "core::option::Option<vector::template::Template>": matchN(1, [null, #."vector::template::Template"])

	// Wrapper for sensitive strings containing credentials
	#: "core::option::Option<vector_common::sensitive_string::SensitiveString>": matchN(1, [null, #."vector_common::sensitive_string::SensitiveString"])

	// List of allowed origin IP networks. IP addresses must be in
	// CIDR notation.
	#: "core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>": matchN(1, [null, [...string]])

	// TCP keepalive settings for socket-based components.
	#: "core::option::Option<vector_core::tcp::TcpKeepaliveConfig>": matchN(1, [null, {
		// The time to wait before starting to send TCP keepalive probes
		// on an idle connection.
		time_secs?: null | int & <=9007199254740991.0 & >=0.0
		...
	}])

	// TLS configuration.
	#: "core::option::Option<vector_core::tls::settings::TlsConfig>": matchN(1, [null, #."vector_core::tls::settings::TlsConfig"])

	// Configures the TLS options for incoming/outgoing connections.
	#: "core::option::Option<vector_core::tls::settings::TlsEnableableConfig>": matchN(1, [null, #."vector_core::tls::settings::TlsEnableableConfig"])

	// TlsEnableableConfig for `sources`, adding metadata from the
	// client certificate.
	#: "core::option::Option<vector_core::tls::settings::TlsSourceConfig>": matchN(1, [null, matchN(2, [{
		client_metadata_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"
		...
	}, #."vector_core::tls::settings::TlsEnableableConfig" & {
		...
	}])])

	// A wrapper around `OwnedValuePath` that allows it to be used in
	// Vector config.
	// This requires a valid path to be used. If you want to allow
	// optional paths,
	// use [optional_path::OptionalValuePath].
	#: "core::option::Option<vector_lookup::lookup_v2::ConfigValuePath>": matchN(1, [null, #."vector_lookup::lookup_v2::ConfigValuePath"])

	// An optional path that deserializes an empty string to `None`.
	#: "core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>": matchN(1, [null, #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"])

	// An optional path that deserializes an empty string to `None`.
	#: "core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>": matchN(1, [null, #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"])

	// Timezone to use for any date specifiers in template strings.
	//
	// This can refer to any valid timezone as defined in the [TZ
	// database][tzdb], or "local" which refers to the system local
	// timezone. It will default to the [globally configured
	// timezone](https://vector.dev/docs/reference/configuration/global-options/#timezone).
	//
	// [tzdb]:
	// https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
	#: "core::option::Option<vrl::compiler::datetime::TimeZone>": matchN(1, [null, matchN(1, ["local", string])])

	// File position to use when reading a new file.
	#: "file_source::ReadFromConfig": matchN(1, ["beginning", "end"])

	// A span of time, in fractional seconds.
	#: "serde_with::DurationFractionalSeconds": <=9007199254740991.0 & >=-9007199254740991.0

	// A span of time, in whole milliseconds.
	#: "serde_with::DurationMilliSeconds": int & <=9007199254740991.0 & >=0.0

	// A span of time, in whole seconds.
	#: "serde_with::DurationSeconds": int & <=9007199254740991.0 & >=0.0

	// A file path.
	#: "stdlib::PathBuf": =~"(\\/.*|[a-zA-Z]:\\\\(?:([^<>:\"\\/\\\\|?*]*[^<>:\"\\/\\\\|?*.]\\\\|..\\\\)*([^<>:\"\\/\\\\|?*]*[^<>:\"\\/\\\\|?*.]\\\\?|..\\\\))?)"

	// An internet socket address, either IPv4 or IPv6.
	#: "stdlib::SocketAddr": string

	// AMQP connection options.
	#: "vector::amqp::AmqpConfig": {
		// URI for the AMQP server.
		//
		// The URI has the format of
		// `amqp://<user>:<password>@<host>:<port>/<vhost>?timeout=<seconds>`.
		//
		// The default vhost can be specified by using a value of `%2f`.
		//
		// To connect over TLS, a scheme of `amqps` can be specified
		// instead. For example,
		// `amqps://...`. Additional TLS settings, such as client
		// certificate verification, can be
		// configured under the `tls` section.
		connection_string!: string
		tls?:               #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration of the authentication strategy for interacting
	// with AWS services.
	#: "vector::aws::auth::AwsAuthentication": matchN(>=1, [{
		access_key_id!: #."vector_common::sensitive_string::SensitiveString"

		// The ARN of an [IAM role][iam_role] to assume.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role?: null | string

		// The optional unique external ID in conjunction with role to
		// assume.
		//
		// [external_id]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
		external_id?: null | string

		// The [AWS region][aws_region] to send STS requests to.
		//
		// If not set, this will default to the configured region
		// for the service itself.
		//
		// [aws_region]:
		// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
		region?:            null | string
		secret_access_key!: #."vector_common::sensitive_string::SensitiveString"
		...
	}, {
		// Path to the credentials file.
		credentials_file!: string

		// The credentials profile to use.
		//
		// Used to select AWS credentials from a provided credentials
		// file.
		profile?: string
		...
	}, {
		// The ARN of an [IAM role][iam_role] to assume.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role!: string

		// The optional unique external ID in conjunction with role to
		// assume.
		//
		// [external_id]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
		external_id?: null | string

		// Configuration for authenticating with AWS through IMDS.
		imds?: {
			connect_timeout_seconds?: #."serde_with::DurationSeconds"

			// Number of IMDS retries for fetching tokens and metadata.
			max_attempts?:         int & <=4294967295.0 & >=0.0
			read_timeout_seconds?: #."serde_with::DurationSeconds"
			...
		}

		// Timeout for assuming the role, in seconds.
		//
		// Relevant when the default credentials chain or `assume_role` is
		// used.
		load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

		// The [AWS region][aws_region] to send STS requests to.
		//
		// If not set, this defaults to the configured region
		// for the service itself.
		//
		// [aws_region]:
		// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
		region?: null | string
		...
	}, {
		// Configuration for authenticating with AWS through IMDS.
		imds?: {
			connect_timeout_seconds?: #."serde_with::DurationSeconds"

			// Number of IMDS retries for fetching tokens and metadata.
			max_attempts?:         int & <=4294967295.0 & >=0.0
			read_timeout_seconds?: #."serde_with::DurationSeconds"
			...
		}

		// Timeout for successfully loading any credentials, in seconds.
		//
		// Relevant when the default credentials chain or `assume_role` is
		// used.
		load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

		// The [AWS region][aws_region] to send STS requests to.
		//
		// If not set, this defaults to the configured region
		// for the service itself.
		//
		// [aws_region]:
		// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
		region?: null | string
		...
	}])

	// Configuration of the region/endpoint to use when interacting
	// with an AWS service.
	#: "vector::aws::region::RegionOrEndpoint": {
		// Custom endpoint for use with AWS-compatible services.
		endpoint?: null | string

		// The [AWS region][aws_region] of the target service.
		//
		// [aws_region]:
		// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
		region?: null | string
		...
	}

	// Configures how events are encoded into raw bytes.
	#: "vector::codecs::encoding::config::EncodingConfig": matchN(2, [matchN(1, [{
		// Apache Avro-specific encoder options.
		avro!: {
			// The Avro schema.
			schema!: string
			...
		}

		// Encodes an event as an [Apache Avro][apache_avro] message.
		//
		// [apache_avro]: https://avro.apache.org/
		codec!: "avro"
		...
	}, matchN(2, [{
		// The CEF Serializer Options.
		cef!: {
			// Unique identifier for each event type. Identifies the type of
			// event reported.
			// The value length must be less than or equal to 1023.
			device_event_class_id!: string

			// Identifies the product of a vendor.
			// The part of a unique device identifier. No two products can use
			// the same combination of device vendor and device product.
			// The value length must be less than or equal to 63.
			device_product!: string

			// Identifies the vendor of the product.
			// The part of a unique device identifier. No two products can use
			// the same combination of device vendor and device product.
			// The value length must be less than or equal to 63.
			device_vendor!: string

			// Identifies the version of the problem. In combination with
			// device product and vendor, it composes the unique id of the
			// device that sends messages.
			// The value length must be less than or equal to 31.
			device_version!: string

			// The collection of key-value pairs. Keys are the keys of the
			// extensions, and values are paths that point to the extension
			// values of a log event.
			// The event can have any number of key-value pairs in any order.
			extensions?: [string]: #."vector_lookup::lookup_v2::ConfigTargetPath"
			name!:     #."vector_lookup::lookup_v2::ConfigTargetPath"
			severity!: #."vector_lookup::lookup_v2::ConfigTargetPath"

			// CEF Version. Can be either 0 or 1.
			// Equals to "0" by default.
			version!: matchN(1, ["V0", "V1"])
			...
		}
		...
	}, {
		// Encodes an event as a CEF (Common Event Format) formatted
		// message.
		codec!: "cef"
		...
	}]), matchN(2, [#."codecs::encoding::format::csv::CsvSerializerConfig", {
		// Encodes an event as a CSV message.
		//
		// This codec must be configured with fields to encode.
		codec!: "csv"
		...
	}]) & {
		...
	}, {
		// Encodes an event as a [GELF][gelf] message.
		//
		// This codec is experimental for the following reason:
		//
		// The GELF specification is more strict than the actual Graylog
		// receiver.
		// Vector's encoder currently adheres more strictly to the GELF
		// spec, with
		// the exception that some characters such as `@` are allowed in
		// field names.
		//
		// Other GELF codecs such as Loki's, use a [Go
		// SDK][implementation] that is maintained
		// by Graylog, and is much more relaxed than the GELF spec.
		//
		// Going forward, Vector will use that [Go SDK][implementation] as
		// the reference implementation, which means
		// the codec may continue to relax the enforcement of
		// specification.
		//
		// [gelf]: https://docs.graylog.org/docs/gelf
		// [implementation]:
		// https://github.com/Graylog2/go-gelf/blob/v2/gelf/reader.go
		codec!: "gelf"
		...
	}, matchN(2, [#."codecs::encoding::format::json::JsonSerializerConfig", {
		// Encodes an event as [JSON][json].
		//
		// [json]: https://www.json.org/
		codec!: "json"
		...
	}]) & {
		...
	}, {
		// Encodes an event as a [logfmt][logfmt] message.
		//
		// [logfmt]: https://brandur.org/logfmt
		codec!: "logfmt"
		...
	}, {
		// Encodes an event in the [native Protocol Buffers
		// format][vector_native_protobuf].
		//
		// This codec is **[experimental][experimental]**.
		//
		// [vector_native_protobuf]:
		// https://github.com/vectordotdev/vector/blob/master/lib/vector-core/proto/event.proto
		// [experimental]:
		// https://vector.dev/highlights/2022-03-31-native-event-codecs
		codec!: "native"
		...
	}, {
		// Encodes an event in the [native JSON
		// format][vector_native_json].
		//
		// This codec is **[experimental][experimental]**.
		//
		// [vector_native_json]:
		// https://github.com/vectordotdev/vector/blob/master/lib/codecs/tests/data/native_encoding/schema.cue
		// [experimental]:
		// https://vector.dev/highlights/2022-03-31-native-event-codecs
		codec!: "native_json"
		...
	}, matchN(2, [{
		// Options for the Protobuf serializer.
		protobuf!: {
			desc_file!: #."stdlib::PathBuf"

			// The name of the message type to use for serializing.
			message_type!: string
			...
		}
		...
	}, {
		// Encodes an event as a [Protobuf][protobuf] message.
		//
		// [protobuf]: https://protobuf.dev/
		codec!: "protobuf"
		...
	}]), {
		// No encoding.
		//
		// This encoding uses the `message` field of a log event.
		//
		// Be careful if you are modifying your log events (for example,
		// by using a `remap`
		// transform) and removing the message field while doing
		// additional parsing on it, as this
		// could lead to the encoding emitting empty strings for the given
		// event.
		codec!: "raw_message"
		...
	}, matchN(2, [{
		metric_tag_values?: #."codecs::MetricTagValues"
		...
	}, {
		// Plain text encoding.
		//
		// This encoding uses the `message` field of a log event. For
		// metrics, it uses an
		// encoding that resembles the Prometheus export format.
		//
		// Be careful if you are modifying your log events (for example,
		// by using a `remap`
		// transform) and removing the message field while doing
		// additional parsing on it, as this
		// could lead to the encoding emitting empty strings for the given
		// event.
		codec!: "text"
		...
	}])]), {
		// List of fields that are excluded from the encoded event.
		except_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

		// List of fields that are included in the encoded event.
		only_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

		// Format used for timestamp fields.
		timestamp_format?: matchN(1, [null, matchN(1, ["unix", "rfc3339", "unix_ms", "unix_us", "unix_ns", "unix_float"])])
		...
	}])

	// Encoding configuration.
	#: "vector::codecs::encoding::config::EncodingConfigWithFraming": {
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"

		// Framing configuration.
		framing?: matchN(1, [null, matchN(1, [{
			// Event data is not delimited at all.
			method!: "bytes"
			...
		}, matchN(2, [{
			// Options for the character delimited encoder.
			character_delimited!: {
				// The ASCII (7-bit) character that delimits byte sequences.
				delimiter!: int & <=255.0 & >=0.0
				...
			}
			...
		}, {
			// Event data is delimited by a single ASCII (7-bit) character.
			method!: "character_delimited"
			...
		}]), matchN(2, [{
			length_delimited!: #."codecs::common::length_delimited::LengthDelimitedCoderOptions"
			...
		}, {
			// Event data is prefixed with its length in bytes.
			//
			// The prefix is a 32-bit unsigned integer, little endian.
			method!: "length_delimited"
			...
		}]), {
			// Event data is delimited by a newline (LF) character.
			method!: "newline_delimited"
			...
		}])])
		...
	}

	// Transformations to prepare an event for serialization.
	#: "vector::codecs::encoding::transformer::Transformer": {
		// List of fields that are excluded from the encoded event.
		except_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

		// List of fields that are included in the encoded event.
		only_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

		// Format used for timestamp fields.
		timestamp_format?: matchN(1, [null, matchN(1, ["unix", "rfc3339", "unix_ms", "unix_us", "unix_ns", "unix_float"])])
		...
	}

	// An event matching condition.
	//
	// Many methods exist for matching events, such as using a VRL
	// expression, a Datadog Search query string,
	// or hard-coded matchers like "must be a metric" or "fields A, B,
	// and C must match these constraints".
	//
	// As VRL is the most common way to apply conditions to events,
	// this type provides a shortcut to define VRL expressions
	// directly in the configuration by passing the VRL expression as
	// a string:
	//
	// ```toml
	// condition = '.message == "hooray"'
	// ```
	//
	// When other condition types are required, they can be specified
	// with an enum-style notation:
	//
	// ```toml
	// condition.type = 'datadog_search'
	// condition.source = 'NOT "foo"'
	// ```
	#: "vector::conditions::AnyCondition": matchN(1, [string, matchN(1, [{
		// Matches an event if it is a log.
		type!: "is_log"
		...
	}, {
		// Matches an event if it is a metric.
		type!: "is_metric"
		...
	}, {
		// Matches an event if it is a trace.
		type!: "is_trace"
		...
	}, matchN(2, [{
		// The runtime to use for executing VRL code.
		runtime?: string

		// The VRL boolean expression.
		source!: string
		...
	}, {
		// Matches an event with a [Vector Remap
		// Language](https://vector.dev/docs/reference/vrl) (VRL)
		// [boolean
		// expression](https://vector.dev/docs/reference/vrl#boolean-expressions).
		type!: "vrl"
		...
	}]), matchN(2, [{
		// The query string.
		source!: string
		...
	}, {
		// Matches an event with a [Datadog
		// Search](https://docs.datadoghq.com/logs/explorer/search_syntax/)
		// query.
		type!: "datadog_search"
		...
	}])])])

	// A unit test input.
	//
	// An input describes not only the type of event to insert, but
	// also which transform within the
	// configuration to insert it to.
	#: "vector::config::TestInput": {
		// The name of the transform to insert the input event to.
		insert_at!: string

		// The set of log fields to use when creating a log input event.
		//
		// Only relevant when `type` is `log`.
		log_fields?: null | {
			[string]: matchN(1, [string, int & <=9007199254740991.0 & >=-9007199254740991.0, <=9007199254740991.0 & >=-9007199254740991.0, bool])
		}

		// The metric to use as an input event.
		//
		// Only relevant when `type` is `metric`.
		metric?: matchN(1, [null, matchN(2, [matchN(2, [{
			// Tags for a metric series.
			tags?: matchN(1, [null, {
				[string]: matchN(1, ["Empty", {
					// A single tag value, either a bare tag or a value.
					Single!: matchN(1, [null, string])
					...
				}, {
					Set!: list.UniqueItems() & [...matchN(1, [null, string])]
					...
				}])
			}])
			...
		}, {
			// The name of the metric.
			//
			// This would typically be a name for the metric itself, unrelated
			// to where the metric
			// originates from. For example, if the metric represented the
			// amount of used system memory, it
			// may be called `memory.used`.
			name!: string

			// The namespace of the metric.
			//
			// Namespace represents a grouping for a metric where the name
			// itself may otherwise be too
			// generic. For example, while the name of a metric may be
			// `memory.used` for the amount of used
			// system memory, the namespace could differentiate that by being
			// `system` for the total amount
			// of used memory across the system, or `vector` for the amount of
			// used system memory specific
			// to Vector, and so on.
			namespace?: null | string
			...
		}]), matchN(3, [{
			kind!: #."vector_core::event::metric::MetricKind"
			...
		}, {
			// The interval, in milliseconds, of this metric.
			//
			// Intervals represent the time window over which this metric
			// applies, and is generally only
			// used for tracking rates (change over time) on counters.
			interval_ms?: null | int & <=4294967295.0 & >=1.0

			// The timestamp of when the metric was created.
			//
			// Metrics may sometimes have no timestamp, or have no meaningful
			// value if the metric is an
			// aggregation or transformed heavily enough from its original
			// form such that the original
			// timestamp would not represent a meaningful value.
			timestamp?: null | string
			...
		}, #."vector_core::event::metric::value::MetricValue" & {
			...
		}])])])

		// The vrl expression to generate the input event.
		//
		// Only relevant when `type` is `vrl`.
		source?: null | string

		// The type of the input event.
		//
		// Can be either `raw`, `vrl`, `log`, or `metric.
		type?: string

		// The raw string value to use as the input event.
		//
		// Use this only when the input event should be a raw event (i.e.
		// unprocessed/undecoded log
		// event) and when the input type is set to `raw`.
		value?: null | string
		...
	}

	// Extra graph configuration
	//
	// Configure output for component when generated with graph
	// command
	#: "vector::config::dot_graph::GraphConfig": {
		// Node attributes to add to this component's node in resulting
		// graph
		//
		// They are added to the node as provided
		node_attributes?: [string]: string
		...
	}

	// Fully resolved sink component.
	#: "vector::config::sink::SinkOuter<alloc::string::String>": matchN(2, [{
		// Configures the buffering behavior for this sink.
		//
		// More information about the individual buffer types, and buffer
		// behavior, can be found in the
		// [Buffering Model][buffering_model] section.
		//
		// [buffering_model]:
		// /docs/about/under-the-hood/architecture/buffering-model/
		buffer?: matchN(1, [matchN(1, [{
			// The maximum number of events allowed in the buffer.
			max_events?: int & <=9007199254740991.0 & >=1.0

			// Events are buffered in memory.
			//
			// This is more performant, but less durable. Data will be lost if
			// Vector is restarted
			// forcefully or crashes.
			type!: "memory"

			// Event handling behavior when a buffer is full.
			when_full?: matchN(1, ["block", "drop_newest", "overflow"])
			...
		}, {
			// The maximum size of the buffer on disk.
			//
			// Must be at least ~256 megabytes (268435488 bytes).
			max_size!: int & <=9007199254740991.0 & >=268435488.0

			// Events are buffered on disk.
			//
			// This is less performant, but more durable. Data that has been
			// synchronized to disk will not
			// be lost if Vector is restarted forcefully or crashes.
			//
			// Data is synchronized to disk every 500ms.
			type!: "disk"

			// Event handling behavior when a buffer is full.
			when_full?: matchN(1, ["block", "drop_newest", "overflow"])
			...
		}]), [...matchN(1, [{
			// The maximum number of events allowed in the buffer.
			max_events?: int & <=9007199254740991.0 & >=1.0

			// Events are buffered in memory.
			//
			// This is more performant, but less durable. Data will be lost if
			// Vector is restarted
			// forcefully or crashes.
			type!: "memory"

			// Event handling behavior when a buffer is full.
			when_full?: matchN(1, ["block", "drop_newest", "overflow"])
			...
		}, {
			// The maximum size of the buffer on disk.
			//
			// Must be at least ~256 megabytes (268435488 bytes).
			max_size!: int & <=9007199254740991.0 & >=268435488.0

			// Events are buffered on disk.
			//
			// This is less performant, but more durable. Data that has been
			// synchronized to disk will not
			// be lost if Vector is restarted forcefully or crashes.
			//
			// Data is synchronized to disk every 500ms.
			type!: "disk"

			// Event handling behavior when a buffer is full.
			when_full?: matchN(1, ["block", "drop_newest", "overflow"])
			...
		}])]])
		graph?: #."vector::config::dot_graph::GraphConfig"

		// Healthcheck configuration.
		healthcheck?: {
			// Whether or not to check the health of the sink when Vector
			// starts up.
			enabled?: bool
			uri?:     #."core::option::Option<vector::sinks::util::uri::UriSerde>"
			...
		}
		healthcheck_uri?: #."core::option::Option<vector::sinks::util::uri::UriSerde>"
		inputs!:          #."vector_common::id::Inputs<alloc::string::String>"
		proxy?:           #."vector_core::config::proxy::ProxyConfig"
		...
	}, #."vector::sinks::Sinks" & {
		...
	}])

	// Fully resolved source component.
	#: "vector::config::source::SourceOuter": matchN(2, [{
		graph?: #."vector::config::dot_graph::GraphConfig"
		proxy?: #."vector_core::config::proxy::ProxyConfig"
		...
	}, #."vector::sources::Sources" & {
		...
	}])

	// Fully resolved transform component.
	#: "vector::config::transform::TransformOuter<alloc::string::String>": matchN(2, [{
		graph?:  #."vector::config::dot_graph::GraphConfig"
		inputs!: #."vector_common::id::Inputs<alloc::string::String>"
		...
	}, #."vector::transforms::Transforms" & {
		...
	}])

	// Configuration for the `unit_test` sink.
	#: "vector::config::unit_test::unit_test_components::UnitTestSinkConfig": {
		// Name of the test that this sink is being used for.
		test_name!: string

		// List of names of the transform/branch associated with this
		// sink.
		transform_ids!: [...string]
		...
	}

	// Configuration for the `unit_test` source.
	#: "vector::config::unit_test::unit_test_components::UnitTestSourceConfig": {
		...
	}

	// Configuration for the `unit_test_stream` sink.
	#: "vector::config::unit_test::unit_test_components::UnitTestStreamSinkConfig": {
		...
	}

	// Configuration for the `unit_test_stream` source.
	#: "vector::config::unit_test::unit_test_components::UnitTestStreamSourceConfig": {
		...
	}

	// Configuration for the `file` enrichment table.
	#: "vector::enrichment_tables::file::FileConfig": {
		// File-specific settings.
		file!: {
			// File encoding configuration.
			encoding!: {
				// The delimiter used to separate fields in each row of the CSV
				// file.
				delimiter?: strings.MaxRunes(1) & strings.MinRunes(1)

				// Whether or not the file contains column headers.
				//
				// When set to `true`, the first row of the CSV file will be read
				// as the header row, and
				// the values will be used for the names of each column. This is
				// the default behavior.
				//
				// When set to `false`, columns are referred to by their numerical
				// index.
				include_headers?: bool

				// Decodes the file as a [CSV][csv] (comma-separated values) file.
				//
				// [csv]: https://wikipedia.org/wiki/Comma-separated_values
				type!: "csv"
				...
			}
			path!: #."stdlib::PathBuf"
			...
		}

		// Key/value pairs representing mapped log field names and types.
		//
		// This is used to coerce log fields from strings into their
		// proper types. The available types are listed in the `Types`
		// list below.
		//
		// Timestamp coercions need to be prefaced with `timestamp|`, for
		// example `"timestamp|%F"`. Timestamp specifiers can use either
		// of the following:
		//
		// 1. One of the built-in-formats listed in the `Timestamp
		// Formats` table below.
		// 2. The [time format specifiers][chrono_fmt] from Rust’s
		// `chrono` library.
		//
		// ### Types
		//
		// - **`bool`**
		// - **`string`**
		// - **`float`**
		// - **`integer`**
		// - **`date`**
		// - **`timestamp`** (see the table below for formats)
		//
		// ### Timestamp Formats
		//
		// | Format | Description | Example |
		// |----------------------|----------------------------------------------------------------------------------|----------------------------------|
		// | `%F %T` | `YYYY-MM-DD HH:MM:SS` | `2020-12-01 02:37:54` |
		// | `%v %T` | `DD-Mmm-YYYY HH:MM:SS` | `01-Dec-2020 02:37:54` |
		// | `%FT%T` | [ISO 8601][iso8601]/[RFC 3339][rfc3339], without
		// time zone | `2020-12-01T02:37:54` |
		// | `%FT%TZ` | [ISO 8601][iso8601]/[RFC 3339][rfc3339], UTC |
		// `2020-12-01T09:37:54Z` |
		// | `%+` | [ISO 8601][iso8601]/[RFC 3339][rfc3339], UTC, with
		// time zone | `2020-12-01T02:37:54-07:00` |
		// | `%a, %d %b %Y %T` | [RFC 822][rfc822]/[RFC 2822][rfc2822],
		// without time zone | `Tue, 01 Dec 2020 02:37:54` |
		// | `%a %b %e %T %Y` | [ctime][ctime] format | `Tue Dec 1
		// 02:37:54 2020` |
		// | `%s` | [UNIX timestamp][unix_ts] | `1606790274` |
		// | `%a %d %b %T %Y` | [date][date] command, without time zone |
		// `Tue 01 Dec 02:37:54 2020` |
		// | `%a %d %b %T %Z %Y` | [date][date] command, with time zone |
		// `Tue 01 Dec 02:37:54 PST 2020` |
		// | `%a %d %b %T %z %Y` | [date][date] command, with numeric time
		// zone | `Tue 01 Dec 02:37:54 -0700 2020` |
		// | `%a %d %b %T %#z %Y` | [date][date] command, with numeric
		// time zone (minutes can be missing or present) | `Tue 01 Dec
		// 02:37:54 -07 2020` |
		//
		// [date]: https://man7.org/linux/man-pages/man1/date.1.html
		// [ctime]: https://www.cplusplus.com/reference/ctime
		// [unix_ts]: https://en.wikipedia.org/wiki/Unix_time
		// [rfc822]: https://tools.ietf.org/html/rfc822#section-5
		// [rfc2822]: https://tools.ietf.org/html/rfc2822#section-3.3
		// [iso8601]: https://en.wikipedia.org/wiki/ISO_8601
		// [rfc3339]: https://tools.ietf.org/html/rfc3339
		// [chrono_fmt]:
		// https://docs.rs/chrono/latest/chrono/format/strftime/index.html#specifiers
		schema?: [string]: string
		...
	}

	// Configuration for the `geoip` enrichment table.
	#: "vector::enrichment_tables::geoip::GeoipConfig": {
		// The locale to use when querying the database.
		//
		// MaxMind includes localized versions of some of the fields
		// within their database, such as
		// country name. This setting can control which of those localized
		// versions are returned by the
		// transform.
		//
		// More information on which portions of the geolocation data are
		// localized, and what languages
		// are available, can be found [here][locale_docs].
		//
		// [locale_docs]:
		// https://support.maxmind.com/hc/en-us/articles/4414877149467-IP-Geolocation-Data#h_01FRRGRYTGZB29ERDBZCX3MR8Q
		locale?: string

		// Path to the [MaxMind GeoIP2][geoip2] or [GeoLite2 binary city
		// database file][geolite2]
		// (**GeoLite2-City.mmdb**).
		//
		// Other databases, such as the country database, are not
		// supported.
		// `mmdb` enrichment table can be used for other databases.
		//
		// [geoip2]: https://dev.maxmind.com/geoip/geoip2/downloadable
		// [geolite2]:
		// https://dev.maxmind.com/geoip/geoip2/geolite2/#Download_Access
		path!: string
		...
	}

	// Configuration for the `mmdb` enrichment table.
	#: "vector::enrichment_tables::mmdb::MmdbConfig": {
		// Path to the [MaxMind][maxmind] database
		//
		// [maxmind]: https://maxmind.com
		path!: string
		...
	}

	// Configuration of the authentication strategy for interacting
	// with GCP services.
	#: "vector::gcp::GcpAuthConfig": {
		api_key?: #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// Path to a [service account][gcp_service_account_credentials]
		// credentials JSON file.
		//
		// Either an API key or a path to a service account credentials
		// JSON file can be specified.
		//
		// If both are unset, the `GOOGLE_APPLICATION_CREDENTIALS`
		// environment variable is checked for a filename. If no
		// filename is named, an attempt is made to fetch an instance
		// service account for the compute instance the program is
		// running on. If this is not on a GCE instance, then you must
		// define it with an API key or service account
		// credentials JSON file.
		//
		// [gcp_service_account_credentials]:
		// https://cloud.google.com/docs/authentication/production#manually
		credentials_path?: null | string

		// Skip all authentication handling. For use with integration
		// tests only.
		skip_authentication?: bool
		...
	}

	// Configuration of HTTP server keepalive parameters.
	#: "vector::http::KeepaliveConfig": {
		// The factor by which to jitter the `max_connection_age_secs`
		// value.
		//
		// A value of 0.1 means that the actual duration will be between
		// 90% and 110% of the
		// specified maximum duration.
		max_connection_age_jitter_factor?: <=1.0 & >=0.0

		// The maximum amount of time a connection may exist before it is
		// closed by sending
		// a `Connection: close` header on the HTTP response. Set this to
		// a large value like
		// `100000000` to "disable" this feature
		//
		// Only applies to HTTP/0.9, HTTP/1.0, and HTTP/1.1 requests.
		//
		// A random jitter configured by
		// `max_connection_age_jitter_factor` is added
		// to the specified duration to spread out connection storms.
		max_connection_age_secs?: null | int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration of internal metrics for file-based components.
	#: "vector::internal_events::file::FileInternalMetricsConfig": {
		// Whether or not to include the "file" tag on the component's
		// corresponding internal metrics.
		//
		// This is useful for distinguishing between different files while
		// monitoring. However, the tag's
		// cardinality is unbounded.
		include_file_tag?: bool
		...
	}

	// Kafka authentication configuration.
	#: "vector::kafka::KafkaAuthConfig": {
		// Configuration for SASL authentication when interacting with
		// Kafka.
		sasl?: matchN(1, [null, {
			// Enables SASL authentication.
			//
			// Only `PLAIN`- and `SCRAM`-based mechanisms are supported when
			// configuring SASL authentication using `sasl.*`. For
			// other mechanisms, `librdkafka_options.*` must be used directly
			// to configure other `librdkafka`-specific values.
			// If using `sasl.kerberos.*` as an example, where `*` is
			// `service.name`, `principal`, `kinit.md`, etc., then
			// `librdkafka_options.*` as a result becomes
			// `librdkafka_options.sasl.kerberos.service.name`,
			// `librdkafka_options.sasl.kerberos.principal`, etc.
			//
			// See the [librdkafka
			// documentation](https://github.com/edenhill/librdkafka/blob/master/CONFIGURATION.md)
			// for details.
			//
			// SASL authentication is not supported on Windows.
			enabled?: null | bool

			// The SASL mechanism to use.
			mechanism?: null | string
			password?:  #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

			// The SASL username.
			username?: null | string
			...
		}])
		tls?: #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `http` provider.
	#: "vector::providers::http::HttpConfig": matchN(2, [{
		// How often to poll the provider, in seconds.
		poll_interval_secs?: int & <=9007199254740991.0 & >=0.0
		proxy?:              #."vector_core::config::proxy::ProxyConfig"

		// Request settings.
		request?: {
			// HTTP headers to add to the request.
			headers?: [string]: string
			...
		}

		// URL for the HTTP provider.
		url?: null | net.AbsURL
		...
	}, #."vector_core::tls::settings::TlsConfig" & {
		...
	}])

	// Configuration for the `aws_secrets_manager` secrets backend.
	#: "vector::secrets::aws_secrets_manager::AwsSecretsManagerBackend": matchN(2, [{
		auth?: #."vector::aws::auth::AwsAuthentication"

		// ID of the secret to resolve.
		secret_id!: string
		tls?:       #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Configuration for the `directory` secrets backend.
	#: "vector::secrets::directory::DirectoryBackend": {
		path!: #."stdlib::PathBuf"

		// Remove trailing whitespace from file contents.
		remove_trailing_whitespace?: bool
		...
	}

	// Configuration for the `exec` secrets backend.
	#: "vector::secrets::exec::ExecBackend": {
		// Command arguments to execute.
		//
		// The path to the script or binary must be the first argument.
		command!: [...string]

		// The timeout, in seconds, to wait for the command to complete.
		timeout?: int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration for the `file` secrets backend.
	#: "vector::secrets::file::FileBackend": {
		path!: #."stdlib::PathBuf"
		...
	}

	// Configuration for the `test` secrets backend.
	#: "vector::secrets::test::TestBackend": {
		// Fixed value to replace all secrets with.
		replacement!: string
		...
	}

	// Configurable sinks in Vector.
	#: "vector::sinks::Sinks": matchN(1, [matchN(2, [#."vector::sinks::amqp::config::AmqpSinkConfig", {
		// Send events to AMQP 0.9.1 compatible brokers like RabbitMQ.
		type!: "amqp"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::appsignal::config::AppsignalConfig", {
		// Deliver log and metric event data to AppSignal.
		type!: "appsignal"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_cloudwatch_logs::config::CloudwatchLogsSinkConfig", {
		// Publish log events to AWS CloudWatch Logs.
		type!: "aws_cloudwatch_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_cloudwatch_metrics::CloudWatchMetricsSinkConfig", {
		// Publish metric events to AWS CloudWatch Metrics.
		type!: "aws_cloudwatch_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_kinesis::firehose::config::KinesisFirehoseSinkConfig", {
		// Publish logs to AWS Kinesis Data Firehose topics.
		type!: "aws_kinesis_firehose"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_kinesis::streams::config::KinesisStreamsSinkConfig", {
		// Publish logs to AWS Kinesis Streams topics.
		type!: "aws_kinesis_streams"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_s3::config::S3SinkConfig", {
		// Store observability events in the AWS S3 object storage system.
		type!: "aws_s3"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_s_s::sns::config::SnsSinkConfig", {
		// Publish observability events to AWS Simple Notification Service
		// topics.
		type!: "aws_sns"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::aws_s_s::sqs::config::SqsSinkConfig", {
		// Publish observability events to AWS Simple Queue Service
		// topics.
		type!: "aws_sqs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::axiom::AxiomConfig", {
		// Deliver log events to Axiom.
		type!: "axiom"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::azure_blob::config::AzureBlobSinkConfig", {
		// Store your observability data in Azure Blob Storage.
		type!: "azure_blob"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::azure_monitor_logs::config::AzureMonitorLogsConfig", {
		// Publish log events to the Azure Monitor Logs service.
		type!: "azure_monitor_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::blackhole::config::BlackholeConfig", {
		// Send observability events nowhere, which can be useful for
		// debugging purposes.
		type!: "blackhole"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::clickhouse::config::ClickhouseConfig", {
		// Deliver log data to a ClickHouse database.
		type!: "clickhouse"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::console::config::ConsoleSinkConfig", {
		// Display observability events in the console, which can be
		// useful for debugging purposes.
		type!: "console"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::databend::config::DatabendConfig", {
		// Deliver log data to a Databend database.
		type!: "databend"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::datadog::events::config::DatadogEventsConfig", {
		// Publish observability events to the Datadog Events API.
		type!: "datadog_events"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::datadog::logs::config::DatadogLogsConfig", {
		// Publish log events to Datadog.
		type!: "datadog_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::datadog::metrics::config::DatadogMetricsConfig", {
		// Publish metric events to Datadog.
		type!: "datadog_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::datadog::traces::config::DatadogTracesConfig", {
		// Publish trace events to Datadog.
		type!: "datadog_traces"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::elasticsearch::config::ElasticsearchConfig", {
		// Index observability events in Elasticsearch.
		type!: "elasticsearch"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::file::FileSinkConfig", {
		// Output observability events into files.
		type!: "file"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::gcp_chronicle::chronicle_unstructured::ChronicleUnstructuredConfig", {
		// Store unstructured log events in Google Chronicle.
		type!: "gcp_chronicle_unstructured"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::gcp::cloud_storage::GcsSinkConfig", {
		// Store observability events in GCP Cloud Storage.
		type!: "gcp_cloud_storage"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::gcp::pubsub::PubsubConfig", {
		// Publish observability events to GCP's Pub/Sub messaging system.
		type!: "gcp_pubsub"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::gcp::stackdriver::logs::config::StackdriverConfig", {
		// Deliver logs to GCP's Cloud Operations suite.
		type!: "gcp_stackdriver_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::gcp::stackdriver::metrics::config::StackdriverConfig", {
		// Deliver metrics to GCP's Cloud Monitoring system.
		type!: "gcp_stackdriver_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::greptimedb::metrics::config::GreptimeDBConfig", {
		// Ingest metrics data into GreptimeDB.
		type!: "greptimedb"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::greptimedb::logs::config::GreptimeDBLogsConfig", {
		// Ingest logs data into GreptimeDB.
		type!: "greptimedb_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::greptimedb::metrics::config::GreptimeDBMetricsConfig", {
		// Ingest metrics data into GreptimeDB.
		type!: "greptimedb_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::honeycomb::config::HoneycombConfig", {
		// Deliver log events to Honeycomb.
		type!: "honeycomb"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::http::config::HttpSinkConfig", {
		// Deliver observability event data to an HTTP server.
		type!: "http"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::humio::logs::HumioLogsConfig", {
		// Deliver log event data to Humio.
		type!: "humio_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::humio::metrics::HumioMetricsConfig", {
		// Deliver metric event data to Humio.
		type!: "humio_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::influxdb::logs::InfluxDbLogsConfig", {
		// Deliver log event data to InfluxDB.
		type!: "influxdb_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::influxdb::metrics::InfluxDbConfig", {
		// Deliver metric event data to InfluxDB.
		type!: "influxdb_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::kafka::config::KafkaSinkConfig", {
		// Publish observability event data to Apache Kafka topics.
		type!: "kafka"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::mezmo::LogdnaConfig", {
		// Deliver log event data to LogDNA.
		type!: "logdna"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::loki::config::LokiConfig", {
		// Deliver log event data to the Loki aggregation system.
		type!: "loki"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::mezmo::MezmoConfig", {
		// Deliver log event data to Mezmo.
		type!: "mezmo"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::mqtt::config::MqttSinkConfig", {
		// This component is missing a description.
		type!: "mqtt"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::nats::config::NatsSinkConfig", {
		// Publish observability data to subjects on the NATS messaging
		// system.
		type!: "nats"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::new_relic::config::NewRelicConfig", {
		// Deliver events to New Relic.
		type!: "new_relic"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::opentelemetry::OpenTelemetryConfig", {
		// Deliver OTLP data over HTTP.
		type!: "opentelemetry"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::papertrail::PapertrailConfig", {
		// Deliver log events to Papertrail from SolarWinds.
		type!: "papertrail"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::prometheus::exporter::PrometheusExporterConfig", {
		// Expose metric events on a Prometheus compatible endpoint.
		type!: "prometheus_exporter"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::prometheus::remote_write::config::RemoteWriteConfig", {
		// Deliver metric data to a Prometheus remote write endpoint.
		type!: "prometheus_remote_write"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::pulsar::config::PulsarSinkConfig", {
		// Publish observability events to Apache Pulsar topics.
		type!: "pulsar"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::redis::config::RedisSinkConfig", {
		// Publish observability data to Redis.
		type!: "redis"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::sematext::logs::SematextLogsConfig", {
		// Publish log events to Sematext.
		type!: "sematext_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::sematext::metrics::SematextMetricsConfig", {
		// Publish metric events to Sematext.
		type!: "sematext_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::socket::SocketSinkConfig", {
		// Deliver logs to a remote socket endpoint.
		type!: "socket"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::splunk_hec::logs::config::HecLogsSinkConfig", {
		// Deliver log data to Splunk's HTTP Event Collector.
		type!: "splunk_hec_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::splunk_hec::metrics::config::HecMetricsSinkConfig", {
		// Deliver metric data to Splunk's HTTP Event Collector.
		type!: "splunk_hec_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::statsd::config::StatsdSinkConfig", {
		// Deliver metric data to a StatsD aggregator.
		type!: "statsd"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::config::unit_test::unit_test_components::UnitTestSinkConfig", {
		// Unit test.
		type!: "unit_test"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::config::unit_test::unit_test_components::UnitTestStreamSinkConfig", {
		// Unit test stream.
		type!: "unit_test_stream"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::vector::config::VectorConfig", {
		// Relay observability data to a Vector instance.
		type!: "vector"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::webhdfs::config::WebHdfsConfig", {
		// WebHDFS.
		type!: "webhdfs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sinks::websocket::config::WebSocketSinkConfig", {
		// Deliver observability event data to a websocket listener.
		type!: "websocket"
		...
	}]) & {
		...
	}])

	// Configuration for the `amqp` sink.
	//
	// Supports AMQP version 0.9.1
	#: "vector::sinks::amqp::config::AmqpSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		encoding!:         #."vector::codecs::encoding::config::EncodingConfig"
		exchange!:         #."vector::template::Template"

		// Configure the AMQP message properties.
		//
		// AMQP message properties.
		properties?: matchN(1, [null, {
			// Content-Encoding for the AMQP messages.
			content_encoding?: null | string

			// Content-Type for the AMQP messages.
			content_type?: null | string

			// Expiration for AMQP messages (in milliseconds)
			expiration_ms?: null | int & <=9007199254740991.0 & >=0.0
			...
		}])
		routing_key?: #."core::option::Option<vector::template::Template>"
		...
	}, #."vector::amqp::AmqpConfig" & {
		...
	}])

	// Configuration for the `appsignal` sink.
	#: "vector::sinks::appsignal::config::AppsignalConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"
		encoding?:    #."vector::codecs::encoding::transformer::Transformer"

		// The URI for the AppSignal API to send data to.
		endpoint?:     net.AbsURL
		push_api_key!: #."vector_common::sensitive_string::SensitiveString"
		request?:      #."vector::sinks::util::service::TowerRequestConfig"
		tls?:          #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `aws_cloudwatch_logs` sink.
	#: "vector::sinks::aws_cloudwatch_logs::config::CloudwatchLogsSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The ARN of an [IAM role][iam_role] to assume at startup.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role?: null | string
		auth?:        #."vector::aws::auth::AwsAuthentication"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// Dynamically create a [log group][log_group] if it does not
		// already exist.
		//
		// This ignores `create_missing_stream` directly after creating
		// the group and creates
		// the first stream.
		//
		// [log_group]:
		// https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Working-with-log-groups-and-streams.html
		create_missing_group?: bool

		// Dynamically create a [log stream][log_stream] if it does not
		// already exist.
		//
		// [log_stream]:
		// https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Working-with-log-groups-and-streams.html
		create_missing_stream?: bool
		encoding!:              #."vector::codecs::encoding::config::EncodingConfig"
		group_name!:            #."vector::template::Template"
		request?:               #."vector::sinks::util::http::RequestConfig"

		// Retention policy configuration for AWS CloudWatch Log Group
		retention?: {
			// If retention is enabled, the number of days to retain logs for.
			days?: int & <=4294967295.0 & >=0.0

			// Whether or not to set a retention policy when creating a new
			// Log Group.
			enabled?: bool
			...
		}
		stream_name!: #."vector::template::Template"
		tls?:         #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Configuration for the `aws_cloudwatch_metrics` sink.
	#: "vector::sinks::aws_cloudwatch_metrics::CloudWatchMetricsSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The ARN of an [IAM role][iam_role] to assume at startup.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role?: null | string
		auth?:        #."vector::aws::auth::AwsAuthentication"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// The default [namespace][namespace] to use for metrics that do
		// not have one.
		//
		// Metrics with the same name can only be differentiated by their
		// namespace, and not all
		// metrics have their own namespace.
		//
		// [namespace]:
		// https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#Namespace
		default_namespace!: string

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}
		tls?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Base configuration for the `aws_kinesis_` sinks.
	// The actual specific sink configuration types should either wrap
	// this in a newtype wrapper,
	// or should extend it in a new struct with `serde(flatten)`.
	#: "vector::sinks::aws_kinesis::config::KinesisSinkBaseConfig": matchN(2, [{
		acknowledgements?:    #."vector_core::config::AcknowledgementsConfig"
		auth?:                #."vector::aws::auth::AwsAuthentication"
		compression?:         #."vector::sinks::util::buffer::compression::Compression"
		encoding!:            #."vector::codecs::encoding::config::EncodingConfig"
		partition_key_field?: #."core::option::Option<vector_lookup::lookup_v2::ConfigValuePath>"
		request?:             #."vector::sinks::util::service::TowerRequestConfig"

		// Whether or not to retry successful requests containing partial
		// failures.
		request_retry_partial?: bool

		// The [stream name][stream_name] of the target Kinesis Firehose
		// delivery stream.
		//
		// [stream_name]:
		// https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Working-with-log-groups-and-streams.html
		stream_name!: string
		tls?:         #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Configuration for the `aws_kinesis_firehose` sink.
	#: "vector::sinks::aws_kinesis::firehose::config::KinesisFirehoseSinkConfig": matchN(2, [{
		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, #."vector::sinks::aws_kinesis::config::KinesisSinkBaseConfig" & {
		...
	}])

	// Configuration for the `aws_kinesis_streams` sink.
	#: "vector::sinks::aws_kinesis::streams::config::KinesisStreamsSinkConfig": matchN(2, [{
		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, #."vector::sinks::aws_kinesis::config::KinesisSinkBaseConfig" & {
		...
	}])

	// Configuration for the `aws_s3` sink.
	#: "vector::sinks::aws_s3::config::S3SinkConfig": matchN(4, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."vector::aws::auth::AwsAuthentication"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::BulkSizeBasedDefaultBatchSettings>"

		// The S3 bucket name.
		//
		// This must not include a leading `s3://` or a trailing `/`.
		bucket!:      string
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// Whether or not to append a UUID v4 token to the end of the
		// object key.
		//
		// The UUID is appended to the timestamp portion of the object
		// key, such that if the object key
		// generated is `date=2022-07-18/1658176486`, setting this field
		// to `true` results
		// in an object key that looks like
		// `date=2022-07-18/1658176486-30f6652c-71da-4f9f-800d-a1189c47c547`.
		//
		// This ensures there are no name collisions, and can be useful in
		// high-volume workloads where
		// object keys must be unique.
		filename_append_uuid?: bool

		// The filename extension to use in the object key.
		//
		// This overrides setting the extension based on the configured
		// `compression`.
		filename_extension?: null | string

		// The timestamp format for the time component of the object key.
		//
		// By default, object keys are appended with a timestamp that
		// reflects when the objects are
		// sent to S3, such that the resulting object key is functionally
		// equivalent to joining the key
		// prefix with the formatted timestamp, such as
		// `date=2022-07-18/1658176486`.
		//
		// This would represent a `key_prefix` set to `date=%F/` and the
		// timestamp of Mon Jul 18 2022
		// 20:34:44 GMT+0000, with the `filename_time_format` being set to
		// `%s`, which renders
		// timestamps in seconds since the Unix epoch.
		//
		// Supports the common [`strftime`][chrono_strftime_specifiers]
		// specifiers found in most
		// languages.
		//
		// When set to an empty string, no timestamp is appended to the
		// key prefix.
		//
		// [chrono_strftime_specifiers]:
		// https://docs.rs/chrono/latest/chrono/format/strftime/index.html#specifiers
		filename_time_format?: string

		// Specifies which addressing style to use.
		//
		// This controls if the bucket name is in the hostname or part of
		// the URL.
		force_path_style?: bool

		// A prefix to apply to all object keys.
		//
		// Prefixes are useful for partitioning objects, such as by
		// creating an object key that
		// stores objects under a particular directory. If using a prefix
		// for this purpose, it must end
		// in `/` to act as a directory path. A trailing `/` is **not**
		// automatically added.
		key_prefix?: string
		request?:    #."vector::sinks::util::service::TowerRequestConfig"
		timezone?:   #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		tls?:        #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, {
		// Canned ACL to apply to the created objects.
		//
		// For more information, see [Canned ACL][canned_acl].
		//
		// [canned_acl]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl
		acl?: matchN(1, [null, matchN(1, ["private", "public-read", "public-read-write", "aws-exec-read", "authenticated-read", "bucket-owner-read", "bucket-owner-full-control", "log-delivery-write"])])

		// Overrides what content encoding has been applied to the object.
		//
		// Directly comparable to the `Content-Encoding` HTTP header.
		//
		// If not specified, the compression scheme used dictates this
		// value.
		content_encoding?: null | string

		// Overrides the MIME type of the object.
		//
		// Directly comparable to the `Content-Type` HTTP header.
		//
		// If not specified, the compression scheme used dictates this
		// value.
		// When `compression` is set to `none`, the value `text/x-log` is
		// used.
		content_type?: null | string

		// Grants `READ`, `READ_ACP`, and `WRITE_ACP` permissions on the
		// created objects to the named [grantee].
		//
		// This allows the grantee to read the created objects and their
		// metadata, as well as read and
		// modify the ACL on the created objects.
		//
		// [grantee]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#specifying-grantee
		grant_full_control?: null | string

		// Grants `READ` permissions on the created objects to the named
		// [grantee].
		//
		// This allows the grantee to read the created objects and their
		// metadata.
		//
		// [grantee]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#specifying-grantee
		grant_read?: null | string

		// Grants `READ_ACP` permissions on the created objects to the
		// named [grantee].
		//
		// This allows the grantee to read the ACL on the created objects.
		//
		// [grantee]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#specifying-grantee
		grant_read_acp?: null | string

		// Grants `WRITE_ACP` permissions on the created objects to the
		// named [grantee].
		//
		// This allows the grantee to modify the ACL on the created
		// objects.
		//
		// [grantee]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#specifying-grantee
		grant_write_acp?: null | string

		// AWS S3 Server-Side Encryption algorithms.
		//
		// The Server-side Encryption algorithm used when storing these
		// objects.
		server_side_encryption?: matchN(1, [null, matchN(1, ["AES256", "aws:kms"])])

		// Specifies the ID of the AWS Key Management Service (AWS KMS)
		// symmetrical customer managed
		// customer master key (CMK) that is used for the created objects.
		//
		// Only applies when `server_side_encryption` is configured to use
		// KMS.
		//
		// If not specified, Amazon S3 uses the AWS managed CMK in AWS to
		// protect the data.
		ssekms_key_id?: null | string

		// The storage class for the created objects.
		//
		// See the [S3 Storage Classes][s3_storage_classes] for more
		// details.
		//
		// [s3_storage_classes]:
		// https://docs.aws.amazon.com/AmazonS3/latest/dev/storage-class-intro.html
		storage_class?: matchN(1, ["STANDARD", "REDUCED_REDUNDANCY", "INTELLIGENT_TIERING", "STANDARD_IA", "EXPRESS_ONEZONE", "ONEZONE_IA", "GLACIER", "GLACIER_IR", "DEEP_ARCHIVE"])

		// The tag-set for the object.
		tags?: null | {
			[string]: string
		}
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Base Configuration `aws_s_s` for sns and sqs sink.
	#: "vector::sinks::aws_s_s::config::BaseSSSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The ARN of an [IAM role][iam_role] to assume at startup.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role?: null | string
		auth?:        #."vector::aws::auth::AwsAuthentication"
		encoding!:    #."vector::codecs::encoding::config::EncodingConfig"

		// The message deduplication ID value to allow AWS to identify
		// duplicate messages.
		//
		// This value is a template which should result in a unique string
		// for each event. See the [AWS
		// documentation][deduplication_id_docs] for more about how AWS
		// does message deduplication.
		//
		// [deduplication_id_docs]:
		// https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/using-messagededuplicationid-property.html
		message_deduplication_id?: null | string

		// The tag that specifies that a message belongs to a specific
		// message group.
		//
		// Can be applied only to FIFO queues.
		message_group_id?: null | string
		request?:          #."vector::sinks::util::service::TowerRequestConfig"
		tls?:              #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `aws_sns` sink.
	#: "vector::sinks::aws_s_s::sns::config::SnsSinkConfig": matchN(3, [{
		// The ARN of the Amazon SNS topic to which messages are sent.
		topic_arn!: net.AbsURL
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}, #."vector::sinks::aws_s_s::config::BaseSSSinkConfig" & {
		...
	}])

	// Configuration for the `aws_sqs` sink.
	#: "vector::sinks::aws_s_s::sqs::config::SqsSinkConfig": matchN(3, [{
		// The URL of the Amazon SQS queue to which messages are sent.
		queue_url!: net.AbsURL
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}, #."vector::sinks::aws_s_s::config::BaseSSSinkConfig" & {
		...
	}])

	// Configuration for the `axiom` sink.
	#: "vector::sinks::axiom::AxiomConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"

		// The Axiom dataset to write to.
		dataset!: string

		// The Axiom organization ID.
		//
		// Only required when using personal tokens.
		org_id?:  null | string
		request?: #."vector::sinks::util::http::RequestConfig"
		tls?:     #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		token!:   #."vector_common::sensitive_string::SensitiveString"

		// URI of the Axiom endpoint to send data to.
		//
		// Only required if not using Axiom Cloud.
		url?: null | net.AbsURL
		...
	}

	// Configuration for the `azure_blob` sink.
	#: "vector::sinks::azure_blob::config::AzureBlobSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::BulkSizeBasedDefaultBatchSettings>"

		// Whether or not to append a UUID v4 token to the end of the blob
		// key.
		//
		// The UUID is appended to the timestamp portion of the object
		// key, such that if the blob key
		// generated is `date=2022-07-18/1658176486`, setting this field
		// to `true` results
		// in an blob key that looks like
		// `date=2022-07-18/1658176486-30f6652c-71da-4f9f-800d-a1189c47c547`.
		//
		// This ensures there are no name collisions, and can be useful in
		// high-volume workloads where
		// blob keys must be unique.
		blob_append_uuid?: null | bool
		blob_prefix?:      #."vector::template::Template"

		// The timestamp format for the time component of the blob key.
		//
		// By default, blob keys are appended with a timestamp that
		// reflects when the blob are sent to
		// Azure Blob Storage, such that the resulting blob key is
		// functionally equivalent to joining
		// the blob prefix with the formatted timestamp, such as
		// `date=2022-07-18/1658176486`.
		//
		// This would represent a `blob_prefix` set to `date=%F/` and the
		// timestamp of Mon Jul 18 2022
		// 20:34:44 GMT+0000, with the `filename_time_format` being set to
		// `%s`, which renders
		// timestamps in seconds since the Unix epoch.
		//
		// Supports the common [`strftime`][chrono_strftime_specifiers]
		// specifiers found in most
		// languages.
		//
		// When set to an empty string, no timestamp is appended to the
		// blob prefix.
		//
		// [chrono_strftime_specifiers]:
		// https://docs.rs/chrono/latest/chrono/format/strftime/index.html#specifiers
		blob_time_format?:  null | string
		compression?:       #."vector::sinks::util::buffer::compression::Compression"
		connection_string?: #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// The Azure Blob Storage Account container name.
		container_name!: string

		// The Azure Blob Storage Endpoint URL.
		//
		// This is used to override the default blob storage endpoint URL
		// in cases where you are using
		// credentials read from the environment/managed identities or
		// access tokens without using an
		// explicit connection_string (which already explicitly supports
		// overriding the blob endpoint
		// URL).
		//
		// This may only be used with `storage_account` and is ignored
		// when used with
		// `connection_string`.
		endpoint?: null | string

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}

		// The Azure Blob Storage Account name.
		//
		// Attempts to load credentials for the account in the following
		// ways, in order:
		//
		// - read from environment variables ([more
		// information][env_cred_docs])
		// - looks for a [Managed Identity][managed_ident_docs]
		// - uses the `az` CLI tool to get an access token ([more
		// information][az_cli_docs])
		//
		// Either `connection_string`, or this field, must be specified.
		//
		// [env_cred_docs]:
		// https://docs.rs/azure_identity/latest/azure_identity/struct.EnvironmentCredential.html
		// [managed_ident_docs]:
		// https://docs.microsoft.com/en-us/azure/active-directory/managed-identities-azure-resources/overview
		// [az_cli_docs]:
		// https://docs.microsoft.com/en-us/cli/azure/account?view=azure-cli-latest#az-account-get-access-token
		storage_account?: null | string
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Configuration for the `azure_monitor_logs` sink.
	#: "vector::sinks::azure_monitor_logs::config::AzureMonitorLogsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The [Resource ID][resource_id] of the Azure resource the data
		// should be associated with.
		//
		// [resource_id]:
		// https://docs.microsoft.com/en-us/azure/azure-monitor/platform/data-collector-api#request-headers
		azure_resource_id?: null | string
		batch?:             #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"

		// The [unique identifier][uniq_id] for the Log Analytics
		// workspace.
		//
		// [uniq_id]:
		// https://docs.microsoft.com/en-us/azure/azure-monitor/platform/data-collector-api#request-uri-parameters
		customer_id!: string
		encoding?:    #."vector::codecs::encoding::transformer::Transformer"

		// [Alternative host][alt_host] for dedicated Azure regions.
		//
		// [alt_host]:
		// https://docs.azure.cn/en-us/articles/guidance/developerdifferences#check-endpoints-in-azure
		host?: string

		// The [record type][record_type] of the data that is being
		// submitted.
		//
		// Can only contain letters, numbers, and underscores (_), and may
		// not exceed 100 characters.
		//
		// [record_type]:
		// https://docs.microsoft.com/en-us/azure/azure-monitor/platform/data-collector-api#request-headers
		log_type!:           =~"[a-zA-Z0-9_]{1,100}"
		request?:            #."vector::sinks::util::service::TowerRequestConfig"
		shared_key!:         #."vector_common::sensitive_string::SensitiveString"
		time_generated_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"
		tls?:                #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `blackhole` sink.
	#: "vector::sinks::blackhole::config::BlackholeConfig": {
		acknowledgements?:    #."vector_core::config::AcknowledgementsConfig"
		print_interval_secs?: #."serde_with::DurationSeconds"

		// The number of events, per second, that the sink is allowed to
		// consume.
		//
		// By default, there is no limit.
		rate?: null | int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration for the `clickhouse` sink.
	#: "vector::sinks::clickhouse::config::ClickhouseConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::http::Auth>"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"
		database?:         #."core::option::Option<vector::template::Template>"

		// Sets `date_time_input_format` to `best_effort`, allowing
		// ClickHouse to properly parse RFC3339/ISO 8601.
		date_time_best_effort?: bool
		encoding?:              #."vector::codecs::encoding::transformer::Transformer"
		endpoint!:              #."vector::sinks::util::uri::UriSerde"

		// Data format.
		//
		// The format to parse input data.
		format?: matchN(1, ["json_each_row", "json_as_object", "json_as_string"])

		// Sets `insert_distributed_one_random_shard`, allowing ClickHouse
		// to insert data into a random shard when using Distributed
		// Table Engine.
		insert_random_shard?: bool
		request?:             #."vector::sinks::util::service::TowerRequestConfig"

		// Sets `input_format_skip_unknown_fields`, allowing ClickHouse to
		// discard fields not present in the table schema.
		//
		// If left unspecified, use the default provided by the
		// `ClickHouse` server.
		skip_unknown_fields?: null | bool
		table!:               #."vector::template::Template"
		tls?:                 #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `console` sink.
	#: "vector::sinks::console::config::ConsoleSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The [standard stream][standard_streams] to write to.
		//
		// [standard_streams]:
		// https://en.wikipedia.org/wiki/Standard_streams
		target?: matchN(1, ["stdout", "stderr"])
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Configuration for the `databend` sink.
	#: "vector::sinks::databend::config::DatabendConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::http::Auth>"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"

		// Compression configuration.
		compression?: matchN(1, ["none", "gzip"])

		// The database that contains the table that data is inserted
		// into. Overrides the database in DSN.
		database?: null | string

		// Configures how events are encoded into raw bytes.
		encoding?: matchN(2, [matchN(1, [matchN(2, [#."codecs::encoding::format::csv::CsvSerializerConfig", {
			// Encodes an event as a CSV message.
			//
			// This codec must be configured with fields to encode.
			codec!: "csv"
			...
		}]) & {
			...
		}, matchN(2, [#."codecs::encoding::format::json::JsonSerializerConfig", {
			// Encodes an event as [JSON][json].
			//
			// [json]: https://www.json.org/
			codec!: "json"
			...
		}]) & {
			...
		}]), {
			// List of fields that are excluded from the encoded event.
			except_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

			// List of fields that are included in the encoded event.
			only_fields?: null | [...#."vector_lookup::lookup_v2::ConfigValuePath"]

			// Format used for timestamp fields.
			timestamp_format?: matchN(1, [null, matchN(1, ["unix", "rfc3339", "unix_ms", "unix_us", "unix_ns", "unix_float"])])
			...
		}])
		endpoint!: #."vector::sinks::util::uri::UriSerde"

		// Defines how missing fields are handled for NDJson.
		// Refer to
		// https://docs.databend.com/sql/sql-reference/file-format-options#null_field_as
		missing_field_as?: matchN(1, ["ERROR", "NULL", "FIELD_DEFAULT", "TYPE_DEFAULT"])
		request?: #."vector::sinks::util::service::TowerRequestConfig"

		// The table that data is inserted into.
		table!: string
		tls?:   #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Shared configuration for Datadog sinks.
	// Contains the maximum set of common settings that applies to all
	// DD sink components.
	#: "vector::sinks::datadog::LocalDatadogCommonConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		default_api_key?:  #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// The endpoint to send observability data to.
		//
		// The endpoint must contain an HTTP scheme, and may specify a
		// hostname or IP
		// address and port. The API path should NOT be specified as this
		// is handled by
		// the sink.
		//
		// If set, overrides the `site` option.
		endpoint?: null | string

		// The Datadog [site][dd_site] to send observability data to.
		//
		// This value can also be set by specifying the `DD_SITE`
		// environment variable.
		// The value specified here takes precedence over the environment
		// variable.
		//
		// If not specified by the environment variable, a default value
		// of
		// `datadoghq.com` is taken.
		//
		// [dd_site]: https://docs.datadoghq.com/getting_started/site
		site?: null | string
		tls?:  #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `datadog_events` sink.
	#: "vector::sinks::datadog::events::config::DatadogEventsConfig": matchN(2, [{
		request?: #."vector::sinks::util::service::TowerRequestConfig"
		...
	}, #."vector::sinks::datadog::LocalDatadogCommonConfig" & {
		...
	}])

	// Configuration for the `datadog_logs` sink.
	#: "vector::sinks::datadog::logs::config::DatadogLogsConfig": matchN(2, [{
		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."core::option::Option<vector::sinks::util::buffer::compression::Compression>"
		encoding?:    #."vector::codecs::encoding::transformer::Transformer"
		request?:     #."vector::sinks::util::http::RequestConfig"
		...
	}, #."vector::sinks::datadog::LocalDatadogCommonConfig" & {
		...
	}])

	// Configuration for the `datadog_metrics` sink.
	#: "vector::sinks::datadog::metrics::config::DatadogMetricsConfig": matchN(2, [{
		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Sets the default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with a period (`.`).
		default_namespace?: null | string
		request?:           #."vector::sinks::util::service::TowerRequestConfig"
		...
	}, #."vector::sinks::datadog::LocalDatadogCommonConfig" & {
		...
	}])

	// Configuration for the `datadog_traces` sink.
	#: "vector::sinks::datadog::traces::config::DatadogTracesConfig": matchN(2, [{
		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."core::option::Option<vector::sinks::util::buffer::compression::Compression>"
		request?:     #."vector::sinks::util::service::TowerRequestConfig"
		...
	}, #."vector::sinks::datadog::LocalDatadogCommonConfig" & {
		...
	}])

	// Configuration for the `elasticsearch` sink.
	#: "vector::sinks::elasticsearch::config::ElasticsearchConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The API version of Elasticsearch.
		//
		// Amazon OpenSearch Serverless requires this option to be set to
		// `auto` (the default).
		api_version?: matchN(1, ["auto", "v6", "v7", "v8"])

		// Elasticsearch Authentication strategies.
		auth?: matchN(1, [null, matchN(1, [{
			password!: #."vector_common::sensitive_string::SensitiveString"

			// HTTP Basic Authentication.
			strategy!: "basic"

			// Basic authentication username.
			user!: string
			...
		}, matchN(2, [matchN(>=1, [{
			access_key_id!: #."vector_common::sensitive_string::SensitiveString"

			// The ARN of an [IAM role][iam_role] to assume.
			//
			// [iam_role]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
			assume_role?: null | string

			// The optional unique external ID in conjunction with role to
			// assume.
			//
			// [external_id]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
			external_id?: null | string

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this will default to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?:            null | string
			secret_access_key!: #."vector_common::sensitive_string::SensitiveString"
			...
		}, {
			// Path to the credentials file.
			credentials_file!: string

			// The credentials profile to use.
			//
			// Used to select AWS credentials from a provided credentials
			// file.
			profile?: string
			...
		}, {
			// The ARN of an [IAM role][iam_role] to assume.
			//
			// [iam_role]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
			assume_role!: string

			// The optional unique external ID in conjunction with role to
			// assume.
			//
			// [external_id]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
			external_id?: null | string

			// Configuration for authenticating with AWS through IMDS.
			imds?: {
				connect_timeout_seconds?: #."serde_with::DurationSeconds"

				// Number of IMDS retries for fetching tokens and metadata.
				max_attempts?:         int & <=4294967295.0 & >=0.0
				read_timeout_seconds?: #."serde_with::DurationSeconds"
				...
			}

			// Timeout for assuming the role, in seconds.
			//
			// Relevant when the default credentials chain or `assume_role` is
			// used.
			load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this defaults to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?: null | string
			...
		}, {
			// Configuration for authenticating with AWS through IMDS.
			imds?: {
				connect_timeout_seconds?: #."serde_with::DurationSeconds"

				// Number of IMDS retries for fetching tokens and metadata.
				max_attempts?:         int & <=4294967295.0 & >=0.0
				read_timeout_seconds?: #."serde_with::DurationSeconds"
				...
			}

			// Timeout for successfully loading any credentials, in seconds.
			//
			// Relevant when the default credentials chain or `assume_role` is
			// used.
			load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this defaults to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?: null | string
			...
		}]), {
			// Amazon OpenSearch Service-specific authentication.
			strategy!: "aws"
			...
		}])])])
		aws?:   #."core::option::Option<vector::aws::region::RegionOrEndpoint>"
		batch?: #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"

		// Elasticsearch bulk mode configuration.
		bulk?: {
			action?: #."vector::template::Template"
			index?:  #."vector::template::Template"

			// The default index to write events to if the template in
			// `bulk.index` cannot be resolved
			template_fallback_index?: null | string
			version?:                 #."core::option::Option<vector::template::Template>"

			// Version type.
			//
			// Possible values are `internal`, `external` or `external_gt` and
			// `external_gte`.
			//
			// [es_index_versioning]:
			// https://www.elastic.co/guide/en/elasticsearch/reference/current/docs-index_.html#index-versioning
			version_type?: matchN(1, ["internal", "external", "external_gte"])
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// Elasticsearch data stream mode configuration.
		data_stream?: matchN(1, [null, {
			// Automatically routes events by deriving the data stream name
			// using specific event fields.
			//
			// The format of the data stream name is
			// `<type>-<dataset>-<namespace>`, where each value comes
			// from the `data_stream` configuration field of the same name.
			//
			// If enabled, the value of the `data_stream.type`,
			// `data_stream.dataset`, and
			// `data_stream.namespace` event fields are used if they are
			// present. Otherwise, the values
			// set in this configuration are used.
			auto_routing?: bool
			dataset?:      #."vector::template::Template"
			namespace?:    #."vector::template::Template"

			// Automatically adds and syncs the `data_stream.*` event fields
			// if they are missing from the event.
			//
			// This ensures that fields match the name of the data stream that
			// is receiving events.
			sync_fields?: bool
			type?:        #."vector::template::Template"
			...
		}])

		// Options for determining the health of an endpoint.
		distribution?: matchN(1, [null, {
			// Initial delay between attempts to reactivate endpoints once
			// they become unhealthy.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=0.0
			retry_max_duration_secs?:    #."serde_with::DurationSeconds"
			...
		}])

		// The [`doc_type`][doc_type] for your index data.
		//
		// This is only relevant for Elasticsearch <= 6.X. If you are
		// using >= 7.0 you do not need to
		// set this option since Elasticsearch has removed it.
		//
		// [doc_type]:
		// https://www.elastic.co/guide/en/elasticsearch/reference/6.8/actions-index.html
		doc_type?: string
		encoding?: #."vector::codecs::encoding::transformer::Transformer"

		// The Elasticsearch endpoint to send logs to.
		//
		// The endpoint must contain an HTTP scheme, and may specify a
		// hostname or IP address and port.
		endpoint?: null | string

		// A list of Elasticsearch endpoints to send logs to.
		//
		// The endpoint must contain an HTTP scheme, and may specify a
		// hostname or IP address and port.
		endpoints?: [...string]
		id_key?: #."core::option::Option<vector_lookup::lookup_v2::ConfigValuePath>"

		// Configuration for the `metric_to_log` transform.
		metrics?: matchN(1, [null, #."vector::transforms::metric_to_log::MetricToLogConfig"])

		// Elasticsearch Indexing mode.
		mode?: matchN(1, ["bulk", "data_stream"])

		// Amazon OpenSearch service type
		opensearch_service_type?: matchN(1, ["managed", "serverless"])

		// The name of the pipeline to apply.
		pipeline?: null | string

		// Custom parameters to add to the query string for each HTTP
		// request sent to Elasticsearch.
		query?: null | {
			[string]: string
		}
		request?: #."vector::sinks::util::http::RequestConfig"

		// Whether or not to retry successful requests containing partial
		// failures.
		//
		// To avoid duplicates in Elasticsearch, please use option
		// `id_key`.
		request_retry_partial?: bool

		// Whether or not to send the `type` field to Elasticsearch.
		//
		// The `type` field was deprecated in Elasticsearch 7.x and
		// removed in Elasticsearch 8.x.
		//
		// If enabled, the `doc_type` option is ignored.
		suppress_type_name?: bool
		tls?:                #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `file` sink.
	#: "vector::sinks::file::FileSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Compression configuration.
		compression?: matchN(1, ["gzip", "zstd", "none"])
		idle_timeout_secs?: #."serde_with::DurationSeconds"
		internal_metrics?:  #."vector::internal_events::file::FileInternalMetricsConfig"
		path!:              #."vector::template::Template"
		timezone?:          #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Configuration for the `gcp_cloud_storage` sink.
	#: "vector::sinks::gcp::cloud_storage::GcsSinkConfig": matchN(3, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The Predefined ACL to apply to created objects.
		//
		// For more information, see [Predefined ACLs][predefined_acls].
		//
		// [predefined_acls]:
		// https://cloud.google.com/storage/docs/access-control/lists#predefined-acl
		acl?: matchN(1, [null, matchN(1, ["authenticated-read", "bucket-owner-full-control", "bucket-owner-read", "private", "project-private", "public-read"])])
		batch?: #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::BulkSizeBasedDefaultBatchSettings>"

		// The GCS bucket name.
		bucket!:      string
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// API endpoint for Google Cloud Storage
		endpoint?: net.AbsURL

		// Whether or not to append a UUID v4 token to the end of the
		// object key.
		//
		// The UUID is appended to the timestamp portion of the object
		// key, such that if the object key
		// generated is `date=2022-07-18/1658176486`, setting this field
		// to `true` results
		// in an object key that looks like
		// `date=2022-07-18/1658176486-30f6652c-71da-4f9f-800d-a1189c47c547`.
		//
		// This ensures there are no name collisions, and can be useful in
		// high-volume workloads where
		// object keys must be unique.
		filename_append_uuid?: bool

		// The filename extension to use in the object key.
		//
		// If not specified, the extension is determined by the
		// compression scheme used.
		filename_extension?: null | string

		// The timestamp format for the time component of the object key.
		//
		// By default, object keys are appended with a timestamp that
		// reflects when the objects are
		// sent to S3, such that the resulting object key is functionally
		// equivalent to joining the key
		// prefix with the formatted timestamp, such as
		// `date=2022-07-18/1658176486`.
		//
		// This would represent a `key_prefix` set to `date=%F/` and the
		// timestamp of Mon Jul 18 2022
		// 20:34:44 GMT+0000, with the `filename_time_format` being set to
		// `%s`, which renders
		// timestamps in seconds since the Unix epoch.
		//
		// Supports the common [`strftime`][chrono_strftime_specifiers]
		// specifiers found in most
		// languages.
		//
		// When set to an empty string, no timestamp is appended to the
		// key prefix.
		//
		// [chrono_strftime_specifiers]:
		// https://docs.rs/chrono/latest/chrono/format/strftime/index.html#specifiers
		filename_time_format?: string

		// A prefix to apply to all object keys.
		//
		// Prefixes are useful for partitioning objects, such as by
		// creating an object key that
		// stores objects under a particular directory. If using a prefix
		// for this purpose, it must end
		// in `/` in order to act as a directory path. A trailing `/` is
		// **not** automatically added.
		key_prefix?: null | string

		// The set of metadata `key:value` pairs for the created objects.
		//
		// For more information, see the [custom
		// metadata][custom_metadata] documentation.
		//
		// [custom_metadata]:
		// https://cloud.google.com/storage/docs/metadata#custom-metadata
		metadata?: null | {
			[string]: string
		}

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}

		// The storage class for created objects.
		//
		// For more information, see the [storage
		// classes][storage_classes] documentation.
		//
		// [storage_classes]:
		// https://cloud.google.com/storage/docs/storage-classes
		storage_class?: matchN(1, [null, matchN(1, ["STANDARD", "NEARLINE", "COLDLINE", "ARCHIVE"])])
		timezone?: #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		tls?:      #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}, #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for the `gcp_pubsub` sink.
	#: "vector::sinks::gcp::pubsub::PubsubConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"

		// The endpoint to which to publish events.
		//
		// The scheme (`http` or `https`) must be specified. No path
		// should be included since the paths defined
		// by the [`GCP Pub/Sub`][pubsub_api] API are used.
		//
		// The trailing slash `/` must not be included.
		//
		// [pubsub_api]:
		// https://cloud.google.com/pubsub/docs/reference/rest
		endpoint?: string

		// The project name to which to publish events.
		project!: string
		request?: #."vector::sinks::util::service::TowerRequestConfig"
		tls?:     #."core::option::Option<vector_core::tls::settings::TlsConfig>"

		// The topic within the project to which to publish events.
		topic!: string
		...
	}, #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for the `gcp_stackdriver_logs` sink.
	#: "vector::sinks::gcp::stackdriver::logs::config::StackdriverConfig": matchN(3, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"
		encoding?:         #."vector::codecs::encoding::transformer::Transformer"
		log_id!:           #."vector::template::Template"

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}

		// A monitored resource.
		//
		// The monitored resource to associate the logs with.
		resource!: matchN(2, [{
			// The monitored resource type.
			//
			// For example, the type of a Compute Engine VM instance is
			// `gce_instance`.
			// See the [Google Cloud Platform monitored resource
			// documentation][gcp_resources] for
			// more details.
			//
			// [gcp_resources]:
			// https://cloud.google.com/monitoring/api/resources
			type!: string
			...
		}, {
			[string]: #."vector::template::Template"
		}])
		severity_key?: #."core::option::Option<vector_lookup::lookup_v2::ConfigValuePath>"
		tls?:          #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, matchN(1, [{
		billing_account_id!: string
		...
	}, {
		folder_id!: string
		...
	}, {
		organization_id!: string
		...
	}, {
		project_id!: string
		...
	}]), #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for the `gcp_stackdriver_metrics` sink.
	#: "vector::sinks::gcp::stackdriver::metrics::config::StackdriverConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// The default namespace to use for metrics that do not have one.
		//
		// Metrics with the same name can only be differentiated by their
		// namespace, and not all
		// metrics have their own namespace.
		default_namespace?: string

		// The project ID to which to publish metrics.
		//
		// See the [Google Cloud Platform project management
		// documentation][project_docs] for more details.
		//
		// [project_docs]:
		// https://cloud.google.com/resource-manager/docs/creating-managing-projects
		project_id!: string

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}

		// A monitored resource.
		//
		// The monitored resource to associate the metrics with.
		resource!: matchN(2, [{
			// The monitored resource type.
			//
			// For example, the type of a Compute Engine VM instance is
			// `gce_instance`.
			type!: string
			...
		}, {
			[string]: string
		}])
		tls?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for the `gcp_chronicle_unstructured` sink.
	#: "vector::sinks::gcp_chronicle::chronicle_unstructured::ChronicleUnstructuredConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Compression configuration.
		//
		// All compression algorithms use the default compression level
		// unless otherwise specified.
		compression?: matchN(1, [matchN(1, ["none", "gzip"]), {
			// Compression algorithm.
			algorithm!: matchN(1, ["none", "gzip"])
			level?: #."vector::sinks::util::buffer::compression::CompressionLevel"
			...
		}])

		// The Unique identifier (UUID) corresponding to the Chronicle
		// instance.
		customer_id!: string
		encoding!:    #."vector::codecs::encoding::config::EncodingConfig"

		// The endpoint to send data to.
		endpoint?: null | string

		// A set of labels that are attached to each batch of events.
		labels?: null | {
			[string]: string
		}
		log_type!:  #."vector::template::Template"
		namespace?: #."core::option::Option<vector::template::Template>"

		// The GCP region to use.
		region?: matchN(1, [null, matchN(1, ["eu", "us", "asia"])])

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}
		tls?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for the `greptimedb_logs` sink.
	#: "vector::sinks::greptimedb::logs::config::GreptimeDBLogsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::greptimedb::GreptimeDBDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"
		dbname?:           #."vector::template::Template"
		encoding?:         #."vector::codecs::encoding::transformer::Transformer"

		// The endpoint of the GreptimeDB server.
		endpoint!: string

		// Custom parameters to add to the query string for each HTTP
		// request sent to GreptimeDB.
		extra_params?: null | {
			[string]: string
		}
		password?:         #."core::option::Option<vector_common::sensitive_string::SensitiveString>"
		pipeline_name?:    #."vector::template::Template"
		pipeline_version?: #."core::option::Option<vector::template::Template>"
		request?:          #."vector::sinks::util::service::TowerRequestConfig"
		table!:            #."vector::template::Template"
		tls?:              #."core::option::Option<vector_core::tls::settings::TlsConfig>"

		// The username for your GreptimeDB instance.
		//
		// This is required if your instance has authentication enabled.
		username?: null | string
		...
	}

	#: "vector::sinks::greptimedb::metrics::config::GreptimeDBConfig": #."vector::sinks::greptimedb::metrics::config::GreptimeDBMetricsConfig"

	// Configuration items for GreptimeDB
	#: "vector::sinks::greptimedb::metrics::config::GreptimeDBMetricsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::greptimedb::GreptimeDBDefaultBatchSettings>"

		// The [GreptimeDB database][database] name to connect.
		//
		// Default to `public`, the default database of GreptimeDB.
		//
		// Database can be created via `create database` statement on
		// GreptimeDB. If you are using GreptimeCloud, use `dbname` from
		// the
		// connection information of your instance.
		//
		// [database]:
		// https://docs.greptime.com/user-guide/concepts/key-concepts#database
		dbname?: string

		// The host and port of GreptimeDB gRPC service.
		//
		// This sink uses GreptimeDB's gRPC interface for data ingestion.
		// By
		// default, GreptimeDB listens to port 4001 for gRPC protocol.
		//
		// The address _must_ include a port.
		endpoint!: string

		// Set gRPC compression encoding for the request
		// Default to none, `gzip` or `zstd` is supported.
		grpc_compression?: null | string

		// Use Greptime's prefixed naming for time index and value
		// columns.
		//
		// This is to keep consistency with GreptimeDB's naming pattern.
		// By
		// default, this sink will use `val` for value column name, and
		// `ts` for
		// time index name. When turned on, `greptime_value` and
		// `greptime_timestamp` will be used for these names.
		//
		// If you are using this Vector sink together with other data
		// ingestion
		// sources of GreptimeDB, like Prometheus Remote Write and
		// Influxdb Line
		// Protocol, it is highly recommended to turn on this.
		//
		// Also if there is a tag name conflict from your data source, for
		// example, you have a tag named as `val` or `ts`, you need to
		// turn on
		// this option to avoid the conflict.
		//
		// Default to `false` for compatibility.
		new_naming?: null | bool
		password?:   #."core::option::Option<vector_common::sensitive_string::SensitiveString>"
		request?:    #."vector::sinks::util::service::TowerRequestConfig"
		tls?:        #."core::option::Option<vector_core::tls::settings::TlsConfig>"

		// The username for your GreptimeDB instance.
		//
		// This is required if your instance has authentication enabled.
		username?: null | string
		...
	}

	// Configuration for the `honeycomb` sink.
	#: "vector::sinks::honeycomb::config::HoneycombConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		api_key!:          #."vector_common::sensitive_string::SensitiveString"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// The dataset to which logs are sent.
		dataset!:  string
		encoding?: #."vector::codecs::encoding::transformer::Transformer"

		// Honeycomb's endpoint to send logs to
		endpoint?: net.AbsURL
		request?:  #."vector::sinks::util::service::TowerRequestConfig"
		...
	}

	// Configuration for the `http` sink.
	#: "vector::sinks::http::config::HttpSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::http::Auth>"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"

		// A list of custom headers to add to each request.
		headers?: null | {
			[string]: string
		}

		// HTTP method.
		//
		// The HTTP method to use when making the request.
		method?: matchN(1, ["get", "head", "post", "put", "delete", "options", "trace", "patch"])

		// A string to prefix the payload with.
		//
		// This option is ignored if the encoding is not character
		// delimited JSON.
		//
		// If specified, the `payload_suffix` must also be specified and
		// together they must produce a valid JSON object.
		payload_prefix?: string

		// A string to suffix the payload with.
		//
		// This option is ignored if the encoding is not character
		// delimited JSON.
		//
		// If specified, the `payload_prefix` must also be specified and
		// together they must produce a valid JSON object.
		payload_suffix?: string
		request?:        #."vector::sinks::util::http::RequestConfig"
		tls?:            #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		uri!:            #."vector::sinks::util::uri::UriSerde"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Configuration for the `humio_logs` sink.
	#: "vector::sinks::humio::logs::HumioLogsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::splunk_hec::common::util::SplunkHecDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"
		encoding!:         #."vector::codecs::encoding::config::EncodingConfig"

		// The base URL of the Humio instance.
		//
		// The scheme (`http` or `https`) must be specified. No path
		// should be included since the paths defined
		// by the [`Splunk`][splunk] API are used.
		//
		// [splunk]:
		// https://docs.splunk.com/Documentation/Splunk/8.0.0/Data/HECRESTendpoints
		endpoint?:   string
		event_type?: #."core::option::Option<vector::template::Template>"
		host_key?:   #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
		index?:      #."core::option::Option<vector::template::Template>"

		// Event fields to be added to Humio’s extra fields.
		//
		// Can be used to tag events by specifying fields starting with
		// `#`.
		//
		// For more information, see [Humio’s Format of
		// Data][humio_data_format].
		//
		// [humio_data_format]:
		// https://docs.humio.com/integrations/data-shippers/hec/#format-of-data
		indexed_fields?: [...#."vector_lookup::lookup_v2::ConfigValuePath"]
		request?:       #."vector::sinks::util::service::TowerRequestConfig"
		source?:        #."core::option::Option<vector::template::Template>"
		timestamp_key?: #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"

		// Overrides the name of the log field used to retrieve the
		// nanosecond-enabled timestamp to send to Humio.
		timestamp_nanos_key?: null | string
		tls?:                 #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		token!:               #."vector_common::sensitive_string::SensitiveString"
		...
	}

	// Configuration for the `humio_metrics` sink.
	#: "vector::sinks::humio::metrics::HumioMetricsConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::splunk_hec::common::util::SplunkHecDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"

		// The base URL of the Humio instance.
		//
		// The scheme (`http` or `https`) must be specified. No path
		// should be included since the paths defined
		// by the [`Splunk`][splunk] API are used.
		//
		// [splunk]:
		// https://docs.splunk.com/Documentation/Splunk/8.0.0/Data/HECRESTendpoints
		endpoint?:   string
		event_type?: #."core::option::Option<vector::template::Template>"
		host_key?:   #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		index?:      #."core::option::Option<vector::template::Template>"

		// Event fields to be added to Humio’s extra fields.
		//
		// Can be used to tag events by specifying fields starting with
		// `#`.
		//
		// For more information, see [Humio’s Format of
		// Data][humio_data_format].
		//
		// [humio_data_format]:
		// https://docs.humio.com/integrations/data-shippers/hec/#format-of-data
		indexed_fields?: [...#."vector_lookup::lookup_v2::ConfigValuePath"]
		request?: #."vector::sinks::util::service::TowerRequestConfig"
		source?:  #."core::option::Option<vector::template::Template>"
		tls?:     #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		token!:   #."vector_common::sensitive_string::SensitiveString"
		...
	}, #."vector::transforms::metric_to_log::MetricToLogConfig" & {
		...
	}])

	// Configuration for the `influxdb_logs` sink.
	#: "vector::sinks::influxdb::logs::InfluxDbLogsConfig": matchN(3, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		encoding?: #."vector::codecs::encoding::transformer::Transformer"

		// The endpoint to send data to.
		//
		// This should be a full HTTP URI, including the scheme, host, and
		// port.
		endpoint!: string
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The name of the InfluxDB measurement that is written to.
		measurement?: null | string
		message_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace of the measurement name to use.
		//
		// When specified, the measurement name is `<namespace>.vector`.
		namespace?:       null | string
		request?:         #."vector::sinks::util::service::TowerRequestConfig"
		source_type_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The list of names of log fields that should be added as tags to
		// each measurement.
		//
		// By default Vector adds `metric_type` as well as the configured
		// `log_schema.host_key` and
		// `log_schema.source_type_key` options.
		tags?: [...string]
		tls?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."core::option::Option<vector::sinks::influxdb::InfluxDb1Settings>" & {
		...
	}, #."core::option::Option<vector::sinks::influxdb::InfluxDb2Settings>" & {
		...
	}])

	// Configuration for the `influxdb_metrics` sink.
	#: "vector::sinks::influxdb::metrics::InfluxDbConfig": matchN(3, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Sets the default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with a period (`.`).
		default_namespace?: null | string

		// The endpoint to send data to.
		//
		// This should be a full HTTP URI, including the scheme, host, and
		// port.
		endpoint!: string

		// The list of quantiles to calculate when sending distribution
		// metrics.
		quantiles?: [...<=9007199254740991.0 & >=-9007199254740991.0]
		request?: #."vector::sinks::util::service::TowerRequestConfig"

		// A map of additional tags, in the key/value pair format, to add
		// to each measurement.
		tags?: null | {
			[string]: string
		}
		tls?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."core::option::Option<vector::sinks::influxdb::InfluxDb1Settings>" & {
		...
	}, #."core::option::Option<vector::sinks::influxdb::InfluxDb2Settings>" & {
		...
	}])

	// Configuration for the `kafka` sink.
	#: "vector::sinks::kafka::config::KafkaSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// A comma-separated list of Kafka bootstrap servers.
		//
		// These are the servers in a Kafka cluster that a client should
		// use to bootstrap its
		// connection to the cluster, allowing discovery of all the other
		// hosts in the cluster.
		//
		// Must be in the form of `host:port`, and comma-separated.
		bootstrap_servers!: string

		// Supported compression types for Kafka.
		compression?: matchN(1, ["none", "gzip", "snappy", "lz4", "zstd"])
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"

		// The log field name to use for the Kafka headers.
		//
		// If omitted, no headers are written.
		headers_key?: matchN(1, [null, string])

		// The topic name to use for healthcheck. If omitted, `topic` is
		// used.
		// This option helps prevent healthcheck warnings when `topic` is
		// templated.
		//
		// It is ignored when healthcheck is disabled.
		healthcheck_topic?: null | string

		// The log field name or tag key to use for the topic key.
		//
		// If the field does not exist in the log or in the tags, a blank
		// value is used. If
		// unspecified, the key is not sent.
		//
		// Kafka uses a hash of the key to choose the partition or uses
		// round-robin if the record has
		// no key.
		key_field?: matchN(1, [null, string])

		// A map of advanced options to pass directly to the underlying
		// `librdkafka` client.
		//
		// For more information on configuration options, see
		// [Configuration properties][config_props_docs].
		//
		// [config_props_docs]:
		// https://github.com/edenhill/librdkafka/blob/master/CONFIGURATION.md
		librdkafka_options?: [string]: string
		message_timeout_ms?: #."serde_with::DurationMilliSeconds"
		socket_timeout_ms?:  #."serde_with::DurationMilliSeconds"
		topic!:              #."vector::template::Template"
		...
	}, #."vector::kafka::KafkaAuthConfig" & {
		...
	}])

	// Configuration for the `loki` sink.
	#: "vector::sinks::loki::config::LokiConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::http::Auth>"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"
		encoding!:    #."vector::codecs::encoding::config::EncodingConfig"
		endpoint!:    #."vector::sinks::util::uri::UriSerde"

		// A set of labels that are attached to each batch of events.
		//
		// Both keys and values are templateable, which enables you to
		// attach dynamic labels to events.
		//
		// Valid label keys include `*`, and prefixes ending with `*`, to
		// allow for the expansion of
		// objects into multiple labels. See [Label
		// expansion][label_expansion] for more information.
		//
		// Note: If the set of labels has high cardinality, this can cause
		// drastic performance issues
		// with Loki. To prevent this from happening, reduce the number of
		// unique label keys and
		// values.
		//
		// [label_expansion]:
		// https://vector.dev/docs/reference/configuration/sinks/loki/#label-expansion
		labels?: [string]: #."vector::template::Template"

		// Out-of-order event behavior.
		//
		// Some sources may generate events with timestamps that aren't in
		// chronological order. Even though the
		// sink sorts the events before sending them to Loki, there is a
		// chance that another event could come in
		// that is out of order with the latest events sent to Loki. Prior
		// to Loki 2.4.0, this
		// was not supported and would result in an error during the push
		// request.
		//
		// If you're using Loki 2.4.0 or newer, `Accept` is the preferred
		// action, which lets Loki handle
		// any necessary sorting/reordering. If you're using an earlier
		// version, then you must use `Drop`
		// or `RewriteTimestamp` depending on which option makes the most
		// sense for your use case.
		out_of_order_action?: matchN(1, ["accept", "rewrite_timestamp", "drop"])

		// The path to use in the URL of the Loki instance.
		path?: string

		// Whether or not to delete fields from the event when they are
		// used as labels.
		remove_label_fields?: bool

		// Whether or not to delete fields from the event when they are
		// used in structured metadata.
		remove_structured_metadata_fields?: bool

		// Whether or not to remove the timestamp from the event payload.
		//
		// The timestamp is still sent as event metadata for Loki to use
		// for indexing.
		remove_timestamp?: bool
		request?:          #."vector::sinks::util::service::TowerRequestConfig"

		// Structured metadata that is attached to each batch of events.
		//
		// Both keys and values are templateable, which enables you to
		// attach dynamic structured metadata to events.
		//
		// Valid metadata keys include `*`, and prefixes ending with `*`,
		// to allow for the expansion of
		// objects into multiple metadata entries. This follows the same
		// logic as [Label expansion][label_expansion].
		//
		// [label_expansion]:
		// https://vector.dev/docs/reference/configuration/sinks/loki/#label-expansion
		structured_metadata?: [string]: #."vector::template::Template"
		tenant_id?: #."core::option::Option<vector::template::Template>"
		tls?:       #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	#: "vector::sinks::mezmo::LogdnaConfig": #."vector::sinks::mezmo::MezmoConfig"

	// Configuration for the `mezmo` (formerly `logdna`) sink.
	#: "vector::sinks::mezmo::MezmoConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		api_key!:          #."vector_common::sensitive_string::SensitiveString"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"

		// The default app that is set for events that do not contain a
		// `file` or `app` field.
		default_app?: string

		// The default environment that is set for events that do not
		// contain an `env` field.
		default_env?: string
		encoding?:    #."vector::codecs::encoding::transformer::Transformer"
		endpoint?:    #."vector::sinks::util::uri::UriSerde"
		hostname!:    #."vector::template::Template"

		// The IP address that is attached to each batch of events.
		ip?: null | string

		// The MAC address that is attached to each batch of events.
		mac?:     null | string
		request?: #."vector::sinks::util::service::TowerRequestConfig"

		// The tags that are attached to each batch of events.
		tags?: null | [...#."vector::template::Template"]
		...
	}

	// Configuration for the `mqtt` sink
	#: "vector::sinks::mqtt::config::MqttSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// If set to true, the MQTT session is cleaned on login.
		clean_session?: bool

		// MQTT client ID.
		client_id?: null | string
		encoding!:  #."vector::codecs::encoding::config::EncodingConfig"

		// MQTT server address (The broker’s domain name or IP address).
		host!: string

		// Connection keep-alive interval.
		keep_alive?: int & <=65535.0 & >=0.0

		// MQTT password.
		password?: null | string

		// TCP port of the MQTT server to connect to.
		port?: int & <=65535.0 & >=0.0

		// Supported Quality of Service types for MQTT.
		quality_of_service?: matchN(1, ["atleastonce", "atmostonce", "exactlyonce"])

		// Whether the messages should be retained by the server
		retain?: bool
		tls?:    #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		topic!:  #."vector::template::Template"

		// MQTT username.
		user?: null | string
		...
	}

	// Configuration for the `nats` sink.
	#: "vector::sinks::nats::config::NatsSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::nats::NatsAuthConfig>"

		// A NATS [name][nats_connection_name] assigned to the NATS
		// connection.
		//
		// [nats_connection_name]:
		// https://docs.nats.io/using-nats/developer/connecting/name
		connection_name?: string
		encoding!:        #."vector::codecs::encoding::config::EncodingConfig"

		// Send messages using [Jetstream][jetstream].
		//
		// If set, the `subject` must belong to an existing JetStream
		// stream.
		//
		// [jetstream]: https://docs.nats.io/nats-concepts/jetstream
		jetstream?: bool

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}
		subject!: #."vector::template::Template"
		tls?:     #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"

		// The NATS [URL][nats_url] to connect to.
		//
		// The URL must take the form of `nats://server:port`.
		// If the port is not specified it defaults to 4222.
		//
		// [nats_url]:
		// https://docs.nats.io/using-nats/developer/connecting#nats-url
		url!: string
		...
	}

	// Configuration for the `new_relic` sink.
	#: "vector::sinks::new_relic::config::NewRelicConfig": {
		account_id!:       #."vector_common::sensitive_string::SensitiveString"
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// New Relic API endpoint.
		api!: matchN(1, ["events", "metrics", "logs"])

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		compression?: #."vector::sinks::util::buffer::compression::Compression"
		encoding?:    #."vector::codecs::encoding::transformer::Transformer"
		license_key!: #."vector_common::sensitive_string::SensitiveString"

		// New Relic region.
		region?: matchN(1, [null, matchN(1, ["us", "eu"])])
		request?: #."vector::sinks::util::service::TowerRequestConfig"
		...
	}

	// Configuration for the `OpenTelemetry` sink.
	#: "vector::sinks::opentelemetry::OpenTelemetryConfig": {
		// Protocol configuration
		protocol!: matchN(2, [#."vector::sinks::http::config::HttpSinkConfig", {
			// Send data over HTTP.
			type!: "http"
			...
		}]) & {
			...
		}
		...
	}

	// Configuration for the `papertrail` sink.
	#: "vector::sinks::papertrail::PapertrailConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		encoding!:         #."vector::codecs::encoding::config::EncodingConfig"
		endpoint!:         #."vector::sinks::util::uri::UriSerde"
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"
		process?:          #."vector::template::Template"

		// Configures the send buffer size using the `SO_SNDBUF` option on
		// the socket.
		send_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		tls?:               #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `prometheus_exporter` sink.
	#: "vector::sinks::prometheus::exporter::PrometheusExporterConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		address?:          #."stdlib::SocketAddr"
		auth?:             #."core::option::Option<vector::http::Auth>"

		// Default buckets to use for aggregating
		// [distribution][dist_metric_docs] metrics into histograms.
		//
		// [dist_metric_docs]:
		// https://vector.dev/docs/about/under-the-hood/architecture/data-model/metric/#distribution
		buckets?: [...<=9007199254740991.0 & >=-9007199254740991.0]

		// The default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with an underscore (`_`).
		//
		// It should follow the Prometheus [naming
		// conventions][prom_naming_docs].
		//
		// [prom_naming_docs]:
		// https://prometheus.io/docs/practices/naming/#metric-names
		default_namespace?: null | string

		// Whether or not to render [distributions][dist_metric_docs] as
		// an [aggregated histogram][prom_agg_hist_docs] or [aggregated
		// summary][prom_agg_summ_docs].
		//
		// While distributions as a lossless way to represent a set of
		// samples for a
		// metric is supported, Prometheus clients (the application being
		// scraped, which is this sink) must
		// aggregate locally into either an aggregated histogram or
		// aggregated summary.
		//
		// [dist_metric_docs]:
		// https://vector.dev/docs/about/under-the-hood/architecture/data-model/metric/#distribution
		// [prom_agg_hist_docs]:
		// https://prometheus.io/docs/concepts/metric_types/#histogram
		// [prom_agg_summ_docs]:
		// https://prometheus.io/docs/concepts/metric_types/#summary
		distributions_as_summaries?: bool
		flush_period_secs?:          #."serde_with::DurationSeconds"

		// Quantiles to use for aggregating
		// [distribution][dist_metric_docs] metrics into a summary.
		//
		// [dist_metric_docs]:
		// https://vector.dev/docs/about/under-the-hood/architecture/data-model/metric/#distribution
		quantiles?: [...<=9007199254740991.0 & >=-9007199254740991.0]

		// Suppresses timestamps on the Prometheus output.
		//
		// This can sometimes be useful when the source of metrics leads
		// to their timestamps being too
		// far in the past for Prometheus to allow them, such as when
		// aggregating metrics over long
		// time periods, or when replaying old metrics from a disk buffer.
		suppress_timestamp?: bool
		tls?:                #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `prometheus_remote_write` sink.
	#: "vector::sinks::prometheus::remote_write::config::RemoteWriteConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Authentication strategies.
		auth?: matchN(1, [null, matchN(1, [{
			// Basic authentication password.
			password!: string

			// HTTP Basic Authentication.
			strategy!: "basic"

			// Basic authentication username.
			user!: string
			...
		}, {
			// Bearer authentication.
			//
			// A bearer token (OAuth2, JWT, etc) is passed as-is.
			strategy!: "bearer"
			token!:    #."vector_common::sensitive_string::SensitiveString"
			...
		}, matchN(2, [matchN(>=1, [{
			access_key_id!: #."vector_common::sensitive_string::SensitiveString"

			// The ARN of an [IAM role][iam_role] to assume.
			//
			// [iam_role]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
			assume_role?: null | string

			// The optional unique external ID in conjunction with role to
			// assume.
			//
			// [external_id]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
			external_id?: null | string

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this will default to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?:            null | string
			secret_access_key!: #."vector_common::sensitive_string::SensitiveString"
			...
		}, {
			// Path to the credentials file.
			credentials_file!: string

			// The credentials profile to use.
			//
			// Used to select AWS credentials from a provided credentials
			// file.
			profile?: string
			...
		}, {
			// The ARN of an [IAM role][iam_role] to assume.
			//
			// [iam_role]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
			assume_role!: string

			// The optional unique external ID in conjunction with role to
			// assume.
			//
			// [external_id]:
			// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html
			external_id?: null | string

			// Configuration for authenticating with AWS through IMDS.
			imds?: {
				connect_timeout_seconds?: #."serde_with::DurationSeconds"

				// Number of IMDS retries for fetching tokens and metadata.
				max_attempts?:         int & <=4294967295.0 & >=0.0
				read_timeout_seconds?: #."serde_with::DurationSeconds"
				...
			}

			// Timeout for assuming the role, in seconds.
			//
			// Relevant when the default credentials chain or `assume_role` is
			// used.
			load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this defaults to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?: null | string
			...
		}, {
			// Configuration for authenticating with AWS through IMDS.
			imds?: {
				connect_timeout_seconds?: #."serde_with::DurationSeconds"

				// Number of IMDS retries for fetching tokens and metadata.
				max_attempts?:         int & <=4294967295.0 & >=0.0
				read_timeout_seconds?: #."serde_with::DurationSeconds"
				...
			}

			// Timeout for successfully loading any credentials, in seconds.
			//
			// Relevant when the default credentials chain or `assume_role` is
			// used.
			load_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

			// The [AWS region][aws_region] to send STS requests to.
			//
			// If not set, this defaults to the configured region
			// for the service itself.
			//
			// [aws_region]:
			// https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints
			region?: null | string
			...
		}]), {
			// Amazon Prometheus Service-specific authentication.
			strategy!: "aws"
			...
		}])])])
		aws?: #."core::option::Option<vector::aws::region::RegionOrEndpoint>"

		// The batch config for remote write.
		batch?: matchN(2, [{
			// Whether or not to aggregate metrics within a batch.
			aggregate?: bool
			...
		}, {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}])

		// Default buckets to use for aggregating
		// [distribution][dist_metric_docs] metrics into histograms.
		//
		// [dist_metric_docs]:
		// https://vector.dev/docs/about/under-the-hood/architecture/data-model/metric/#distribution
		buckets?: [...<=9007199254740991.0 & >=-9007199254740991.0]
		compression?: #."vector::sinks::util::buffer::compression::Compression"

		// The default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with an underscore (`_`).
		//
		// It should follow the Prometheus [naming
		// conventions][prom_naming_docs].
		//
		// [prom_naming_docs]:
		// https://prometheus.io/docs/practices/naming/#metric-names
		default_namespace?: null | string

		// The endpoint to send data to.
		//
		// The endpoint should include the scheme and the path to write
		// to.
		endpoint!: string

		// Quantiles to use for aggregating
		// [distribution][dist_metric_docs] metrics into a summary.
		//
		// [dist_metric_docs]:
		// https://vector.dev/docs/about/under-the-hood/architecture/data-model/metric/#distribution
		quantiles?: [...<=9007199254740991.0 & >=-9007199254740991.0]
		request?:   #."vector::sinks::util::service::TowerRequestConfig"
		tenant_id?: #."core::option::Option<vector::template::Template>"
		tls?:       #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `pulsar` sink.
	#: "vector::sinks::pulsar::config::PulsarSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Authentication configuration.
		auth?: matchN(1, [null, {
			// Basic authentication name/username.
			//
			// This can be used either for basic authentication
			// (username/password) or JWT authentication.
			// When used for JWT, the value should be `token`.
			name?: null | string

			// OAuth2-specific authentication configuration.
			oauth2?: matchN(1, [null, {
				// The OAuth2 audience.
				audience?: null | string

				// The credentials URL.
				//
				// A data URL is also supported.
				credentials_url!: string

				// The issuer URL.
				issuer_url!: string

				// The OAuth2 scope.
				scope?: null | string
				...
			}])
			token?: #."core::option::Option<vector_common::sensitive_string::SensitiveString>"
			...
		}])

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch before it is flushed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum amount of events in a batch before it is flushed.
			//
			// Note this is an unsigned 32 bit integer which is a smaller
			// capacity than
			// many of the other sink batch settings.
			max_events?: null | int & <=4294967295.0 & >=0.0
			...
		}

		// Supported compression types for Pulsar.
		compression?: matchN(1, ["none", "lz4", "zlib", "zstd", "snappy"])

		// Custom connection retry options configuration for the Pulsar
		// client.
		connection_retry_options?: matchN(1, [null, {
			// Time limit to establish a connection.
			connection_timeout_secs?: null | int & <=9007199254740991.0 & >=0.0

			// Keep-alive interval for each broker connection.
			keep_alive_secs?: null | int & <=9007199254740991.0 & >=0.0

			// Maximum delay between reconnection retries.
			max_backoff_secs?: null | int & <=9007199254740991.0 & >=0.0

			// Maximum number of connection retries.
			max_retries?: null | int & <=4294967295.0 & >=0.0

			// Minimum delay between connection retries.
			min_backoff_ms?: null | int & <=9007199254740991.0 & >=0.0
			...
		}])
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"

		// The endpoint to which the Pulsar client should connect to.
		//
		// The endpoint should specify the pulsar protocol and port.
		endpoint!:            string
		partition_key_field?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"

		// The name of the producer. If not specified, the default name
		// assigned by Pulsar is used.
		producer_name?:  null | string
		properties_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"
		topic!:          #."vector::template::Template"
		...
	}

	// Configuration for the `redis` sink.
	#: "vector::sinks::redis::config::RedisSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Redis data type to store messages in.
		data_type?: matchN(1, ["list", "channel"])
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"

		// The URL of the Redis endpoint to connect to.
		//
		// The URL _must_ take the form of `protocol://server:port/db`
		// where the protocol can either be
		// `redis` or `rediss` for connections secured via TLS.
		endpoint!: string
		key!:      #."vector::template::Template"

		// List-specific options.
		list_option?: matchN(1, [null, {
			// The method to use for pushing messages into a `list`.
			method!: matchN(1, ["rpush", "lpush"])
			...
		}])

		// Middleware settings for outbound requests.
		//
		// Various settings can be configured, such as concurrency and
		// rate limits, timeouts, retry behavior, etc.
		//
		// Note that the retry backoff policy follows the Fibonacci
		// sequence.
		request?: {
			adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
			concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

			// The time window used for the `rate_limit_num` option.
			rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of requests allowed within the
			// `rate_limit_duration_secs` time window.
			rate_limit_num?: int & <=9007199254740991.0 & >=0.0

			// The maximum number of retries to make for failed requests.
			retry_attempts?: int & <=9007199254740991.0 & >=0.0

			// The amount of time to wait before attempting the first retry
			// for a failed request.
			//
			// After the first retry has failed, the fibonacci sequence is
			// used to select future backoffs.
			retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
			retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

			// The maximum amount of time to wait between retries.
			retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

			// The time a request can take before being aborted.
			//
			// Datadog highly recommends that you do not lower this value
			// below the service's internal timeout, as this could
			// create orphaned requests, pile on retries, and result in
			// duplicate data downstream.
			timeout_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}
		...
	}

	// The Sematext region to send data to.
	#: "vector::sinks::sematext::Region": matchN(1, ["us", "eu"])

	// Configuration for the `sematext_logs` sink.
	#: "vector::sinks::sematext::logs::SematextLogsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>"
		encoding?:         #."vector::codecs::encoding::transformer::Transformer"

		// The endpoint to send data to.
		//
		// Setting this option overrides the `region` option.
		endpoint?: null | string
		region?:   #."vector::sinks::sematext::Region"
		request?:  #."vector::sinks::util::service::TowerRequestConfig"
		token!:    #."vector_common::sensitive_string::SensitiveString"
		...
	}

	// Configuration for the `sematext_metrics` sink.
	#: "vector::sinks::sematext::metrics::SematextMetricsConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Sets the default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with a period (`.`).
		default_namespace!: string

		// The endpoint to send data to.
		//
		// Setting this option overrides the `region` option.
		endpoint?: null | string
		region?:   #."vector::sinks::sematext::Region"
		request?:  #."vector::sinks::util::service::TowerRequestConfig"
		token!:    #."vector_common::sensitive_string::SensitiveString"
		...
	}

	// Configuration for the `socket` sink.
	#: "vector::sinks::socket::SocketSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		...
	}, matchN(1, [matchN(2, [matchN(2, [{
		// The address to connect to.
		//
		// Both IP address and hostname are accepted formats.
		//
		// The address _must_ include a port.
		address!:   string
		keepalive?: #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// The size of the socket's send buffer.
		//
		// If set, the value of the setting is passed via the `SO_SNDBUF`
		// option.
		send_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		tls?:               #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}]), {
		// Send over TCP.
		mode!: "tcp"
		...
	}]), matchN(2, [matchN(2, [{
		encoding!: #."vector::codecs::encoding::config::EncodingConfig"
		...
	}, {
		// The address to connect to.
		//
		// Both IP address and hostname are accepted formats.
		//
		// The address _must_ include a port.
		address!: string

		// The size of the socket's send buffer.
		//
		// If set, the value of the setting is passed via the `SO_SNDBUF`
		// option.
		send_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		...
	}]), {
		// Send over UDP.
		mode!: "udp"
		...
	}]), matchN(2, [matchN(2, [{
		path!: #."stdlib::PathBuf"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}]), {
		// Send over a Unix domain socket (UDS), in stream mode.
		mode!: "unix_stream"
		...
	}]), matchN(2, [matchN(2, [{
		path!: #."stdlib::PathBuf"
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}]), {
		// Send over a Unix domain socket (UDS), in datagram mode.
		// Unavailable on macOS, due to send(2)'s apparent non-blocking
		// behavior,
		// resulting in ENOBUFS errors which we currently don't handle.
		mode!: "unix_datagram"
		...
	}])])])

	// Splunk HEC acknowledgement configuration.
	#: "vector::sinks::splunk_hec::common::acknowledgements::HecClientAcknowledgementsConfig": matchN(2, [{
		// Controls if the sink integrates with [Splunk HEC indexer
		// acknowledgements][splunk_indexer_ack_docs] for end-to-end
		// acknowledgements.
		//
		// [splunk_indexer_ack_docs]:
		// https://docs.splunk.com/Documentation/Splunk/8.2.3/Data/AboutHECIDXAck
		indexer_acknowledgements_enabled?: bool

		// The maximum number of pending acknowledgements from events sent
		// to the Splunk HEC collector.
		//
		// Once reached, the sink begins applying backpressure.
		max_pending_acks?: int & <=9007199254740991.0 & >=1.0

		// The amount of time to wait between queries to the Splunk HEC
		// indexer acknowledgement endpoint.
		query_interval?: int & <=255.0 & >=1.0

		// The maximum number of times an acknowledgement ID is queried
		// for its status.
		retry_limit?: int & <=255.0 & >=1.0
		...
	}, {
		// Whether or not end-to-end acknowledgements are enabled.
		//
		// When enabled for a sink, any source connected to that sink,
		// where the source supports
		// end-to-end acknowledgements as well, waits for events to be
		// acknowledged by **all
		// connected** sinks before acknowledging them at the source.
		//
		// Enabling or disabling acknowledgements at the sink level takes
		// precedence over any global
		// [`acknowledgements`][global_acks] configuration.
		//
		// [global_acks]:
		// https://vector.dev/docs/reference/configuration/global-options/#acknowledgements
		enabled?: null | bool
		...
	}])

	// Configuration for the `splunk_hec_logs` sink.
	#: "vector::sinks::splunk_hec::logs::config::HecLogsSinkConfig": {
		acknowledgements?: #."vector::sinks::splunk_hec::common::acknowledgements::HecClientAcknowledgementsConfig"

		// Passes the `auto_extract_timestamp` option to Splunk.
		//
		// This option is only relevant to Splunk v8.x and above, and is
		// only applied when
		// `endpoint_target` is set to `event`.
		//
		// Setting this to `true` causes Splunk to extract the timestamp
		// from the message text
		// rather than use the timestamp embedded in the event. The
		// timestamp must be in the format
		// `yyyy-mm-dd hh:mm:ss`.
		auto_extract_timestamp?: null | bool
		batch?:                  #."vector::sinks::util::batch::BatchConfig<vector::sinks::splunk_hec::common::util::SplunkHecDefaultBatchSettings>"
		compression?:            #."vector::sinks::util::buffer::compression::Compression"
		default_token!:          #."vector_common::sensitive_string::SensitiveString"
		encoding!:               #."vector::codecs::encoding::config::EncodingConfig"

		// The base URL of the Splunk instance.
		//
		// The scheme (`http` or `https`) must be specified. No path
		// should be included since the paths defined
		// by the [`Splunk`][splunk] API are used.
		//
		// [splunk]:
		// https://docs.splunk.com/Documentation/Splunk/8.0.0/Data/HECRESTendpoints
		endpoint!: net.AbsURL

		// Splunk HEC endpoint configuration.
		endpoint_target?: matchN(1, ["raw", "event"])
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"
		index?:    #."core::option::Option<vector::template::Template>"

		// Fields to be [added to Splunk index][splunk_field_index_docs].
		//
		// [splunk_field_index_docs]:
		// https://docs.splunk.com/Documentation/Splunk/8.0.0/Data/IFXandHEC
		indexed_fields?: [...#."vector_lookup::lookup_v2::ConfigValuePath"]
		request?:       #."vector::sinks::util::service::TowerRequestConfig"
		source?:        #."core::option::Option<vector::template::Template>"
		sourcetype?:    #."core::option::Option<vector::template::Template>"
		timestamp_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"
		tls?:           #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration of the `splunk_hec_metrics` sink.
	#: "vector::sinks::splunk_hec::metrics::config::HecMetricsSinkConfig": {
		acknowledgements?: #."vector::sinks::splunk_hec::common::acknowledgements::HecClientAcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::splunk_hec::common::util::SplunkHecDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"

		// Sets the default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with a period (`.`).
		default_namespace?: null | string
		default_token!:     #."vector_common::sensitive_string::SensitiveString"

		// The base URL of the Splunk instance.
		//
		// The scheme (`http` or `https`) must be specified. No path
		// should be included since the paths defined
		// by the [`Splunk`][splunk] API are used.
		//
		// [splunk]:
		// https://docs.splunk.com/Documentation/Splunk/8.0.0/Data/HECRESTendpoints
		endpoint!:   net.AbsURL
		host_key?:   #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		index?:      #."core::option::Option<vector::template::Template>"
		request?:    #."vector::sinks::util::service::TowerRequestConfig"
		source?:     #."core::option::Option<vector::template::Template>"
		sourcetype?: #."core::option::Option<vector::template::Template>"
		tls?:        #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `statsd` sink.
	#: "vector::sinks::statsd::config::StatsdSinkConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Sets the default namespace for any metrics sent.
		//
		// This namespace is only used if a metric has no existing
		// namespace. When a namespace is
		// present, it is used as a prefix to the metric name, and
		// separated with a period (`.`).
		default_namespace?: null | string
		...
	}, matchN(1, [matchN(2, [{
		address!:   #."vector::sinks::util::service::net::HostAndPort"
		keepalive?: #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// The size of the socket's send buffer.
		//
		// If set, the value of the setting is passed via the `SO_SNDBUF`
		// option.
		send_buffer_size?: null | int & <=9007199254740991.0 & >=0.0
		tls?:              #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}, {
		// Send over TCP.
		mode!: "tcp"
		...
	}]), matchN(2, [{
		address!: #."vector::sinks::util::service::net::HostAndPort"

		// The size of the socket's send buffer.
		//
		// If set, the value of the setting is passed via the `SO_SNDBUF`
		// option.
		send_buffer_size?: null | int & <=9007199254740991.0 & >=0.0
		...
	}, {
		// Send over UDP.
		mode!: "udp"
		...
	}]), matchN(2, [{
		path!: #."stdlib::PathBuf"

		// The size of the socket's send buffer.
		//
		// If set, the value of the setting is passed via the `SO_SNDBUF`
		// option.
		send_buffer_size?: null | int & <=9007199254740991.0 & >=0.0

		// The Unix socket mode to use.
		unix_mode?: matchN(1, ["Datagram", "Stream"])
		...
	}, {
		// Send over a Unix domain socket (UDS).
		mode!: "unix"
		...
	}])])])

	// Configuration of adaptive concurrency parameters.
	//
	// These parameters typically do not require changes from the
	// default, and incorrect values can lead to meta-stable or
	// unstable performance and sink behavior. Proceed with caution.
	#: "vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings": {
		// The fraction of the current value to set the new concurrency
		// limit when decreasing the limit.
		//
		// Valid values are greater than `0` and less than `1`. Smaller
		// values cause the algorithm to scale back rapidly
		// when latency increases.
		//
		// Note that the new limit is rounded down after applying this
		// ratio.
		decrease_ratio?: <=1.0 & >=0.0

		// The weighting of new measurements compared to older
		// measurements.
		//
		// Valid values are greater than `0` and less than `1`.
		//
		// ARC uses an exponentially weighted moving average (EWMA) of
		// past RTT measurements as a reference to compare with
		// the current RTT. Smaller values cause this reference to adjust
		// more slowly, which may be useful if a service has
		// unusually high response variability.
		ewma_alpha?: <=1.0 & >=0.0

		// The initial concurrency limit to use. If not specified, the
		// initial limit will be 1 (no concurrency).
		//
		// It is recommended to set this value to your service's average
		// limit if you're seeing that it takes a
		// long time to ramp up adaptive concurrency after a restart. You
		// can find this value by looking at the
		// `adaptive_concurrency_limit` metric.
		initial_concurrency?: int & <=9007199254740991.0 & >=1.0

		// The maximum concurrency limit.
		//
		// The adaptive request concurrency limit will not go above this
		// bound. This is put in place as a safeguard.
		max_concurrency_limit?: int & <=9007199254740991.0 & >=1.0

		// Scale of RTT deviations which are not considered anomalous.
		//
		// Valid values are greater than or equal to `0`, and we expect
		// reasonable values to range from `1.0` to `3.0`.
		//
		// When calculating the past RTT average, we also compute a
		// secondary “deviation” value that indicates how variable
		// those values are. We use that deviation when comparing the past
		// RTT average to the current measurements, so we
		// can ignore increases in RTT that are within an expected range.
		// This factor is used to scale up the deviation to
		// an appropriate range. Larger values cause the algorithm to
		// ignore larger increases in the RTT.
		rtt_deviation_scale?: <=9007199254740991.0 & >=0.0
		...
	}

	// Event batching behavior.
	#: "vector::sinks::util::batch::BatchConfig<vector::sinks::greptimedb::GreptimeDBDefaultBatchSettings>": {
		// The maximum size of a batch that is processed by a sink.
		//
		// This is based on the uncompressed size of the batched events,
		// before they are
		// serialized/compressed.
		max_bytes?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum size of a batch before it is flushed.
		max_events?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum age of a batch before it is flushed.
		timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
		...
	}

	// Event batching behavior.
	#: "vector::sinks::util::batch::BatchConfig<vector::sinks::splunk_hec::common::util::SplunkHecDefaultBatchSettings>": {
		// The maximum size of a batch that is processed by a sink.
		//
		// This is based on the uncompressed size of the batched events,
		// before they are
		// serialized/compressed.
		max_bytes?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum size of a batch before it is flushed.
		max_events?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum age of a batch before it is flushed.
		timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
		...
	}

	// Event batching behavior.
	#: "vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::BulkSizeBasedDefaultBatchSettings>": {
		// The maximum size of a batch that is processed by a sink.
		//
		// This is based on the uncompressed size of the batched events,
		// before they are
		// serialized/compressed.
		max_bytes?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum size of a batch before it is flushed.
		max_events?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum age of a batch before it is flushed.
		timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
		...
	}

	// Event batching behavior.
	#: "vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::RealtimeSizeBasedDefaultBatchSettings>": {
		// The maximum size of a batch that is processed by a sink.
		//
		// This is based on the uncompressed size of the batched events,
		// before they are
		// serialized/compressed.
		max_bytes?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum size of a batch before it is flushed.
		max_events?: null | int & <=9007199254740991.0 & >=0.0

		// The maximum age of a batch before it is flushed.
		timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
		...
	}

	// Compression configuration.
	//
	// All compression algorithms use the default compression level
	// unless otherwise specified.
	#: "vector::sinks::util::buffer::compression::Compression": matchN(1, [matchN(1, ["none", "gzip", "zlib", "zstd", "snappy"]), {
		// Compression algorithm.
		algorithm!: matchN(1, ["none", "gzip", "zlib", "zstd", "snappy"])
		level?: #."vector::sinks::util::buffer::compression::CompressionLevel"
		...
	}])

	// Compression level.
	#: "vector::sinks::util::buffer::compression::CompressionLevel": "none" | "fast" | "best" | "default" | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21

	// Outbound HTTP request settings.
	#: "vector::sinks::util::http::RequestConfig": matchN(2, [{
		// Additional HTTP headers to add to every HTTP request.
		headers?: [string]: string
		...
	}, {
		adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
		concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

		// The time window used for the `rate_limit_num` option.
		rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

		// The maximum number of requests allowed within the
		// `rate_limit_duration_secs` time window.
		rate_limit_num?: int & <=9007199254740991.0 & >=0.0

		// The maximum number of retries to make for failed requests.
		retry_attempts?: int & <=9007199254740991.0 & >=0.0

		// The amount of time to wait before attempting the first retry
		// for a failed request.
		//
		// After the first retry has failed, the fibonacci sequence is
		// used to select future backoffs.
		retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
		retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

		// The maximum amount of time to wait between retries.
		retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

		// The time a request can take before being aborted.
		//
		// Datadog highly recommends that you do not lower this value
		// below the service's internal timeout, as this could
		// create orphaned requests, pile on retries, and result in
		// duplicate data downstream.
		timeout_secs?: int & <=9007199254740991.0 & >=0.0
		...
	}])

	// The jitter mode to use for retry backoff behavior.
	#: "vector::sinks::util::retries::JitterMode": matchN(1, ["None", "Full"])

	// Middleware settings for outbound requests.
	//
	// Various settings can be configured, such as concurrency and
	// rate limits, timeouts, retry behavior, etc.
	//
	// Note that the retry backoff policy follows the Fibonacci
	// sequence.
	#: "vector::sinks::util::service::TowerRequestConfig": {
		adaptive_concurrency?: #."vector::sinks::util::adaptive_concurrency::AdaptiveConcurrencySettings"
		concurrency?:          #."vector::sinks::util::service::concurrency::Concurrency"

		// The time window used for the `rate_limit_num` option.
		rate_limit_duration_secs?: int & <=9007199254740991.0 & >=0.0

		// The maximum number of requests allowed within the
		// `rate_limit_duration_secs` time window.
		rate_limit_num?: int & <=9007199254740991.0 & >=0.0

		// The maximum number of retries to make for failed requests.
		retry_attempts?: int & <=9007199254740991.0 & >=0.0

		// The amount of time to wait before attempting the first retry
		// for a failed request.
		//
		// After the first retry has failed, the fibonacci sequence is
		// used to select future backoffs.
		retry_initial_backoff_secs?: int & <=9007199254740991.0 & >=1.0
		retry_jitter_mode?:          #."vector::sinks::util::retries::JitterMode"

		// The maximum amount of time to wait between retries.
		retry_max_duration_secs?: int & <=9007199254740991.0 & >=1.0

		// The time a request can take before being aborted.
		//
		// Datadog highly recommends that you do not lower this value
		// below the service's internal timeout, as this could
		// create orphaned requests, pile on retries, and result in
		// duplicate data downstream.
		timeout_secs?: int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration for outbound request concurrency.
	//
	// This can be set either to one of the below enum values or to a
	// positive integer, which denotes
	// a fixed concurrency limit.
	#: "vector::sinks::util::service::concurrency::Concurrency": matchN(1, ["none", "adaptive", int & <=9007199254740991.0 & >=0.0])

	// The address to connect to.
	//
	// Both IP addresses and hostnames/fully qualified domain names
	// (FQDNs) are accepted formats.
	//
	// The address _must_ include a port.
	#: "vector::sinks::util::service::net::HostAndPort": string

	// The URI component of a request.
	#: "vector::sinks::util::uri::UriSerde": string

	// Configuration for the `vector` sink.
	#: "vector::sinks::vector::config::VectorConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"

		// The downstream Vector address to which to connect.
		//
		// Both IP address and hostname are accepted formats.
		//
		// The address _must_ include a port.
		address!: net.AbsURL

		// Event batching behavior.
		batch?: {
			// The maximum size of a batch that is processed by a sink.
			//
			// This is based on the uncompressed size of the batched events,
			// before they are
			// serialized/compressed.
			max_bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum size of a batch before it is flushed.
			max_events?: null | int & <=9007199254740991.0 & >=0.0

			// The maximum age of a batch before it is flushed.
			timeout_secs?: null | <=9007199254740991.0 & >=-9007199254740991.0
			...
		}

		// Whether or not to compress requests.
		//
		// If set to `true`, requests are compressed with
		// [`gzip`][gzip_docs].
		//
		// [gzip_docs]: https://www.gzip.org/
		compression?: bool
		request?:     #."vector::sinks::util::service::TowerRequestConfig"
		tls?:         #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"

		// Version of the configuration.
		version?: matchN(1, [null, "2"])
		...
	}

	// Configuration for the `webhdfs` sink.
	#: "vector::sinks::webhdfs::config::WebHdfsConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		batch?:            #."vector::sinks::util::batch::BatchConfig<vector::sinks::util::batch::BulkSizeBasedDefaultBatchSettings>"
		compression?:      #."vector::sinks::util::buffer::compression::Compression"

		// An HDFS cluster consists of a single NameNode, a master server
		// that manages the file system namespace and regulates access to
		// files by clients.
		//
		// The endpoint is the HDFS's web restful HTTP API endpoint.
		//
		// For more information, see the [HDFS Architecture][hdfs_arch]
		// documentation.
		//
		// [hdfs_arch]:
		// https://hadoop.apache.org/docs/r3.3.4/hadoop-project-dist/hadoop-hdfs/HdfsDesign.html#NameNode_and_DataNodes
		endpoint?: string

		// A prefix to apply to all keys.
		//
		// Prefixes are useful for partitioning objects, such as by
		// creating a blob key that
		// stores blobs under a particular directory. If using a prefix
		// for this purpose, it must end
		// in `/` to act as a directory path. A trailing `/` is **not**
		// automatically added.
		//
		// The final file path is in the format of
		// `{root}/{prefix}{suffix}`.
		prefix?: string

		// The root path for WebHDFS.
		//
		// Must be a valid directory.
		//
		// The final file path is in the format of
		// `{root}/{prefix}{suffix}`.
		root?: string
		...
	}, #."vector::codecs::encoding::config::EncodingConfigWithFraming" & {
		...
	}])

	// Configuration for the `websocket` sink.
	#: "vector::sinks::websocket::config::WebSocketSinkConfig": {
		acknowledgements?: #."vector_core::config::AcknowledgementsConfig"
		auth?:             #."core::option::Option<vector::http::Auth>"
		encoding!:         #."vector::codecs::encoding::config::EncodingConfig"

		// The interval, in seconds, between sending [Ping][ping]s to the
		// remote peer.
		//
		// If this option is not configured, pings are not sent on an
		// interval.
		//
		// If the `ping_timeout` is not set, pings are still sent but
		// there is no expectation of pong
		// response times.
		//
		// [ping]: https://www.rfc-editor.org/rfc/rfc6455#section-5.5.2
		ping_interval?: null | int & <=9007199254740991.0 & >=1.0

		// The number of seconds to wait for a [Pong][pong] response from
		// the remote peer.
		//
		// If a response is not received within this time, the connection
		// is re-established.
		//
		// [pong]: https://www.rfc-editor.org/rfc/rfc6455#section-5.5.3
		ping_timeout?: null | int & <=9007199254740991.0 & >=1.0
		tls?:          #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"

		// The WebSocket URI to connect to.
		//
		// This should include the protocol and host, but can also include
		// the port, path, and any other valid part of a URI.
		uri!: string
		...
	}

	// Configurable sources in Vector.
	#: "vector::sources::Sources": matchN(1, [matchN(2, [#."vector::sources::amqp::AmqpSourceConfig", {
		// Collect events from AMQP 0.9.1 compatible brokers like
		// RabbitMQ.
		type!: "amqp"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::apache_metrics::ApacheMetricsConfig", {
		// Collect metrics from Apache's HTTPD server.
		type!: "apache_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::aws_ecs_metrics::AwsEcsMetricsSourceConfig", {
		// Collect Docker container stats for tasks running in AWS ECS and
		// AWS Fargate.
		type!: "aws_ecs_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::aws_kinesis_firehose::AwsKinesisFirehoseConfig", {
		// Collect logs from AWS Kinesis Firehose.
		type!: "aws_kinesis_firehose"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::aws_s3::AwsS3Config", {
		// Collect logs from AWS S3.
		type!: "aws_s3"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::aws_sqs::config::AwsSqsConfig", {
		// Collect logs from AWS SQS.
		type!: "aws_sqs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::datadog_agent::DatadogAgentConfig", {
		// Receive logs, metrics, and traces collected by a Datadog Agent.
		type!: "datadog_agent"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::demo_logs::DemoLogsConfig", {
		// Generate fake log events, which can be useful for testing and
		// demos.
		type!: "demo_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::dnstap::DnstapConfig", {
		// Collect DNS logs from a dnstap-compatible server.
		type!: "dnstap"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::docker_logs::DockerLogsConfig", {
		// Collect container logs from a Docker Daemon.
		type!: "docker_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::eventstoredb_metrics::EventStoreDbConfig", {
		// Receive metrics from collected by a EventStoreDB.
		type!: "eventstoredb_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::exec::ExecConfig", {
		// Collect output from a process running on the host.
		type!: "exec"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::file::FileConfig", {
		// Collect logs from files.
		type!: "file"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::file_descriptors::file_descriptor::FileDescriptorSourceConfig", {
		// Collect logs from a file descriptor.
		type!: "file_descriptor"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::fluent::FluentConfig", {
		// Collect logs from a Fluentd or Fluent Bit agent.
		type!: "fluent"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::gcp_pubsub::PubsubConfig", {
		// Fetch observability events from GCP's Pub/Sub messaging system.
		type!: "gcp_pubsub"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::heroku_logs::LogplexConfig", {
		// Collect logs from Heroku's Logplex, the router responsible for
		// receiving logs from your Heroku apps.
		type!: "heroku_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::host_metrics::HostMetricsConfig", {
		// Collect metric data from the local system.
		type!: "host_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::http_server::HttpConfig", {
		// Host an HTTP endpoint to receive logs.
		type!: "http"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::http_client::client::HttpClientConfig", {
		// Pull observability data from an HTTP server at a configured
		// interval.
		type!: "http_client"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::http_server::SimpleHttpConfig", {
		// Host an HTTP endpoint to receive logs.
		type!: "http_server"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::internal_logs::InternalLogsConfig", {
		// Expose internal log messages emitted by the running Vector
		// instance.
		type!: "internal_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::internal_metrics::InternalMetricsConfig", {
		// Expose internal metrics emitted by the running Vector instance.
		type!: "internal_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::journald::JournaldConfig", {
		// Collect logs from JournalD.
		type!: "journald"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::kafka::KafkaSourceConfig", {
		// Collect logs from Apache Kafka.
		type!: "kafka"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::kubernetes_logs::Config", {
		// Collect Pod logs from Kubernetes Nodes.
		type!: "kubernetes_logs"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::logstash::LogstashConfig", {
		// Collect logs from a Logstash agent.
		type!: "logstash"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::mongodb_metrics::MongoDbMetricsConfig", {
		// Collect metrics from the MongoDB database.
		type!: "mongodb_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::nats::NatsSourceConfig", {
		// Read observability data from subjects on the NATS messaging
		// system.
		type!: "nats"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::nginx_metrics::NginxMetricsConfig", {
		// Collect metrics from NGINX.
		type!: "nginx_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::opentelemetry::OpentelemetryConfig", {
		// Receive OTLP data through gRPC or HTTP.
		type!: "opentelemetry"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::postgresql_metrics::PostgresqlMetricsConfig", {
		// Collect metrics from the PostgreSQL database.
		type!: "postgresql_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::prometheus::pushgateway::PrometheusPushgatewayConfig", {
		// Receive metrics via the Prometheus Pushgateway protocol.
		type!: "prometheus_pushgateway"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::prometheus::remote_write::PrometheusRemoteWriteConfig", {
		// Receive metric via the Prometheus Remote Write protocol.
		type!: "prometheus_remote_write"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::prometheus::scrape::PrometheusScrapeConfig", {
		// Collect metrics from Prometheus exporters.
		type!: "prometheus_scrape"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::pulsar::PulsarSourceConfig", {
		// Collect logs from Apache Pulsar.
		type!: "pulsar"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::redis::RedisSourceConfig", {
		// Collect observability data from Redis.
		type!: "redis"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::socket::SocketConfig", {
		// Collect logs over a socket.
		type!: "socket"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::splunk_hec::SplunkConfig", {
		// Receive logs from Splunk.
		type!: "splunk_hec"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::static_metrics::StaticMetricsConfig", {
		// Produce static metrics defined in configuration.
		type!: "static_metrics"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::statsd::StatsdConfig", {
		// Collect metrics emitted by the StatsD aggregator.
		type!: "statsd"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::file_descriptors::stdin::StdinConfig", {
		// Collect logs sent via stdin.
		type!: "stdin"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::syslog::SyslogConfig", {
		// Collect logs sent via Syslog.
		type!: "syslog"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::config::unit_test::unit_test_components::UnitTestSourceConfig", {
		// Unit test.
		type!: "unit_test"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::config::unit_test::unit_test_components::UnitTestStreamSourceConfig", {
		// Unit test stream.
		type!: "unit_test_stream"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::sources::vector::VectorConfig", {
		// Collect observability data from a Vector instance.
		type!: "vector"
		...
	}]) & {
		...
	}])

	// Configuration for the `amqp` source.
	//
	// Supports AMQP version 0.9.1
	#: "vector::sources::amqp::AmqpSourceConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// The identifier for the consumer.
		consumer?:     string
		decoding?:     #."codecs::decoding::DeserializerConfig"
		exchange_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		framing?:      #."codecs::decoding::FramingConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		offset_key?:    #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The name of the queue to consume.
		queue?:             string
		routing_key_field?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		...
	}, #."vector::amqp::AmqpConfig" & {
		...
	}])

	// Configuration for the `apache_metrics` source.
	#: "vector::sources::apache_metrics::ApacheMetricsConfig": {
		// The list of `mod_status` endpoints to scrape metrics from.
		endpoints!: [...string]

		// The namespace of the metric.
		//
		// Disabled if empty.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		...
	}

	// Configuration for the `aws_ecs_metrics` source.
	#: "vector::sources::aws_ecs_metrics::AwsEcsMetricsSourceConfig": {
		// Base URI of the task metadata endpoint.
		//
		// If empty, the URI is automatically discovered based on the
		// latest version detected.
		//
		// By default:
		// - The version 4 endpoint base URI is stored in the environment
		// variable `ECS_CONTAINER_METADATA_URI_V4`.
		// - The version 3 endpoint base URI is stored in the environment
		// variable `ECS_CONTAINER_METADATA_URI`.
		// - The version 2 endpoint base URI is `169.254.170.2/v2/`.
		endpoint?: string

		// The namespace of the metric.
		//
		// Disabled if empty.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationSeconds"

		// The version of the task metadata endpoint to use.
		//
		// If empty, the version is automatically discovered based on
		// environment variables.
		//
		// By default:
		// - Version 4 is used if the environment variable
		// `ECS_CONTAINER_METADATA_URI_V4` is defined.
		// - Version 3 is used if the environment variable
		// `ECS_CONTAINER_METADATA_URI_V4` is not defined, but the
		// environment variable `ECS_CONTAINER_METADATA_URI` _is_ defined.
		// - Version 2 is used if neither of the environment variables
		// `ECS_CONTAINER_METADATA_URI_V4` or
		// `ECS_CONTAINER_METADATA_URI` are defined.
		version?: matchN(1, ["v2", "v3", "v4"])
		...
	}

	// Configuration for the `aws_kinesis_firehose` source.
	#: "vector::sources::aws_kinesis_firehose::AwsKinesisFirehoseConfig": {
		access_key?: #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// A list of access keys to authenticate requests against.
		//
		// AWS Kinesis Firehose can be configured to pass along a
		// user-configurable access key with each request. If
		// configured, `access_keys` should be set to the same value.
		// Otherwise, all requests are allowed.
		access_keys?: null | [...#."vector_common::sensitive_string::SensitiveString"]
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"
		decoding?:         #."codecs::decoding::DeserializerConfig"
		framing?:          #."codecs::decoding::FramingConfig"
		keepalive?:        #."vector::http::KeepaliveConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The compression scheme to use for decompressing records within
		// the Firehose message.
		//
		// Some services, like AWS CloudWatch Logs, [compresses the events
		// with gzip][events_with_gzip],
		// before sending them AWS Kinesis Firehose. This option can be
		// used to automatically decompress
		// them before forwarding them to the next component.
		//
		// Note that this is different from [Content encoding
		// option][encoding_option] of the
		// Firehose HTTP endpoint destination. That option controls the
		// content encoding of the entire HTTP request.
		//
		// [events_with_gzip]:
		// https://docs.aws.amazon.com/firehose/latest/dev/writing-with-cloudwatch-logs.html
		// [encoding_option]:
		// https://docs.aws.amazon.com/firehose/latest/dev/create-destination.html#create-destination-http
		record_compression?: matchN(1, ["auto", "none", "gzip"])

		// Whether or not to store the AWS Firehose Access Key in event
		// secrets.
		//
		// If set to `true`, when incoming requests contains an access key
		// sent by AWS Firehose, it is kept in the
		// event secrets as "aws_kinesis_firehose_access_key".
		store_access_key!: bool
		tls?:              #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `aws_s3` source.
	#: "vector::sources::aws_s3::AwsS3Config": matchN(2, [{
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// The ARN of an [IAM role][iam_role] to assume at startup.
		//
		// [iam_role]:
		// https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html
		assume_role?: null | string
		auth?:        #."vector::aws::auth::AwsAuthentication"

		// The compression scheme used for decompressing objects retrieved
		// from S3.
		compression?: matchN(1, ["auto", "none", "gzip", "zstd"])
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."codecs::decoding::FramingConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		multiline?:     #."core::option::Option<vector::sources::util::multiline_config::MultilineConfig>"

		// Configuration options for SQS.
		sqs?: matchN(1, [null, matchN(2, [{
			// Number of concurrent tasks to create for polling the queue for
			// messages.
			//
			// Defaults to the number of available CPUs on the system.
			//
			// Should not typically need to be changed, but it can sometimes
			// be beneficial to raise this
			// value when there is a high rate of messages being pushed into
			// the queue and the objects
			// being fetched are small. In these cases, system resources may
			// not be fully utilized without
			// fetching more messages per second, as the SQS message
			// consumption rate affects the S3 object
			// retrieval rate.
			client_concurrency?: null | int & <=9007199254740991.0 & >=1.0

			// Whether to delete non-retryable messages.
			//
			// If a message is rejected by the sink and not retryable, it is
			// deleted from the queue.
			delete_failed_message?: bool

			// Whether to delete the message once it is processed.
			//
			// It can be useful to set this to `false` for debugging or during
			// the initial setup.
			delete_message?: bool

			// Maximum number of messages to poll from SQS in a batch
			//
			// Defaults to 10
			//
			// Should be set to a smaller value when the files are large to
			// help prevent the ingestion of
			// one file from causing the other files to exceed the
			// visibility_timeout. Valid values are 1 - 10
			max_number_of_messages?: int & <=4294967295.0 & >=0.0

			// How long to wait while polling the queue for new messages, in
			// seconds.
			//
			// Generally, this should not be changed unless instructed to do
			// so, as if messages are available,
			// they are always consumed, regardless of the value of
			// `poll_secs`.
			poll_secs?: int & <=4294967295.0 & >=0.0

			// The URL of the SQS queue to poll for bucket notifications.
			queue_url!:   net.AbsURL
			tls_options?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"

			// The visibility timeout to use for messages, in seconds.
			//
			// This controls how long a message is left unavailable after it
			// is received. If a message is received, and
			// takes longer than `visibility_timeout_secs` to process and
			// delete the message from the queue, it is made available again
			// for another consumer.
			//
			// This can happen if there is an issue between consuming a
			// message and deleting it.
			visibility_timeout_secs?: int & <=4294967295.0 & >=0.0
			...
		}, {
			// The connection timeout for AWS requests
			//
			// Limits the amount of time allowed to initiate a socket
			// connection.
			connect_timeout_seconds?: null | int & <=9007199254740991.0 & >=0.0

			// The operation timeout for AWS requests
			//
			// Limits the amount of time allowed for an operation to be fully
			// serviced; an
			// operation represents the full request/response lifecycle of a
			// call to a service.
			// Take care when configuring this settings to allow enough time
			// for the polling
			// interval configured in `poll_secs`
			operation_timeout_seconds?: null | int & <=9007199254740991.0 & >=0.0

			// The read timeout for AWS requests
			//
			// Limits the amount of time allowed to read the first byte of a
			// response from the
			// time the request is initiated. Take care when configuring this
			// settings to allow
			// enough time for the polling interval configured in `poll_secs`
			read_timeout_seconds?: null | int & <=9007199254740991.0 & >=0.0
			...
		}])])

		// The strategy to use to consume objects from S3.
		strategy?:    "sqs"
		tls_options?: #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Configuration for the `aws_sqs` source.
	#: "vector::sources::aws_sqs::config::AwsSqsConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		auth?:             #."vector::aws::auth::AwsAuthentication"

		// Number of concurrent tasks to create for polling the queue for
		// messages.
		//
		// Defaults to the number of available CPUs on the system.
		//
		// Should not typically need to be changed, but it can sometimes
		// be beneficial to raise this
		// value when there is a high rate of messages being pushed into
		// the queue and the messages
		// being fetched are small. In these cases, system resources may
		// not be fully utilized without
		// fetching more messages per second, as it spends more time
		// fetching the messages than
		// processing them.
		client_concurrency?: null | int & <=9007199254740991.0 & >=1.0
		decoding?:           #."codecs::decoding::DeserializerConfig"

		// Whether to delete the message once it is processed.
		//
		// It can be useful to set this to `false` for debugging or during
		// the initial setup.
		delete_message?: bool
		framing?:        #."codecs::decoding::FramingConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// How long to wait while polling the queue for new messages, in
		// seconds.
		//
		// Generally, this should not be changed unless instructed to do
		// so, as if messages are available,
		// they are always consumed, regardless of the value of
		// `poll_secs`.
		poll_secs?: int & <=4294967295.0 & >=0.0

		// The URL of the SQS queue to poll for messages.
		queue_url!: string
		tls?:       #."core::option::Option<vector_core::tls::settings::TlsConfig>"

		// The visibility timeout to use for messages, in seconds.
		//
		// This controls how long a message is left unavailable after it
		// is received. If a message is received, and
		// takes longer than `visibility_timeout_secs` to process and
		// delete the message from the queue, it is made available again
		// for another consumer.
		//
		// This can happen if there is an issue between consuming a
		// message and deleting it.
		visibility_timeout_secs?: int & <=4294967295.0 & >=0.0
		...
	}, #."vector::aws::region::RegionOrEndpoint" & {
		...
	}])

	// Configuration for the `datadog_agent` source.
	#: "vector::sources::datadog_agent::DatadogAgentConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"
		decoding?:         #."codecs::decoding::DeserializerConfig"

		// If this is set to `true`, logs are not accepted by the
		// component.
		disable_logs?: bool

		// If this is set to `true`, metrics (beta) are not accepted by
		// the component.
		disable_metrics?: bool

		// If this is set to `true`, traces (alpha) are not accepted by
		// the component.
		disable_traces?: bool
		framing?:        #."codecs::decoding::FramingConfig"
		keepalive?:      #."vector::http::KeepaliveConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// If this is set to `true`, logs, metrics (beta), and traces
		// (alpha) are sent to different outputs.
		//
		// For a source component named `agent`, the received logs,
		// metrics (beta), and traces (alpha) can then be
		// configured as input to other components by specifying
		// `agent.logs`, `agent.metrics`, and
		// `agent.traces`, respectively.
		multiple_outputs?: bool

		// If this is set to `true`, when log events contain the field
		// `ddtags`, the string value that
		// contains a list of key:value pairs set by the Agent is parsed
		// and expanded into an array.
		parse_ddtags?: bool

		// If this is set to `true`, when incoming events contain a
		// Datadog API key, it is
		// stored in the event metadata and used if the event is sent to a
		// Datadog sink.
		store_api_key?: bool
		tls?:           #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `demo_logs` source.
	#: "vector::sources::demo_logs::DemoLogsConfig": matchN(2, [{
		// The total number of lines to output.
		//
		// By default, the source continuously prints logs (infinitely).
		count?:    int & <=9007199254740991.0 & >=0.0
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."codecs::decoding::FramingConfig"
		interval?: #."serde_with::DurationFractionalSeconds"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		...
	}, matchN(1, [{
		// Lines are chosen at random from the list specified using
		// `lines`.
		format!: "shuffle"

		// The list of lines to output.
		lines!: [...string]

		// If `true`, each output line starts with an increasing sequence
		// number, beginning with 0.
		sequence?: bool
		...
	}, {
		// Randomly generated logs in [Apache common][apache_common]
		// format.
		//
		// [apache_common]:
		// https://httpd.apache.org/docs/current/logs.html#common
		format!: "apache_common"
		...
	}, {
		// Randomly generated logs in [Apache error][apache_error] format.
		//
		// [apache_error]:
		// https://httpd.apache.org/docs/current/logs.html#errorlog
		format!: "apache_error"
		...
	}, {
		// Randomly generated logs in Syslog format ([RFC
		// 5424][syslog_5424]).
		//
		// [syslog_5424]: https://tools.ietf.org/html/rfc5424
		format!: "syslog"
		...
	}, {
		// Randomly generated logs in Syslog format ([RFC
		// 3164][syslog_3164]).
		//
		// [syslog_3164]: https://tools.ietf.org/html/rfc3164
		format!: "bsd_syslog"
		...
	}, {
		// Randomly generated HTTP server logs in [JSON][json] format.
		//
		// [json]: https://en.wikipedia.org/wiki/JSON
		format!: "json"
		...
	}])])

	// Configuration for the `dnstap` source.
	#: "vector::sources::dnstap::DnstapConfig": matchN(2, [{
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// settings.
		log_namespace?: null | bool

		// Whether to downcase all DNSTAP hostnames received for
		// consistency
		lowercase_hostnames?: bool

		// Maximum number of frames that can be processed concurrently.
		max_frame_handling_tasks?: null | int & <=4294967295.0 & >=0.0

		// Maximum DNSTAP frame length that the source accepts.
		//
		// If any frame is longer than this, it is discarded.
		max_frame_length?: int & <=9007199254740991.0 & >=0.0

		// Whether or not to concurrently process DNSTAP frames.
		multithreaded?: null | bool

		// Whether or not to skip parsing or decoding of DNSTAP frames.
		//
		// If set to `true`, frames are not parsed or decoded. The raw
		// frame data is set as a field on the event
		// (called `rawData`) and encoded as a base64 string.
		raw_data_only?: null | bool
		...
	}, matchN(1, [matchN(2, [{
		address!: #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// Maximum duration to keep each connection open. Connections open
		// for longer than this duration are closed.
		//
		// This is helpful for load balancing long-lived connections.
		max_connection_duration_secs?: null | int & <=9007199254740991.0 & >=0.0
		permit_origin?:                #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"
		port_key?:                     #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The size of the receive buffer used for each connection.
		receive_buffer_bytes?:  null | int & <=9007199254740991.0 & >=0.0
		shutdown_timeout_secs?: #."serde_with::DurationSeconds"
		tls?:                   #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}, {
		// Listen on TCP.
		mode!: "tcp"
		...
	}]), matchN(2, [{
		// Unix file mode bits to be applied to the unix socket file as
		// its designated file permissions.
		//
		// Note: The file mode value can be specified in any numeric
		// format supported by your configuration
		// language, but it is most intuitive to use an octal number.
		socket_file_mode?: null | int & <=4294967295.0 & >=0.0
		socket_path!:      #."stdlib::PathBuf"

		// The size, in bytes, of the receive buffer used for the socket.
		//
		// This should not typically needed to be changed.
		socket_receive_buffer_size?: null | int & <=9007199254740991.0 & >=0.0

		// The size, in bytes, of the send buffer used for the socket.
		//
		// This should not typically needed to be changed.
		socket_send_buffer_size?: null | int & <=9007199254740991.0 & >=0.0
		...
	}, {
		// Listen on a Unix domain socket
		mode!: "unix"
		...
	}])])])

	// Configuration for the `docker_logs` source.
	#: "vector::sources::docker_logs::DockerLogsConfig": {
		// Enables automatic merging of partial events.
		auto_partial_merge?: bool

		// Docker host to connect to.
		//
		// Use an HTTPS URL to enable TLS encryption.
		//
		// If absent, the `DOCKER_HOST` environment variable is used. If
		// `DOCKER_HOST` is also absent,
		// the default Docker local socket (`/var/run/docker.sock` on Unix
		// platforms,
		// `//./pipe/docker_engine` on Windows) is used.
		docker_host?: null | string

		// A list of container IDs or names of containers to exclude from
		// log collection.
		//
		// Matching is prefix first, so specifying a value of `foo` would
		// match any container named `foo` as well as any
		// container whose name started with `foo`. This applies equally
		// whether matching container IDs or names.
		//
		// By default, the source collects logs for all containers. If
		// `exclude_containers` is configured, any
		// container that matches a configured exclusion is excluded even
		// if it is also included with
		// `include_containers`, so care should be taken when using prefix
		// matches as they cannot be overridden by a
		// corresponding entry in `include_containers`, for example,
		// excluding `foo` by attempting to include `foo-specific-id`.
		//
		// This can be used in conjunction with `include_containers`.
		exclude_containers?: null | [...string]
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// A list of container IDs or names of containers to include in
		// log collection.
		//
		// Matching is prefix first, so specifying a value of `foo` would
		// match any container named `foo` as well as any
		// container whose name started with `foo`. This applies equally
		// whether matching container IDs or names.
		//
		// By default, the source collects logs for all containers. If
		// `include_containers` is configured, only
		// containers that match a configured inclusion and are also not
		// excluded get matched.
		//
		// This can be used in conjunction with `exclude_containers`.
		include_containers?: null | [...string]

		// A list of image names to match against.
		//
		// If not provided, all images are included.
		include_images?: null | [...string]

		// A list of container object labels to match against when
		// filtering running containers.
		//
		// Labels should follow the syntax described in the [Docker object
		// labels](https://docs.docker.com/config/labels-custom-metadata/)
		// documentation.
		include_labels?: null | [...string]

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		multiline?:     #."core::option::Option<vector::sources::util::multiline_config::MultilineConfig>"

		// Overrides the name of the log field used to mark an event as
		// partial.
		//
		// If `auto_partial_merge` is disabled, partial events are emitted
		// with a log field, set by this
		// configuration value, indicating that the event is not complete.
		partial_event_marker_field?: null | string
		retry_backoff_secs?:         #."serde_with::DurationSeconds"

		// Configuration of TLS when connecting to the Docker daemon.
		//
		// Only relevant when connecting to Docker with an HTTPS URL.
		//
		// If not configured, the environment variable `DOCKER_CERT_PATH`
		// is used. If `DOCKER_CERT_PATH` is absent, then` DOCKER_CONFIG`
		// is used. If both environment variables are absent, the
		// certificates in `~/.docker/` are read.
		tls?: matchN(1, [null, {
			ca_file!:  #."stdlib::PathBuf"
			crt_file!: #."stdlib::PathBuf"
			key_file!: #."stdlib::PathBuf"
			...
		}])
		...
	}

	// Configuration for the `eventstoredb_metrics` source.
	#: "vector::sources::eventstoredb_metrics::EventStoreDbConfig": {
		// Overrides the default namespace for the metrics emitted by the
		// source.
		//
		// By default, `eventstoredb` is used.
		default_namespace?: null | string

		// Endpoint to scrape stats from.
		endpoint?:             string
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		...
	}

	// Configuration for the `exec` source.
	#: "vector::sources::exec::ExecConfig": {
		// Whether or not to clear the environment before setting custom
		// environment variables.
		clear_environment?: bool

		// The command to run, plus any arguments required.
		command!: [...string]
		decoding?: #."codecs::decoding::DeserializerConfig"

		// Custom environment variables to set or update when running the
		// command.
		// If a variable name already exists in the environment, its value
		// is replaced.
		environment?: null | {
			[string]: string
		}
		framing?: #."core::option::Option<codecs::decoding::FramingConfig>"

		// Whether or not the output from stderr should be included when
		// generating events.
		include_stderr?: bool

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum buffer size allowed before a log event is
		// generated.
		maximum_buffer_size_bytes?: int & <=9007199254740991.0 & >=0.0

		// Mode of operation for running the command.
		mode!: matchN(1, ["scheduled", "streaming"])

		// Configuration options for scheduled commands.
		scheduled?: matchN(1, [null, {
			// The interval, in seconds, between scheduled command runs.
			//
			// If the command takes longer than `exec_interval_secs` to run,
			// it is killed.
			exec_interval_secs?: int & <=9007199254740991.0 & >=0.0
			...
		}])

		// Configuration options for streaming commands.
		streaming?: matchN(1, [null, {
			// The amount of time, in seconds, before rerunning a streaming
			// command that exited.
			respawn_interval_secs?: int & <=9007199254740991.0 & >=0.0

			// Whether or not the command should be rerun if the command
			// exits.
			respawn_on_exit?: bool
			...
		}])
		working_directory?: #."core::option::Option<std::path::PathBuf>"
		...
	}

	// Configuration for the `file` source.
	#: "vector::sources::file::FileConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		data_dir?:         #."core::option::Option<std::path::PathBuf>"

		// Character set encoding.
		encoding?: matchN(1, [null, {
			// Encoding of the source messages.
			//
			// Takes one of the encoding [label
			// strings](https://encoding.spec.whatwg.org/#concept-encoding-get)
			// defined as
			// part of the [Encoding
			// Standard](https://encoding.spec.whatwg.org/).
			//
			// When set, the messages are transcoded from the specified
			// encoding to UTF-8, which is the encoding that is
			// assumed internally for string-like data. Enable this
			// transcoding operation if you need your data to
			// be in UTF-8 for further processing. At the time of transcoding,
			// any malformed sequences (that can't be mapped to
			// UTF-8) is replaced with the Unicode [REPLACEMENT
			// CHARACTER](https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character)
			// and warnings are
			// logged.
			charset!: string
			...
		}])

		// Array of file patterns to exclude.
		// [Globbing](https://vector.dev/docs/reference/configuration/sources/file/#globbing)
		// is supported.
		//
		// Takes precedence over the `include` option. Note: The `exclude`
		// patterns are applied _after_ the attempt to glob everything
		// in `include`. This means that all files are first matched by
		// `include` and then filtered by the `exclude`
		// patterns. This can be impactful if `include` contains
		// directories with contents that are not accessible.
		exclude?: [...#."stdlib::PathBuf"]
		file_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// Configuration for how files should be identified.
		//
		// This is important for `checkpointing` when file rotation is
		// used.
		fingerprint?: matchN(1, [{
			// Maximum number of bytes to use, from the lines that are read,
			// for generating the checksum.
			bytes?: null | int & <=9007199254740991.0 & >=0.0

			// The number of bytes to skip ahead (or ignore) when reading the
			// data used for generating the checksum.
			// If the file is compressed, the number of bytes refer to the
			// header in the uncompressed content. Only
			// gzip is supported at this time.
			//
			// This can be helpful if all files share a common header that
			// should be skipped.
			ignored_header_bytes?: int & <=9007199254740991.0 & >=0.0

			// The number of lines to read for generating the checksum.
			//
			// The number of lines are determined from the uncompressed
			// content if the file is compressed. Only
			// gzip is supported at this time.
			//
			// If the file has less than this amount of lines, it won’t be
			// read at all.
			lines?: int & <=9007199254740991.0 & >=0.0

			// Read lines from the beginning of the file and compute a
			// checksum over them.
			strategy!: "checksum"
			...
		}, {
			// Use the [device and inode][inode] as the identifier.
			//
			// [inode]: https://en.wikipedia.org/wiki/Inode
			strategy!: "device_and_inode"
			...
		}])
		glob_minimum_cooldown_ms?: #."serde_with::DurationMilliSeconds"
		host_key?:                 #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// Whether or not to ignore existing checkpoints when determining
		// where to start reading a file.
		//
		// Checkpoints are still written normally.
		ignore_checkpoints?: null | bool

		// Ignore missing files when fingerprinting.
		//
		// This may be useful when used with source directories containing
		// dangling symlinks.
		ignore_not_found?: bool

		// Ignore files with a data modification date older than the
		// specified number of seconds.
		ignore_older_secs?: null | int & <=9007199254740991.0 & >=0.0

		// Array of file patterns to include.
		// [Globbing](https://vector.dev/docs/reference/configuration/sources/file/#globbing)
		// is supported.
		include!: [...#."stdlib::PathBuf"]
		internal_metrics?: #."vector::internal_events::file::FileInternalMetricsConfig"

		// String sequence used to separate one file line from another.
		line_delimiter?: string

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum size of a line before it is discarded.
		//
		// This protects against malformed lines or tailing incorrect
		// files.
		max_line_bytes?: int & <=9007199254740991.0 & >=0.0

		// Max amount of bytes to read from a single file before switching
		// over to the next file.
		// **Note:** This does not apply when `oldest_first` is `true`.
		//
		// This allows distributing the reads more or less evenly across
		// the files.
		max_read_bytes?: int & <=9007199254740991.0 & >=0.0

		// String value used to identify the start of a multi-line
		// message.
		message_start_indicator?: null | string

		// How long to wait for more data when aggregating a multi-line
		// message, in milliseconds.
		multi_line_timeout?: int & <=9007199254740991.0 & >=0.0
		multiline?:          #."core::option::Option<vector::sources::util::multiline_config::MultilineConfig>"
		offset_key?:         #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// Instead of balancing read capacity fairly across all watched
		// files, prioritize draining the oldest files before moving on
		// to read data from more recent files.
		oldest_first?: bool
		read_from?:    #."file_source::ReadFromConfig"

		// After reaching EOF, the number of seconds to wait before
		// removing the file, unless new data is written.
		//
		// If not specified, files are not removed.
		remove_after_secs?: null | int & <=9007199254740991.0 & >=0.0
		rotate_wait_secs?:  #."serde_with::DurationSeconds"

		// Whether or not to start reading from the beginning of a new
		// file.
		start_at_beginning?: null | bool
		...
	}

	// Configuration for the `file_descriptor` source.
	#: "vector::sources::file_descriptors::file_descriptor::FileDescriptorSourceConfig": {
		decoding?: #."codecs::decoding::DeserializerConfig"

		// The file descriptor number to read from.
		fd!:       int & <=4294967295.0 & >=0.0
		framing?:  #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum buffer size, in bytes, of incoming messages.
		//
		// Messages larger than this are truncated.
		max_length?: int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration for the `stdin` source.
	#: "vector::sources::file_descriptors::stdin::StdinConfig": {
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum buffer size, in bytes, of incoming messages.
		//
		// Messages larger than this are truncated.
		max_length?: int & <=9007199254740991.0 & >=0.0
		...
	}

	// Configuration for the `fluent` source.
	#: "vector::sources::fluent::FluentConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		permit_origin?: #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"

		// The size of the receive buffer used for each connection.
		//
		// This generally should not need to be changed.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}

	// Configuration for the `gcp_pubsub` source.
	#: "vector::sources::gcp_pubsub::PubsubConfig": matchN(2, [{
		// The acknowledgement deadline, in seconds, to use for this
		// stream.
		//
		// Messages that are not acknowledged when this deadline expires
		// may be retransmitted.
		ack_deadline_seconds?: null | int & <=65535.0 & >=0.0
		ack_deadline_secs?:    #."serde_with::DurationSeconds"
		acknowledgements?:     #."vector_core::config::SourceAcknowledgementsConfig"
		decoding?:             #."codecs::decoding::DeserializerConfig"

		// The endpoint from which to pull data.
		endpoint?: string
		framing?:  #."codecs::decoding::FramingConfig"

		// The number of messages in a response to mark a stream as
		// "busy". This is used to determine if more streams should be
		// started.
		//
		// The GCP Pub/Sub servers send responses with 100 or more
		// messages when
		// the subscription is busy.
		full_response_size?: int & <=9007199254740991.0 & >=0.0
		keepalive_secs?:     #."serde_with::DurationFractionalSeconds"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum number of concurrent stream connections to open at
		// once.
		max_concurrency?:   int & <=9007199254740991.0 & >=0.0
		poll_time_seconds?: #."serde_with::DurationFractionalSeconds"

		// The project name from which to pull logs.
		project!: string

		// The amount of time, in seconds, to wait between retry attempts
		// after an error.
		retry_delay_seconds?: null | <=9007199254740991.0 & >=-9007199254740991.0
		retry_delay_secs?:    #."serde_with::DurationFractionalSeconds"

		// The subscription within the project which is configured to
		// receive logs.
		subscription!: string
		tls?:          #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}, #."vector::gcp::GcpAuthConfig" & {
		...
	}])

	// Configuration for `heroku_logs` source.
	#: "vector::sources::heroku_logs::LogplexConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"
		auth?:             #."core::option::Option<vector::sources::util::http::auth::HttpSourceAuthConfig>"
		decoding?:         #."codecs::decoding::DeserializerConfig"
		framing?:          #."codecs::decoding::FramingConfig"
		keepalive?:        #."vector::http::KeepaliveConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// A list of URL query parameters to include in the log event.
		//
		// Accepts the wildcard (`*`) character for query parameters
		// matching a specified pattern.
		//
		// Specifying "*" results in all query parameters included in the
		// log event.
		//
		// These override any values included in the body with conflicting
		// names.
		query_parameters?: [...string]
		tls?: #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Filtering configuration.
	#: "vector::sources::host_metrics::FilterList": {
		// Any patterns which should be excluded.
		//
		// The patterns are matched using globbing.
		excludes?: null | [...string]

		// Any patterns which should be included.
		//
		// The patterns are matched using globbing.
		includes?: null | [...string]
		...
	}

	// Configuration for the `host_metrics` source.
	#: "vector::sources::host_metrics::HostMetricsConfig": {
		// Options for the cgroups (controller groups) metrics collector.
		//
		// This collector is only available on Linux systems, and only
		// supports either version 2 or hybrid cgroups.
		cgroups?: matchN(1, [null, {
			base?:     #."core::option::Option<std::path::PathBuf>"
			base_dir?: #."core::option::Option<std::path::PathBuf>"
			groups?:   #."vector::sources::host_metrics::FilterList"

			// The number of levels of the cgroups hierarchy for which to
			// report metrics.
			//
			// A value of `1` means the root or named cgroup.
			levels?: int & <=9007199254740991.0 & >=0.0
			...
		}])

		// The list of host metric collector services to use.
		//
		// Defaults to all collectors.
		collectors?: null | [...matchN(1, ["cgroups", "cpu", "process", "disk", "filesystem", "load", "host", "memory", "network"])]

		// Options for the disk metrics collector.
		disk?: {
			devices?: #."vector::sources::host_metrics::FilterList"
			...
		}

		// Options for the filesystem metrics collector.
		filesystem?: {
			devices?:     #."vector::sources::host_metrics::FilterList"
			filesystems?: #."vector::sources::host_metrics::FilterList"
			mountpoints?: #."vector::sources::host_metrics::FilterList"
			...
		}

		// Overrides the default namespace for the metrics emitted by the
		// source.
		namespace?: null | string

		// Options for the network metrics collector.
		network?: {
			devices?: #."vector::sources::host_metrics::FilterList"
			...
		}

		// Options for the process metrics collector.
		process?: {
			processes?: #."vector::sources::host_metrics::FilterList"
			...
		}
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		...
	}

	// Configuration for the `http_client` source.
	#: "vector::sources::http_client::client::HttpClientConfig": {
		auth?:     #."core::option::Option<vector::http::Auth>"
		decoding?: #."codecs::decoding::DeserializerConfig"

		// The HTTP endpoint to collect events from.
		//
		// The full path must be specified.
		endpoint!: string
		framing?:  #."codecs::decoding::FramingConfig"

		// Headers to apply to the HTTP requests.
		//
		// One or more values for the same header can be provided.
		headers?: [string]: [...string]

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		method?:        #."vector::sources::util::http::method::HttpMethod"

		// Custom parameters for the HTTP request query string.
		//
		// One or more values for the same parameter key can be provided.
		//
		// The parameters provided in this option are appended to any
		// parameters
		// manually provided in the `endpoint` option.
		query?: [string]: [...string]
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		scrape_timeout_secs?:  #."serde_with::DurationFractionalSeconds"
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	#: "vector::sources::http_server::HttpConfig": #."vector::sources::http_server::SimpleHttpConfig"

	// Configuration for the `http_server` source.
	#: "vector::sources::http_server::SimpleHttpConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"
		auth?:             #."core::option::Option<vector::sources::util::http::auth::HttpSourceAuthConfig>"

		// Configures how events are decoded from raw bytes.
		decoding?: matchN(1, [null, matchN(1, [{
			// Uses the raw bytes as-is.
			codec!: "bytes"
			...
		}, matchN(2, [{
			// JSON-specific decoding options.
			json?: {
				// Determines whether or not to replace invalid UTF-8 sequences
				// instead of failing.
				//
				// When true, invalid UTF-8 sequences are replaced with the
				// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
				//
				// [U+FFFD]:
				// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
				lossy?: bool
				...
			}
			...
		}, {
			// Decodes the raw bytes as [JSON][json].
			//
			// [json]: https://www.json.org/
			codec!: "json"
			...
		}]), matchN(2, [{
			// Protobuf-specific decoding options.
			protobuf?: {
				desc_file!: #."stdlib::PathBuf"

				// message type. e.g package.message
				message_type!: string
				...
			}
			...
		}, {
			// Decodes the raw bytes as [protobuf][protobuf].
			//
			// [protobuf]: https://protobuf.dev/
			codec!: "protobuf"
			...
		}]), matchN(2, [{
			// Syslog-specific decoding options.
			syslog?: {
				// Determines whether or not to replace invalid UTF-8 sequences
				// instead of failing.
				//
				// When true, invalid UTF-8 sequences are replaced with the
				// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
				//
				// [U+FFFD]:
				// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
				lossy?: bool
				...
			}
			...
		}, {
			// Decodes the raw bytes as a Syslog message.
			//
			// Decodes either as the [RFC 3164][rfc3164]-style format ("old"
			// style) or the
			// [RFC 5424][rfc5424]-style format ("new" style, includes
			// structured data).
			//
			// [rfc3164]: https://www.ietf.org/rfc/rfc3164.txt
			// [rfc5424]: https://www.ietf.org/rfc/rfc5424.txt
			codec!: "syslog"
			...
		}]), {
			// Decodes the raw bytes as [native Protocol Buffers
			// format][vector_native_protobuf].
			//
			// This codec is **[experimental][experimental]**.
			//
			// [vector_native_protobuf]:
			// https://github.com/vectordotdev/vector/blob/master/lib/vector-core/proto/event.proto
			// [experimental]:
			// https://vector.dev/highlights/2022-03-31-native-event-codecs
			codec!: "native"
			...
		}, matchN(2, [{
			// Vector's native JSON-specific decoding options.
			native_json?: {
				// Determines whether or not to replace invalid UTF-8 sequences
				// instead of failing.
				//
				// When true, invalid UTF-8 sequences are replaced with the
				// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
				//
				// [U+FFFD]:
				// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
				lossy?: bool
				...
			}
			...
		}, {
			// Decodes the raw bytes as [native JSON
			// format][vector_native_json].
			//
			// This codec is **[experimental][experimental]**.
			//
			// [vector_native_json]:
			// https://github.com/vectordotdev/vector/blob/master/lib/codecs/tests/data/native_encoding/schema.cue
			// [experimental]:
			// https://vector.dev/highlights/2022-03-31-native-event-codecs
			codec!: "native_json"
			...
		}]), matchN(2, [{
			// GELF-specific decoding options.
			gelf?: {
				// Determines whether or not to replace invalid UTF-8 sequences
				// instead of failing.
				//
				// When true, invalid UTF-8 sequences are replaced with the
				// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
				//
				// [U+FFFD]:
				// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
				lossy?: bool
				...
			}
			...
		}, {
			// Decodes the raw bytes as a [GELF][gelf] message.
			//
			// This codec is experimental for the following reason:
			//
			// The GELF specification is more strict than the actual Graylog
			// receiver.
			// Vector's decoder currently adheres more strictly to the GELF
			// spec, with
			// the exception that some characters such as `@` are allowed in
			// field names.
			//
			// Other GELF codecs such as Loki's, use a [Go
			// SDK][implementation] that is maintained
			// by Graylog, and is much more relaxed than the GELF spec.
			//
			// Going forward, Vector will use that [Go SDK][implementation] as
			// the reference implementation, which means
			// the codec may continue to relax the enforcement of
			// specification.
			//
			// [gelf]: https://docs.graylog.org/docs/gelf
			// [implementation]:
			// https://github.com/Graylog2/go-gelf/blob/v2/gelf/reader.go
			codec!: "gelf"
			...
		}]), matchN(2, [{
			// Influxdb-specific decoding options.
			influxdb?: {
				// Determines whether or not to replace invalid UTF-8 sequences
				// instead of failing.
				//
				// When true, invalid UTF-8 sequences are replaced with the
				// [`U+FFFD REPLACEMENT CHARACTER`][U+FFFD].
				//
				// [U+FFFD]:
				// https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
				lossy?: bool
				...
			}
			...
		}, {
			// Decodes the raw bytes as an [Influxdb Line Protocol][influxdb]
			// message.
			//
			// [influxdb]:
			// https://docs.influxdata.com/influxdb/cloud/reference/syntax/line-protocol
			codec!: "influxdb"
			...
		}]), {
			// Apache Avro-specific encoder options.
			avro!: {
				// The Avro schema definition.
				// Please note that the following [`apache_avro::types::Value`]
				// variants are currently *not* supported:
				// * `Date`
				// * `Decimal`
				// * `Duration`
				// * `Fixed`
				// * `TimeMillis`
				schema!: string

				// For Avro datum encoded in Kafka messages, the bytes are
				// prefixed with the schema ID. Set this to true to strip the
				// schema ID prefix.
				// According to [Confluent Kafka's
				// document](https://docs.confluent.io/platform/current/schema-registry/fundamentals/serdes-develop/index.html#wire-format).
				strip_schema_id_prefix!: bool
				...
			}

			// Decodes the raw bytes as as an [Apache Avro][apache_avro]
			// message.
			//
			// [apache_avro]: https://avro.apache.org/
			codec!: "avro"
			...
		}, matchN(2, [{
			// VRL-specific decoding options.
			vrl!: {
				// The [Vector Remap Language][vrl] (VRL) program to execute for
				// each event.
				// Note that the final contents of the `.` target will be used as
				// the decoding result.
				// Compilation error or use of 'abort' in a program will result in
				// a decoding error.
				//
				// [vrl]: https://vector.dev/docs/reference/vrl
				source!:   string
				timezone?: #."core::option::Option<vrl::compiler::datetime::TimeZone>"
				...
			}
			...
		}, {
			// Decodes the raw bytes as a string and passes them as input to a
			// [VRL][vrl] program.
			//
			// [vrl]: https://vector.dev/docs/reference/vrl
			codec!: "vrl"
			...
		}])])])

		// The expected encoding of received data.
		//
		// For `json` and `ndjson` encodings, the fields of the JSON
		// objects are output as separate fields.
		encoding?: matchN(1, [null, matchN(1, ["text", "ndjson", "json", "binary"])])
		framing?: #."core::option::Option<codecs::decoding::FramingConfig>"

		// A list of HTTP headers to include in the log event.
		//
		// Accepts the wildcard (`*`) character for headers matching a
		// specified pattern.
		//
		// Specifying "*" results in all headers included in the log
		// event.
		//
		// These headers are not included in the JSON payload if a field
		// with a conflicting name exists.
		headers?: [...string]
		host_key?:  #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		keepalive?: #."vector::http::KeepaliveConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		method?:        #."vector::sources::util::http::method::HttpMethod"

		// The URL path on which log event POST requests are sent.
		path?:     string
		path_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// A list of URL query parameters to include in the log event.
		//
		// Accepts the wildcard (`*`) character for query parameters
		// matching a specified pattern.
		//
		// Specifying "*" results in all query parameters included in the
		// log event.
		//
		// These override any values included in the body with conflicting
		// names.
		query_parameters?: [...string]

		// Specifies the HTTP response status code that will be returned
		// on successful requests.
		response_code?: int & <=65535.0 & >=0.0

		// Whether or not to treat the configured `path` as an absolute
		// path.
		//
		// If set to `true`, only requests using the exact URL path
		// specified in `path` are accepted. Otherwise,
		// requests sent to a URL path that starts with the value of
		// `path` are accepted.
		//
		// With `strict_path` set to `false` and `path` set to `""`, the
		// configured HTTP source accepts requests from
		// any URL path.
		strict_path?: bool
		tls?:         #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `internal_logs` source.
	#: "vector::sources::internal_logs::InternalLogsConfig": {
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		pid_key?:       #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		...
	}

	// Configuration for the `internal_metrics` source.
	#: "vector::sources::internal_metrics::InternalMetricsConfig": {
		// Overrides the default namespace for the metrics emitted by the
		// source.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationFractionalSeconds"

		// Tag configuration for the `internal_metrics` source.
		tags?: {
			host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

			// Sets the name of the tag to use to add the current process ID
			// to each metric.
			//
			// By default, this is not set and the tag is not automatically
			// added.
			pid_key?: null | string
			...
		}
		...
	}

	// Configuration for the `journald` source.
	#: "vector::sources::journald::JournaldConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// The systemd journal is read in batches, and a checkpoint is set
		// at the end of each batch.
		//
		// This option limits the size of the batch.
		batch_size?: int & <=9007199254740991.0 & >=0.0

		// Only include entries that occurred after the current boot of
		// the system.
		current_boot_only?: bool
		data_dir?:          #."core::option::Option<std::path::PathBuf>"

		// Whether to emit the [__CURSOR field][cursor]. See also
		// [sd_journal_get_cursor][get_cursor].
		//
		// [cursor]:
		// https://www.freedesktop.org/software/systemd/man/latest/systemd.journal-fields.html#Address%20Fields
		// [get_cursor]:
		// https://www.freedesktop.org/software/systemd/man/latest/sd_journal_get_cursor.html
		emit_cursor?: bool

		// A list of sets of field/value pairs that, if any are present in
		// a journal entry,
		// excludes the entry from this source.
		//
		// If `exclude_units` is specified, it is merged into this list.
		exclude_matches?: [string]: list.UniqueItems() & [...string]

		// A list of unit names to exclude from monitoring.
		//
		// Unit names lacking a `.` have `.service` appended to make them
		// a valid service unit
		// name.
		exclude_units?: [...string]

		// A list of extra command line arguments to pass to `journalctl`.
		//
		// If specified, it is merged to the command line arguments as-is.
		extra_args?: [...string]

		// A list of sets of field/value pairs to monitor.
		//
		// If empty or not present, all journal fields are accepted.
		//
		// If `include_units` is specified, it is merged into this list.
		include_matches?: [string]: list.UniqueItems() & [...string]

		// A list of unit names to monitor.
		//
		// If empty or not present, all units are accepted.
		//
		// Unit names lacking a `.` have `.service` appended to make them
		// a valid service unit name.
		include_units?: [...string]
		journal_directory?: #."core::option::Option<std::path::PathBuf>"

		// The [journal namespace][journal-namespace].
		//
		// This value is passed to `journalctl` through the [`--namespace`
		// option][journalctl-namespace-option].
		// If not set, `journalctl` uses the default namespace.
		//
		// [journal-namespace]:
		// https://www.freedesktop.org/software/systemd/man/systemd-journald.service.html#Journal%20Namespaces
		// [journalctl-namespace-option]:
		// https://www.freedesktop.org/software/systemd/man/journalctl.html#--namespace=NAMESPACE
		journal_namespace?: null | string
		journalctl_path?:   #."core::option::Option<std::path::PathBuf>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// Enables remapping the `PRIORITY` field from an integer to
		// string value.
		//
		// Has no effect unless the value of the field is already an
		// integer.
		remap_priority?: bool

		// Only include entries that appended to the journal after the
		// entries have been read.
		since_now?: bool
		...
	}

	// Configuration for the `kafka` source.
	#: "vector::sources::kafka::KafkaSourceConfig": matchN(2, [{
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// If offsets for consumer group do not exist, set them using this
		// strategy.
		//
		// See the [librdkafka
		// documentation](https://github.com/edenhill/librdkafka/blob/master/CONFIGURATION.md)
		// for the `auto.offset.reset` option for further clarification.
		auto_offset_reset?: string

		// A comma-separated list of Kafka bootstrap servers.
		//
		// These are the servers in a Kafka cluster that a client should
		// use to bootstrap its connection to the cluster,
		// allowing discovery of all the other hosts in the cluster.
		//
		// Must be in the form of `host:port`, and comma-separated.
		bootstrap_servers!:  string
		commit_interval_ms?: #."serde_with::DurationMilliSeconds"
		decoding?:           #."codecs::decoding::DeserializerConfig"

		// Timeout to drain pending acknowledgements during shutdown or a
		// Kafka
		// consumer group rebalance.
		//
		// When Vector shuts down or the Kafka consumer group revokes
		// partitions from this
		// consumer, wait a maximum of `drain_timeout_ms` for the source
		// to
		// process pending acknowledgements. Must be less than
		// `session_timeout_ms`
		// to ensure the consumer is not excluded from the group during a
		// rebalance.
		//
		// Default value is half of `session_timeout_ms`.
		drain_timeout_ms?:  null | int & <=9007199254740991.0 & >=0.0
		fetch_wait_max_ms?: #."serde_with::DurationMilliSeconds"
		framing?:           #."codecs::decoding::FramingConfig"

		// The consumer group name to be used to consume events from
		// Kafka.
		group_id!:    string
		headers_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		key_field?:   #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// Advanced options set directly on the underlying `librdkafka`
		// client.
		//
		// See the [librdkafka
		// documentation](https://github.com/edenhill/librdkafka/blob/master/CONFIGURATION.md)
		// for details.
		librdkafka_options?: null | {
			[string]: string
		}

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// Metrics (beta) configuration.
		metrics?: {
			// Expose topic lag metrics for all topics and partitions. Metric
			// names are `kafka_consumer_lag`.
			topic_lag_metric!: bool
			...
		}
		offset_key?:         #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		partition_key?:      #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		session_timeout_ms?: #."serde_with::DurationMilliSeconds"
		socket_timeout_ms?:  #."serde_with::DurationMilliSeconds"
		topic_key?:          #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The Kafka topics names to read events from.
		//
		// Regular expression syntax is supported if the topic begins with
		// `^`.
		topics!: [...string]
		...
	}, #."vector::kafka::KafkaAuthConfig" & {
		...
	}])

	// Configuration for the `kubernetes_logs` source.
	#: "vector::sources::kubernetes_logs::Config": {
		// Whether or not to automatically merge partial events.
		//
		// Partial events are messages that were split by the Kubernetes
		// Container Runtime
		// log driver.
		auto_partial_merge?: bool
		data_dir?:           #."core::option::Option<std::path::PathBuf>"
		delay_deletion_ms?:  #."serde_with::DurationMilliSeconds"

		// A list of glob patterns to exclude from reading the files.
		exclude_paths_glob_patterns?: [...#."stdlib::PathBuf"]

		// Specifies the [field selector][field_selector] to filter Pods
		// with, to be used in addition
		// to the built-in [Node][node] filter.
		//
		// The built-in Node filter uses `self_node_name` to only watch
		// Pods located on the same Node.
		//
		// [field_selector]:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/field-selectors/
		// [node]: https://kubernetes.io/docs/concepts/architecture/nodes/
		extra_field_selector?: string

		// Specifies the [label selector][label_selector] to filter
		// [Pods][pods] with, to be used in
		// addition to the built-in [exclude][exclude] filter.
		//
		// [label_selector]:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
		// [pods]: https://kubernetes.io/docs/concepts/workloads/pods/
		// [exclude]:
		// https://vector.dev/docs/reference/configuration/sources/kubernetes_logs/#pod-exclusion
		extra_label_selector?: string

		// Specifies the [label selector][label_selector] to filter
		// [Namespaces][namespaces] with, to
		// be used in addition to the built-in [exclude][exclude] filter.
		//
		// [label_selector]:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
		// [namespaces]:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/
		// [exclude]:
		// https://vector.dev/docs/reference/configuration/sources/kubernetes_logs/#namespace-exclusion
		extra_namespace_label_selector?: string

		// The number of lines to read for generating the checksum.
		//
		// If your files share a common header that is not always a fixed
		// size,
		//
		// If the file has less than this amount of lines, it won’t be
		// read at all.
		fingerprint_lines?:        int & <=9007199254740991.0 & >=0.0
		glob_minimum_cooldown_ms?: #."serde_with::DurationMilliSeconds"

		// Ignore files with a data modification date older than the
		// specified number of seconds.
		ignore_older_secs?: null | int & <=9007199254740991.0 & >=0.0

		// A list of glob patterns to include while reading the files.
		include_paths_glob_patterns?: [...#."stdlib::PathBuf"]
		ingestion_timestamp_field?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"
		internal_metrics?:          #."vector::internal_events::file::FileInternalMetricsConfig"
		kube_config_file?:          #."core::option::Option<std::path::PathBuf>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum number of bytes a line can contain before being
		// discarded.
		//
		// This protects against malformed lines or tailing incorrect
		// files.
		max_line_bytes?: int & <=9007199254740991.0 & >=0.0

		// Max amount of bytes to read from a single file before switching
		// over to the next file.
		// **Note:** This does not apply when `oldest_first` is `true`.
		//
		// This allows distributing the reads more or less evenly across
		// the files.
		max_read_bytes?: int & <=9007199254740991.0 & >=0.0

		// Configuration for how the events are enriched with Namespace
		// metadata.
		namespace_annotation_fields?: {
			namespace_labels?: #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			...
		}

		// Configuration for how the events are enriched with Node
		// metadata.
		node_annotation_fields?: {
			node_labels?: #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			...
		}

		// Instead of balancing read capacity fairly across all watched
		// files, prioritize draining the oldest files before moving on
		// to read data from more recent files.
		oldest_first?: bool

		// Configuration for how the events are enriched with Pod
		// metadata.
		pod_annotation_fields?: {
			container_id?:       #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			container_image?:    #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			container_image_id?: #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			container_name?:     #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_annotations?:    #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_ip?:             #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_ips?:            #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_labels?:         #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_name?:           #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_namespace?:      #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_node_name?:      #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_owner?:          #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			pod_uid?:            #."vector_lookup::lookup_v2::optional_path::OptionalTargetPath"
			...
		}
		read_from?:        #."file_source::ReadFromConfig"
		rotate_wait_secs?: #."serde_with::DurationSeconds"

		// The name of the Kubernetes [Node][node] that is running.
		//
		// Configured to use an environment variable by default, to be
		// evaluated to a value provided by
		// Kubernetes at Pod creation.
		//
		// [node]: https://kubernetes.io/docs/concepts/architecture/nodes/
		self_node_name?: string
		timezone?:       #."core::option::Option<vrl::compiler::datetime::TimeZone>"

		// Determines if requests to the kube-apiserver can be served by a
		// cache.
		use_apiserver_cache?: bool
		...
	}

	// Configuration for the `logstash` source.
	#: "vector::sources::logstash::LogstashConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		permit_origin?: #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"

		// The size of the receive buffer used for each connection.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}

	// Configuration for the `mongodb_metrics` source.
	#: "vector::sources::mongodb_metrics::MongoDbMetricsConfig": {
		// A list of MongoDB instances to scrape.
		//
		// Each endpoint must be in the [Connection String URI
		// Format](https://www.mongodb.com/docs/manual/reference/connection-string/).
		endpoints!: [...string]

		// Overrides the default namespace for the metrics emitted by the
		// source.
		//
		// If set to an empty string, no namespace is added to the
		// metrics.
		//
		// By default, `mongodb` is used.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		...
	}

	// Configuration for the `nats` source.
	#: "vector::sources::nats::NatsSourceConfig": {
		auth?: #."core::option::Option<vector::nats::NatsAuthConfig>"

		// A [name][nats_connection_name] assigned to the NATS connection.
		//
		// [nats_connection_name]:
		// https://docs.nats.io/using-nats/developer/connecting/name
		connection_name!: string
		decoding?:        #."codecs::decoding::DeserializerConfig"
		framing?:         #."codecs::decoding::FramingConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The NATS queue group to join.
		queue?: null | string

		// The NATS [subject][nats_subject] to pull messages from.
		//
		// [nats_subject]: https://docs.nats.io/nats-concepts/subjects
		subject!:           string
		subject_key_field?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The buffer capacity of the underlying NATS subscriber.
		//
		// This value determines how many messages the NATS subscriber
		// buffers
		// before incoming messages are dropped.
		//
		// See the [async_nats
		// documentation][async_nats_subscription_capacity] for more
		// information.
		//
		// [async_nats_subscription_capacity]:
		// https://docs.rs/async-nats/latest/async_nats/struct.ConnectOptions.html#method.subscription_capacity
		subscriber_capacity?: int & <=9007199254740991.0 & >=0.0
		tls?:                 #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"

		// The NATS URL to connect to.
		//
		// The URL takes the form of `nats://server:port`.
		// If the port is not specified it defaults to 4222.
		url!: string
		...
	}

	// Configuration for the `nginx_metrics` source.
	#: "vector::sources::nginx_metrics::NginxMetricsConfig": {
		auth?: #."core::option::Option<vector::http::Auth>"

		// A list of NGINX instances to scrape.
		//
		// Each endpoint must be a valid HTTP/HTTPS URI pointing to an
		// NGINX instance that has the
		// `ngx_http_stub_status_module` module enabled.
		endpoints!: [...string]

		// Overrides the default namespace for the metrics emitted by the
		// source.
		//
		// If set to an empty string, no namespace is added to the
		// metrics.
		//
		// By default, `nginx` is used.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `opentelemetry` source.
	#: "vector::sources::opentelemetry::OpentelemetryConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// Configuration for the `opentelemetry` gRPC server.
		grpc!: {
			address!: #."stdlib::SocketAddr"
			tls?:     #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
			...
		}

		// Configuration for the `opentelemetry` HTTP server.
		http!: {
			address!: #."stdlib::SocketAddr"

			// A list of HTTP headers to include in the log event.
			//
			// Accepts the wildcard (`*`) character for headers matching a
			// specified pattern.
			//
			// Specifying "*" results in all headers included in the log
			// event.
			//
			// These headers are not included in the JSON payload if a field
			// with a conflicting name exists.
			headers?: [...string]
			keepalive?: #."vector::http::KeepaliveConfig"
			tls?:       #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
			...
		}

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		...
	}

	// Configuration for the `postgresql_metrics` source.
	#: "vector::sources::postgresql_metrics::PostgresqlMetricsConfig": {
		// A list of PostgreSQL instances to scrape.
		//
		// Each endpoint must be in the [Connection URI
		// format](https://www.postgresql.org/docs/current/libpq-connect.html#id-1.7.3.8.3.6).
		endpoints!: [...string]

		// A list of databases to match (by using [POSIX Regular
		// Expressions](https://www.postgresql.org/docs/current/functions-matching.html#FUNCTIONS-POSIX-REGEXP))
		// against
		// the `datname` column for which you don’t want to collect
		// metrics from.
		//
		// Specifying `""` includes metrics where `datname` is `NULL`.
		//
		// This can be used in conjunction with `include_databases`.
		exclude_databases?: null | [...string]

		// A list of databases to match (by using [POSIX Regular
		// Expressions](https://www.postgresql.org/docs/current/functions-matching.html#FUNCTIONS-POSIX-REGEXP))
		// against
		// the `datname` column for which you want to collect metrics
		// from.
		//
		// If not set, metrics are collected from all databases.
		// Specifying `""` includes metrics where `datname` is
		// `NULL`.
		//
		// This can be used in conjunction with `exclude_databases`.
		include_databases?: null | [...string]

		// Overrides the default namespace for the metrics emitted by the
		// source.
		namespace?:            string
		scrape_interval_secs?: #."serde_with::DurationSeconds"

		// Configuration of TLS when connecting to PostgreSQL.
		tls?: matchN(1, [null, {
			ca_file!: #."stdlib::PathBuf"
			...
		}])
		...
	}

	// Configuration for the `prometheus_pushgateway` source.
	#: "vector::sources::prometheus::pushgateway::PrometheusPushgatewayConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"

		// Whether to aggregate values across pushes.
		//
		// Only applies to counters and histograms as gauges and summaries
		// can't be
		// meaningfully aggregated.
		aggregate_metrics?: bool
		auth?:              #."core::option::Option<vector::sources::util::http::auth::HttpSourceAuthConfig>"
		keepalive?:         #."vector::http::KeepaliveConfig"
		tls?:               #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `prometheus_remote_write` source.
	#: "vector::sources::prometheus::remote_write::PrometheusRemoteWriteConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"
		auth?:             #."core::option::Option<vector::sources::util::http::auth::HttpSourceAuthConfig>"
		keepalive?:        #."vector::http::KeepaliveConfig"
		tls?:              #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		...
	}

	// Configuration for the `prometheus_scrape` source.
	#: "vector::sources::prometheus::scrape::PrometheusScrapeConfig": {
		auth?: #."core::option::Option<vector::http::Auth>"

		// The tag name added to each event representing the scraped
		// instance's endpoint.
		//
		// The tag value is the endpoint of the scraped instance.
		endpoint_tag?: null | string

		// Endpoints to scrape metrics from.
		endpoints!: [...string]

		// Controls how tag conflicts are handled if the scraped source
		// has tags to be added.
		//
		// If `true`, the new tag is not added if the scraped metric has
		// the tag already. If `false`, the conflicting tag
		// is renamed by prepending `exported_` to the original name.
		//
		// This matches Prometheus’ `honor_labels` configuration.
		honor_labels?: bool

		// The tag name added to each event representing the scraped
		// instance's `host:port`.
		//
		// The tag value is the host and port of the scraped instance.
		instance_tag?: null | string

		// Custom parameters for the scrape request query string.
		//
		// One or more values for the same parameter key can be provided.
		// The parameters provided in this option are
		// appended to any parameters manually provided in the `endpoints`
		// option. This option is especially useful when
		// scraping the `/federate` endpoint.
		query?: [string]: [...string]
		scrape_interval_secs?: #."serde_with::DurationSeconds"
		scrape_timeout_secs?:  #."serde_with::DurationFractionalSeconds"
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsConfig>"
		...
	}

	// Configuration for the `pulsar` source.
	#: "vector::sources::pulsar::PulsarSourceConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"

		// Authentication configuration.
		auth?: matchN(1, [null, matchN(1, [{
			// Basic authentication name/username.
			//
			// This can be used either for basic authentication
			// (username/password) or JWT authentication.
			// When used for JWT, the value should be `token`.
			name!:  string
			token!: #."vector_common::sensitive_string::SensitiveString"
			...
		}, {
			// OAuth2-specific authentication configuration.
			oauth2!: {
				// The OAuth2 audience.
				audience?: null | string

				// The credentials URL.
				//
				// A data URL is also supported.
				credentials_url!: string

				// The issuer URL.
				issuer_url!: string

				// The OAuth2 scope.
				scope?: null | string
				...
			}
			...
		}])])

		// Max count of messages in a batch.
		batch_size?: null | int & <=4294967295.0 & >=0.0

		// The Pulsar consumer name.
		consumer_name?: null | string

		// Dead Letter Queue policy configuration.
		dead_letter_queue_policy?: matchN(1, [null, {
			// Name of the dead letter topic where the failing messages will
			// be sent.
			dead_letter_topic!: string

			// Maximum number of times that a message will be redelivered
			// before being sent to the dead letter queue.
			max_redeliver_count!: int & <=9007199254740991.0 & >=0.0
			...
		}])
		decoding?: #."codecs::decoding::DeserializerConfig"

		// The endpoint to which the Pulsar client should connect to.
		endpoint!: string
		framing?:  #."codecs::decoding::FramingConfig"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The consumer's priority level.
		//
		// The broker follows descending priorities. For example,
		// 0=max-priority, 1, 2,...
		//
		// In Shared subscription type, the broker first dispatches
		// messages to the max priority level consumers if they have
		// permits. Otherwise, the broker considers next priority level
		// consumers.
		priority_level?: null | int & <=2147483647.0 & >=-2147483648.0

		// The Pulsar subscription name.
		subscription_name?: null | string

		// The Pulsar topic names to read events from.
		topics!: [...string]
		...
	}

	// Configuration for the `redis` source.
	#: "vector::sources::redis::RedisSourceConfig": {
		// The Redis data type (`list` or `channel`) to use.
		data_type?: matchN(1, ["list", "channel"])
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."codecs::decoding::FramingConfig"

		// The Redis key to read messages from.
		key!: string

		// Options for the Redis `list` data type.
		list?: matchN(1, [null, {
			// Method for getting events from the `list` data type.
			method!: matchN(1, ["lpop", "rpop"])
			...
		}])

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		redis_key?:     #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The Redis URL to connect to.
		//
		// The URL must take the form of `protocol://server:port/db` where
		// the `protocol` can either be `redis` or `rediss` for
		// connections secured using TLS.
		url!: string
		...
	}

	// Configuration for the `socket` source.
	#: "vector::sources::socket::SocketConfig": matchN(1, [matchN(2, [{
		address!: #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		decoding?:         #."codecs::decoding::DeserializerConfig"
		framing?:          #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?:         #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// Maximum duration to keep each connection open. Connections open
		// for longer than this duration are closed.
		//
		// This is helpful for load balancing long-lived connections.
		max_connection_duration_secs?: null | int & <=9007199254740991.0 & >=0.0
		permit_origin?:                #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"
		port_key?:                     #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The size of the receive buffer used for each connection.
		receive_buffer_bytes?:  null | int & <=9007199254740991.0 & >=0.0
		shutdown_timeout_secs?: #."serde_with::DurationSeconds"
		tls?:                   #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}, {
		// Listen on TCP.
		mode!: "tcp"
		...
	}]), matchN(2, [{
		address!:  #."vector::sources::util::net::SocketListenAddr"
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum buffer size of incoming messages.
		//
		// Messages larger than this are truncated.
		max_length?: int & <=9007199254740991.0 & >=0.0
		port_key?:   #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The size of the receive buffer used for the listening socket.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		...
	}, {
		// Listen on UDP.
		mode!: "udp"
		...
	}]), matchN(2, [{
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		path!:          #."stdlib::PathBuf"

		// Unix file mode bits to be applied to the unix socket file as
		// its designated file permissions.
		//
		// Note: The file mode value can be specified in any numeric
		// format supported by your configuration
		// language, but it is most intuitive to use an octal number.
		socket_file_mode?: null | int & <=4294967295.0 & >=0.0
		...
	}, {
		// Listen on a Unix domain socket (UDS), in datagram mode.
		mode!: "unix_datagram"
		...
	}]), matchN(2, [{
		decoding?: #."codecs::decoding::DeserializerConfig"
		framing?:  #."core::option::Option<codecs::decoding::FramingConfig>"
		host_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		path!:          #."stdlib::PathBuf"

		// Unix file mode bits to be applied to the unix socket file as
		// its designated file permissions.
		//
		// Note: The file mode value can be specified in any numeric
		// format supported by your configuration
		// language, but it is most intuitive to use an octal number.
		socket_file_mode?: null | int & <=4294967295.0 & >=0.0
		...
	}, {
		// Listen on a Unix domain socket (UDS), in stream mode.
		mode!: "unix_stream"
		...
	}])])

	// Configuration for the `splunk_hec` source.
	#: "vector::sources::splunk_hec::SplunkConfig": {
		// Acknowledgement configuration for the `splunk_hec` source.
		acknowledgements?: {
			// Whether or not to remove channels after idling for
			// `max_idle_time` seconds.
			//
			// A channel is idling if it is not used for sending data or
			// querying acknowledgement statuses.
			ack_idle_cleanup?: bool

			// Enables end-to-end acknowledgements.
			enabled?: null | bool

			// The amount of time, in seconds, a channel is allowed to idle
			// before removal.
			//
			// Channels can potentially idle for longer than this setting but
			// clients should not rely on such behavior.
			//
			// Minimum of `1`.
			max_idle_time?: int & <=9007199254740991.0 & >=1.0

			// The maximum number of Splunk HEC channels clients can use with
			// this source.
			//
			// Minimum of `1`.
			max_number_of_ack_channels?: int & <=9007199254740991.0 & >=1.0

			// The maximum number of acknowledgement statuses pending query
			// across all channels.
			//
			// Equivalent to the `max_number_of_acked_requests_pending_query`
			// Splunk HEC setting.
			//
			// Minimum of `1`.
			max_pending_acks?: int & <=9007199254740991.0 & >=1.0

			// The maximum number of acknowledgement statuses pending query
			// for a single channel.
			//
			// Equivalent to the
			// `max_number_of_acked_requests_pending_query_per_ack_channel`
			// Splunk HEC setting.
			//
			// Minimum of `1`.
			max_pending_acks_per_channel?: int & <=9007199254740991.0 & >=1.0
			...
		}
		address?:   #."stdlib::SocketAddr"
		keepalive?: #."vector::http::KeepaliveConfig"

		// The namespace to use for logs. This overrides the global
		// settings.
		log_namespace?: null | bool

		// Whether or not to forward the Splunk HEC authentication token
		// with events.
		//
		// If set to `true`, when incoming requests contain a Splunk HEC
		// token, the token used is kept in the
		// event metadata and preferentially used if the event is sent to
		// a Splunk HEC sink.
		store_hec_token?: bool
		tls?:             #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"
		token?:           #."core::option::Option<vector_common::sensitive_string::SensitiveString>"

		// A list of valid authorization tokens.
		//
		// If supplied, incoming requests must supply one of these tokens
		// in the `Authorization` header, just as a client
		// would if it was communicating with the Splunk HEC endpoint
		// directly.
		//
		// If _not_ supplied, the `Authorization` header is ignored and
		// requests are not authenticated.
		valid_tokens?: null | [...#."vector_common::sensitive_string::SensitiveString"]
		...
	}

	// Configuration for the `static_metrics` source.
	#: "vector::sources::static_metrics::StaticMetricsConfig": {
		interval_secs?: #."serde_with::DurationFractionalSeconds"

		// Tag configuration for the `internal_metrics` source.
		metrics?: [...{
			kind!: #."vector_core::event::metric::MetricKind"

			// Name of the static metric
			name!: string

			// Key-value pairs representing tags and their values to add to
			// the metric.
			tags?: [string]: string
			value!: #."vector_core::event::metric::value::MetricValue"
			...
		}]

		// Overrides the default namespace for the metrics emitted by the
		// source.
		namespace?: string
		...
	}

	// Configuration for the `statsd` source.
	#: "vector::sources::statsd::StatsdConfig": matchN(1, [matchN(2, [{
		address!: #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"
		permit_origin?:    #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"

		// The size of the receive buffer used for each connection.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0

		// Whether or not to sanitize incoming statsd key names. When
		// "true", keys are sanitized by:
		// - "/" is replaced with "-"
		// - All whitespace is replaced with "_"
		// - All non alphanumeric characters (A-Z, a-z, 0-9, _, or -) are
		// removed.
		sanitize?:              bool
		shutdown_timeout_secs?: #."serde_with::DurationSeconds"
		tls?:                   #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}, {
		// Listen on TCP.
		mode!: "tcp"
		...
	}]), matchN(2, [{
		address!: #."vector::sources::util::net::SocketListenAddr"

		// The size of the receive buffer used for each connection.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		sanitize?:             bool
		...
	}, {
		// Listen on UDP.
		mode!: "udp"
		...
	}]), matchN(2, [{
		path!:     #."stdlib::PathBuf"
		sanitize?: bool
		...
	}, {
		// Listen on a Unix domain Socket (UDS).
		mode!: "unix"
		...
	}])])

	// Configuration for the `syslog` source.
	#: "vector::sources::syslog::SyslogConfig": matchN(2, [{
		host_key?: #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalValuePath>"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool

		// The maximum buffer size of incoming messages, in bytes.
		//
		// Messages larger than this are truncated.
		max_length?: int & <=9007199254740991.0 & >=0.0
		...
	}, matchN(1, [{
		address!: #."vector::sources::util::net::SocketListenAddr"

		// The maximum number of TCP connections that are allowed at any
		// given time.
		connection_limit?: null | int & <=4294967295.0 & >=0.0
		keepalive?:        #."core::option::Option<vector_core::tcp::TcpKeepaliveConfig>"

		// Listen on TCP.
		mode!:          "tcp"
		permit_origin?: #."core::option::Option<vector_core::ipallowlist::IpAllowlistConfig>"

		// The size of the receive buffer used for each connection.
		//
		// This should not typically needed to be changed.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		tls?:                  #."core::option::Option<vector_core::tls::settings::TlsSourceConfig>"
		...
	}, {
		address!: #."vector::sources::util::net::SocketListenAddr"

		// Listen on UDP.
		mode!: "udp"

		// The size of the receive buffer used for the listening socket.
		//
		// This should not typically needed to be changed.
		receive_buffer_bytes?: null | int & <=9007199254740991.0 & >=0.0
		...
	}, {
		// Listen on UDS (Unix domain socket). This only supports Unix
		// stream sockets.
		//
		// For Unix datagram sockets, use the `socket` source instead.
		mode!: "unix"
		path!: #."stdlib::PathBuf"

		// Unix file mode bits to be applied to the unix socket file as
		// its designated file permissions.
		//
		// The file mode value can be specified in any numeric format
		// supported by your configuration
		// language, but it is most intuitive to use an octal number.
		socket_file_mode?: null | int & <=4294967295.0 & >=0.0
		...
	}])])

	// HTTP method.
	#: "vector::sources::util::http::method::HttpMethod": matchN(1, ["HEAD", "GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"])

	// The socket address to listen for connections on, or
	// `systemd{#N}` to use the Nth socket passed by
	// systemd socket activation.
	//
	// If a socket address is used, it _must_ include a port.
	#: "vector::sources::util::net::SocketListenAddr": string

	// Configuration for the `vector` source.
	#: "vector::sources::vector::VectorConfig": {
		acknowledgements?: #."vector_core::config::SourceAcknowledgementsConfig"
		address!:          #."stdlib::SocketAddr"

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?: null | bool
		tls?:           #."core::option::Option<vector_core::tls::settings::TlsEnableableConfig>"

		// Version of the configuration.
		version?: matchN(1, [null, "2"])
		...
	}

	// A templated field.
	//
	// In many cases, components can be configured so that part of the
	// component's functionality can be
	// customized on a per-event basis. For example, you have a sink
	// that writes events to a file and you want to
	// specify which file an event should go to by using an event
	// field as part of the
	// input to the filename used.
	//
	// By using `Template`, users can specify either fixed strings or
	// templated strings. Templated strings use a common syntax to
	// refer to fields in an event that is used as the input data when
	// rendering the template. An example of a fixed string
	// is `my-file.log`. An example of a template string is
	// `my-file-{{key}}.log`, where `{{key}}`
	// is the key's value when the template is rendered into a string.
	#: "vector::template::Template": string

	// Configurable transforms in Vector.
	#: "vector::transforms::Transforms": matchN(1, [matchN(2, [#."vector::transforms::aggregate::AggregateConfig", {
		// Aggregate metrics passing through a topology.
		type!: "aggregate"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::aws_ec2_metadata::Ec2Metadata", {
		// Parse metadata emitted by AWS EC2 instances.
		type!: "aws_ec2_metadata"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::dedupe::config::DedupeConfig", {
		// Deduplicate logs passing through a topology.
		type!: "dedupe"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::exclusive_route::config::ExclusiveRouteConfig", {
		// Split a stream of events into unique sub-streams based on
		// user-supplied conditions.
		type!: "exclusive_route"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::filter::FilterConfig", {
		// Filter events based on a set of conditions.
		type!: "filter"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::log_to_metric::LogToMetricConfig", {
		// Convert log events to metric events.
		type!: "log_to_metric"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::lua::LuaConfig", {
		// Modify event data using the Lua programming language.
		type!: "lua"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::metric_to_log::MetricToLogConfig", {
		// Convert metric events to log events.
		type!: "metric_to_log"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::reduce::config::ReduceConfig", {
		// Collapse multiple log events into a single event based on a set
		// of conditions and merge strategies.
		type!: "reduce"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::remap::RemapConfig", {
		// Modify your observability data as it passes through your
		// topology using Vector Remap Language (VRL).
		type!: "remap"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::route::RouteConfig", {
		// Split a stream of events into multiple sub-streams based on
		// user-supplied conditions.
		type!: "route"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::sample::config::SampleConfig", {
		// Sample events from an event stream based on supplied criteria
		// and at a configurable rate.
		type!: "sample"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::tag_cardinality_limit::config::TagCardinalityLimitConfig", {
		// Limit the cardinality of tags on metrics events as a safeguard
		// against cardinality explosion.
		type!: "tag_cardinality_limit"
		...
	}]) & {
		...
	}, matchN(2, [#."vector::transforms::throttle::ThrottleConfig", {
		// Rate limit logs passing through a topology.
		type!: "throttle"
		...
	}]) & {
		...
	}])

	// Configuration for the `aggregate` transform.
	#: "vector::transforms::aggregate::AggregateConfig": {
		// The interval between flushes, in milliseconds.
		//
		// During this time frame, metrics (beta) with the same series
		// data (name, namespace, tags, and so on) are aggregated.
		interval_ms?: int & <=9007199254740991.0 & >=0.0

		// Function to use for aggregation.
		//
		// Some of the functions may only function on incremental and some
		// only on absolute metrics.
		mode?: matchN(1, ["Auto", "Sum", "Latest", "Count", "Diff", "Max", "Min", "Mean", "Stdev"])
		...
	}

	// Configuration for the `aws_ec2_metadata` transform.
	#: "vector::transforms::aws_ec2_metadata::Ec2Metadata": {
		// Overrides the default EC2 metadata endpoint.
		endpoint?: string

		// A list of metadata fields to include in each transformed event.
		fields?: [...string]
		namespace?:             #."core::option::Option<vector_lookup::lookup_v2::optional_path::OptionalTargetPath>"
		proxy?:                 #."vector_core::config::proxy::ProxyConfig"
		refresh_interval_secs?: #."serde_with::DurationSeconds"
		refresh_timeout_secs?:  #."serde_with::DurationSeconds"

		// Requires the transform to be able to successfully query the EC2
		// metadata before starting to process the data.
		required?: bool

		// A list of instance tags to include in each transformed event.
		tags?: [...string]
		...
	}

	// Configuration for the `dedupe` transform.
	#: "vector::transforms::dedupe::config::DedupeConfig": {
		// Caching configuration for deduplication.
		cache?: {
			// Number of events to cache and use for comparing incoming events
			// to previously seen events.
			num_events!: int & <=9007199254740991.0 & >=1.0
			...
		}

		// Options to control what fields to match against.
		//
		// When no field matching configuration is specified, events are
		// matched using the `timestamp`,
		// `host`, and `message` fields from an event. The specific field
		// names used are those set in
		// the global [`log schema`][global_log_schema] configuration.
		//
		// [global_log_schema]:
		// https://vector.dev/docs/reference/configuration/global-options/#log_schema
		fields?: matchN(1, [null, matchN(1, [{
			// A wrapper around `OwnedTargetPath` that allows it to be used in
			// Vector config
			// with prefix default to `PathPrefix::Event`
			match!: [...#."vector_lookup::lookup_v2::ConfigTargetPath"]
			...
		}, {
			// A wrapper around `OwnedTargetPath` that allows it to be used in
			// Vector config
			// with prefix default to `PathPrefix::Event`
			ignore!: [...#."vector_lookup::lookup_v2::ConfigTargetPath"]
			...
		}])])
		...
	}

	// Configuration for the `route` transform.
	#: "vector::transforms::exclusive_route::config::ExclusiveRouteConfig": {
		// An array of named routes. The route names are expected to be
		// unique.
		routes!: [...{
			condition!: #."vector::conditions::AnyCondition"

			// The name of the route is also the name of the transform port.
			//
			// The `_unmatched` name is reserved and thus cannot be used as
			// route ID.
			//
			// Each route can then be referenced as an input by other
			// components with the name
			// `<transform_name>.<name>`. If an event doesn’t match any route,
			// it is sent to the `<transform_name>._unmatched` output.
			name!: string
			...
		}]
		...
	}

	// Configuration for the `filter` transform.
	#: "vector::transforms::filter::FilterConfig": {
		condition!: #."vector::conditions::AnyCondition"
		...
	}

	// Configuration for the `log_to_metric` transform.
	#: "vector::transforms::log_to_metric::LogToMetricConfig": {
		// Setting this flag changes the behavior of this
		// transformation.<br />
		// <p>Notably the `metrics` field will be ignored.</p>
		// <p>All incoming events will be processed and if possible they
		// will be converted to log events.
		// Otherwise, only items specified in the 'metrics' field will be
		// processed.</p>
		// <pre class="chroma"><code class="language-toml"
		// data-lang="toml">use serde_json::json;
		// let json_event = json!({
		// "counter": {
		// "value": 10.0
		// },
		// "kind": "incremental",
		// "name": "test.transform.counter",
		// "tags": {
		// "env": "test_env",
		// "host": "localhost"
		// }
		// });
		// </code></pre>
		//
		// This is an example JSON representation of a counter with the
		// following properties:
		//
		// - `counter`: An object with a single property `value`
		// representing the counter value, in this case, `10.0`).
		// - `kind`: A string indicating the kind of counter, in this
		// case, "incremental".
		// - `name`: A string representing the name of the counter, here
		// set to "test.transform.counter".
		// - `tags`: An object containing additional tags such as "env"
		// and "host".
		//
		// Objects that can be processed include counter, histogram,
		// gauge, set and summary.
		all_metrics?: null | bool

		// A list of metrics to generate.
		metrics!: [...matchN(2, [{
			field!:     #."vector::template::Template"
			name?:      #."core::option::Option<vector::template::Template>"
			namespace?: #."core::option::Option<vector::template::Template>"

			// Tags to apply to the metric.
			//
			// Both keys and values can be templated, allowing you to attach
			// dynamic tags to events.
			tags?: null | {
				[string]: matchN(1, [#."core::option::Option<vector::template::Template>", [...#."core::option::Option<vector::template::Template>"]])
			}
			...
		}, matchN(1, [matchN(2, [{
			// Increments the counter by the value in `field`, instead of only
			// by `1`.
			increment_by_value?: bool
			kind?:               #."vector_core::event::metric::MetricKind"
			...
		}, {
			// A counter.
			type!: "counter"
			...
		}]), {
			// A histogram.
			type!: "histogram"
			...
		}, {
			// A gauge.
			type!: "gauge"
			...
		}, {
			// A set.
			type!: "set"
			...
		}, {
			// A summary.
			type!: "summary"
			...
		}])])]
		...
	}

	// Configuration for the `lua` transform.
	#: "vector::transforms::lua::LuaConfig": matchN(1, [matchN(2, [{
		// Transform API version.
		//
		// Specifying this version ensures that backward compatibility is
		// not broken.
		version?: matchN(1, [null, "1"])
		...
	}, {
		// A list of directories to search when loading a Lua file via the
		// `require` function.
		//
		// If not specified, the modules are looked up in the
		// configuration directories.
		search_dirs?: [...string]

		// The Lua program to execute for each event.
		source!: string
		...
	}]), matchN(2, [{
		// Transform API version.
		//
		// Specifying this version ensures that backward compatibility is
		// not broken.
		version!: "2"
		...
	}, {
		// Lifecycle hooks.
		//
		// These hooks can be set to perform additional processing during
		// the lifecycle of the transform.
		hooks!: {
			// The function called when the first event comes in, before
			// `hooks.process` is called.
			//
			// It can produce new events using the `emit` function.
			//
			// This can either be inline Lua that defines a closure to use, or
			// the name of the Lua function to call. In both
			// cases, the closure/function takes a single parameter, `emit`,
			// which is a reference to a function for emitting events.
			init?: null | string

			// The function called for each incoming event.
			//
			// It can produce new events using the `emit` function.
			//
			// This can either be inline Lua that defines a closure to use, or
			// the name of the Lua function to call. In both
			// cases, the closure/function takes two parameters. The first
			// parameter, `event`, is the event being processed,
			// while the second parameter, `emit`, is a reference to a
			// function for emitting events.
			process!: string

			// The function called when the transform is stopped.
			//
			// It can produce new events using the `emit` function.
			//
			// This can either be inline Lua that defines a closure to use, or
			// the name of the Lua function to call. In both
			// cases, the closure/function takes a single parameter, `emit`,
			// which is a reference to a function for emitting events.
			shutdown?: null | string
			...
		}
		metric_tag_values?: #."codecs::MetricTagValues"

		// A list of directories to search when loading a Lua file via the
		// `require` function.
		//
		// If not specified, the modules are looked up in the
		// configuration directories.
		search_dirs?: [...#."stdlib::PathBuf"]

		// The Lua program to initialize the transform with.
		//
		// The program can be used to import external dependencies, as
		// well as define the functions
		// used for the various lifecycle hooks. However, it's not
		// strictly required, as the lifecycle
		// hooks can be configured directly with inline Lua source for
		// each respective hook.
		source?: null | string

		// A list of timers which should be configured and executed
		// periodically.
		timers?: [...{
			// The handler function which is called when the timer ticks.
			//
			// It can produce new events using the `emit` function.
			//
			// This can either be inline Lua that defines a closure to use, or
			// the name of the Lua function
			// to call. In both cases, the closure/function takes a single
			// parameter, `emit`, which is a
			// reference to a function for emitting events.
			handler!:          string
			interval_seconds!: #."serde_with::DurationSeconds"
			...
		}]
		...
	}])])

	// Configuration for the `metric_to_log` transform.
	#: "vector::transforms::metric_to_log::MetricToLogConfig": {
		// Name of the tag in the metric to use for the source host.
		//
		// If present, the value of the tag is set on the generated log
		// event in the `host` field,
		// where the field key uses the [global `host_key`
		// option][global_log_schema_host_key].
		//
		// [global_log_schema_host_key]:
		// https://vector.dev/docs/reference/configuration//global-options#log_schema.host_key
		host_tag?: null | string

		// The namespace to use for logs. This overrides the global
		// setting.
		log_namespace?:     null | bool
		metric_tag_values?: #."codecs::MetricTagValues"
		timezone?:          #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		...
	}

	// Configuration for the `reduce` transform.
	#: "vector::transforms::reduce::config::ReduceConfig": {
		// If supplied, every time this interval elapses for a given
		// grouping, the reduced value
		// for that grouping is flushed. Checked every flush_period_ms.
		end_every_period_ms?: null | int & <=9007199254740991.0 & >=0.0
		ends_when?:           #."core::option::Option<vector::conditions::AnyCondition>"
		expire_after_ms?:     #."serde_with::DurationMilliSeconds"
		flush_period_ms?:     #."serde_with::DurationMilliSeconds"

		// An ordered list of fields by which to group events.
		//
		// Each group with matching values for the specified keys is
		// reduced independently, allowing
		// you to keep independent event streams separate. When no fields
		// are specified, all events
		// are combined in a single group.
		//
		// For example, if `group_by = ["host", "region"]`, then all
		// incoming events that have the same
		// host and region are grouped together before being reduced.
		group_by?: [...string]

		// The maximum number of events to group together.
		max_events?: null | int & <=9007199254740991.0 & >=1.0

		// A map of field names to custom merge strategies.
		//
		// For each field specified, the given strategy is used for
		// combining events rather than
		// the default behavior.
		//
		// The default behavior is as follows:
		//
		// - The first value of a string field is kept and subsequent
		// values are discarded.
		// - For timestamp fields the first is kept and a new field
		// `[field-name]_end` is added with
		// the last received timestamp value.
		// - Numeric values are summed.
		// - For nested paths, the field value is retrieved and then
		// reduced using the default strategies mentioned above (unless
		// explicitly specified otherwise).
		merge_strategies?: [string]: matchN(1, ["discard", "retain", "sum", "max", "min", "array", "concat", "concat_newline", "concat_raw", "shortest_array", "longest_array", "flat_unique"])
		starts_when?: #."core::option::Option<vector::conditions::AnyCondition>"
		...
	}

	// Configuration for the `remap` transform.
	#: "vector::transforms::remap::RemapConfig": {
		// Drops any event that is manually aborted during processing.
		//
		// If a VRL program is manually aborted (using
		// [`abort`][vrl_docs_abort]) when
		// processing an event, this option controls whether the original,
		// unmodified event is sent
		// downstream without any modifications or if it is dropped.
		//
		// Additionally, dropped events can potentially be diverted to a
		// specially-named output for
		// further logging and analysis by setting `reroute_dropped`.
		//
		// [vrl_docs_abort]:
		// https://vector.dev/docs/reference/vrl/expressions/#abort
		drop_on_abort?: bool

		// Drops any event that encounters an error during processing.
		//
		// Normally, if a VRL program encounters an error when processing
		// an event, the original,
		// unmodified event is sent downstream. In some cases, you may not
		// want to send the event
		// any further, such as if certain transformation or enrichment is
		// strictly required. Setting
		// `drop_on_error` to `true` allows you to ensure these events do
		// not get processed any
		// further.
		//
		// Additionally, dropped events can potentially be diverted to a
		// specially named output for
		// further logging and analysis by setting `reroute_dropped`.
		drop_on_error?: bool
		file?:          #."core::option::Option<std::path::PathBuf>"

		// File paths to the [Vector Remap Language][vrl] (VRL) programs
		// to execute for each event.
		//
		// If a relative path is provided, its root is the current working
		// directory.
		//
		// Required if `source` or `file` are missing.
		//
		// [vrl]: https://vector.dev/docs/reference/vrl
		files?: null | [...#."stdlib::PathBuf"]
		metric_tag_values?: #."codecs::MetricTagValues"

		// Reroutes dropped events to a named output instead of halting
		// processing on them.
		//
		// When using `drop_on_error` or `drop_on_abort`, events that are
		// "dropped" are processed no
		// further. In some cases, it may be desirable to keep the events
		// around for further analysis,
		// debugging, or retrying.
		//
		// In these cases, `reroute_dropped` can be set to `true` which
		// forwards the original event
		// to a specially-named output, `dropped`. The original event is
		// annotated with additional
		// fields describing why the event was dropped.
		reroute_dropped?: bool

		// The runtime to use for executing VRL code.
		runtime?: string

		// The [Vector Remap Language][vrl] (VRL) program to execute for
		// each event.
		//
		// Required if `file` is missing.
		//
		// [vrl]: https://vector.dev/docs/reference/vrl
		source?:   null | string
		timezone?: #."core::option::Option<vrl::compiler::datetime::TimeZone>"
		...
	}

	// Configuration for the `route` transform.
	#: "vector::transforms::route::RouteConfig": {
		// Reroutes unmatched events to a named output instead of silently
		// discarding them.
		//
		// Normally, if an event doesn't match any defined route, it is
		// sent to the `<transform_name>._unmatched`
		// output for further processing. In some cases, you may want to
		// simply discard unmatched events and not
		// process them any further.
		//
		// In these cases, `reroute_unmatched` can be set to `false` to
		// disable the `<transform_name>._unmatched`
		// output and instead silently discard any unmatched events.
		reroute_unmatched?: bool

		// A map from route identifiers to logical conditions.
		// Each condition represents a filter which is applied to each
		// event.
		//
		// The following identifiers are reserved output names and thus
		// cannot be used as route IDs:
		// - `_unmatched`
		// - `_default`
		//
		// Each route can then be referenced as an input by other
		// components with the name
		// `<transform_name>.<route_id>`. If an event doesn’t match any
		// route, and if `reroute_unmatched`
		// is set to `true` (the default), it is sent to the
		// `<transform_name>._unmatched` output.
		// Otherwise, the unmatched event is instead silently discarded.
		route?: [string]: #."vector::conditions::AnyCondition"
		...
	}

	// Configuration for the `sample` transform.
	#: "vector::transforms::sample::config::SampleConfig": {
		exclude?:  #."core::option::Option<vector::conditions::AnyCondition>"
		group_by?: #."core::option::Option<vector::template::Template>"

		// The name of the field whose value is hashed to determine if the
		// event should be
		// sampled.
		//
		// Each unique value for the key creates a bucket of related
		// events to be sampled together
		// and the rate is applied to the buckets themselves to sample
		// `1/N` buckets. The overall rate
		// of sampling may differ from the configured one if values in the
		// field are not uniformly
		// distributed. If left unspecified, or if the event doesn’t have
		// `key_field`, then the
		// event is sampled independently.
		//
		// This can be useful to, for example, ensure that all logs for a
		// given transaction are
		// sampled together, but that overall `1/N` transactions are
		// sampled.
		key_field?: null | string

		// The rate at which events are forwarded, expressed as `1/N`.
		//
		// For example, `rate = 1500` means 1 out of every 1500 events are
		// forwarded and the rest are
		// dropped.
		rate!:            int & <=9007199254740991.0 & >=0.0
		sample_rate_key?: #."vector_lookup::lookup_v2::optional_path::OptionalValuePath"
		...
	}

	// Configuration for the `tag_cardinality_limit` transform.
	#: "vector::transforms::tag_cardinality_limit::config::TagCardinalityLimitConfig": matchN(2, [{
		// Possible actions to take when an event arrives that would
		// exceed the cardinality limit for one
		// or more of its tags.
		limit_exceeded_action?: matchN(1, ["drop_tag", "drop_event"])

		// How many distinct values to accept for any given key.
		value_limit?: int & <=9007199254740991.0 & >=0.0
		...
	}, matchN(1, [{
		// Tracks cardinality exactly.
		//
		// This mode has higher memory requirements than `probabilistic`,
		// but never falsely outputs
		// metrics with new tags after the limit has been hit.
		mode!: "exact"
		...
	}, matchN(2, [{
		// The size of the cache for detecting duplicate tags, in bytes.
		//
		// The larger the cache size, the less likely it is to have a
		// false positive, or a case where
		// we allow a new value for tag even after we have reached the
		// configured limits.
		cache_size_per_key?: int & <=9007199254740991.0 & >=0.0
		...
	}, {
		// Tracks cardinality probabilistically.
		//
		// This mode has lower memory requirements than `exact`, but may
		// occasionally allow metric
		// events to pass through the transform even when they contain new
		// tags that exceed the
		// configured limit. The rate at which this happens can be
		// controlled by changing the value of
		// `cache_size_per_key`.
		mode!: "probabilistic"
		...
	}])])])

	// Configuration for the `throttle` transform.
	#: "vector::transforms::throttle::ThrottleConfig": {
		exclude?: #."core::option::Option<vector::conditions::AnyCondition>"

		// Configuration of internal metrics for the Throttle transform.
		internal_metrics?: {
			// Whether or not to emit the `events_discarded_total` internal
			// metric with the `key` tag.
			//
			// If true, the counter will be incremented for each discarded
			// event, including the key value
			// associated with the discarded event. If false, the counter will
			// not be emitted. Instead, the
			// number of discarded events can be seen through the
			// `component_discarded_events_total` internal
			// metric.
			//
			// Note that this defaults to false because the `key` tag has
			// potentially unbounded cardinality.
			// Only set this to true if you know that the number of unique
			// keys is bounded.
			emit_events_discarded_per_key?: bool
			...
		}
		key_field?: #."core::option::Option<vector::template::Template>"

		// The number of events allowed for a given bucket per configured
		// `window_secs`.
		//
		// Each unique key has its own `threshold`.
		threshold!:   int & <=4294967295.0 & >=0.0
		window_secs!: #."serde_with::DurationFractionalSeconds"
		...
	}

	// A list of upstream [source][sources] or [transform][transforms]
	// IDs.
	//
	// Wildcards (`*`) are supported.
	//
	// See [configuration][configuration] for more info.
	//
	// [sources]:
	// https://vector.dev/docs/reference/configuration/sources/
	// [transforms]:
	// https://vector.dev/docs/reference/configuration/transforms/
	// [configuration]:
	// https://vector.dev/docs/reference/configuration/
	#: "vector_common::id::Inputs<alloc::string::String>": [...string]

	// Wrapper for sensitive strings containing credentials
	#: "vector_common::sensitive_string::SensitiveString": string

	// Controls how acknowledgements are handled for this sink.
	//
	// See [End-to-end Acknowledgements][e2e_acks] for more
	// information on how event acknowledgement is handled.
	//
	// [e2e_acks]:
	// https://vector.dev/docs/about/under-the-hood/architecture/end-to-end-acknowledgements/
	#: "vector_core::config::AcknowledgementsConfig": {
		// Whether or not end-to-end acknowledgements are enabled.
		//
		// When enabled for a sink, any source connected to that sink,
		// where the source supports
		// end-to-end acknowledgements as well, waits for events to be
		// acknowledged by **all
		// connected** sinks before acknowledging them at the source.
		//
		// Enabling or disabling acknowledgements at the sink level takes
		// precedence over any global
		// [`acknowledgements`][global_acks] configuration.
		//
		// [global_acks]:
		// https://vector.dev/docs/reference/configuration/global-options/#acknowledgements
		enabled?: null | bool
		...
	}

	// Controls how acknowledgements are handled by this source.
	//
	// This setting is **deprecated** in favor of enabling
	// `acknowledgements` at the [global][global_acks] or sink level.
	//
	// Enabling or disabling acknowledgements at the source level has
	// **no effect** on acknowledgement behavior.
	//
	// See [End-to-end Acknowledgements][e2e_acks] for more
	// information on how event acknowledgement is handled.
	//
	// [global_acks]:
	// https://vector.dev/docs/reference/configuration/global-options/#acknowledgements
	// [e2e_acks]:
	// https://vector.dev/docs/about/under-the-hood/architecture/end-to-end-acknowledgements/
	#: "vector_core::config::SourceAcknowledgementsConfig": {
		// Whether or not end-to-end acknowledgements are enabled for this
		// source.
		enabled?: null | bool
		...
	}

	// Proxy configuration.
	//
	// Configure to proxy traffic through an HTTP(S) proxy when making
	// external requests.
	//
	// Similar to common proxy configuration convention, you can set
	// different proxies
	// to use based on the type of traffic being proxied. You can also
	// set specific hosts that
	// should not be proxied.
	#: "vector_core::config::proxy::ProxyConfig": {
		// Enables proxying support.
		enabled?: bool

		// Proxy endpoint to use when proxying HTTP traffic.
		//
		// Must be a valid URI string.
		http?: null | net.AbsURL

		// Proxy endpoint to use when proxying HTTPS traffic.
		//
		// Must be a valid URI string.
		https?: null | net.AbsURL

		// A list of hosts to avoid proxying.
		//
		// Multiple patterns are allowed:
		//
		// | Pattern | Example match |
		// | ------------------- |
		// ---------------------------------------------------------------------------
		// |
		// | Domain names | `example.com` matches requests to
		// `example.com` |
		// | Wildcard domains | `.example.com` matches requests to
		// `example.com` and its subdomains |
		// | IP addresses | `127.0.0.1` matches requests to `127.0.0.1` |
		// | [CIDR][cidr] blocks | `192.168.0.0/16` matches requests to
		// any IP addresses in this range |
		// | Splat | `*` matches all hosts |
		//
		// [cidr]:
		// https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing
		no_proxy?: [...string]
		...
	}

	// Metric kind.
	//
	// Metrics can be either absolute or incremental. Absolute metrics
	// represent a sort of "last write wins" scenario,
	// where the latest absolute value seen is meant to be the actual
	// metric value. In contrast, and perhaps intuitively,
	// incremental metrics are meant to be additive, such that we
	// don't know what total value of the metric is, but we know
	// that we'll be adding or subtracting the given value from it.
	//
	// Generally speaking, most metrics storage systems deal with
	// incremental updates. A notable exception is Prometheus,
	// which deals with, and expects, absolute values from clients.
	#: "vector_core::event::metric::MetricKind": matchN(1, ["incremental", "absolute"])

	// Metric value.
	// Container for the actual value of a metric.
	#: "vector_core::event::metric::value::MetricValue": matchN(1, [{
		counter!: {
			// The value of the counter.
			value!: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		gauge!: {
			// The value of the gauge.
			value!: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		set!: {
			// The values in the set.
			values!: list.UniqueItems() & [...string]
			...
		}
		...
	}, {
		distribution!: {
			// The observed values within this distribution.
			samples!: [...{
				// The rate at which the value was observed.
				rate!: int & <=4294967295.0 & >=0.0

				// The value of the observation.
				value!: <=9007199254740991.0 & >=-9007199254740991.0
				...
			}]

			// The type of statistics to derive for this distribution.
			statistic!: matchN(1, ["histogram", "summary"])
			...
		}
		...
	}, {
		aggregated_histogram!: {
			// A histogram bucket.
			//
			// The buckets within this histogram.
			buckets!: [...{
				// The number of values tracked in this bucket.
				count!: int & <=9007199254740991.0 & >=0.0

				// The upper limit of values in the bucket.
				upper_limit!: <=9007199254740991.0 & >=-9007199254740991.0
				...
			}]

			// The total number of observations contained within this
			// histogram.
			count!: int & <=9007199254740991.0 & >=0.0

			// The sum of all observations contained within this histogram.
			sum!: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		aggregated_summary!: {
			// The total number of observations contained within this summary.
			count!: int & <=9007199254740991.0 & >=0.0

			// A single quantile observation.
			//
			// The quantiles measured from this summary.
			quantiles!: [...{
				// The value of the quantile.
				//
				// This value must be between 0.0 and 1.0, inclusive.
				quantile!: <=9007199254740991.0 & >=-9007199254740991.0

				// The estimated value of the given quantile within the
				// probability distribution.
				value!: <=9007199254740991.0 & >=-9007199254740991.0
				...
			}]

			// The sum of all observations contained within this histogram.
			sum!: <=9007199254740991.0 & >=-9007199254740991.0
			...
		}
		...
	}, {
		sketch!: {
			// A generalized metrics sketch.
			sketch!: {
				// [DDSketch][ddsketch] implementation based on the [Datadog
				// Agent][ddagent].
				//
				// This implementation is subtly different from the open-source
				// implementations of `DDSketch`, as
				// Datadog made some slight tweaks to configuration values and
				// in-memory layout to optimize it for
				// insertion performance within the agent.
				//
				// We've mimicked the agent version of `DDSketch` here in order to
				// support a future where we can
				// take sketches shipped by the agent, handle them internally,
				// merge them, and so on, without any
				// loss of accuracy, eventually forwarding them to Datadog
				// ourselves.
				//
				// As such, this implementation is constrained in the same ways:
				// the configuration parameters
				// cannot be changed, the collapsing strategy is fixed, and we
				// support a limited number of methods
				// for inserting into the sketch.
				//
				// Importantly, we have a special function, again taken from the
				// agent version, to allow us to
				// interpolate histograms, specifically our own aggregated
				// histograms, into a sketch so that we can
				// emit useful default quantiles, rather than having to ship the
				// buckets -- upper bound and count
				// -- to a downstream system that might have no native way to do
				// the same thing, basically
				// providing no value as they have no way to render useful data
				// from them.
				//
				// [ddsketch]: https://www.vldb.org/pvldb/vol12/p2195-masson.pdf
				// [ddagent]: https://github.com/DataDog/datadog-agent
				AgentDDSketch!: {
					// The average value of all observations within the sketch.
					avg!: <=9007199254740991.0 & >=-9007199254740991.0

					// A split representation of sketch bins.
					//
					// The bins within the sketch.
					bins!: {
						// The bin keys.
						k!: [...int & <=32767.0 & >=-32768.0]

						// The bin counts.
						n!: [...int & <=65535.0 & >=0.0]
						...
					}

					// The number of observations within the sketch.
					count!: int & <=4294967295.0 & >=0.0

					// The maximum value of all observations within the sketch.
					max!: <=9007199254740991.0 & >=-9007199254740991.0

					// The minimum value of all observations within the sketch.
					min!: <=9007199254740991.0 & >=-9007199254740991.0

					// The sum of all observations within the sketch.
					sum!: <=9007199254740991.0 & >=-9007199254740991.0
					...
				}
				...
			}
			...
		}
		...
	}])

	// TLS configuration.
	#: "vector_core::tls::settings::TlsConfig": {
		// Sets the list of supported ALPN protocols.
		//
		// Declare the supported ALPN protocols, which are used during
		// negotiation with peer. They are prioritized in the order
		// that they are defined.
		alpn_protocols?: null | [...string]
		ca_file?:  #."core::option::Option<std::path::PathBuf>"
		crt_file?: #."core::option::Option<std::path::PathBuf>"
		key_file?: #."core::option::Option<std::path::PathBuf>"

		// Passphrase used to unlock the encrypted key file.
		//
		// This has no effect unless `key_file` is set.
		key_pass?: null | string

		// Server name to use when using Server Name Indication (SNI).
		//
		// Only relevant for outgoing connections.
		server_name?: null | string

		// Enables certificate verification. For components that create a
		// server, this requires that the
		// client connections have a valid client certificate. For
		// components that initiate requests,
		// this validates that the upstream has a valid certificate.
		//
		// If enabled, certificates must not be expired and must be issued
		// by a trusted
		// issuer. This verification operates in a hierarchical manner,
		// checking that the leaf certificate (the
		// certificate presented by the client/server) is not only valid,
		// but that the issuer of that certificate is also valid, and
		// so on until the verification process reaches a root
		// certificate.
		//
		// Do NOT set this to `false` unless you understand the risks of
		// not verifying the validity of certificates.
		verify_certificate?: null | bool

		// Enables hostname verification.
		//
		// If enabled, the hostname used to connect to the remote host
		// must be present in the TLS certificate presented by
		// the remote host, either as the Common Name or as an entry in
		// the Subject Alternative Name extension.
		//
		// Only relevant for outgoing connections.
		//
		// Do NOT set this to `false` unless you understand the risks of
		// not verifying the remote hostname.
		verify_hostname?: null | bool
		...
	}

	// Configures the TLS options for incoming/outgoing connections.
	#: "vector_core::tls::settings::TlsEnableableConfig": matchN(2, [{
		// Whether or not to require TLS for incoming or outgoing
		// connections.
		//
		// When enabled and used for incoming connections, an identity
		// certificate is also required. See `tls.crt_file` for
		// more information.
		enabled?: null | bool
		...
	}, #."vector_core::tls::settings::TlsConfig" & {
		...
	}])

	// A wrapper around `OwnedTargetPath` that allows it to be used in
	// Vector config
	// with prefix default to `PathPrefix::Event`
	#: "vector_lookup::lookup_v2::ConfigTargetPath": string

	// A wrapper around `OwnedValuePath` that allows it to be used in
	// Vector config.
	// This requires a valid path to be used. If you want to allow
	// optional paths,
	// use [optional_path::OptionalValuePath].
	#: "vector_lookup::lookup_v2::ConfigValuePath": string

	// An optional path that deserializes an empty string to `None`.
	#: "vector_lookup::lookup_v2::optional_path::OptionalTargetPath": string

	// An optional path that deserializes an empty string to `None`.
	#: "vector_lookup::lookup_v2::optional_path::OptionalValuePath": string
}
