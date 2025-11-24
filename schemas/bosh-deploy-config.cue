package mypackage

import "regexp"

#Bosh_deploy_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#DeployConfig

	// BOSH CLI Deploy Config
	//
	// A config to enable `bosh deploy` flags on a BOSH Director-wide
	// or per-deployment basis.
	#DeployConfig: matchN(>=1, [close({
		flags!:   #Flags
		exclude?: #Deployments
	}), close({
		flags!:   #Flags
		include?: #Deployments
	})])

	#Deployments: [...string]

	#Flags: [...regexp.Valid & =~"^(fix|fix-releases|recreate|recreate-persistent-disks)$"]
}
