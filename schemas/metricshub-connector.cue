package mypackage

#Metricshub_connector: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/metricshub-connector.json")

	// OpenTelemetry Metrics Collected
	metrics?: [string]: {
		unit?:        string
		description?: string
		type?: matchN(1, ["Gauge" | "Counter" | "UpDownCounter", {
			stateSet?: [...]
			output?: "Gauge" | "Counter" | "UpDownCounter"
			...
		}])
		...
	}

	// Declared Connector Constants
	constants?: [string]: string

	// Sudo-able Commands
	sudoCommands?: [...string]
	pre?: #sources

	// Monitor Identity Properties
	monitors?: {
		// Battery Monitor
		battery?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Battery ID
						id?: string

						// Battery Display Name
						name?: string

						// Battery Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Battery Vendor
						vendor?: string

						// Battery Model
						model?: string

						// Battery Chemistry
						chemistry?: string

						// Additional Battery Information
						info?: string

						// Battery Type
						type?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|chemistry|info|type)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Battery Status (ok, degraded, critical)
						"hw.status{hw.type=\"battery\"}"?: string

						// Battery Charge Ratio (Between 0.00 and 1.00)
						"hw.battery.charge"?: string

						// Battery Time Left (In minutes)
						"hw.battery.time_left"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"battery\"\\}|hw\\.battery\\.charge|hw\\.battery\\.time_left)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					// The order the sources will be executed in.
					executionOrder?: [...string]
					source?: string

					// Discovery Attributes
					attributes?: {
						// Battery ID
						id?: string

						// Battery Display Name
						name?: string

						// Battery Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Battery Vendor
						vendor?: string

						// Battery Model
						model?: string

						// Battery Chemistry
						chemistry?: string

						// Additional Battery Information
						info?: string

						// Battery Type
						type?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|chemistry|info|type)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Battery Status (ok, degraded, critical)
						"hw.status{hw.type=\"battery\"}"?: string

						// Battery Charge Ratio (Between 0.00 and 1.00)
						"hw.battery.charge"?: string

						// Battery Time Left (In minutes)
						"hw.battery.time_left"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"battery\"\\}|hw\\.battery\\.charge|hw\\.battery\\.time_left)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Blade Server Monitor
		blade?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Blade ID
						id?: string

						// Blade Display Name
						name?: string

						// Blade Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Blade Name
						blade_name?: string

						// Blade Model
						model?: string

						// Blade Serial Number
						serial_number?: string

						// Additional Blade Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|blade_name|model|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Blade ID
						id?: string

						// Blade Display Name
						name?: string

						// Blade Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Blade Name
						blade_name?: string

						// Blade Model
						model?: string

						// Blade Serial Number
						serial_number?: string

						// Additional Blade Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|blade_name|model|serial_number|info)$"]: string}
					}

					// Collect Metrics
					metrics?: {
						// Blade Status (ok, degraded, critical)
						"hw.status{hw.type=\"blade\"}"?: string

						// Blade Power State (on, suspended, off)
						"hw.power_state{hw.type=\"blade\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"blade\"\\}|hw\\.power_state\\{hw\\.type=\"blade\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Blade Status (ok, degraded, critical)
						"hw.status{hw.type=\"blade\"}"?: string

						// Blade Power State (on, suspended, off)
						"hw.power_state{hw.type=\"blade\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"blade\"\\}|hw\\.power_state\\{hw\\.type=\"blade\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// CPU Monitor
		cpu?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// ID
						id?: string

						// Display Name
						name?: string
						{[!~"^(id|name)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// CPU ID
						id?: string

						// CPU Display Name
						name?: string

						// CPU Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// CPU Vendor
						vendor?: string

						// CPU Model
						model?: string

						// Additional CPU Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// CPU Speed Threshold
						"hw.cpu.speed.limit{limit_type=\"max\"}"?: string

						// CPU Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"cpu\", limit_type=\"degraded\"}"?: string

						// CPU Error Threshold (critical)
						"hw.errors.limit{hw.type=\"cpu\", limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.cpu\\.speed\\.limit\\{limit_type=\"max\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"cpu\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"cpu\", limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// CPU Status (ok, degraded, critical)
						"hw.status{hw.type=\"cpu\"}"?: string

						// CPU Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"cpu\", state=\"predicted_failure\"}"?: string

						// CPU Speed (in Hertz)
						"hw.cpu.speed"?: string

						// CPU Error Count
						"hw.errors{hw.type=\"cpu\"}"?: string

						// CPU Power Consumption (in Watts)
						"hw.power{hw.type=\"cpu\"}"?: string

						// CPU Energy Usage (in Kilowatts-hour)
						"hw.energy{hw.type=\"cpu\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"cpu\"\\}|hw\\.status\\{hw\\.type=\"cpu\", state=\"predicted_failure\"\\}|hw\\.cpu\\.speed|hw\\.errors\\{hw\\.type=\"cpu\"\\}|hw\\.power\\{hw\\.type=\"cpu\"\\}|hw\\.energy\\{hw\\.type=\"cpu\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Disk Controller Monitor
		disk_controller?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Disk Controller ID
						id?: string

						// Disk Controller Display Name
						name?: string

						// Disk Controller Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Disk Controller Vendor
						vendor?: string

						// Disk Controller Model
						model?: string

						// Disk Controller Number
						controller_number?: string

						// Disk Controller BIOS Version
						bios_version?: string

						// Disk Controller Firmware Version
						firmware_version?: string

						// Disk Controller Driver Version
						driver_version?: string

						// Disk Controller Serial Number
						serial_number?: string

						// Additional Disk Controller Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|controller_number|bios_version|firmware_version|driver_version|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Disk Controller ID
						id?: string

						// Disk Controller Display Name
						name?: string

						// Disk Controller Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Disk Controller Vendor
						vendor?: string

						// Disk Controller Model
						model?: string

						// Disk Controller Number
						controller_number?: string

						// Disk Controller BIOS Version
						bios_version?: string

						// Disk Controller Firmware Version
						firmware_version?: string

						// Disk Controller Driver Version
						driver_version?: string

						// Disk Controller Serial Number
						serial_number?: string

						// Additional Disk Controller Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|controller_number|bios_version|firmware_version|driver_version|serial_number|info)$"]: string}
					}

					// Collect Metrics
					metrics?: {
						// Disk Controller Status (ok, degraded, critical)
						"hw.status{hw.type=\"disk_controller\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"disk_controller\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					// The order the sources will be executed in.
					executionOrder?: [...string]
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Disk Controller Status (ok, degraded, critical)
						"hw.status{hw.type=\"disk_controller\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"disk_controller\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Enclosure Monitor
		enclosure?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Enclosure ID
						id?: string

						// Enclosure Display Name
						name?: string

						// Enclosure Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Enclosure Model
						model?: string

						// Enclosure Type
						type?: string

						// Enclosure BIOS Version
						bios_version?: string

						// Enclosure Serial Number
						serial_number?: string

						// Enclosure Hostname
						device_hostname?: string

						// Additional Enclosure Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|model|type|bios_version|serial_number|device_hostname|info)$"]: string}
					}

					// Collect Metrics
					metrics?: {
						// Enclosure Status (ok, degraded, critical)
						"hw.status{hw.type=\"enclosure\"}"?: string

						// Enclosure Intrusion Status
						"hw.status{hw.type=\"enclosure\", state=\"open\"}"?: string

						// Enclosure Power Consumption (in Watts)
						"hw.enclosure.power"?: string

						// Enclosure Energy Usage (in Kilowatts-hour)
						"hw.enclosure.energy"?: string

						// Enclosure Power State (on, suspended, off)
						"hw.power_state{hw.type=\"enclosure\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"enclosure\"\\}|hw\\.status\\{hw\\.type=\"enclosure\", state=\"open\"\\}|hw\\.enclosure\\.power|hw\\.enclosure\\.energy|hw\\.power_state\\{hw\\.type=\"enclosure\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Enclosure ID
						id?: string

						// Enclosure Display Name
						name?: string

						// Enclosure Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Enclosure Model
						model?: string

						// Enclosure Type
						type?: string

						// Enclosure BIOS Version
						bios_version?: string

						// Enclosure Serial Number
						serial_number?: string

						// Enclosure Hostname
						device_hostname?: string

						// Additional Enclosure Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|model|type|bios_version|serial_number|device_hostname|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Enclosure Status (ok, degraded, critical)
						"hw.status{hw.type=\"enclosure\"}"?: string

						// Enclosure Intrusion Status
						"hw.status{hw.type=\"enclosure\", state=\"open\"}"?: string

						// Enclosure Power Consumption (in Watts)
						"hw.enclosure.power"?: string

						// Enclosure Energy Usage (in Kilowatts-hour)
						"hw.enclosure.energy"?: string

						// Enclosure Power State (on, suspended, off)
						"hw.power_state{hw.type=\"enclosure\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"enclosure\"\\}|hw\\.status\\{hw\\.type=\"enclosure\", state=\"open\"\\}|hw\\.enclosure\\.power|hw\\.enclosure\\.energy|hw\\.power_state\\{hw\\.type=\"enclosure\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Fan Monitor
		fan?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Fan ID
						id?: string

						// Fan Display Name
						name?: string

						// Fan Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Fan Sensor Location
						sensor_location?: string

						// Additional Fan Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Fan Speed Limit (degraded)
						"hw.fan.speed.limit{limit_type=\"low.degraded\"}"?: string

						// Fan Speed Limit (critical)
						"hw.fan.speed.limit{limit_type=\"low.critical\"}"?: string

						// Fan Speed Limit (degraded)
						"hw.fan.speed_ratio.limit{limit_type=\"low.degraded\"}"?: string

						// Fan Speed Limit (critical)
						"hw.fan.speed_ratio.limit{limit_type=\"low.critical\"}"?: string
						{[!~"^(hw\\.fan\\.speed\\.limit\\{limit_type=\"low\\.degraded\"\\}|hw\\.fan\\.speed\\.limit\\{limit_type=\"low\\.critical\"\\}|hw\\.fan\\.speed_ratio\\.limit\\{limit_type=\"low\\.degraded\"\\}|hw\\.fan\\.speed_ratio\\.limit\\{limit_type=\"low\\.critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Fan ID
						id?: string

						// Fan Display Name
						name?: string

						// Fan Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Fan Sensor Location
						sensor_location?: string

						// Additional Fan Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Fan Speed Limit (degraded)
						"hw.fan.speed.limit{limit_type=\"low.degraded\"}"?: string

						// Fan Speed Limit (critical)
						"hw.fan.speed.limit{limit_type=\"low.critical\"}"?: string

						// Fan Speed Limit (degraded)
						"hw.fan.speed_ratio.limit{limit_type=\"low.degraded\"}"?: string

						// Fan Speed Limit (critical)
						"hw.fan.speed_ratio.limit{limit_type=\"low.critical\"}"?: string

						// Fan Status (ok, degraded, critical)
						"hw.status{hw.type=\"fan\"}"?: string

						// Fan Speed (In RPM)
						"hw.fan.speed"?: string

						// Fan Speed Ratio (Between 0.00 and 1.00)
						"hw.fan.speed_ratio"?: string
						{[!~"^(hw\\.fan\\.speed\\.limit\\{limit_type=\"low\\.degraded\"\\}|hw\\.fan\\.speed\\.limit\\{limit_type=\"low\\.critical\"\\}|hw\\.fan\\.speed_ratio\\.limit\\{limit_type=\"low\\.degraded\"\\}|hw\\.fan\\.speed_ratio\\.limit\\{limit_type=\"low\\.critical\"\\}|hw\\.status\\{hw\\.type=\"fan\"\\}|hw\\.fan\\.speed|hw\\.fan\\.speed_ratio)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Fan Status (ok, degraded, critical)
						"hw.status{hw.type=\"fan\"}"?: string

						// Fan Speed (In RPM)
						"hw.fan.speed"?: string

						// Fan Speed Ratio (Between 0.00 and 1.00)
						"hw.fan.speed_ratio"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"fan\"\\}|hw\\.fan\\.speed|hw\\.fan\\.speed_ratio)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// GPU Monitor
		gpu?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// GPU ID
						id?: string

						// GPU Display Name
						name?: string

						// GPU Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// GPU Vendor
						vendor?: string

						// GPU Model
						model?: string

						// GPU Firmware Version
						firmware_version?: string

						// GPU Driver Version
						driver_version?: string

						// GPU Serial Number
						serial_number?: string

						// Additional GPU Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|firmware_version|driver_version|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// GPU Memory Size (In Bytes)
						"hw.gpu.memory.limit"?: string

						// GPU Utilization Limit (degraded)
						"hw.gpu.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Utilization Limit (critical)
						"hw.gpu.utilization.limit{limit_type=\"critical\"}"?: string

						// GPU Memory Utilization Limit (degraded)
						"hw.gpu.memory.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Memory Utilization Limit (critical)
						"hw.gpu.memory.utilization.limit{limit_type=\"critical\"}"?: string

						// GPU Status (ok, degraded, critical)
						"hw.status{hw.type=\"gpu\"}"?: string

						// GPU Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"gpu\", state=\"predicted_failure\"}"?: string

						// GPU Corrected Error Count
						"hw.errors{hw.type=\"gpu\", hw.error.type=\"corrected\"}"?: string

						// GPU Error Count
						"hw.errors{hw.type=\"gpu\"}"?: string

						// GPU General Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"general\"}"?: string

						// GPU Encoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"encoder\"}"?: string

						// GPU Decoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"decoder\"}"?: string

						// GPU Memory Utilization (Between 0.00 and 1.00)
						"hw.gpu.memory.utilization"?: string

						// GPU Received Bytes
						"hw.gpu.io{direction=\"receive\"}"?: string

						// GPU Transmitted Bytes
						"hw.gpu.io{direction=\"transmit\"}"?: string

						// GPU Power Consumption (In Watts)
						"hw.power{hw.type=\"gpu\"}"?: string

						// GPU Energy Usage (In Kilowatts-hour)
						"hw.energy{hw.type=\"gpu\"}"?: string
						{[!~"^(hw\\.gpu\\.memory\\.limit|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"critical\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"gpu\"\\}|hw\\.status\\{hw\\.type=\"gpu\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"gpu\", hw\\.error\\.type=\"corrected\"\\}|hw\\.errors\\{hw\\.type=\"gpu\"\\}|hw\\.gpu\\.utilization\\{task=\"general\"\\}|hw\\.gpu\\.utilization\\{task=\"encoder\"\\}|hw\\.gpu\\.utilization\\{task=\"decoder\"\\}|hw\\.gpu\\.memory\\.utilization|hw\\.gpu\\.io\\{direction=\"receive\"\\}|hw\\.gpu\\.io\\{direction=\"transmit\"\\}|hw\\.power\\{hw\\.type=\"gpu\"\\}|hw\\.energy\\{hw\\.type=\"gpu\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// GPU ID
						id?: string

						// GPU Display Name
						name?: string

						// GPU Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// GPU Vendor
						vendor?: string

						// GPU Model
						model?: string

						// GPU Firmware Version
						firmware_version?: string

						// GPU Driver Version
						driver_version?: string

						// GPU Serial Number
						serial_number?: string

						// Additional GPU Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|firmware_version|driver_version|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// GPU Memory Size (In Bytes)
						"hw.gpu.memory.limit"?: string

						// GPU Utilization Limit (degraded)
						"hw.gpu.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Utilization Limit (critical)
						"hw.gpu.utilization.limit{limit_type=\"critical\"}"?: string

						// GPU Memory Utilization Limit (degraded)
						"hw.gpu.memory.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Memory Utilization Limit (critical)
						"hw.gpu.memory.utilization.limit{limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.gpu\\.memory\\.limit|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"critical\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// GPU Status (ok, degraded, critical)
						"hw.status{hw.type=\"gpu\"}"?: string

						// GPU Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"gpu\", state=\"predicted_failure\"}"?: string

						// GPU Corrected Error Count
						"hw.errors{hw.type=\"gpu\", hw.error.type=\"corrected\"}"?: string

						// GPU Error Count
						"hw.errors{hw.type=\"gpu\"}"?: string

						// GPU General Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"general\"}"?: string

						// GPU Encoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"encoder\"}"?: string

						// GPU Decoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"decoder\"}"?: string

						// GPU Memory Utilization (Between 0.00 and 1.00)
						"hw.gpu.memory.utilization"?: string

						// GPU Received Bytes
						"hw.gpu.io{direction=\"receive\"}"?: string

						// GPU Transmitted Bytes
						"hw.gpu.io{direction=\"transmit\"}"?: string

						// GPU Power Consumption (In Watts)
						"hw.power{hw.type=\"gpu\"}"?: string

						// GPU Energy Usage (In Kilowatts-hour)
						"hw.energy{hw.type=\"gpu\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"gpu\"\\}|hw\\.status\\{hw\\.type=\"gpu\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"gpu\", hw\\.error\\.type=\"corrected\"\\}|hw\\.errors\\{hw\\.type=\"gpu\"\\}|hw\\.gpu\\.utilization\\{task=\"general\"\\}|hw\\.gpu\\.utilization\\{task=\"encoder\"\\}|hw\\.gpu\\.utilization\\{task=\"decoder\"\\}|hw\\.gpu\\.memory\\.utilization|hw\\.gpu\\.io\\{direction=\"receive\"\\}|hw\\.gpu\\.io\\{direction=\"transmit\"\\}|hw\\.power\\{hw\\.type=\"gpu\"\\}|hw\\.energy\\{hw\\.type=\"gpu\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// LED Monitor
		led?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// LED ID
						id?: string

						// Led Display Name
						name?: string

						// Led Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Led Color
						color?: string

						// Led On Status (ok, degraded, critical)
						"__on_status"?: string

						// Led Off Status (ok, degraded, critical)
						"__off_status"?: string

						// Led Blinking Status (ok, degraded, critical)
						"__blinking_status"?: string

						// Additional LED Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|color|__on_status|__off_status|__blinking_status|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// GPU Memory Size (In Bytes)
						"hw.gpu.memory.limit"?: string

						// GPU Utilization Limit (degraded)
						"hw.gpu.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Utilization Limit (critical)
						"hw.gpu.utilization.limit{limit_type=\"critical\"}"?: string

						// GPU Memory Utilization Limit (degraded)
						"hw.gpu.memory.utilization.limit{limit_type=\"degraded\"}"?: string

						// GPU Memory Utilization Limit (critical)
						"hw.gpu.memory.utilization.limit{limit_type=\"critical\"}"?: string

						// GPU Status (ok, degraded, critical)
						"hw.status{hw.type=\"gpu\"}"?: string

						// GPU Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"gpu\", state=\"predicted_failure\"}"?: string

						// GPU Corrected Error Count
						"hw.errors{hw.type=\"gpu\", hw.error.type=\"corrected\"}"?: string

						// GPU Error Count
						"hw.errors{hw.type=\"gpu\"}"?: string

						// GPU General Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"general\"}"?: string

						// GPU Encoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"encoder\"}"?: string

						// GPU Decoder Utilization (Between 0.00 and 1.00)
						"hw.gpu.utilization{task=\"decoder\"}"?: string

						// GPU Memory Utilization (Between 0.00 and 1.00)
						"hw.gpu.memory.utilization"?: string

						// GPU Received Bytes
						"hw.gpu.io{direction=\"receive\"}"?: string

						// GPU Transmitted Bytes
						"hw.gpu.io{direction=\"transmit\"}"?: string

						// GPU Power Consumption (In Watts)
						"hw.power{hw.type=\"gpu\"}"?: string

						// GPU Energy Usage (In Kilowatts-hour)
						"hw.energy{hw.type=\"gpu\"}"?: string

						// Led Status (ok, degraded, critical)
						"hw.status{hw.type=\"led\"}"?: string

						// Led Indicator (on, off, blinking)
						"hw.led.indicator"?: string
						{[!~"^(hw\\.gpu\\.memory\\.limit|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.utilization\\.limit\\{limit_type=\"critical\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"degraded\"\\}|hw\\.gpu\\.memory\\.utilization\\.limit\\{limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"gpu\"\\}|hw\\.status\\{hw\\.type=\"gpu\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"gpu\", hw\\.error\\.type=\"corrected\"\\}|hw\\.errors\\{hw\\.type=\"gpu\"\\}|hw\\.gpu\\.utilization\\{task=\"general\"\\}|hw\\.gpu\\.utilization\\{task=\"encoder\"\\}|hw\\.gpu\\.utilization\\{task=\"decoder\"\\}|hw\\.gpu\\.memory\\.utilization|hw\\.gpu\\.io\\{direction=\"receive\"\\}|hw\\.gpu\\.io\\{direction=\"transmit\"\\}|hw\\.power\\{hw\\.type=\"gpu\"\\}|hw\\.energy\\{hw\\.type=\"gpu\"\\}|hw\\.status\\{hw\\.type=\"led\"\\}|hw\\.led\\.indicator)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// LED ID
						id?: string

						// Led Display Name
						name?: string

						// Led Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Led Color
						color?: string

						// Led On Status (ok, degraded, critical)
						"__on_status"?: string

						// Led Off Status (ok, degraded, critical)
						"__off_status"?: string

						// Led Blinking Status (ok, degraded, critical)
						"__blinking_status"?: string

						// Additional LED Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|color|__on_status|__off_status|__blinking_status|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Led Status (ok, degraded, critical)
						"hw.status{hw.type=\"led\"}"?: string

						// Led Indicator (on, off, blinking)
						"hw.led.indicator"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"led\"\\}|hw\\.led\\.indicator)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Logical Disk Monitor
		logical_disk?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Logical Disk ID
						id?: string

						// Logical Disk Display Name
						name?: string

						// Logical Disk Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Logical Disk Raid Level
						raid_level?: string

						// Logical Disk Type
						type?: string

						// Logical Disk Used Capacity Report (true/1 or false/0)
						"__use_for_capacity_report"?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|raid_level|type|__use_for_capacity_report)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Logical Disk Size
						"hw.logical_disk.limit"?: string

						// Logical Disk Status (ok, failed, critical)
						"hw.status{hw.type=\"logical_disk\"}"?: string

						// Logical Disk Error Count
						"hw.errors{hw.type=\"logical_disk\"}"?: string

						// Logical Disk Free Space (In Bytes)
						"hw.logical_disk.usage{state=\"free\"}"?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					// The order the sources will be executed in.
					executionOrder?: [...string]
					source?: string

					// Discovery Attributes
					attributes?: {
						// Logical Disk ID
						id?: string

						// Logical Disk Display Name
						name?: string

						// Logical Disk Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Logical Disk Raid Level
						raid_level?: string

						// Logical Disk Type
						type?: string

						// Logical Disk Used Capacity Report (true/1 or false/0)
						"__use_for_capacity_report"?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|raid_level|type|__use_for_capacity_report)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Logical Disk Size
						"hw.logical_disk.limit"?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Logical Disk Status (ok, failed, critical)
						"hw.status{hw.type=\"logical_disk\"}"?: string

						// Logical Disk Error Count
						"hw.errors{hw.type=\"logical_disk\"}"?: string

						// Logical Disk Free Space (In Bytes)
						"hw.logical_disk.usage{state=\"free\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"logical_disk\"\\}|hw\\.errors\\{hw\\.type=\"logical_disk\"\\}|hw\\.logical_disk\\.usage\\{state=\"free\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// LUN Monitor
		lun?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// LUN ID
						id?: string

						// LUN Display Name
						name?: string

						// LUN Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// LUN Device Accessed Remotely
						remote_device_name?: string

						// LUN Device Accessed Locally
						local_device_name?: string

						// LUN Array Name
						array_name?: string

						// LUN World Wide Name
						wwn?: string

						// Additional LUN Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|remote_device_name|local_device_name|array_name|wwn|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// LUN Distinct Paths Expected
						"hw.lun.paths.limit{limit_type=\"low.degraded\"}"?: string

						// LUN Status (ok, failed, critical)
						"hw.status{hw.type=\"lun\"}"?: string

						// LUN Available Paths Count
						"hw.lun.paths"?: string

						// Battery Time Left
						"hw.lun."?: number
						{[!~"^(hw\\.lun\\.paths\\.limit\\{limit_type=\"low\\.degraded\"\\}|hw\\.status\\{hw\\.type=\"lun\"\\}|hw\\.lun\\.paths|hw\\.lun\\.)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// LUN ID
						id?: string

						// LUN Display Name
						name?: string

						// LUN Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// LUN Device Accessed Remotely
						remote_device_name?: string

						// LUN Device Accessed Locally
						local_device_name?: string

						// LUN Array Name
						array_name?: string

						// LUN World Wide Name
						wwn?: string

						// Additional LUN Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|remote_device_name|local_device_name|array_name|wwn|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// LUN Distinct Paths Expected
						"hw.lun.paths.limit{limit_type=\"low.degraded\"}"?: string
						{[!~"^(hw\\.lun\\.paths\\.limit\\{limit_type=\"low\\.degraded\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// LUN Status (ok, failed, critical)
						"hw.status{hw.type=\"lun\"}"?: string

						// LUN Available Paths Count
						"hw.lun.paths"?: string

						// Battery Time Left
						"hw.lun."?: number
						{[!~"^(hw\\.status\\{hw\\.type=\"lun\"\\}|hw\\.lun\\.paths|hw\\.lun\\.)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string

						// LUN Available Path Textual Information
						AvailablePathInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Memory Monitor
		memory?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Memory ID
						id?: string

						// Memory Display Name
						name?: string

						// Memory Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Memory Vendor
						vendor?: string

						// Memory Model
						model?: string

						// Memory Serial Number
						serial_number?: string

						// Memory Type
						type?: string

						// Additional Memory Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|serial_number|type|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Memory Size (In Bytes)
						"hw.memory.limit"?: string

						// Memory Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"memory\", limit_type=\"degraded\"}"?: string

						// Memory Error Threshold (critical)
						"hw.errors.limit{hw.type=\"memory\", limit_type=\"critical\"}"?: string

						// Memory Status (ok, failed, critical)
						"hw.status{hw.type=\"memory\"}"?: string

						// Memory Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"memory\", state=\"predicted_failure\"}"?: number

						// Memory Error Count
						"hw.errors{hw.type=\"memory\"}"?: number
						{[!~"^(hw\\.memory\\.limit|hw\\.errors\\.limit\\{hw\\.type=\"memory\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"memory\", limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"memory\"\\}|hw\\.status\\{hw\\.type=\"memory\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"memory\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					// The order the sources will be executed in.
					executionOrder?: [...string]
					source?: string

					// Discovery Attributes
					attributes?: {
						// Memory ID
						id?: string

						// Memory Display Name
						name?: string

						// Memory Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Memory Vendor
						vendor?: string

						// Memory Model
						model?: string

						// Memory Serial Number
						serial_number?: string

						// Memory Type
						type?: string

						// Additional Memory Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|serial_number|type|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Memory Size (In Bytes)
						"hw.memory.limit"?: string

						// Memory Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"memory\", limit_type=\"degraded\"}"?: string

						// Memory Error Threshold (critical)
						"hw.errors.limit{hw.type=\"memory\", limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.memory\\.limit|hw\\.errors\\.limit\\{hw\\.type=\"memory\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"memory\", limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Memory Status (ok, failed, critical)
						"hw.status{hw.type=\"memory\"}"?: string

						// Memory Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"memory\", state=\"predicted_failure\"}"?: number

						// Memory Error Count
						"hw.errors{hw.type=\"memory\"}"?: number
						{[!~"^(hw\\.status\\{hw\\.type=\"memory\"\\}|hw\\.status\\{hw\\.type=\"memory\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"memory\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Network Monitor
		network?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Network Card ID
						id?: string

						// Network Card Display Name
						name?: string

						// Network Card Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Network Card Vendor
						vendor?: string

						// Network Card Model
						model?: string

						// Network Card Type
						device_type?: string

						// Network Card Physical Address
						physical_address?: string

						// Network Card Physical Address Type
						physical_address_type?: string

						// Network Card Logical Address
						logical_address?: string

						// Network Card Logical Address Type
						logical_address_type?: string

						// Network Card Serial Number
						serial_number?: string

						// Network Card Bandwidth
						bandwidth?: string

						// Additional Network Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|device_type|physical_address|physical_address_type|logical_address|logical_address_type|serial_number|bandwidth|info)$"]: string}
					}

					// Collect Metrics
					metrics?: {
						// Network Card Status (ok, failed, critical)
						"hw.status{hw.type=\"network\"}"?: string

						// Network Card Link Status (1/ok or 0/degraded)
						"hw.network.up"?: string

						// Network Card Full Duplex Status
						"hw.network.full_duplex"?: string

						// Network Card Zero Buffer Credit Error Count
						"hw.errors{hw.type=\"network\", hw.error.type=\"zero_buffer_credit\"}"?: string

						// Network Card Network Error Count
						"hw.errors{hw.type=\"network\"}"?: string

						// Network Card Bytes Received
						"hw.network.io{direction=\"receive\"}"?: string

						// Network Card Bytes Transmitted
						"hw.network.io{direction=\"transmit\"}"?: string

						// Network Card Packets Received
						"hw.network.packets{direction=\"receive\"}"?: string

						// Network Card Packets Transmitted
						"hw.network.packets{direction=\"transmit\"}"?: string

						// Network Card Link Speed (In bits)
						"hw.network.bandwidth.limit"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"network\"\\}|hw\\.network\\.up|hw\\.network\\.full_duplex|hw\\.errors\\{hw\\.type=\"network\", hw\\.error\\.type=\"zero_buffer_credit\"\\}|hw\\.errors\\{hw\\.type=\"network\"\\}|hw\\.network\\.io\\{direction=\"receive\"\\}|hw\\.network\\.io\\{direction=\"transmit\"\\}|hw\\.network\\.packets\\{direction=\"receive\"\\}|hw\\.network\\.packets\\{direction=\"transmit\"\\}|hw\\.network\\.bandwidth\\.limit)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Network Card ID
						id?: string

						// Network Card Display Name
						name?: string

						// Network Card Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Network Card Vendor
						vendor?: string

						// Network Card Model
						model?: string

						// Network Card Type
						device_type?: string

						// Network Card Physical Address
						physical_address?: string

						// Network Card Physical Address Type
						physical_address_type?: string

						// Network Card Logical Address
						logical_address?: string

						// Network Card Logical Address Type
						logical_address_type?: string

						// Network Card Serial Number
						serial_number?: string

						// Network Card Bandwidth
						bandwidth?: string

						// Additional Network Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|device_type|physical_address|physical_address_type|logical_address|logical_address_type|serial_number|bandwidth|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Network Card Status (ok, failed, critical)
						"hw.status{hw.type=\"network\"}"?: string

						// Network Card Link Status (1/ok or 0/degraded)
						"hw.network.up"?: string

						// Network Card Full Duplex Status
						"hw.network.full_duplex"?: string

						// Network Card Zero Buffer Credit Error Count
						"hw.errors{hw.type=\"network\", hw.error.type=\"zero_buffer_credit\"}"?: string

						// Network Card Network Error Count
						"hw.errors{hw.type=\"network\"}"?: string

						// Network Card Bytes Received
						"hw.network.io{direction=\"receive\"}"?: string

						// Network Card Bytes Transmitted
						"hw.network.io{direction=\"transmit\"}"?: string

						// Network Card Packets Received
						"hw.network.packets{direction=\"receive\"}"?: string

						// Network Card Packets Transmitted
						"hw.network.packets{direction=\"transmit\"}"?: string

						// Network Card Link Speed (In bits)
						"hw.network.bandwidth.limit"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"network\"\\}|hw\\.network\\.up|hw\\.network\\.full_duplex|hw\\.errors\\{hw\\.type=\"network\", hw\\.error\\.type=\"zero_buffer_credit\"\\}|hw\\.errors\\{hw\\.type=\"network\"\\}|hw\\.network\\.io\\{direction=\"receive\"\\}|hw\\.network\\.io\\{direction=\"transmit\"\\}|hw\\.network\\.packets\\{direction=\"receive\"\\}|hw\\.network\\.packets\\{direction=\"transmit\"\\}|hw\\.network\\.bandwidth\\.limit)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Other Device Monitor
		other_device?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Other Device ID
						id?: string

						// Other Device Display Name
						name?: string

						// Other Device Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Other Device Additional Label
						additional_label?: string

						// Additional Other Device Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|additional_label|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Other Device Value Limit (degraded)
						"hw.other_device.value.limit{limit_type=\"degraded\"}"?: string

						// Other Device Value Limit (critical)
						"hw.other_device.value.limit{limit_type=\"critical\"}"?: string

						// Other Device Uses Limit (degraded)
						"hw.other_device.uses.limit{limit_type=\"degraded\"}"?: string

						// Other Device Uses Limit (critical)
						"hw.other_device.uses.limit{limit_type=\"critical\"}"?: string

						// Other Device Status (ok, failed, critical)
						"hw.status{hw.type=\"other_device\"}"?: string

						// Other Device Uses
						"hw.other_device.uses"?: string

						// Other Device Value
						"hw.other_device.value"?: string

						// Other Device Power Consumption (in Watts)
						"hw.power{hw.type=\"other_device\"}"?: string

						// Other Device Energy Usage (in Kilowatts-hour)
						"hw.energy{hw.type=\"other_device\"}"?: string
						{[!~"^(hw\\.other_device\\.value\\.limit\\{limit_type=\"degraded\"\\}|hw\\.other_device\\.value\\.limit\\{limit_type=\"critical\"\\}|hw\\.other_device\\.uses\\.limit\\{limit_type=\"degraded\"\\}|hw\\.other_device\\.uses\\.limit\\{limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"other_device\"\\}|hw\\.other_device\\.uses|hw\\.other_device\\.value|hw\\.power\\{hw\\.type=\"other_device\"\\}|hw\\.energy\\{hw\\.type=\"other_device\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Other Device ID
						id?: string

						// Other Device Display Name
						name?: string

						// Other Device Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Other Device Additional Label
						additional_label?: string

						// Additional Other Device Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|additional_label|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Other Device Value Limit (degraded)
						"hw.other_device.value.limit{limit_type=\"degraded\"}"?: string

						// Other Device Value Limit (critical)
						"hw.other_device.value.limit{limit_type=\"critical\"}"?: string

						// Other Device Uses Limit (degraded)
						"hw.other_device.uses.limit{limit_type=\"degraded\"}"?: string

						// Other Device Uses Limit (critical)
						"hw.other_device.uses.limit{limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.other_device\\.value\\.limit\\{limit_type=\"degraded\"\\}|hw\\.other_device\\.value\\.limit\\{limit_type=\"critical\"\\}|hw\\.other_device\\.uses\\.limit\\{limit_type=\"degraded\"\\}|hw\\.other_device\\.uses\\.limit\\{limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Other Device Status (ok, failed, critical)
						"hw.status{hw.type=\"other_device\"}"?: string

						// Other Device Uses
						"hw.other_device.uses"?: string

						// Other Device Value
						"hw.other_device.value"?: string

						// Other Device Power Consumption (in Watts)
						"hw.power{hw.type=\"other_device\"}"?: string

						// Other Device Energy Usage (in Kilowatts-hour)
						"hw.energy{hw.type=\"other_device\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"other_device\"\\}|hw\\.other_device\\.uses|hw\\.other_device\\.value|hw\\.power\\{hw\\.type=\"other_device\"\\}|hw\\.energy\\{hw\\.type=\"other_device\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Physical Disk Monitor
		physical_disk?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Physical Disk ID
						id?: string

						// Physical Disk Display Name
						name?: string

						// Physical Disk Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Physical Disk Vendor
						vendor?: string

						// Physical Disk Model
						model?: string

						// Physical Disk Firmware Version
						firmware_version?: string

						// Physical Disk Serial Number
						serial_number?: string

						// Additional Physical Disk Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|firmware_version|serial_number|info)$"]: string}
					}

					// Collect Metrics
					metrics?: {
						// Physical Disk Status (ok, failed, critical)
						"hw.status{hw.type=\"physical_disk\"}"?: string

						// Physical Disk Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"physical_disk\", state=\"predicted_failure\"}"?: string

						// Physical Disk Transport Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"transport\"}"?: string

						// Physical Disk Illegal Request Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"illegal_request\"}"?: string

						// Physical Disk No Device Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"no_device\"}"?: string

						// Physical Disk Device Not Ready Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"device_not_ready\"}"?: string

						// Physical Disk Recoverable Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"recoverable\"}"?: string

						// Physical Disk Hard Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"hard\"}"?: string

						// Physical Disk Media Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"media\"}"?: string

						// Physical Disk Remaining Endurance (Between 0.00 and 1.00)
						"hw.physical_disk.endurance_utilization{state=\"remaining\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"physical_disk\"\\}|hw\\.status\\{hw\\.type=\"physical_disk\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"transport\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"illegal_request\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"no_device\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"device_not_ready\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"recoverable\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"hard\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"media\"\\}|hw\\.physical_disk\\.endurance_utilization\\{state=\"remaining\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Physical Disk ID
						id?: string

						// Physical Disk Display Name
						name?: string

						// Physical Disk Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Physical Disk Vendor
						vendor?: string

						// Physical Disk Model
						model?: string

						// Physical Disk Firmware Version
						firmware_version?: string

						// Physical Disk Serial Number
						serial_number?: string

						// Additional Physical Disk Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|firmware_version|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Physical Disk Size (In Bytes)
						serial_number?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Physical Disk Status (ok, failed, critical)
						"hw.status{hw.type=\"physical_disk\"}"?: string

						// Physical Disk Predicted Failure Status (true/1 or false/0)
						"hw.status{hw.type=\"physical_disk\", state=\"predicted_failure\"}"?: string

						// Physical Disk Transport Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"transport\"}"?: string

						// Physical Disk Illegal Request Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"illegal_request\"}"?: string

						// Physical Disk No Device Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"no_device\"}"?: string

						// Physical Disk Device Not Ready Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"device_not_ready\"}"?: string

						// Physical Disk Recoverable Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"recoverable\"}"?: string

						// Physical Disk Hard Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"hard\"}"?: string

						// Physical Disk Media Error Count
						"hw.errors{hw.type=\"physical_disk\", hw.error.type=\"media\"}"?: string

						// Physical Disk Remaining Endurance (Between 0.00 and 1.00)
						"hw.physical_disk.endurance_utilization{state=\"remaining\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"physical_disk\"\\}|hw\\.status\\{hw\\.type=\"physical_disk\", state=\"predicted_failure\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"transport\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"illegal_request\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"no_device\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"device_not_ready\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"recoverable\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"hard\"\\}|hw\\.errors\\{hw\\.type=\"physical_disk\", hw\\.error\\.type=\"media\"\\}|hw\\.physical_disk\\.endurance_utilization\\{state=\"remaining\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Power Supply Monitor
		power_supply?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Power Supply ID
						id?: string

						// Power Supply Display Name
						name?: string

						// Power Supply Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Power Supply Type
						power_supply_type?: string

						// Additional Power Supply Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|power_supply_type|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Power Supply Maximum Output (In Watts)
						"hw.power_supply.limit"?: string

						// Power Supply Status (ok, failed, critical)
						"hw.status{hw.type=\"power_supply\"}"?: string

						// Power Supply Utilization Ratio (Between 0.00 and 1.00)
						"hw.power_supply.utilization"?: string

						// Power Supply Power Consumption (In Watts)
						"hw.power_supply.power"?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Power Supply ID
						id?: string

						// Power Supply Display Name
						name?: string

						// Power Supply Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Power Supply Type
						power_supply_type?: string

						// Additional Power Supply Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|power_supply_type|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Power Supply Maximum Output (In Watts)
						"hw.power_supply.limit"?: string
						...
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Power Supply Status (ok, failed, critical)
						"hw.status{hw.type=\"power_supply\"}"?: string

						// Power Supply Utilization Ratio (Between 0.00 and 1.00)
						"hw.power_supply.utilization"?: string

						// Power Supply Power Consumption (In Watts)
						"hw.power_supply.power"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"power_supply\"\\}|hw\\.power_supply\\.utilization|hw\\.power_supply\\.power)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Robotics Monitor
		robotics?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Robotics ID
						id?: string

						// Robotics Display Name
						name?: string

						// Robotics Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Robotics Vendor
						vendor?: string

						// Robotics Model
						model?: string

						// Robotics Type
						robotics_type?: string

						// Robotics Serial Number
						serial_number?: string

						// Additional Robotics Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|robotics_type|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Robotics Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"robotics\", limit_type=\"degraded\"}"?: string

						// Robotics Error Threshold (critical)
						"hw.errors.limit{hw.type=\"robotics\", limit_type=\"critical\"}"?: string

						// Robotics Status (ok, failed, critical)
						"hw.status{hw.type=\"robotics\"}"?: string

						// Robotics Move Count
						"hw.robotics.moves"?: string

						// Robotics Error Count
						"hw.errors{hw.type=\"robotics\"}"?: number
						{[!~"^(hw\\.errors\\.limit\\{hw\\.type=\"robotics\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"robotics\", limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"robotics\"\\}|hw\\.robotics\\.moves|hw\\.errors\\{hw\\.type=\"robotics\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Robotics ID
						id?: string

						// Robotics Display Name
						name?: string

						// Robotics Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Robotics Vendor
						vendor?: string

						// Robotics Model
						model?: string

						// Robotics Type
						robotics_type?: string

						// Robotics Serial Number
						serial_number?: string

						// Additional Robotics Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|robotics_type|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Robotics Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"robotics\", limit_type=\"degraded\"}"?: string

						// Robotics Error Threshold (critical)
						"hw.errors.limit{hw.type=\"robotics\", limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.errors\\.limit\\{hw\\.type=\"robotics\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"robotics\", limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Robotics Status (ok, failed, critical)
						"hw.status{hw.type=\"robotics\"}"?: string

						// Robotics Move Count
						"hw.robotics.moves"?: string

						// Robotics Error Count
						"hw.errors{hw.type=\"robotics\"}"?: number
						{[!~"^(hw\\.status\\{hw\\.type=\"robotics\"\\}|hw\\.robotics\\.moves|hw\\.errors\\{hw\\.type=\"robotics\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Tape Drive Monitor
		tape_drive?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Tape Drive ID
						id?: string

						// Tape Drive Display Name
						name?: string

						// Tape Drive Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Tape Drive Vendor
						vendor?: string

						// Tape Drive Model
						model?: string

						// Tape Drive Serial Number
						serial_number?: string

						// Additional Tape Drive Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Tape Drive Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"tape_drive\", limit_type=\"degraded\"}"?: string

						// Tape Drive Error Threshold (critical)
						"hw.errors.limit{hw.type=\"tape_drive\", limit_type=\"critical\"}"?: string

						// Tape Drive Status (ok, failed, critical)
						"hw.status{hw.type=\"tape_drive\"}"?: string

						// Tape Drive Mount Operations Count
						"hw.tape_drive.operations{type=\"mount\"}"?: string

						// Tape Drive Unmount Operations Count
						"hw.tape_drive.operations{type=\"unmount\"}"?: string

						// Tape Drive Error Count
						"hw.errors{hw.type=\"tape_drive\"}"?: string

						// Tape Drive Needs Cleaning (1/true or 0/false)
						"hw.status{hw.type=\"tape_drive\", state=\"needs_cleaning\"}"?: string
						{[!~"^(hw\\.errors\\.limit\\{hw\\.type=\"tape_drive\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"tape_drive\", limit_type=\"critical\"\\}|hw\\.status\\{hw\\.type=\"tape_drive\"\\}|hw\\.tape_drive\\.operations\\{type=\"mount\"\\}|hw\\.tape_drive\\.operations\\{type=\"unmount\"\\}|hw\\.errors\\{hw\\.type=\"tape_drive\"\\}|hw\\.status\\{hw\\.type=\"tape_drive\", state=\"needs_cleaning\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Tape Drive ID
						id?: string

						// Tape Drive Display Name
						name?: string

						// Tape Drive Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Tape Drive Vendor
						vendor?: string

						// Tape Drive Model
						model?: string

						// Tape Drive Serial Number
						serial_number?: string

						// Additional Tape Drive Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|vendor|model|serial_number|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Tape Drive Error Threshold (degraded)
						"hw.errors.limit{hw.type=\"tape_drive\", limit_type=\"degraded\"}"?: string

						// Tape Drive Error Threshold (critical)
						"hw.errors.limit{hw.type=\"tape_drive\", limit_type=\"critical\"}"?: string
						{[!~"^(hw\\.errors\\.limit\\{hw\\.type=\"tape_drive\", limit_type=\"degraded\"\\}|hw\\.errors\\.limit\\{hw\\.type=\"tape_drive\", limit_type=\"critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Tape Drive Status (ok, failed, critical)
						"hw.status{hw.type=\"tape_drive\"}"?: string

						// Tape Drive Mount Operations Count
						"hw.tape_drive.operations{type=\"mount\"}"?: string

						// Tape Drive Unmount Operations Count
						"hw.tape_drive.operations{type=\"unmount\"}"?: string

						// Tape Drive Error Count
						"hw.errors{hw.type=\"tape_drive\"}"?: string

						// Tape Drive Needs Cleaning (1/true or 0/false)
						"hw.status{hw.type=\"tape_drive\", state=\"needs_cleaning\"}"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"tape_drive\"\\}|hw\\.tape_drive\\.operations\\{type=\"mount\"\\}|hw\\.tape_drive\\.operations\\{type=\"unmount\"\\}|hw\\.errors\\{hw\\.type=\"tape_drive\"\\}|hw\\.status\\{hw\\.type=\"tape_drive\", state=\"needs_cleaning\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Temperature Monitor
		temperature?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Temperature ID
						id?: string

						// Temperature Display Name
						name?: string

						// Temperature Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Temperature Sensor Location
						sensor_location?: string

						// Additional Temperature Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Temperature Threshold (degraded)
						"hw.temperature.limit{limit_type=\"high.degraded\"}"?: string

						// Temperature Threshold (critical)
						"hw.temperature.limit{limit_type=\"high.critical\"}"?: string

						// Battery Status (ok, failed, critical)
						"hw.status{hw.type=\"temperature\"}"?: string

						// Temperature (In Degrees Celsius)
						"hw.temperature"?: string
						{[!~"^(hw\\.temperature\\.limit\\{limit_type=\"high\\.degraded\"\\}|hw\\.temperature\\.limit\\{limit_type=\"high\\.critical\"\\}|hw\\.status\\{hw\\.type=\"temperature\"\\}|hw\\.temperature)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Temperature ID
						id?: string

						// Temperature Display Name
						name?: string

						// Temperature Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Temperature Sensor Location
						sensor_location?: string

						// Additional Temperature Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Temperature Threshold (degraded)
						"hw.temperature.limit{limit_type=\"high.degraded\"}"?: string

						// Temperature Threshold (critical)
						"hw.temperature.limit{limit_type=\"high.critical\"}"?: string
						{[!~"^(hw\\.temperature\\.limit\\{limit_type=\"high\\.degraded\"\\}|hw\\.temperature\\.limit\\{limit_type=\"high\\.critical\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Battery Status (ok, failed, critical)
						"hw.status{hw.type=\"temperature\"}"?: string

						// Temperature (In Degrees Celsius)
						"hw.temperature"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"temperature\"\\}|hw\\.temperature)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// VM Monitor
		vm?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Virtual Machine ID
						id?: string

						// Virtual Machine Name
						name?: string

						// Virtual Machine ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Virtual Machine Hostname
						"vm.host.name"?: string

						// Additional Virtual Machine Information
						info?: string

						// Custom attribute
						additionalProperties?: string
						...
					}

					// Collect Metrics
					metrics?: {
						// Virtual Machine Power State (on, suspended, off)
						"hw.power_state{hw.type=\"vm\"}"?: string

						// Virtual Machine Power Ratio (Relative power share of the VM on
						// its host.)
						"hw.vm.power_ratio"?: string

						// Virtual Machine Power Consumption (In Watts)
						"hw.power{hw.type=\"vm\"}"?: string
						{[!~"^(hw\\.power_state\\{hw\\.type=\"vm\"\\}|hw\\.vm\\.power_ratio|hw\\.power\\{hw\\.type=\"vm\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Virtual Machine ID
						id?: string

						// Virtual Machine Name
						name?: string

						// Virtual Machine ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Virtual Machine Hostname
						"vm.host.name"?: string

						// Additional Virtual Machine Information
						info?: string

						// Custom attribute
						additionalProperties?: string
						...
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Virtual Machine Power State (on, suspended, off)
						"hw.power_state{hw.type=\"vm\"}"?: string

						// Virtual Machine Power Ratio (Relative power share of the VM on
						// its host.)
						"hw.vm.power_ratio"?: string

						// Virtual Machine Power Consumption (In Watts)
						"hw.power{hw.type=\"vm\"}"?: string
						{[!~"^(hw\\.power_state\\{hw\\.type=\"vm\"\\}|hw\\.vm\\.power_ratio|hw\\.power\\{hw\\.type=\"vm\"\\})$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}

		// Voltage Monitor
		voltage?: {
			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Voltage ID
						id?: string

						// Voltage Display Name
						name?: string

						// Voltage Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Voltage Sensor Location
						sensor_location?: string

						// Additional Voltage Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Voltage Lower Threshold (In mV)
						"hw.voltage.limit{limit_type=\"low.critical\"}"?: string

						// Voltage Upper Threshold (In mV)
						"hw.voltage.limit{limit_type=\"high.degraded\"}"?: string

						// Voltage Status (ok, failed, critical)
						"hw.status{hw.type=\"voltage\"}"?: string

						// Voltage (In mV)
						"hw.voltage"?: string
						{[!~"^(hw\\.voltage\\.limit\\{limit_type=\"low\\.critical\"\\}|hw\\.voltage\\.limit\\{limit_type=\"high\\.degraded\"\\}|hw\\.status\\{hw\\.type=\"voltage\"\\}|hw\\.voltage)$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// Voltage ID
						id?: string

						// Voltage Display Name
						name?: string

						// Voltage Display ID
						"__display_id"?: string

						// Parent Device Type (Default: Enclosure)
						"hw.parent.type"?: string

						// Parent Device ID
						"hw.parent.id"?: string

						// Voltage Sensor Location
						sensor_location?: string

						// Additional Voltage Information
						info?: string
						{[!~"^(id|name|__display_id|hw\\.parent\\.type|hw\\.parent\\.id|sensor_location|info)$"]: string}
					}

					// Discovery Metrics
					metrics?: {
						// Voltage Lower Threshold (In mV)
						"hw.voltage.limit{limit_type=\"low.critical\"}"?: string

						// Voltage Upper Threshold (In mV)
						"hw.voltage.limit{limit_type=\"high.degraded\"}"?: string
						{[!~"^(hw\\.voltage\\.limit\\{limit_type=\"low\\.critical\"\\}|hw\\.voltage\\.limit\\{limit_type=\"high\\.degraded\"\\})$"]: string}
					}
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: [string]: string

					// Collect Metrics
					metrics?: {
						// Voltage Status (ok, failed, critical)
						"hw.status{hw.type=\"voltage\"}"?: string

						// Voltage (In mV)
						"hw.voltage"?: string
						{[!~"^(hw\\.status\\{hw\\.type=\"voltage\"\\}|hw\\.voltage)$"]: string}
					}
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}
			...
		}
		{[!~"^(battery|blade|cpu|disk_controller|enclosure|fan|gpu|led|logical_disk|lun|memory|network|other_device|physical_disk|power_supply|robotics|tape_drive|temperature|vm|voltage)$"]: {
			// Discovery Monitor
			discovery?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// ID
						id?: string

						// Display Name
						name?: string
						{[!~"^(id|name)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string, conditionalCollection?: {
								...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources, keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: {
						// ID
						id?: string
						{[!~"^(id)$"]: string}
					}

					// Collect Metrics
					metrics?: [string]: string, legacyTextParameters?: {
								StatusInformation?: string, ...
					}
					...
				}
				...
			}

			// Simple Monitor
			simple?: {
				// The order the sources will be executed in.
				executionOrder?: [...string]
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// ID
						id?: string

						// Display Name
						name?: string
						{[!~"^(id|name)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string, conditionalCollection?: {
								...
					}
					...
				}
				...
			}
			...
		}}
	}

	// Contains Translation Tables
	translations?: [string]: [string]: string

	// Connector Identity Properties
	connector?: {
		// Connector Display Name
		displayName?: string

		// Connector Typical Platform Description
		platforms?: matchN(1, [[...string], string])

		// Connector Prerequisites
		reliesOn?: string

		// Connector Current Version
		version?: string

		// Connector Library Project Version
		projectVersion?: string

		// Connector Short Description
		information?: string
		detection?: {
			connectionTypes?: [..."remote" | "local"]

			// Disable Auto Detection
			disableAutoDetection?: bool

			// Last Resort Only (Activates if no connector contains specified
			// monitor type)
			onLastResort?: string

			// Connector OS Compatibility List (Comma-separated)
			appliesTo?: [...#deviceKind]

			// Superseded Connector List
			supersedes?: [...string]
			criteria?: [...matchN(1, [{
				// Criteria Type
				type?:               "deviceType"
				forceSerialization?: bool

				// Valid Device Types
				keep?: [...#deviceKind]

				// Invalid Device Types
				exclude?: [...#deviceKind]
				...
			}, {
				type?:               "http"
				forceSerialization?: bool
				method?:             #httpMethod

				// HTTP Url
				url?: string

				// Http Path
				path?: string

				// HTTP Header
				header?: string

				// HTTP Body
				body?: string

				// Valid Result
				expectedResult?: string

				// Custom Error Message
				errorMessage?:  string
				resultContent?: #resultContent

				// HTTP Authentication Token
				authenticationToken?: string
				...
			}, {
				type?:               "ipmi"
				forceSerialization?: bool
				...
			}, {
				type?:               "commandLine"
				forceSerialization?: bool

				// OS Command
				commandLine?: string

				// Custom Error Message
				errorMessage?: string

				// Valid Result
				expectedResult?: string

				// Command Executed On Local Agent
				executeLocally?: bool

				// OS Command Timeout
				timeout?: int
				...
			}, {
				type?:               "process"
				forceSerialization?: bool

				// Regular Expression Matching Command Line Of Process
				commandLine?: string
				...
			}, {
				type?:               "productRequirements"
				forceSerialization?: bool

				// MetricsHubs Minimum Version
				engineVersion?: string

				// BMC Sentry Hardware KM Minimum Version
				kmVersion?: string
				...
			}, {
				type?:               "service"
				forceSerialization?: bool

				// Service Name
				name?: string
				...
			}, {
				type?:               "snmpGet"
				forceSerialization?: bool

				// SNMP Get OID
				oid?: string

				// Valid Result
				expectedResult?: string
				...
			}, {
				type?:               "snmpGetNext"
				forceSerialization?: bool

				// SNMP GetNext OID
				oid?: string

				// Valid Result
				expectedResult?: string
				...
			}, {
				type?:               "wbem"
				forceSerialization?: bool

				// WBEM Query
				query?: string

				// WBEM Namespace
				namespace?: string

				// Valid Result
				expectedResult?: string

				// Custom Error Message
				errorMessage?: string
				...
			}, {
				type?:               "wmi"
				forceSerialization?: bool

				// WMI Query
				query?: string

				// WMI Namespace
				namespace?: string

				// Valid Result
				expectedResult?: string

				// Custom Error Message
				errorMessage?: string
				...
			}])]
			...
		}
		...
	}

	// Connectors Extended
	extends?: [...string]

	#computes: [...matchN(1, [{
		type?: "add" | "divide" | "multiply" | "subtract"

		// Column Computed
		column?: int

		// Number Value
		value?: number | string
		...
	}, {
		type?: "and" | "prepend" | "append"

		// Column Computed
		column?: int

		// String Value
		value?: string
		...
	}, {
		type?: "arrayTranslate"

		// Column Computed
		column?: int
		translationTable?: matchN(1, [string, {
			[string]: number | string
		}])

		// Array Separator
		arraySeparator?: string

		// Result Separator
		resultSeparator?: string
		...
	}, {
		type?: "awk"

		// Awk Script Name
		script?: string

		// Exclude Lines Matching
		exclude?: string

		// Keep Lines Matching
		keep?: string

		// Column Separator
		separators?: string

		// Column Computed
		selectColumns?: string
		...
	}, {
		type?: "convert"

		// Column Computed
		column?:     int
		conversion?: "hex2Dec" | "array2SimpleStatus"
		...
	}, {
		type?: "duplicateColumn"

		// Column Computed
		column?: int
		...
	}, {
		type?: "excludeMatchingLines" | "keepOnlyMatchingLines"

		// Column Computed
		column?: int

		// Regular Expression To Match
		regExp?: string

		// Value List To Match
		valueList?: string
		...
	}, {
		type?: "extract"

		// Column Computed
		column?: int

		// Subcolumn Extracted
		subColumn?: int

		// Subcolumn Separators
		subSeparators?: string
		...
	}, {
		type?: "extractPropertyFromWbemPath"

		// Column Computed
		column?: int

		// Property Extracted
		property?: string
		...
	}, {
		type?: "json2Csv"

		// JSON Entry Key
		entryKey?: string

		// Properties To Capture
		properties?: string

		// Column Separator
		separator?: string
		...
	}, {
		type?: "keepColumns"

		// Columns kept
		columnNumbers?: string
		...
	}, {
		type?: "perBitTranslation"

		// Column Computed
		column?: int

		// List Of Bits
		bitList?: string

		// Translation Table Name
		translationTable?: string
		...
	}, {
		type?: "replace"

		// Column Computed
		column?: int

		// Value Replaced
		existingValue?: string

		// New Value
		newValue?: string
		...
	}, {
		type?: "substring"

		// Column Computed
		column?: int

		// Starting Character Index
		start?: string

		// Substring Length
		length?: string
		...
	}, {
		type?: "translate"

		// Column Computed
		column?: int

		// Translation Table Name
		translationTable?: string
		...
	}, {
		type?: "xml2Csv"

		// XML Record Tag
		recordTag?: string

		// Properties To Capture
		properties?: string
		...
	}])]

	// Device Types
	#deviceKind: "hp" | "nt" | "linux" | "osf1" | "solaris" | "sunos" | "rs6000" | "storage" | "vms" | "oob" | "other"

	// Execute For Each Entry
	#executeForEachEntryOf: {
		source?: string
		concatMethod?: matchN(1, ["list" | "json_array" | "json_array_extended", {
			concatStart?: string
			concatEnd?:   string
			...
		}])
		...
	}

	// HTTP Method
	#httpMethod: "get" | "post" | "delete" | "put"

	// Result Content Expected
	#resultContent: "http_status" | "header" | "body" | "all"

	// Contains Sources
	#sources: [string]: matchN(1, [{
		type?:                  "http"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf
		method?:                #httpMethod

		// HTTP Path
		path?: string

		// HTTP Url
		url?: string

		// HTTP Header
		header?: string

		// HTTP Body
		body?: string

		// HTTP Authentication Token
		authenticationToken?: string
		resultContent?:       #resultContent
		...
	}, {
		type?:               "ipmi"
		forceSerialization?: bool
		computes?:           #computes
		...
	}, {
		type?:                  "commandLine"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// Command Line
		commandLine?: string

		// OS Command Timeout
		timeout?: int

		// Command Executed On Local Agent
		executeLocally?: bool

		// Exclude Lines Matching
		exclude?: string

		// Keep Lines Matching
		keep?: string

		// Begin At Line Number
		beginAtLineNumber?: int

		// End At Line Number
		endAtLineNumber?: int

		// Column Separator
		separator?: string

		// Columns Selected
		selectColumns?: string
		...
	}, {
		type?: "copy"

		// Source Copied
		from?:     string
		computes?: #computes
		...
	}, {
		type?: "static"

		// Source Value
		value?:    string
		computes?: #computes
		...
	}, {
		type?:                  "snmpGet"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// OID Queried
		oid?: string
		...
	}, {
		type?:                  "snmpTable"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// OID Queried
		oid?: string

		// Columns Selected
		selectColumns?: string
		...
	}, {
		type?:               "tableJoin"
		forceSerialization?: bool
		computes?:           #computes

		// Left Table
		leftTable?: string

		// Right Table
		rightTable?: string

		// Left Key Column
		leftKeyColumn?: int

		// Right Key Column
		rightKeyColumn?: int

		// Line Used If No Matches From Right Table
		defaultRightLine?: string

		// Is WBEM Identifier
		isWbemKey?: bool
		...
	}, {
		type?:               "tableUnion"
		forceSerialization?: bool
		computes?:           #computes

		// Tables To Be Concatenated
		tables?: [...string]
		...
	}, {
		type?:                  "wbem"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// WBEM Query
		query?: string

		// WBEM Namespace
		namespace?: string
		...
	}, {
		type?:                  "wmi"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// WMI Query
		query?: string

		// WMI Namespace
		namespace?: string
		...
	}, {
		type?:                  "sql"
		forceSerialization?:    bool
		executeForEachEntryOf?: #executeForEachEntryOf

		// The list of tables to be used in the SQL query
		tables?: [...{
			// Source to be used as a table
			source?: string

			// Alias for the table
			alias?: string

			// SQL table columns
			columns?: [...{
				// Column name
				name?: string

				// SQL column type
				type?: string

				// Column number in the source
				number?: int
				...
			}]
			...
		}]
		computes?: #computes

		// SQL Query
		query?: string
		...
	}])
	...
}
