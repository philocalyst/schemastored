// _RadioHoundDataV0
//
// Describes a RadioHound capture.
package mypackage

import (
	"strings"
	"time"
)

#Radiohound_v0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/radiohound-v0.json")
	close({
		// Data
		data!: string

		// Gain
		gain!: number

		// Latitude
		//
		// The latitude where the data was captured, in decimal degrees
		latitude!: <90.0 & >-90.0

		// Longitude
		//
		// The longitude where the data was captured, in decimal degrees
		longitude!: <180.0 & >-180.0

		// Mac Address
		//
		// MAC address of the device, without separators
		mac_address!: strings.MaxRunes(12) & strings.MinRunes(12)
		metadata!:    #."_RHMetadataV0"

		// Sample Rate
		//
		// Sample rate of the capture, in Hz
		sample_rate!: <9223372036854775807 & >0 & int

		// Short Name
		//
		// The short name of the device
		short_name!: strings.MaxRunes(255)

		// Timestamp
		//
		// Timestamp of the capture start, as ISO 8601 with timezone
		// information
		timestamp!: time.Time

		// Type
		//
		// Numpy-compatible dtype of `data` elements
		type!: string

		// Version
		//
		// Version of the RadioHound data format
		version?: strings.MaxRunes(255)

		// Altitude
		//
		// The altitude where the data was captured, in meters
		altitude?: matchN(>=1, [number, null])

		// Center Frequency
		//
		// The center frequency of the capture, calculated as the mean of
		// the start and end frequencies
		center_frequency?: matchN(>=1, [number, null])

		// Custom Fields
		//
		// Custom fields that are not part of the standard schema
		custom_fields?: {
			...
		}

		// Hardware Board Id
		//
		// The hardware board ID of the device capturing the data
		hardware_board_id?: matchN(>=1, [strings.MaxRunes(255), null])

		// Hardware Version
		//
		// The hardware version of the device capturing the data
		hardware_version?: matchN(>=1, [strings.MaxRunes(255), null])

		// Scan Group
		//
		// The scan group, used to group RH files. UUID version 4 as a 36
		// char string (with dashes).
		scan_group?: matchN(>=1, [=~"^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$", null])

		// Software Version
		//
		// The software version of the device capturing the data
		software_version?: matchN(>=1, [strings.MaxRunes(255), null])

		// Batch
		//
		// [Deprecated | Use scan_group instead] Can be used to group
		// scans together.
		batch?: matchN(>=1, [int, null])

		// Suggested Gain
		//
		// [Deprecated] Suggested gain for the device
		suggested_gain?: matchN(>=1, [>0.0, null])

		// Uncertainty
		//
		// [Deprecated] Uncertainty of the measurement
		uncertainty?: matchN(>=1, [>0 & int, null])

		// Requested
		//
		// Attributes set by requestor
		requested?: matchN(>=1, [{
			...
		}, null])
	})

	// _RHMetadataV0
	//
	// Metadata for a RadioHound capture.
	#: "_RHMetadataV0": close({
		data_type!: #DataType

		// Fmax
		//
		// The maximum frequency in the sample
		fmax!: <9223372036854775807 & >0 & int

		// Fmin
		//
		// The minimum frequency in the sample
		fmin!: <9223372036854775807 & >0 & int

		// Gps Lock
		//
		// Whether a GPS satellite lock is obtained, otherwise the last
		// known coordinates
		gps_lock!: bool

		// Nfft
		//
		// Number of FFT bins, recommended to be a power of 2
		nfft!: >0 & int

		// Scan Time
		//
		// The time taken to scan this sample, in seconds
		scan_time!: >0.0

		// Xcount
		//
		// [Deprecated] The number of points in the periodogram
		xcount?: matchN(>=1, [<9223372036854775807 & >0 & int, null])

		// Xstart
		//
		// [Deprecated] The start frequency of the periodogram
		xstart?: matchN(>=1, [<9223372036854775807 & >0 & int, null])

		// Xstop
		//
		// [Deprecated] The stop frequency of the periodogram
		xstop?: matchN(>=1, [<9223372036854775807 & >0 & int, null])

		// Archive Result
		//
		// Whether the data was archived
		archive_result?: matchN(>=1, [bool, null])
	})

	// DataType
	//
	// Data types supported by RadioHound.
	#DataType: "periodogram"
}
