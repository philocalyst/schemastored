package mypackage

import "net"

#Component_detection_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")

	#CGManifest

	// CGManifest
	#CGManifest: {
		registrations!: [...#Registration]
		version!: int
		...
	}

	// Cargo
	#Cargo: {
		type!: "cargo"
		cargo!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// Component
	#Component: matchN(1, [#Cargo & {
		...
	}, #Git & {
		...
	}, #Go & {
		...
	}, #Linux & {
		...
	}, #Maven & {
		...
	}, #Npm & {
		...
	}, #NuGet & {
		...
	}, #Other & {
		...
	}, #Pip & {
		...
	}, #Pod & {
		...
	}, #RubyGems & {
		...
	}, #VCPKG & {
		...
	}])

	// Git
	#Git: {
		type!: "git"
		git!: {
			commitHash!:    string
			repositoryUrl!: net.AbsURL
			tag?:           string
			...
		}
		...
	}

	// Go
	#Go: {
		type!: "go"
		go!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// Linux
	#Linux: {
		type!: "linux"
		linux!: {
			name!:         string
			version!:      string
			distribution!: string
			release!:      string
			"key-URL"?:    net.AbsURL
			"pool-URL"?:   net.AbsURL
			...
		}
		...
	}

	// Maven
	#Maven: {
		type!: "maven"
		maven!: {
			groupId!:    string
			artifactId!: string
			version!:    string
			...
		}
		...
	}

	// Npm
	#Npm: {
		type!: "npm"
		npm!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// NuGet
	#NuGet: {
		type!: "nuget"
		nuget!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// Other
	#Other: {
		type!: "other"

		// Other
		other!: {
			name!:        string
			version!:     string
			downloadUrl!: net.AbsURL
			hash!:        string
			...
		}
		...
	}

	// Pip
	#Pip: {
		type!: "pip"
		pip!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// Pod
	#Pod: {
		type!: "pod"
		pod!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// Registration
	#Registration: {
		component!: #Component
		dependencyRoots?: [...#Component]
		developmentDependency?: bool
		...
	}

	// RubyGems
	#RubyGems: {
		type!: "rubygems"
		rubygems!: {
			name!:    string
			version!: string
			...
		}
		...
	}

	// VCPKG
	#VCPKG: {
		type!: "vcpkg"
		vcpkg!: {
			spdxId!:           string
			name!:             string
			version?:          string
			downloadLocation?: string
			triplet?:          string
			description?:      string
			portVersion?:      int
			...
		}
		...
	}
}
