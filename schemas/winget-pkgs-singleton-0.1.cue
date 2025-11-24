package mypackage

#Winget_pkgs_singleton_0_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/winget-pkgs-singleton-0.1.json")
	null | bool | number | string | [...] | {
		// publisher.package format
		Id?: string

		// the name of the publisher
		Publisher?: string

		// the name of the application
		Name?: string

		// version numbering format
		Version?: string

		// the open source license or copyright
		License?: string
		Installers?: [...{
			// enumeration of supported architectures
			Arch?: string

			// path to download installation file
			URL?: string

			// SHA256 calculated from installer
			Sha256?: string

			// enumeration of supported installer types (exe, msi, msix, inno,
			// nullsoft)
			InstallerType?: "exe" | "msi" | "msix" | "inno" | "nullsoft"
			...
		}]
		...
	}
}
