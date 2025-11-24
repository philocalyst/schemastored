// JSON schema for Pyrseas yaml files
package mypackage

#Pyrseas_0_8: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pyrseas-0.8.json")
	matchN(1, [#db, #schema])

	#db: close({
		{[=~"^schema "]: #schema}

		{[=~"^cast "]: close({
			context?: string, method?: string, description?: string, function?: string, depends_on?: [...string]
		})
		}

		{[=~"^extension "]: close({
			description?: string, owner?: string, schema?: string, version?: string
		})
		}

		{[=~"^event trigger "]: close({
			description?: string, enabled?: bool, event?: string, procedure?: string, tags?: [...string]
			owner?: string
		})
		}

		{[=~"^foreign data wrapper "]: close({
			description?: string, validator?: string, options?: [...string]
			handler?: string, owner?: string, privileges?: #privileges
		})
		}

		{[=~"^language "]: close({
			description?: string, trusted?: bool, owner?: string, privileges?: #privileges
		})
		}
	})

	#onePriv: matchN(1, ["all" | "insert" | "delete" | "select" | "update" | "truncate" | "references" | "trigger" | "usage" | "execute" | "create", close({
		all?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		insert?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		delete?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		select?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		update?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		truncate?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		references?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		trigger?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		usage?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		execute?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	}), close({
		create?: null | bool | number | string | [...] | close({
			grantable?: bool
		})
	})])

	#privileges: [...{
		[string]: matchN(1, [[...#onePriv], close({
			grantor?: string
			privs?: [...#onePriv]
		})])
	}]

	#schema: close({
		owner?:       string
		description?: string
		privileges?:  #privileges

		{[=~"^table " & !~"^(owner|description|privileges)$"]: close({
			owner?: string, description?: string, columns?: [...{
				[string]: close({
					type?: string, default?: string, not_null?: bool, inherited?: bool, collation?: string, statistics?: int, identity?: "always" | "by default", description?: string
				})
			}]
			unique_constraints?: [string]: close({
				columns?: [...string]
				description?: string
			})
			foreign_keys?: [string]: close({
				columns?: [...string]
				on_delete?: string, on_update?: string, description?: string, references?: close({
						columns?: [...string]
					schema?: string, table?: string
				})
			})
			check_constraints?: [string]: close({
				columns?: [...string]
				expression?: string, inherited?: bool, description?: string
			})
			primary_key?: [string]: close({
				columns?: [...string]
				cluster?: bool
			})
			indexes?: [string]: close({
				keys?: [...string]
				access_method?: string, unique?: bool, description?: string
			})
			triggers?: [string]: close({
				events?: [...string]
				level?: string, procedure?: string, timing?: string, description?: string
			})
			inherits?: [...string]
			unlogged?: bool, options?: [...string]
			partition_bound_spec?: string, partition_by?: string, partition_cols?: [...string]
			partition_exprs?: string, tablespace?: string, rules?: [string]: close({
						actions?:            string, condition?: string, event?: string, instead?: bool, depends_on?: [...string]
				description?: string
			})
			privileges?: #privileges, depends_on?: [...string]
		})
		}

		{[=~"^aggregate " & !~"^(owner|description|privileges)$"]: close({
			owner?: string, privileges?: #privileges, sfunc?: string, stype?: string, sspace?: int, finalfunc?: string, finalfunc_extra?: bool, initcond?: string, sortop?: string, msfunc?: string, minvfunc?: string, mstype?: string, msspace?: int, mfinalfunc?: string, mfinalfunc_extra?: bool, minitcond?: string, kind?: string, combinefunc?: string, serialfunc?: string, deseriafunc?: string, parallel?: string, arguments?: string
		})
		}

		{[=~"^domain " & !~"^(owner|description|privileges)$"]: close({
			owner?: string, type?: string, not_null?: bool, default?: number | string, check_constraints?: [string]: close({
				expression?:   string, depends_on?: [...string]
			})
		})
		}

		{[=~"^function " & !~"^(owner|description|privileges)$"]: close({
			language?: string, owner?: string, privileges?: #privileges, returns?: string, source?: string, volatility?: string, strict?: bool, security_definer?: bool, description?: string, obj_file?: string, link_symbol?: string, configuration?: [...string]
			arguments?: string, cost?: int, rows?: int, leakproof?: bool
		})
		}

		{[=~"^sequence " & !~"^(owner|description|privileges)$"]: close({
			description?: string, cache_value?: int, increment_by?: int, max_value?: matchN(1, [int, "null"])
			min_value?: matchN(1, [int, "null"])
			owner?: string, start_value?: int, owner_table?: string, owner_column?: string, privileges?: #privileges, data_type?: string
		})
		}

		{[=~"^type " & !~"^(owner|description|privileges)$"]: close({
			labels?: [...string]
			owner?: string, description?: string, privileges?: #privileges, attributes?: [...{
				[string]: close({
					type?: string, oldname?: string
				})
			}]
			subtype?: string, oldname?: string, input?: string, output?: string, internallength?: matchN(1, [string, int])
			alignment?: string, storage?: string, category?: string, subtype_diff?: string, type?: string, not_null?: bool, default?: string, canonical?: string, receive?: string, send?: string, typmod_in?: string, typmod_out?: string, analyze?: string, delimiter?: string, preferred?: bool
		})
		}

		{[=~"^view " & !~"^(owner|description|privileges)$"]: close({
			definition?: string, description?: string, owner?: string, depends_on?: [...string]
		})
		}

		{[=~"^foreign table " & !~"^(owner|description|privileges)$"]: close({
			owner?: string, description?: string, privileges?: #privileges, columns?: [...{
				[string]: close({
					type?: string
				})
			}]
			server?: string, options?: [...string]
		})
		}

		{[=~"^collation " & !~"^(owner|description|privileges)$"]: close({
			lc_collate?: string, lc_ctype?: string, owner?: string, description?: string
		})
		}
	})
}
