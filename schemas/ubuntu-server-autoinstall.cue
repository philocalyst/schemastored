// Ubuntu Server Autoinstall
//
// Settings file for Ubuntu Autoinstall
package mypackage

import "net"

#Ubuntu_server_autoinstall: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/ubuntu-server-autoinstall.json")
	autoinstall?: {
		version!: int & >=1 & <=1
		"early-commands"?: [...string | [...string]]
		reporting?: [string]: {
			type!: string
			...
		}
		"error-commands"?: [...string | [...string]]
		"user-data"?: {
			...
		}
		packages?: [...string]
		"debconf-selections"?: string
		locale?:               string
		"refresh-installer"?: close({
			update?:  bool
			channel?: string
		})
		keyboard?: close({
			layout!:  string
			variant?: string
			toggle?:  null | string
		})
		network?: matchN(1, [{
			version!: int & >=2 & <=2
			ethernets?: {
				match?: close({
					name?:       string
					macaddress?: string
					driver?:     string
				})
				...
			}
			wifis?: {
				match?: close({
					name?:       string
					macaddress?: string
					driver?:     string
				})
				...
			}
			bridges?: {
				...
			}
			bonds?: {
				...
			}
			tunnels?: {
				...
			}
			vlans?: {
				...
			}
			...
		}, {
			network!: {
				version!: int & >=2 & <=2
				ethernets?: {
					match?: close({
						name?:       string
						macaddress?: string
						driver?:     string
					})
					...
				}
				wifis?: {
					match?: close({
						name?:       string
						macaddress?: string
						driver?:     string
					})
					...
				}
				bridges?: {
					...
				}
				bonds?: {
					...
				}
				tunnels?: {
					...
				}
				vlans?: {
					...
				}
				...
			}
			...
		}])
		proxy?: null | net.AbsURL
		apt?: {
			preserve_sources_list?: bool
			primary?: [...]
			geoip?: bool
			sources?: {
				...
			}
			...
		}
		storage?: {
			...
		}
		identity?: close({
			realname?: string
			username!: string
			hostname!: string
			password!: string
		})
		ssh?: {
			"install-server"?: bool
			"authorized-keys"?: [...string]
			"allow-pw"?: bool
			...
		}
		snaps?: [...close({
			name!:    string
			channel?: string
			classic?: bool
		})]
		"late-commands"?: [...string | [...string]]
		...
	}
	...
}
