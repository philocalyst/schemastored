// JSON schema for non-Cargo based Rust projects
package mypackage

import "list"

#Rust_project: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/rust-project.json")

	// Sysroot
	//
	// Path to sysroot.
	sysroot?: string

	// Sysroot source
	//
	// Path to the directory with source code of sysroot crates.
	sysroot_src?: string

	// Crates
	//
	// The set of crates comprising the current project.
	crates!: list.UniqueItems() & [...#crate]

	#crate: {
		// Display name
		//
		// Crate name used for display purposes, without affecting
		// semantics.
		display_name?: string

		// Root module
		//
		// Path to the root module of the crate.
		root_module!: string

		// Edition
		//
		// Edition of the crate.
		edition!: "2015" | "2018" | "2021" | "2024"

		// Dependencies
		//
		// Crate dependencies.
		deps!: list.UniqueItems() & [...#dep]

		// Version
		//
		// The crate's version
		version?: =~"^([0-9]+)\\.([0-9]+)\\.([0-9]+)(?:-([0-9A-Za-z-]+(?:\\.[0-9A-Za-z-]+)*))?(?:\\+[0-9A-Za-z-]+)?$"

		// Is workspace member?
		//
		// Whether this crate should be treated as a member of the current
		// "workspace".
		is_workspace_member?: bool

		// Source
		//
		// (Super)set of `.rs` files comprising this crate.
		source?: {
			// Included directories
			include_dirs!: list.UniqueItems() & [...string]

			// Excluded directories
			exclude_dirs!: list.UniqueItems() & [...string]
			...
		}

		// Configurations
		//
		// The set of cfgs activated for a given crate.
		cfg?: list.UniqueItems() & [...string]

		// Target
		//
		// Target triple for this crate.
		target?: string

		// Environment variables
		//
		// Environment variables, used for the `env!` macro
		env?: close({
			{[=~"^.*$"]: string}
		})

		// Is proc-macro?
		//
		// Whether the crate is a proc-macro crate.
		is_proc_macro?: bool

		// Path to compiled proc-macro
		//
		// For proc-macro crates, path to compiled proc-macro (.so file).
		proc_macro_dylib_path?: string

		// Repository
		//
		// URL to the source repository of the crate.
		repository?: string
		...
	}

	// Dependencies
	#dep: {
		// Crate index
		//
		// Index of a crate in the `crates` array.
		crate!: int

		// Name
		//
		// Name as should appear in the (implicit) `extern crate name`
		// declaration.
		name!: string
		...
	}
	...
}
