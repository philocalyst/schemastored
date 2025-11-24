// Docker Daemon configuration schema
//
// https://docs.docker.com/engine/reference/commandline/dockerd/#daemon
package mypackage

#Dockerd: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/dockerd.json")
	"allow-nondistributable-artifacts"?: [...]
	"api-cors-header"?: string
	"authorization-plugins"?: [...]
	bip?:                 string
	bridge?:              string
	"cgroup-parent"?:     string
	"cluster-advertise"?: string
	"cluster-store"?:     string
	"cluster-store-opts"?: {
		...
	}
	containerd?:                    string
	"containerd-namespace"?:        string
	"containerd-plugin-namespace"?: string
	"data-root"?:                   string
	debug?:                         bool
	"default-address-pools"?: [...{
		base?: string
		size?: number
		...
	}]
	"default-cgroupns-mode"?: "private" | "host"
	"default-ipc-mode"?:      "shareable" | "private"
	"default-gateway"?:       string
	"default-gateway-v6"?:    string
	"default-runtime"?:       string
	"default-shm-size"?:      string
	"default-ulimits"?: {
		nofile?: {
			Hard?: number
			Name?: string
			Soft?: number
			...
		}
		...
	}
	dns?: [...]
	"dns-opts"?: [...string]
	"dns-search"?: [...string]
	"exec-opts"?: [...string]
	"exec-root"?:  string
	experimental?: bool
	features?: {
		...
	}
	"fixed-cidr"?:    string
	"fixed-cidr-v6"?: string
	group?:           string
	hosts?: [...string]
	icc?:         bool
	init?:        bool
	"init-path"?: string
	"insecure-registries"?: [...string]
	ip?:           string
	"ip-forward"?: bool
	"ip-masq"?:    bool
	iptables?:     bool
	ip6tables?:    bool
	ipv6?:         bool
	labels?: [...]
	"live-restore"?: bool
	"log-driver"?:   string
	"log-level"?:    string
	"log-opts"?: {
		"cache-disabled"?: string
		"cache-max-file"?: string
		"cache-max-size"?: string
		"cache-compress"?: string
		env?:              string
		labels?:           string
		"max-file"?:       string
		"max-size"?:       string
		...
	}
	"max-concurrent-downloads"?: number
	"max-concurrent-uploads"?:   number
	"max-download-attempts"?:    number
	mtu?:                        number
	"no-new-privileges"?:        bool
	"node-generic-resources"?: [...string]
	"oom-score-adjust"?: number
	pidfile?:            string
	"raw-logs"?:         bool
	"registry-mirrors"?: [...string]
	runtimes?: {
		"cc-runtime"?: {
			path?: string
			...
		}
		custom?: {
			path?: string
			runtimeArgs?: [...string]
			...
		}
		...
	}
	"seccomp-profile"?:  string
	"selinux-enabled"?:  bool
	"shutdown-timeout"?: number
	"storage-driver"?:   string
	"storage-opts"?: [...]
	"swarm-default-advertise-addr"?: string
	tls?:                            bool
	tlscacert?:                      string
	tlscert?:                        string
	tlskey?:                         string
	tlsverify?:                      bool
	"userland-proxy"?:               bool
	"userland-proxy-path"?:          string
	"userns-remap"?:                 string
	...
}
