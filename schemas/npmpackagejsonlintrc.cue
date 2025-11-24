// JSON schema for npm-package-json-lint configuration files
package mypackage

#Npmpackagejsonlintrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/npmpackagejsonlintrc.json")

	// Use the extends property to inherit rules from a shared
	// configuration file/module.
	extends?: string | [...string]

	// npm-package-json-lint rules are configurable. Use the rules
	// object to specify what rules should be used and what severity
	// level they should follow.
	rules?: matchN(7, [#requiredNode & {
		...
	}, #dataType & {
		...
	}, #validValues & {
		...
	}, #dependencies & {
		...
	}, #format & {
		...
	}, #packageJsonProperties & {
		...
	}, #deprecated & {
		...
	}])

	#dataType: null | bool | number | string | [...] | {
		"bin-type"?:                  #rule
		"bundledDependencies-type"?:  #rule
		"config-type"?:               #rule
		"cpu-type"?:                  #rule
		"dependencies-type"?:         #rule
		"description-type"?:          #rule
		"devDependencies-type"?:      #rule
		"directories-type"?:          #rule
		"engines-type"?:              #rule
		"files-type"?:                #rule
		"homepage-type"?:             #rule
		"keywords-type"?:             #rule
		"license-type"?:              #rule
		"main-type"?:                 #rule
		"man-type"?:                  #rule
		"name-type"?:                 #rule
		"optionalDependencies-type"?: #rule
		"os-type"?:                   #rule
		"peerDependencies-type"?:     #rule
		"preferGlobal-type"?:         #rule
		"private-type"?:              #rule
		"repository-type"?:           #rule
		"scripts-type"?:              #rule
		"version-type"?:              #rule
		...
	}

	#dependencies: null | bool | number | string | [...] | {
		"no-absolute-version-dependencies"?:          #rule
		"no-caret-version-dependencies"?:             #rule
		"no-restricted-dependencies"?:                #rule
		"no-restricted-pre-release-dependencies"?:    #rule
		"no-tilde-version-dependencies"?:             #rule
		"prefer-no-version-zero-dependencies"?:       #rule
		"prefer-absolute-version-dependencies"?:      #rule
		"prefer-caret-version-dependencies"?:         #rule
		"prefer-tilde-version-dependencies"?:         #rule
		"prefer-alphabetical-dependencies"?:          #rule
		"no-absolute-version-devDependencies"?:       #rule
		"no-caret-version-devDependencies"?:          #rule
		"no-restricted-devDependencies"?:             #rule
		"no-restricted-pre-release-devDependencies"?: #rule
		"no-tilde-version-devDependencies"?:          #rule
		"prefer-no-version-zero-devDependencies"?:    #rule
		"prefer-absolute-version-devDependencies"?:   #rule
		"prefer-caret-version-devDependencies"?:      #rule
		"prefer-tilde-version-devDependencies"?:      #rule
		"prefer-alphabetical-devDependencies"?:       #rule
		"prefer-alphabetical-bundledDependencies"?:   #rule
		"prefer-alphabetical-optionalDependencies"?:  #rule
		"prefer-alphabetical-peerDependencies"?:      #rule
		...
	}

	#deprecated: null | bool | number | string | [...] | {
		"prefer-no-engineStrict"?: #rule
		...
	}

	#format: null | bool | number | string | [...] | {
		"description-format"?: #rule
		"name-format"?:        #rule
		"version-format"?:     #rule
		...
	}

	#packageJsonProperties: null | bool | number | string | [...] | {
		"prefer-property-order"?: #rule
		...
	}

	#requiredNode: null | bool | number | string | [...] | {
		"require-author"?:               #rule
		"require-bin"?:                  #rule
		"require-bugs"?:                 #rule
		"require-bundledDependencies"?:  #rule
		"require-config"?:               #rule
		"require-contributors"?:         #rule
		"require-cpu"?:                  #rule
		"require-dependencies"?:         #rule
		"require-description"?:          #rule
		"require-devDependencies"?:      #rule
		"require-directories"?:          #rule
		"require-engines"?:              #rule
		"require-files"?:                #rule
		"require-homepage"?:             #rule
		"require-keywords"?:             #rule
		"require-license"?:              #rule
		"require-main"?:                 #rule
		"require-man"?:                  #rule
		"require-module"?:               #rule
		"require-name"?:                 #rule
		"require-optionalDependencies"?: #rule
		"require-os"?:                   #rule
		"require-peerDependencies"?:     #rule
		"require-preferGlobal"?:         #rule
		"require-private"?:              #rule
		"require-publishConfig"?:        #rule
		"require-repository"?:           #rule
		"require-scripts"?:              #rule
		"require-version"?:              #rule
		...
	}

	#rule: matchN(1, ["off" | "warning" | "error", [...]])

	#validValues: null | bool | number | string | [...] | {
		"valid-values-author"?:        #rule
		"valid-values-engines"?:       #rule
		"valid-values-license"?:       #rule
		"valid-values-name-scope"?:    #rule
		"valid-values-private"?:       #rule
		"valid-values-publishConfig"?: #rule
		...
	}
	...
}
