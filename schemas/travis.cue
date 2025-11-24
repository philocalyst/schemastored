// JSON schema for Travis CI configuration files
package mypackage

import (
	"list"
	"strings"
	"net"
)

#Travis: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/travis.json")
	matchN(2, [#job, {
		notifications?: close({
			webhooks?: matchN(1, [#possiblySecretStringOrPossiblySecretStringTypeArrayUnique, bool, _#defs."/definitions/notificationObject/webhooks", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/webhooks"]])
			slack?: matchN(1, [#slackRoom, bool, _#defs."/definitions/notificationObject/slack", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/slack"]])
			email?: matchN(1, [#possiblySecretStringOrPossiblySecretStringTypeArrayUnique, bool, _#defs."/definitions/notificationObject/email", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/email"]])
			irc?: matchN(1, [#possiblySecretStringOrPossiblySecretStringTypeArrayUnique, bool, _#defs."/definitions/notificationObject/irc", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/irc"]])
			pushover?: matchN(1, [#nonEmptyStringOrArrayOfNonEmptyStrings, bool, _#defs."/definitions/notificationObject/pushover", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/pushover"]])
			campfire?: matchN(1, [#possiblySecretStringOrPossiblySecretStringTypeArrayUnique, bool, _#defs."/definitions/notificationObject/campfire", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/campfire"]])
			flowdock?: matchN(1, [#possiblySecretString, bool, _#defs."/definitions/notificationObject/flowdock", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/flowdock"]])
			hipchat?: matchN(1, [#possiblySecretStringOrPossiblySecretStringTypeArrayUnique, bool, _#defs."/definitions/notificationObject/hipchat", list.UniqueItems() & [_, ...] & [..._#defs."/definitions/notificationObject/hipchat"]])
		})
		matrix?: close({
			exclude?: [...#job]
			include?: [...#job]
			allow_failures?: [...#job]

			// If some rows in the build matrix are allowed to fail, the build
			// won't be marked as finished until they have completed. To mark
			// the build as finished as soon as possible, add fast_finish:
			// true
			fast_finish?: bool
		})
		jobs?: close({
			include?: [...matchN(2, [#job, {
				// The name of the build stage
				stage?: string
				...
			}]) & {
				...
			}]
			exclude?: [...matchN(2, [#job, {
				// The name of the build stage
				stage?: string
				...
			}]) & {
				...
			}]
			allow_failures?: [...#job]

			// If some rows in the build matrix are allowed to fail, the build
			// won't be marked as finished until they have completed. To mark
			// the build as finished as soon as possible, add fast_finish:
			// true
			fast_finish?: bool
		})

		// Specifies the order of build stages
		stages?: [...matchN(1, [string, close({
			name?: string

			// Specifies a condition for the stage
			if?: string
		})])]

		// Build config specification version
		version?: =~"^(~>|>|>=|=|<=|<) (\\d+(?:\\.\\d+)?(?:\\.\\d+)?)$"

		// Import YAML config snippets that can be shared across
		// repositories.
		import?: matchN(1, [list.UniqueItems() & [...#import], #import])
		...
	}]) & {
		...
	}

	#arrayOfNonEmptyStrings: [...#nonEmptyString]

	#cache: "apt" | "bundler" | "cargo" | "ccache" | "cocoapods" | "packages" | "pip" | "yarn" | "npm"

	#deployment: matchN(2, [{
		on?: {
			// Tell Travis CI to only deploy on tagged commits
			tags?:         bool | string
			branch?:       string
			all_branches?: bool

			// After your tests ran and before the release, Travis CI will
			// clean up any additional files and changes you made. Maybe that
			// is not what you want, as you might generate some artifacts
			// that are supposed to be released, too.
			skip_cleanup?: bool
			repo?:         string

			// if [[ <condition> ]]; then <deploy>; fi
			condition?: string
			...
		}
		...
	}, matchN(1, [{
		provider!: "script"
		script!:   string
		...
	}, matchN(1, [{
		provider!: _
		email!:    _
		api_key!:  _
		...
	}, {
		provider!:  _
		email!:     _
		api_token!: _
		...
	}]) & {
		provider?:  "npm"
		email?:     #possiblySecretString
		api_key?:   #possiblySecretString
		api_token?: #possiblySecretString
		tag?:       string
		...
	}, {
		provider!: "surge"
		project?:  string
		domain?:   string
		...
	}, {
		provider!: "releases"
		api_key?:  #possiblySecretString
		user?:     #possiblySecretString
		password?: #possiblySecretString
		file?: matchN(1, [string, [...string]])
		file_glob?: bool

		// If you need to overwrite existing files
		overwrite?: bool
		...
	}, {
		provider!: "heroku"

		// heroku auth token
		api_key!: matchN(>=1, [#possiblySecretString, {
			[string]: #possiblySecretString
		}])
		app?: matchN(1, [string, {
			[string]: string
		}])

		// to run a command on Heroku after a successful deploy
		run?: matchN(1, [string, [...string]])

		// Travis CI default will clean up any additional files and
		// changes you made, you can by it to skip the clean up
		skip_cleanup?: bool

		// Travis CI supports different mechanisms for deploying to
		// Heroku: api is default
		strategy?: "api" | "git"
		...
	}, {
		provider!:             "s3"
		access_key_id!:        #possiblySecretString
		secret_access_key!:    #possiblySecretString
		bucket!:               string
		region?:               string
		skip_cleanup?:         bool
		acl?:                  "private" | "public_read" | "public_read_write" | "authenticated_read" | "bucket_owner_read" | "bucket_owner_full_control"
		local_dir?:            string
		"upload-dir"?:         string
		detect_encoding?:      bool
		default_text_charset?: string
		cache_control?:        string
		expires?:              string
		endpoint?:             string
		...
	}, {
		provider!: matchN(0, ["script" | "npm" | "surge" | "releases" | "heroku" | "s3"]) & string
		...
	}])])

	#envVar: matchN(1, [=~"[^=]+=.*", close({
		secure?: =~"[^=]+=.*"
	})])

	#envVars: matchN(1, [#envVar, [...#envVar]])

	#import: matchN(>=1, [close({
		source!: #nonEmptyString

		// How to merge the imported config into the target config
		// (defaults to deep_merge_append)
		mode?: "merge" | "deep_merge" | "deep_merge_append" | "deep_merge_prepend"
		if?:   #nonEmptyString
	}), #nonEmptyString])

	#job: {
		language?:     "android" | "bash" | "c" | "c++" | "clojure" | "cpp" | "crystal" | "csharp" | "d" | "dart" | "dartlang" | "elixir" | "elm" | "erlang" | "generic" | "go" | "golang" | "groovy" | "haskell" | "haxe" | "java" | "javascript" | "julia" | "jvm" | "matlab" | "minimal" | "nix" | "node" | "node.js" | "node_js" | "nodejs" | "obj-c" | "obj_c" | "objective-c" | "objective_c" | "perl" | "perl6" | "php" | "python" | "r" | "ruby" | "rust" | "scala" | "sh" | "shell" | "smalltalk"
		matlab?:       #stringOrStringArrayUnique
		elm?:          #stringOrStringArrayUnique
		"elm-test"?:   #nonEmptyString
		"elm-format"?: #nonEmptyString
		haxe?: [...string]
		scala?: [...string]
		sbt_args?: string
		crystal?: [...string]
		neko?: string
		hxml?: [...string]
		smalltalk?: [...string]
		perl?: [...string]
		perl6?: [...string]
		d?: [...string]
		dart?: [...string]
		dart_task?: [...{
			test?:            string
			install_dartium?: bool
			xvfb?:            bool
			dartanalyzer?:    bool
			dartfmt?:         bool
			...
		}]
		ghc?: [...string]
		lein?: string
		android?: close({
			components?: [...string]
			licenses?: [...string]
		})
		node_js?: #stringOrNumberOrAcceptBothTypeAsArrayUnique
		compiler?: matchN(1, [[..."clang" | "gcc"], "clang" | "gcc"])
		php?: #stringOrNumberOrAcceptBothTypeAsArrayUnique
		go?: matchN(1, [[...string], string])
		jdk?: matchN(1, [string, [...string]])

		// When the optional solution key is present, Travis will run
		// NuGet package restore and build the given solution.
		solution?: string
		mono?: matchN(1, ["none", [...string]])
		xcode_project?:   string
		xcode_workspace?: string
		xcode_scheme?:    string
		xcode_sdk?:       string

		// By default, Travis CI will assume that your Podfile is in the
		// root of the repository. If this is not the case, you can
		// specify where the Podfile is
		podfile?: string
		python?:  #stringOrNumberOrAcceptBothTypeAsArrayUnique
		elixir?: matchN(1, [[...string], string])
		rust?: matchN(1, [[...string], string, number])
		erlang?: matchN(1, [[...string], string])
		julia?: #stringOrNumberOrAcceptBothTypeAsArrayUnique
		opt_release?: matchN(1, [[...string], string])
		rvm?: #stringOrNumberOrAcceptBothTypeAsArrayUnique
		gemfile?: matchN(1, [string, [...string]])
		bundler_args?: string
		r?: matchN(1, [[...string], string])
		pandoc_version?: string

		// A list of packages to install via brew. This option is ignored
		// on non-OS X builds.
		brew_packages?: [...string]
		r_binary_packages?: [...string]
		r_packages?: [...string]
		bioc_packages?: [...string]
		r_github_packages?: [...string]
		apt_packages?: [...string]

		// CRAN mirror to use for fetching packages
		cran?: string

		// Dictionary of repositories to pass to options(repos)
		repos?: [string]: string

		// The CPU Architecture to run the job on
		arch?: matchN(1, ["amd64" | "x86_64" | "arm64" | "ppc64le" | "s390x" | "arm64-graviton2", list.UniqueItems() & [_, ...] & [..."amd64" | "arm64" | "ppc64le" | "s390x" | "arm64-graviton2"]])

		// The operating system to run the job on
		os?: matchN(1, ["osx" | "linux" | "linux-ppc64le" | "windows", list.UniqueItems() & [_, ...] & [..."osx" | "linux" | "linux-ppc64le" | "windows"]])
		osx_image?: matchN(1, [#xcodeVersions, list.UniqueItems() & [_, ...] & [...#xcodeVersions]])

		// The Ubuntu distribution to use
		dist?: "precise" | "trusty" | "xenial" | "bionic" | "focal" | "jammy" | "noble"

		// sudo is deprecated
		sudo?: true | false | "" | "required" | "enabled"
		addons?: close({
			// To install packages not included in the default
			// container-based-infrastructure you need to use the APT addon,
			// as sudo apt-get is not available
			apt?: close({
				// To update the list of available packages
				update?: bool
				sources?: [...matchN(1, [close({
					// Key-value pairs which will be added to /etc/apt/sources.list
					sourceline!: string

					// When APT sources require GPG keys, you can specify this with
					// key_url
					key_url?: string
				}), string])]

				// To install packages from the package whitelist before your
				// custom build steps
				packages?: [...string]
			})

			// If your build requires setting up custom hostnames, you can
			// specify a single host or a list of them. Travis CI will
			// automatically setup the hostnames in /etc/hosts for both IPv4
			// and IPv6.
			hosts?: matchN(1, [[...string], string])
			ssh_known_hosts?: #stringOrStringArrayUnique
			artifacts?: matchN(1, [true, {
				s3_region?: string
				paths?: [...string]

				// If you'd like to upload file from a specific directory, you can
				// change your working directory
				working_dir?: string

				// If you'd like to see more detail about what the artifacts addon
				// is doing
				debug?: bool
				...
			}])

			// Firefox addon
			firefox?: matchN(>=1, ["latest" | "latest-esr" | "latest-beta" | "latest-dev" | "latest-nightly" | "latest-unsigned", #nonEmptyString])

			// Chrome addon
			chrome?: "stable" | "beta"

			// RethinkDB addon
			rethinkdb?: string

			// PostgreSQL addon
			postgresql?: string

			// MariaDB addon
			mariadb?: string

			// Sauce Connect addon
			sauce_connect?: matchN(1, [{
				username?:   string
				access_key?: string
				...
			}, bool])

			// SonarCloud addon
			sonarcloud?: {
				organization?: string
				token?:        #secretString
				...
			}

			// Coverity Scan addon
			coverity_scan?: {
				// GitHub project metadata
				project?: {
					name!:        string
					version?:     number
					description?: string
					...
				}

				// Where email notification of build analysis results will be sent
				notification_email?: string

				// Commands to prepare for build_command
				build_command_prepend?: string

				// The command that will be added as an argument to 'cov-build' to
				// compile your project for analysis
				build_command?: string

				// Pattern to match selecting branches that will run analysis. We
				// recommend leaving this set to 'coverity_scan'
				branch_pattern?: string
				...
			}

			// Homebrew addon
			homebrew?: close({
				taps?:     #stringOrStringArrayUnique
				packages?: #stringOrStringArrayUnique
				casks?:    #stringOrStringArrayUnique
				brewfile?: matchN(1, [#nonEmptyString, bool])
				update?: bool
			})

			// SourceClear addon
			srcclr?: matchN(1, [bool, close({
				debug?: bool
			})])

			// Snaps addon
			snaps?: matchN(1, [#nonEmptyString, list.UniqueItems() & [_, ...] & [...matchN(1, [#nonEmptyString, close({
				name!:    #nonEmptyString
				channel?: #nonEmptyString

				// 'classic:' is deprecated, use 'confinement:'
				classic?:     bool
				confinement?: "classic" | "devmode"
			})])]])

			// BrowserStack addon
			browserstack?: {
				username?:   #nonEmptyString
				access_key?: #possiblySecretString
				app_path?:   #nonEmptyString
				proxyHost?:  #nonEmptyString
				proxyPort?:  #nonEmptyString
				proxyUser?:  #nonEmptyString
				proxyPass?:  #nonEmptyString
				forcelocal?: bool
				only?:       #nonEmptyString
				...
			}
		})
		cache?: matchN(1, [false, #cache, [...matchN(1, [#cache, close({
			directories?: [...string]
		})])], close({
			directories?: [...string]

			// Upload timeout in seconds
			timeout?:   number
			apt?:       bool
			bundler?:   bool
			cocoapods?: bool
			pip?:       bool
			yarn?:      bool
			ccache?:    bool
			packages?:  bool
			cargo?:     bool
			npm?:       bool
		})])
		services?: matchN(1, [#service, [...#service]])
		git?: close({
			depth?: matchN(1, [int, false])

			// Travis CI clones repositories without the quiet flag (-q) by
			// default. Enabling the quiet flag can be useful if you're
			// trying to avoid log file size limits or even if you just don't
			// need to include it.
			quiet?: bool

			// Control whether submodules should be cloned
			submodules?: bool

			// Skip fetching the git-lfs files during the initial git clone
			// (equivalent to git lfs smudge --skip),
			lfs_skip_smudge?: bool

			// In some work flows, like build stages, it might be beneficial
			// to skip the automatic git clone step.
			clone?:           bool
			sparse_checkout?: #nonEmptyString

			// Specify handling of line endings when cloning repository
			autocrlf?: matchN(1, [bool, "input"])
		})

		// Specify which branches to build
		branches?: close({
			except?: [...string]
			only?: [...string]
		})
		env?: matchN(1, [#envVars, close({
			global?: #envVars
			matrix?: #envVars
			jobs?:   #envVars
		})])
		before_install?: #step
		install?:        #step
		before_script?:  #step
		script?:         #step
		before_cache?:   #step
		after_success?:  #step
		after_failure?:  #step
		before_deploy?:  #step
		deploy?: matchN(1, [[...#deployment], #deployment])
		after_deploy?: #step
		after_script?: #step
		...
	}

	#nonEmptyString: strings.MinRunes(1)

	#nonEmptyStringOrArrayOfNonEmptyStrings: matchN(1, [#nonEmptyString, #arrayOfNonEmptyStrings])

	#notRequiredNonEmptyString: matchN(1, [#nonEmptyString, null])

	#notRequiredNonEmptyStringOrArrayOfNonEmptyStrings: matchN(1, [#nonEmptyStringOrArrayOfNonEmptyStrings, null])

	#notificationFrequency: "always" | "never" | "change"

	#notificationObject: _

	#possiblySecretString: matchN(1, [string, close({
		secure?: string
	})])

	#possiblySecretStringOrPossiblySecretStringTypeArrayUnique: matchN(1, [#possiblySecretString, list.UniqueItems() & [_, ...] & [...#possiblySecretString]])

	#secretString: close({
		secure?: #nonEmptyString
	})

	#service: "cassandra" | "couchdb" | "docker" | "elasticsearch" | "mariadb" | "memcached" | "mongodb" | "mysql" | "neo4j" | "postgresql" | "rabbitmq" | "redis" | "redis-server" | "rethinkdb" | "riak" | "xvfb"

	// Your account name, token and optional channel
	#slackRoom: matchN(1, [=~".+:.+(#.+)?", #secretString])

	#step: matchN(>=1, [bool, "skip" | "ignore", string, [...string]])

	#stringArrayUnique: list.UniqueItems() & [_, ...] & [...#nonEmptyString]

	#stringOrNumber: matchN(1, [#nonEmptyString, number])

	#stringOrNumberAndBothAreTypeArrayUnique: list.UniqueItems() & [_, ...] & [...#stringOrNumber]

	#stringOrNumberOrAcceptBothTypeAsArrayUnique: matchN(1, [#stringOrNumber, #stringOrNumberAndBothAreTypeArrayUnique])

	#stringOrStringArrayUnique: matchN(1, [#nonEmptyString, #stringArrayUnique])

	#xcodeVersions: "xcode6.4" | "xcode7.3" | "xcode8" | "xcode8.3" | "xcode9" | "xcode9.1" | "xcode9.2" | "xcode9.3" | "xcode9.4" | "xcode10" | "xcode10.1" | "xcode10.2" | "xcode10.3" | "xcode11" | "xcode11.1" | "xcode11.2" | "xcode11.3" | "xcode11.4" | "xcode11.4.1" | "xcode11.5" | "xcode11.6" | "xcode12u" | "xcode12" | "xcode12.2" | "xcode12.3" | "xcode12.4" | "xcode12.5" | "xcode13.1" | "xcode13.2" | "xcode13.3" | "xcode13.4" | "xcode14" | "xcode14.1" | "xcode14.2"

	_#defs: "/definitions/notificationObject/campfire": close({
		disabled?:   bool
		enabled?:    bool
		rooms?:      #possiblySecretStringOrPossiblySecretStringTypeArrayUnique
		template?:   #nonEmptyStringOrArrayOfNonEmptyStrings
		on_success?: #notificationFrequency
		on_failure?: #notificationFrequency
		on_start?:   #notificationFrequency
		on_cancel?:  #notificationFrequency
		on_error?:   #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/email": close({
		disabled?:   bool
		enabled?:    bool
		recipients?: #possiblySecretStringOrPossiblySecretStringTypeArrayUnique
		on_success?: #notificationFrequency
		on_failure?: #notificationFrequency
		on_start?:   #notificationFrequency
		on_cancel?:  #notificationFrequency
		on_error?:   #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/flowdock": close({
		disabled?:   bool
		enabled?:    bool
		api_token?:  #nonEmptyString
		on_success?: #notificationFrequency
		on_failure?: #notificationFrequency
		on_start?:   #notificationFrequency
		on_cancel?:  #notificationFrequency
		on_error?:   #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/hipchat": close({
		disabled?:         bool
		enabled?:          bool
		notify?:           bool
		on_pull_requests?: bool
		rooms?:            #possiblySecretStringOrPossiblySecretStringTypeArrayUnique
		format?:           "html" | "text"
		template?:         #nonEmptyStringOrArrayOfNonEmptyStrings
		on_success?:       #notificationFrequency
		on_failure?:       #notificationFrequency
		on_start?:         #notificationFrequency
		on_cancel?:        #notificationFrequency
		on_error?:         #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/irc": close({
		disabled?:    bool
		enabled?:     bool
		channels?:    #possiblySecretStringOrPossiblySecretStringTypeArrayUnique
		channel_key?: #possiblySecretString
		nick?:        #nonEmptyString
		password?:    #possiblySecretString
		template?:    #notRequiredNonEmptyStringOrArrayOfNonEmptyStrings
		on_success?:  #notificationFrequency
		on_failure?:  #notificationFrequency
		on_start?:    #notificationFrequency
		on_cancel?:   #notificationFrequency
		on_error?:    #notificationFrequency
		skip_join?:   bool
		use_notice?:  bool
	})

	_#defs: "/definitions/notificationObject/pushover": close({
		disabled?:   bool
		enabled?:    bool
		api_key?:    #possiblySecretString
		users?:      #possiblySecretStringOrPossiblySecretStringTypeArrayUnique
		template?:   #notRequiredNonEmptyStringOrArrayOfNonEmptyStrings
		on_success?: #notificationFrequency
		on_failure?: #notificationFrequency
		on_start?:   #notificationFrequency
		on_cancel?:  #notificationFrequency
		on_error?:   #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/slack": close({
		disabled?: bool
		enabled?:  bool
		rooms?: list.UniqueItems() & [_, ...] & [...#slackRoom]
		on_pull_requests?: bool
		template?:         #notRequiredNonEmptyStringOrArrayOfNonEmptyStrings
		on_success?:       #notificationFrequency
		on_failure?:       #notificationFrequency
		on_start?:         #notificationFrequency
		on_cancel?:        #notificationFrequency
		on_error?:         #notificationFrequency
	})

	_#defs: "/definitions/notificationObject/webhooks": close({
		disabled?: bool
		enabled?:  bool
		urls?: matchN(1, [net.AbsURL, #secretString, list.UniqueItems() & [_, ...] & [...matchN(1, [net.AbsURL, #secretString])]])
		on_success?: #notificationFrequency
		on_failure?: #notificationFrequency
		on_start?:   #notificationFrequency
		on_cancel?:  #notificationFrequency
		on_error?:   #notificationFrequency
	})
}
