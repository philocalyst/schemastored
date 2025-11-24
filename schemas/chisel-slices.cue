// Canonical Chisel Slice Definition
//
// A slice definition for Ubuntu Chisel tool. For details, see
// https://github.com/canonical/chisel/tree/main#slice-definitions.
package mypackage

import "list"

#Chisel_slices: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/chisel-slices.json")
	close({
		// The name of the package to use for the slice.
		package?: =~"^[a-z0-9][a-z0-9+\\-\\.]+$"

		// The name of the archive to use for the slice. Archives are
		// defined in the chisel.yaml file.
		archive?: string

		// A list of slices that are a dependency for all slices of this
		// package. Each slice item is formatted as
		// '<slice_name>_<slice_part>'.
		essential?: list.UniqueItems() & [...=~"^[a-z0-9][a-z0-9+\\-\\._]+$"]

		// Slice definitions for this package.
		slices?: {
			{[=~"^[_a-zA-Z][a-zA-Z0-9_-]*$"]: close({
				// The name of the dependency slice part. The slice part is
				// formatted as '<slice_name>_<slice_part>'.
				essential?: list.UniqueItems() & [...=~"^[a-z0-9][a-z0-9+\\-\\._]+$"]

				// A Starlark expression to modify the file contents.
				mutate?: string

				// Files to include in the slice. Supports glob patterns.
				contents?: {
					{[=~"^.+$"]: null | close({
						// Make this file or directory if it does not already exist.
						make?: bool

						// File permissions to use.
						mode?: int

						// Copy this file or directory from this location.
						copy?: string

						// The contents of the file.
						text?: string

						// Make a symlink to this file or directory.
						symlink?: string

						// If true, the file is mutable.
						mutable?: bool

						// Only keep this file until this stage.
						until?: "" | "mutate"

						// Only include this file on specific architectures.
						arch?: list.UniqueItems() & [...string]
					})
					}
					...
				}
			})
			}
			...
		}
	})
}
