// tab data
//
// Tab data
package mypackage

import (
	"list"
	"strings"
)

#Linutil_tabs: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/linutil-tabs.json")
	close({
		// directories
		//
		// The directories of tabs
		directories!: list.UniqueItems() & [_, ...] & [...strings.MinRunes(1) & =~"[^ ]"]
	})
}
