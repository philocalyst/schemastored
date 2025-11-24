// Codespaces DevInit Configuration
package mypackage

#Devinit_schema_4_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/devinit.schema-4.0.json")
	close({
		$schema?: string

		// The list of tools to run
		//
		// 'devinit.exe init' runs this list of tools sequentially. See
		// also 'devinit.exe run'.
		run!: null | bool | number | string | [...#runObject & #runObject] | {
			...
		}

		// Comments
		//
		// Comments for this file. For documentation only; ignored by the
		// tool.
		comments?: matchN(>=1, [string, null])
	})

	#runObject: close({
		// The tool name
		//
		// The name of the tool to run.
		tool!: "apt-get-install" | "azurecli-login" | "choco-install" | "choco-upgrade" | "dotnet-restore" | "dotnet-toolinstall" | "enable-iis" | "msi-install" | "npm-install" | "nuget-restore" | "require-azureartifactscredentialprovider" | "require-azurecli" | "require-choco" | "require-dotnetcoresdk" | "require-dotnetframeworksdk" | "require-gitsubmodule" | "require-mssql" | "require-nodejs" | "require-npm" | "require-nuget" | "require-psmodule" | "require-vcpkg" | "require-vscomponent" | "require-winget" | "set-env" | "vcpkg-install" | "windowsfeature-disable" | "windowsfeature-enable" | "windowsfeature-list" | "winget-install" | "wsl-install"

		// The tool input
		//
		// The input varies by tool. For example, the required version
		// number, the package-id, the input source file or source
		// directory.
		input?: matchN(>=1, [string, null])

		// Additional options
		//
		// Additional Options to be appended to the tool's command line.
		additionalOptions?: matchN(>=1, [string, null])

		// Comments
		//
		// Comments for this tool item. For documentation only; ignored by
		// the tool.
		comments?: matchN(>=1, [string, null])
	})
}
