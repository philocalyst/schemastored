package mypackage

#Packer: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/packer.json")
	min_packer_version?: string
	description?:        string
	variables?: {
		{[=~"[a-zA-Z0-9_-]"]: string}
		...
	}
	builders!: [...matchN(>=1, [#."builder-vagrant", #."builder-virtualbox-iso"])]
	provisioners?: [...#provisioner]
	"post-processors"?: [...matchN(>=1, ["vagrant" | "compress", #."post-processor"])]

	#: "builder-type": "alicloud-ecs" | "amazon-ebs" | "azure-arm" | "azure-chroot" | "cloudstack" | "custom" | "digitalocean" | "docker" | "file" | "googlecompute" | "hcloud" | "hyperone" | "hyperv-iso" | "hyperv-vmcx" | "jdcloud" | "linode" | "lxc" | "lxd" | "ncloud" | "null" | "ocs-chroot" | "oneandone" | "openstack" | "oracle-classic" | "oracle-oci" | "osc-bsu" | "osc-bsusurrogate" | "parallels-iso" | "parallels-pvm" | "profitbricks" | "proxmox" | "qemu" | "scaleway" | "tencentcloud-cvm" | "triton" | "ucloud-uhost" | "vagrant" | "virtualbox-iso" | "virtualbox-ovf" | "virtualbox-vm" | "vmware-iso" | "vmware-vmx" | "vsphere-clone" | "vsphere-iso" | "yandex"

	#: "builder-vagrant": {
		type?:               "vagrant"
		add_cacert?:         string
		add_capath?:         string
		add_clean?:          bool
		add_force?:          bool
		add_insecure?:       bool
		box_name?:           string
		box_version?:        string
		checksum?:           string
		checksum_type?:      string
		global_id?:          string
		output_dir?:         string
		output_vagrantfile?: string
		package_include?:    string
		provider?:           string
		skip_add?:           bool
		source_path?:        string
		teardown_method?:    string
		template?:           string
		...
	}

	#: "builder-virtualbox-iso": {
		bundle_iso?:   bool
		communicator?: string
		disk_size?:    int
		export_opts?: [...string]
		format?:                    string
		guest_additions_interface?: string
		guest_additions_mode?:      string
		guest_additions_path?:      string
		guest_additions_sha256?:    string
		guest_additions_url?:       string
		guest_os_type?:             string
		hard_drive_interface?:      string
		hard_drive_nonrotational?:  bool
		hard_driver_discard?:       bool
		headless?:                  bool
		http_bind_address?:         int
		http_directory?:            string
		http_port_max?:             int
		http_port_min?:             int
		iso_checksum?:              string
		iso_interface?:             string
		iso_target_extension?:      string
		iso_target_path?:           string
		iso_url?:                   string
		iso_urls?: [...string]
		keep_registered?:         bool
		nvme_port_count?:         int
		output_directory?:        string
		output_filename?:         string
		sata_port_count?:         int
		shutdown_command?:        string
		skip_export?:             bool
		type?:                    "virtualbox-iso"
		virtualbox_version_file?: string
		vm_name?:                 string
		...
	}

	#: "post-processor": {
		name?:                string
		type?:                "compress" | "upload"
		endpoint?:            string
		keep_input_artifact?: bool
		only?: [...string]
		format?:            "tar.gz"
		compression_level?: number
		...
	}

	#: "provisioner-ansible-local": {
		playbook_file!: string
		...
	}

	#: "provisioner-shell": {
		inline?: [...string]
		...
	}

	#provisioner: matchN(1, [#."provisioner-ansible-local" & {
		...
	}, #."provisioner-shell" & {
		...
	}]) & {
		type!: "shell" | "ansible-local"
		...
	}
	...
}
