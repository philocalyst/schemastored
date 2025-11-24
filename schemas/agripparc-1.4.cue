// JSON schema for the Agrippa config file
package mypackage

#Agripparc_1_4: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/agripparc-1.4.json")
	close({
		// Link to https://www.schemastore.org/agripparc-1.4.json
		$schema?: "https://www.schemastore.org/agripparc-1.4.json"

		// Which prop declaration method to use
		props?: "ts" | "jsdoc" | "prop-types" | "none"

		// Whether the component is meant to have children (FC) or not
		// (VFC)
		children?: bool

		// Whether to use Typescript
		typescript?: bool

		// Whether to create a new, dedicated dir for the component
		// (false) or not (true)
		flat?: bool

		// Which styling solution to use
		styling?: "css" | "scss" | "jss" | "mui" | "react-native" | "styled-components" | "none"

		// Relevant for `css` or `scss` styling. If true, generates a
		// scoped `module` stylesheet
		stylingModule?: bool

		// Whether to import React
		importReact?: bool

		// Whether to overwrite existing files, if any are found
		overwrite?: bool

		// A command to run after a component was successfully generated
		postCommand?: string

		// Path to a base directory which components should be genenrated
		// in or relative to
		baseDir?: string

		// The path in which the component folder/files should be
		// generated, relative to baseDir
		destination?: string

		// If true, allows components to be generated outside the resolved
		// baseDir
		allowOutsideBase?: bool

		// Whether to use a named export or a default export for the
		// component
		exportType?: "named" | "default"

		// Whether to declare the component as a const with an arrow
		// function or a function declaration
		declaration?: "const" | "function"

		// For TS components, whether to declare props as an interface or
		// a type
		tsPropsDeclaration?: "interface" | "type"

		// Whether to generate a memo() component. Overrides the
		// declaration option
		memo?: bool

		// Whether to use a dedicated index file (recommended)
		separateIndex?: bool

		// Whether to generate React Native components
		reactNative?: _

		// Whether to log additional debug information
		debug?: bool
	})
}
