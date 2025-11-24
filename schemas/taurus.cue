package mypackage

#Taurus: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/taurus.json")
	execution?:          #execution
	reporting?:          #reporting
	services?:           #services
	modules?:            #modules
	settings?:           #settings
	"included-configs"?: #."included-configs"

	#: "cli-aliases": {
		cloud?: {
			provisioning?: string
			...
		}
		detach?: {
			modules?: {
				cloud?: {
					detach?: bool
					...
				}
				...
			}
			...
		}
		func?: {
			modules?: {
				console?: {
					disable?: bool
					...
				}
				...
			}
			settings?: {
				aggregator?: string
				...
			}
			...
		}
		gui?: {
			modules?: {
				jmeter?: {
					gui?: bool
					...
				}
				...
			}
			...
		}
		"install-tools"?: {
			services?: [...string]
			...
		}
		lint?: {
			cli?: {
				linter?: {
					"lint-and-exit"?: bool
					...
				}
				...
			}
			...
		}
		local?: {
			provisioning?: string
			...
		}
		locations?: {
			modules?: {
				cloud?: {
					"dump-locations"?: bool
					...
				}
				...
			}
			provisioning?: string
			...
		}
		nolint?: {
			cli?: {
				linter?: {
					disable?: bool
					...
				}
				...
			}
			...
		}
		public?: {
			modules?: {
				blazemeter?: {
					"public-report"?: bool
					...
				}
				...
			}
			...
		}
		report?: {
			reporting?: [...string]
			...
		}
		sequential?: {
			modules?: {
				local?: {
					sequential?: bool
					...
				}
				...
			}
			...
		}
		...
	}

	#: "included-configs": [...string]

	#: "reporting-modules": "final-stats" | "console" | "blazemeter" | "junit-xml"

	#cli: {
		linter?: {
			disable?: bool
			"ignored-warnings"?: [...null]
			"lint-and-exit"?:             bool
			"warn-on-unfamiliar-fields"?: bool
			...
		}
		...
	}

	#execution: [...{
		concurrency?: matchN(>=1, [{
			local?: int
			...
		}, int])
		executor?:   string
		"hold-for"?: string
		scenario?:   =~"[a-zA-Z0-9-_]"
		throughput?: {
			local?: int
			...
		}
		...
	}]

	#executor: "ab" | "apiritif" | "gatling" | "grinder" | "jmeter" | "junit" | "locust" | "mocha" | "molotov" | "newman" | "nunit" | "pbench" | "pytest" | "rspec" | "selenium" | "siege" | "tsung" | "wdio"

	#modules: {
		ab?: {
			class?: string
			...
		}
		"android-emulator"?: {
			class?: string
			...
		}
		apiritif?: {
			class?: string
			...
		}
		appium?: {
			class?: string
			...
		}
		blazemeter?: {
			class?: string
			...
		}
		capturehar?: {
			class?: string
			...
		}
		cloud?: {
			class?:              string
			"default-location"?: string
			...
		}
		console?: {
			class?:   string
			disable?: bool
			screen?:  string
			...
		}
		consolidator?: {
			class?: string
			percentiles?: [...number]
			...
		}
		"external-results-loader"?: {
			class?: string
			...
		}
		"final-stats"?: {
			class?: string
			...
		}
		final_stats?: {
			class?: string
			...
		}
		"functional-consolidator"?: {
			class?: string
			...
		}
		gatling?: {
			class?:       string
			"java-opts"?: string
			version?:     string
			properties?: {
				"gatling.data.file.bufferSize"?: int
				...
			}
			...
		}
		grinder?: {
			class?: string
			properties?: {
				"grinder.useConsole"?: bool
				...
			}
			...
		}
		"install-checker"?: {
			class?: string
			...
		}
		jmeter?: {
			class?: string
			plugins?: [...string]
			properties?: {
				"jmeter.save.saveservice.autoflush"?:    string
				"jmeter.save.saveservice.connect_time"?: string
				"jmeterengine.force.system.exit"?:       string
				"summariser.name"?:                      string
				...
			}
			"protocol-handlers"?: {
				http?: string
				...
			}
			...
		}
		junit?: {
			class?: string
			...
		}
		"junit-xml"?: {
			class?: string
			...
		}
		local?: {
			class?: string
			...
		}
		locust?: {
			class?: string
			...
		}
		mocha?: {
			class?: string
			...
		}
		molotov?: {
			class?: string
			...
		}
		monitoring?: {
			class?: string
			...
		}
		newman?: {
			class?: string
			...
		}
		nunit?: {
			class?: string
			...
		}
		passfail?: {
			class?: string
			...
		}
		pbench?: {
			class?: string
			...
		}
		proxy2jmx?: {
			class?: string
			...
		}
		pytest?: {
			class?: string
			...
		}
		robot?: {
			class?: string
			...
		}
		rspec?: {
			class?: string
			...
		}
		screenshoter?: {
			class?: string
			...
		}
		selenium?: {
			class?: string
			...
		}
		shellexec?: {
			class?: string
			...
		}
		siege?: {
			class?: string
			...
		}
		testng?: {
			class?: string
			...
		}
		tsung?: {
			class?: string
			...
		}
		unpacker?: {
			class?: string
			...
		}
		"virtual-display"?: {
			class?: string
			...
		}
		wdio?: {
			class?: string
			...
		}
		...
	}

	#provisioning: "local" | "cloud"

	#reporting: [...matchN(>=1, [null | bool | number | string | [...{
		module?: #."reporting-modules"
		criteria?: [...string]
		...
	}] | {
		...
	}, [...#."reporting-modules"]])]

	#scenarios: {
		{[=~"[a-zA-Z0-9-_]"]: {
			"default-address"?: string
			headers?: {
				Accept?:     string
				Connection?: string
				...
			}
			requests?: [...{
				assert?: [...{
					contains?: [...string]
					not?:     bool
					regexp?:  bool
					subject?: string
					...
				}]
				"follow-redirects"?: bool
				headers?: {
					"Content-Type"?: string
					...
				}
				url?: string
				...
			}]
			simulation?: string
			...
		}}
		...
	}

	#services: [...{
		local?: [...{
			metrics?: [...string]
			...
		}]
		module?: string
		...
	}]

	#settings: {
		aggregator?:      "consolidator"
		"artifacts-dir"?: string
		"check-updates"?: bool
		"check-interval"?: matchN(>=1, [int, string])
		"default-executor"?: #executor
		env?: {
			...
		}
		proxy?: {
			address?:           string
			username?:          string
			password?:          string
			"ssl-cert"?:        string
			"ssl-client-cert"?: string
			...
		}
		verbose?: bool
		...
	}

	#version: string
	...
}
