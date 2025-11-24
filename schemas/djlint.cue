// djlint schema
//
// JSON schema fcor djLint's configuration file
package mypackage

#Djlint: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/djlint.json")
	close({
		$schema?:               string
		blank_line_after_tag?:  string
		blank_line_before_tag?: string
		close_void_tags?:       bool
		css?:                   #."css-beautify"
		custom_blocks?:         string
		custom_html?:           string
		exclude?:               string
		extend_exclude?:        string
		extension?:             string
		files?: [...string]
		format_attribute_template_tags?: bool
		format_css?:                     bool
		format_js?:                      bool
		ignore?:                         string
		ignore_blocks?:                  string
		ignore_case?:                    bool
		include?:                        string
		indent?:                         number
		js?:                             #."js-beautify"
		line_break_after_multiline_tag?: bool
		linter_output_format?:           string
		max_attribute_length?:           number
		max_blank_lines?:                number
		max_line_length?:                number
		no_function_formatting?:         bool
		no_line_after_yaml?:             bool
		no_set_formatting?:              bool
		"per-file-ignores"?: {
			...
		}
		preserve_blank_lines?:   bool
		preserve_leading_space?: bool
		profile?:                "html" | "django" | "jinja" | "nunjucks" | "handlebars" | "golang" | "angular"
		require_pragma?:         bool
		use_gitignore?:          bool
	})

	#: "css-beautify": {
		...
	}

	#: "js-beautify": {
		...
	}
}
