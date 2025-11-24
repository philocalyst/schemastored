package mypackage

import "time"

#Jreleaser_1_20_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#JReleaserModel

	#: "Command-1": "MAJOR" | "MINOR"

	#: "Command-2": close({
		args?: [...string]
		defaultKeyring?: bool
		executable?:     string
		homeDir?:        string
		keyName?:        string
		publicKeyring?:  string
	})

	#: "Format-1": "ZIP" | "TAR" | "TAR_BZ2" | "TAR_GZ" | "TAR_XZ" | "TAR_ZST" | "TBZ2" | "TGZ" | "TXZ"

	#: "Format-2": "JSON" | "XML" | "PROTOBUF"

	#: "Format-3": "SYFT_JSON" | "CYCLONEDX_XML" | "CYCLONEDX_JSON" | "GITHUB_JSON" | "SPDX_JSON" | "TABLE" | "TEXT"

	#: "Format-4": "DOCKER" | "OCI"

	#: "Java-1": close({
		environmentVariables?: #EnvironmentVariables
		jvmOptions?:           #JvmOptions
		mainClass?:            string
		mainModule?:           string
		options?: [...string]
	})

	#: "Java-2": close({
		artifactId?:           string
		enabled?:              bool
		environmentVariables?: #EnvironmentVariables
		extraProperties?:      #Properties
		groupId?:              string
		jvmOptions?:           #JvmOptions
		mainClass?:            string
		mainModule?:           string
		multiProject?:         bool
		options?: [...string]
		version?: string
	})

	#: "Map(String,DebAssembler)": {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #DebAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #DebAssembler}
	}

	#: "Map(String,List(String))": {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: [...string]}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: [...string]}
	}

	#: "Mode-1": "INTERACTIVE" | "SILENT" | "SILENT_WITH_PROGRESS"

	#: "Mode-2": "MEMORY" | "FILE" | "COMMAND" | "COSIGN"

	#: "Registry-1": close({
		active?:         #Active
		externalLogin?:  bool
		password?:       string
		repositoryName?: string
		server?:         string
		serverName?:     string
		username?:       string
	})

	#: "Registry-2": close({
		fromPassword?: string
		fromUsername?: string
		name?:         string
		password?:     string
		server?:       string
		toPassword?:   string
		toUsername?:   string
		username?:     string
	})

	#: "Stage-1": "UPLOAD" | "PUBLISH" | "FULL"

	#: "Stage-2": "UPLOAD" | "CLOSE" | "RELEASE"

	#: "Type-1": "SOURCE" | "THUMBNAIL"

	#: "Type-2": "MSIX" | "MSI" | "APPX" | "EXE" | "ZIP" | "INNO" | "NULLSOFT" | "WIX" | "BURN" | "PWA"

	#: "Type-3": "SEMVER" | "CALVER" | "CHRONVER" | "JAVA_RUNTIME" | "JAVA_MODULE" | "CUSTOM"

	#Active: "ALWAYS" | "NEVER" | "RELEASE" | "PRERELEASE" | "RELEASE_PRERELEASE" | "SNAPSHOT"

	#Algorithm: "MD2" | "MD5" | "RMD160" | "SHA_1" | "SHA_256" | "SHA_384" | "SHA_512" | "SHA3_224" | "SHA3_256" | "SHA3_384" | "SHA3_512"

	#Announce: close({
		active?:             #Active
		article?:            #ArticleAnnouncer
		bluesky?:            #BlueskyAnnouncer
		configuredHttp?:     #HttpAnnouncers
		configuredWebhooks?: #WebhooksAnnouncer
		discord?: matchN(2, [#DiscordAnnouncer, _])
		discourse?: #DiscourseAnnouncer
		discussions?: matchN(2, [#DiscussionsAnnouncer, _])
		gitter?: matchN(2, [#GitterAnnouncer, _])
		googleChat?: matchN(2, [#GoogleChatAnnouncer, _])
		http?: matchN(2, [#HttpAnnouncerMap, null | {
			[string]: #HttpAnnouncer
		}]) & (null | {
			...
		})
		linkedin?: #LinkedinAnnouncer
		mail?: matchN(2, [#SmtpAnnouncer, _])
		mastodon?: #MastodonAnnouncer
		mattermost?: matchN(2, [#MattermostAnnouncer, _])
		openCollective?: #OpenCollectiveAnnouncer
		sdkman?:         #SdkmanAnnouncer
		slack?:          #SlackAnnouncer
		smtp?:           #SmtpAnnouncer
		teams?: matchN(2, [#TeamsAnnouncer, _])
		telegram?: #TelegramAnnouncer
		twitter?: matchN(2, [#TwitterAnnouncer, _])
		webhooks?: matchN(2, [#WebhookAnnouncerMap, null | {
			[string]: #WebhookAnnouncer
		}]) & (null | {
			...
		})
		zulip?: #ZulipAnnouncer
	})

	#AppImagePackager: close({
		active?: #Active
		categories?: [...string]
		commitAuthor?:    #CommitAuthor
		componentId?:     string
		continueOnError?: bool
		developerId?:     string
		developerName?:   string
		downloadUrl?:     string
		extraProperties?: #Properties
		icons?: [...#Icon]
		repository?:       #AppImageRepository
		requiresTerminal?: bool
		screenshots?: [...#Screenshot]
		skipPublishing?: bool
		skipReleases?: [...string]
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#AppImageRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Append: close({
		content?:         string
		contentTemplate?: string
		enabled?:         bool
		target?:          string
		title?:           string
	})

	#ApplicationPackage: close({
		appName?:    string
		appVersion?: string
		copyright?:  string
		fileAssociations?: [...string]
		licenseFile?: string
		vendor?:      string
	})

	#Apply: "NEVER" | "ALWAYS" | "WARN" | "FORCE"

	#Architecture: close({
		buildOn?: [...string]
		ignoreError?: bool
		runOn?: [...string]
	})

	#ArchiveAssembler: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		archiveName?:        string
		artifacts?: [...#Artifact]
		attachPlatform?:   bool
		distributionType?: #DistributionType
		exported?:         bool
		extraProperties?:  #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		formats?: [...#."Format-1"]
		matrix?:   #Matrix
		options?:  #ArchiveOptions
		platform?: #Platform
		skipTemplates?: [...string]
		stereotype?:        #Stereotype
		swid?:              #SwidTag
		templateDirectory?: string
	})

	#ArchiveAssemblerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ArchiveAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ArchiveAssembler}
	}

	#ArchiveOptions: close({
		bigNumberMode?: #TarMode
		longFileMode?:  #TarMode
		timestamp?:     time.Time
	})

	#Archiving: close({
		active?:  #Active
		enabled?: bool
		format?:  #."Format-1"
	})

	#ArticleAnnouncer: close({
		active?:          #Active
		commitAuthor?:    #CommitAuthor
		connectTimeout?:  int
		extraProperties?: #Properties
		files?: [...#Artifact]
		readTimeout?:       int
		repository?:        #Repository
		templateDirectory?: string
	})

	#Artifact: close({
		active?:          #Active
		extraProperties?: #Properties
		path?:            string
		platform?:        string
		transform?:       string
	})

	#ArtifactOverride: close({
		artifactId?: string
		groupId?:    string
		jar?:        bool
		javadocJar?: bool
		sourceJar?:  bool
		verifyPom?:  bool
	})

	#ArtifactoryMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#ArtifactoryMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ArtifactoryMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ArtifactoryMavenDeployer}
	}

	#ArtifactoryRepository: close({
		active?: #Active
		fileTypes?: [...#FileType]
		path?: string
	})

	#ArtifactoryUploader: close({
		active?:          #Active
		artifacts?:       bool
		authorization?:   #Authorization
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		extraProperties?: #Properties
		files?:           bool
		headers?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		host?:        string
		password?:    string
		readTimeout?: int
		repositories?: [...#ArtifactoryRepository]
		signatures?: bool
		username?:   string
	})

	#ArtifactoryUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ArtifactoryUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ArtifactoryUploader}
	}

	#AsdfPackager: close({
		active?:          #Active
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		repository?:      #AsdfRepository
		skipPublishing?:  bool
		skipTemplates?: [...string]
		templateDirectory?: string
		toolCheck?:         string
	})

	#AsdfRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Assemble: close({
		active?: #Active
		archive?: matchN(2, [#ArchiveAssemblerMap, null | {
			[string]: #ArchiveAssembler
		}]) & (null | {
			...
		})
		deb?: matchN(2, [#."Map(String,DebAssembler)", null | {
			[string]: #DebAssembler
		}]) & (null | {
			...
		})
		javaArchive?: matchN(2, [#JavaArchiveAssemblerMap, null | {
			[string]: #JavaArchiveAssembler
		}]) & (null | {
			...
		})
		jlink?: matchN(2, [#JlinkAssemblerMap, null | {
			[string]: #JlinkAssembler
		}]) & (null | {
			...
		})
		jpackage?: matchN(2, [#JpackageAssemblerMap, null | {
			[string]: #JpackageAssembler
		}]) & (null | {
			...
		})
		nativeImage?: matchN(2, [#NativeImageAssemblerMap, null | {
			[string]: #NativeImageAssembler
		}]) & (null | {
			...
		})
	})

	#Asset: close({
		input?:  string
		output?: string
		unpack?: #Unpack
	})

	#Authorization: "NONE" | "BASIC" | "BEARER"

	#AzureMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#AzureMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #AzureMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #AzureMavenDeployer}
	}

	#BlueskyAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		handle?:          string
		host?:            string
		password?:        string
		readTimeout?:     int
		status?:          string
		statusTemplate?:  string
		statuses?: [...string]
	})

	#BrewPackager: close({
		active?:          #Active
		cask?:            #Cask
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		dependencies?: [...#Dependency]
		downloadStrategy?: string
		downloadUrl?:      string
		extraProperties?:  #Properties
		formulaName?:      string
		livecheck?: [...string]
		multiPlatform?: bool
		repository?:    #HomebrewRepository
		requireRelative?: [...string]
		skipPublishing?: bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#Buildx: close({
		createBuilder?: bool
		createBuilderFlags?: [...string]
		enabled?: bool
		platforms?: [...string]
	})

	#Cask: close({
		appName?:     string
		appcast?:     string
		displayName?: string
		enabled?:     bool
		name?:        string
		pkgName?:     string
		uninstall?: [...#CaskItem]
		zap?: [...#CaskItem]
	})

	#CaskItem: close({
		items?: [...string]
		name?: string
	})

	#Catalog: close({
		active?: #Active
		github?: #GithubCataloger
		sbom?:   #Sbom
		slsa?:   #SlsaCataloger
		swid?: matchN(2, [#SwidTagMap, null | {
			[string]: #SwidTag
		}]) & (null | {
			...
		})
	})

	#Category: close({
		format?: string
		key?:    string
		labels?: [...string]
		order?: int
		title?: string
	})

	#Changelog: close({
		append?: #Append
		categories?: [...#Category]
		categoryTitleFormat?:     string
		content?:                 string
		contentTemplate?:         string
		contributors?:            #Contributors
		contributorsTitleFormat?: string
		enabled?:                 bool
		excludeLabels?: [...string]
		external?:        string
		extraProperties?: #Properties
		format?:          string
		formatted?:       #Active
		hide?:            #Hide
		includeLabels?: [...string]
		labelers?: [...#Labeler]
		links?:  bool
		preset?: string
		replacers?: [...#Replacer]
		skipMergeCommits?: bool
		sort?:             #Sort
	})

	#Checksum: close({
		algorithms?: [...#Algorithm]
		artifacts?:  bool
		files?:      bool
		individual?: bool
		name?:       string
	})

	#ChocolateyPackager: close({
		active?:          #Active
		apiKey?:          string
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		iconUrl?:         string
		packageName?:     string
		packageVersion?:  string
		remoteBuild?:     bool
		repository?:      #ChocolateyRepository
		skipPublishing?:  bool
		skipTemplates?: [...string]
		source?:            string
		templateDirectory?: string
		title?:             string
		username?:          string
	})

	#ChocolateyRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#CodebergReleaser: close({
		apiEndpoint?:      string
		artifacts?:        bool
		branch?:           string
		branchPush?:       string
		catalogs?:         bool
		changelog?:        #Changelog
		checksums?:        bool
		commitAuthor?:     #CommitAuthor
		commitUrl?:        string
		connectTimeout?:   int
		downloadUrl?:      string
		draft?:            bool
		enabled?:          bool
		files?:            bool
		host?:             string
		issueTrackerUrl?:  string
		issues?:           #Issues
		latestReleaseUrl?: string
		milestone?:        #Milestone
		name?:             string
		overwrite?:        bool
		owner?:            string
		prerelease?:       #Prerelease
		previousTagName?:  string
		readTimeout?:      int
		releaseName?:      string
		releaseNotesUrl?:  string
		repoCloneUrl?:     string
		repoUrl?:          string
		sign?:             bool
		signatures?:       bool
		skipRelease?:      bool
		skipTag?:          bool
		srcUrl?:           string
		tagName?:          string
		token?:            string
		update?:           #Update
		uploadAssets?:     #Active
		username?:         string
	})

	#CommandHook: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		cmd?:                string
		condition?:          string
		continueOnError?:    bool
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		filter?: #Filter
		matrix?: #Matrix
		name?:   string
		platforms?: [...string]
		verbose?: bool
	})

	#CommandHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#CommandHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#CommandHook]
		groups?: matchN(2, [#NamedCommandHooksMap, null | {
			[string]: #NamedCommandHooks
		}]) & (null | {
			...
		})
		matrix?: #Matrix
		success?: [...#CommandHook]
	})

	#CommitAuthor: close({
		email?: string
		name?:  string
	})

	#Contributors: close({
		enabled?: bool
		format?:  string
	})

	#Control: close({
		breaks?: [...string]
		builtUsing?: string
		conflicts?: [...string]
		depends?: [...string]
		description?: string
		enhances?: [...string]
		essential?:       bool
		homepage?:        string
		maintainer?:      string
		packageName?:     string
		packageRevision?: int
		packageVersion?:  string
		preDepends?: [...string]
		priority?: #Priority
		provides?: string
		recommends?: [...string]
		section?: #Section
		suggests?: [...string]
	})

	#Cosign: close({
		privateKeyFile?: string
		publicKeyFile?:  string
		version?:        string
	})

	#CyclonedxSbomCataloger: close({
		active?:          #Active
		distributions?:   bool
		extraProperties?: #Properties
		files?:           bool
		formats?: [...#."Format-2"]
		pack?:    #Pack
		version?: string
	})

	#DebAssembler: close({
		active?:       #Active
		architecture?: string
		artifacts?: [...#Artifact]
		assemblerRef?:     string
		control?:          #Control
		distributionType?: #DistributionType
		executable?:       string
		exported?:         bool
		extraProperties?:  #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		installationPath?: string
		platform?:         #Platform
		skipTemplates?: [...string]
		stereotype?:        #Stereotype
		swid?:              #SwidTag
		templateDirectory?: string
	})

	#Dependencies: close({
		externalDependencies?: [...string]
		packageDependencies?: [...#PackageDependency]
		windowsFeatures?: [...string]
		windowsLibraries?: [...string]
	})

	#Dependency: close({
		key?:   string
		value?: string
	})

	#Deploy: close({
		active?: #Active
		maven?:  #Maven
	})

	#DiscordAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		webhook?:         string
	})

	#DiscourseAnnouncer: close({
		active?:          #Active
		apiKey?:          string
		categoryName?:    string
		connectTimeout?:  int
		extraProperties?: #Properties
		host?:            string
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		title?:           string
		username?:        string
	})

	#DiscussionsAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		organization?:    string
		readTimeout?:     int
		team?:            string
		title?:           string
	})

	#Distribution: close({
		active?:             #Active
		appImage?:           #AppImagePackager
		applyDefaultMatrix?: bool
		artifactPattern?:    #Artifact
		artifacts?: [...#Artifact]
		asdf?:            #AsdfPackager
		brew?:            #BrewPackager
		chocolatey?:      #ChocolateyPackager
		docker?:          #DockerPackager
		executable?:      #Executable
		extraProperties?: #Properties
		flatpak?:         #FlatpakPackager
		gofish?:          #GofishPackager
		java?:            #."Java-2"
		jbang?:           #JbangPackager
		jib?:             #JibPackager
		macports?:        #MacportsPackager
		matrix?:          #Matrix
		name?:            string
		platform?:        #Platform
		scoop?:           #ScoopPackager
		sdkman?:          #SdkmanPackager
		snap?:            #SnapPackager
		spec?:            #SpecPackager
		stereotype?:      #Stereotype
		tags?: [...string]
		type?:   #DistributionType
		winget?: #WingetPackager
	})

	#DistributionMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #Distribution}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #Distribution}
	}

	#DistributionType: "BINARY" | "FLAT_BINARY" | "JAVA_BINARY" | "JLINK" | "SINGLE_JAR" | "NATIVE_IMAGE" | "NATIVE_PACKAGE"

	#DockerCommand: "DOCKER" | "PODMAN"

	#DockerPackager: close({
		active?:    #Active
		baseImage?: string
		buildArgs?: [...string]
		buildx?:          #Buildx
		cmd?:             string
		command?:         #DockerCommand
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		entrypoint?:      string
		extraProperties?: #Properties
		imageNames?: [...string]
		labels?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		postCommands?: [...string]
		preCommands?: [...string]
		registries?: [...#."Registry-1"]
		repository?:     #DockerRepository
		skipPublishing?: bool
		skipTemplates?: [...string]
		specs?: matchN(2, [#DockerSpecMap, null | {
			[string]: #DockerSpec
		}]) & (null | {
			...
		})
		templateDirectory?: string
		useLocalArtifact?:  bool
	})

	#DockerRepository: close({
		active?:              #Active
		branch?:              string
		branchPush?:          string
		commitMessage?:       string
		extraProperties?:     #Properties
		name?:                string
		owner?:               string
		tagName?:             string
		token?:               string
		username?:            string
		versionedSubfolders?: bool
	})

	#DockerSpec: close({
		active?:    #Active
		artifact?:  #Artifact
		baseImage?: string
		buildArgs?: [...string]
		buildx?:          #Buildx
		cmd?:             string
		command?:         #DockerCommand
		entrypoint?:      string
		extraProperties?: #Properties
		imageNames?: [...string]
		labels?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		matchers?: #Properties
		name?:     string
		postCommands?: [...string]
		preCommands?: [...string]
		registries?: [...#."Registry-1"]
		skipTemplates?: [...string]
		templateDirectory?: string
		useLocalArtifact?:  bool
	})

	#DockerSpecMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #DockerSpec}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #DockerSpec}
	}

	#Download: close({
		active?: #Active
		ftp?: matchN(2, [#FtpDownloaderMap, null | {
			[string]: #FtpDownloader
		}]) & (null | {
			...
		})
		http?: matchN(2, [#HttpDownloaderMap, null | {
			[string]: #HttpDownloader
		}]) & (null | {
			...
		})
		scp?: matchN(2, [#ScpDownloaderMap, null | {
			[string]: #ScpDownloader
		}]) & (null | {
			...
		})
		sftp?: matchN(2, [#SftpDownloaderMap, null | {
			[string]: #SftpDownloader
		}]) & (null | {
			...
		})
	})

	#Entity: close({
		name?:  string
		regid?: string
		roles?: [...string]
	})

	#Environment: close({
		properties?: #Properties
		variables?:  string
	})

	#EnvironmentVariables: close({
		linux?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		osx?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		universal?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		unix?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		windows?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
	})

	#Executable: close({
		name?:             string
		unixExtension?:    string
		windowsExtension?: string
	})

	#Extension: close({
		directory?: string
		enabled?:   bool
		gav?:       string
		jbang?:     #Jbang
		name?:      string
		providers?: [...#Provider]
	})

	#ExtensionMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #Extension}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #Extension}
	}

	#FileSet: close({
		active?: #Active
		excludes?: [...string]
		extraProperties?:    #Properties
		failOnMissingInput?: bool
		includes?: [...string]
		input?:    string
		output?:   string
		platform?: string
	})

	#FileType: "ASC" | "BAT" | "CMD" | "DEB" | "DMG" | "EXE" | "JAR" | "MSI" | "NUGET" | "PKG" | "PS1" | "RPM" | "SH" | "SIG" | "TAR" | "TAR_BZ2" | "TAR_GZ" | "TAR_XZ" | "TAR_ZST" | "TBZ2" | "TGZ" | "TXZ" | "ZIP" | "ZST"

	#Files: close({
		active?: #Active
		artifacts?: [...#Artifact]
		globs?: [...#Glob]
	})

	#Filter: close({
		excludes?: [...string]
		includes?: [...string]
	})

	#FlatpakPackager: close({
		active?: #Active
		categories?: [...string]
		commitAuthor?:    #CommitAuthor
		componentId?:     string
		continueOnError?: bool
		developerId?:     string
		developerName?:   string
		downloadUrl?:     string
		extraProperties?: #Properties
		finishArgs?: [...string]
		icons?: [...#Icon]
		repository?:     #FlatpakRepository
		runtime?:        #Runtime
		runtimeVersion?: string
		screenshots?: [...#Screenshot]
		sdkExtensions?: [...string]
		skipPublishing?: bool
		skipReleases?: [...string]
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#FlatpakRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#ForgejoMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#ForgejoMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ForgejoMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ForgejoMavenDeployer}
	}

	#ForgejoReleaser: close({
		apiEndpoint?:      string
		artifacts?:        bool
		branch?:           string
		branchPush?:       string
		catalogs?:         bool
		changelog?:        #Changelog
		checksums?:        bool
		commitAuthor?:     #CommitAuthor
		commitUrl?:        string
		connectTimeout?:   int
		downloadUrl?:      string
		draft?:            bool
		enabled?:          bool
		files?:            bool
		host?:             string
		issueTrackerUrl?:  string
		issues?:           #Issues
		latestReleaseUrl?: string
		milestone?:        #Milestone
		name?:             string
		overwrite?:        bool
		owner?:            string
		prerelease?:       #Prerelease
		previousTagName?:  string
		readTimeout?:      int
		releaseName?:      string
		releaseNotesUrl?:  string
		repoCloneUrl?:     string
		repoUrl?:          string
		sign?:             bool
		signatures?:       bool
		skipRelease?:      bool
		skipTag?:          bool
		srcUrl?:           string
		tagName?:          string
		token?:            string
		update?:           #Update
		uploadAssets?:     #Active
		username?:         string
	})

	#ForgejoUploader: close({
		active?:          #Active
		artifacts?:       bool
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		extraProperties?: #Properties
		files?:           bool
		host?:            string
		owner?:           string
		packageName?:     string
		packageVersion?:  string
		readTimeout?:     int
		signatures?:      bool
		token?:           string
	})

	#ForgejoUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ForgejoUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ForgejoUploader}
	}

	#FtpDownloader: close({
		active?: #Active
		assets?: [...#Asset]
		connectTimeout?:  int
		extraProperties?: #Properties
		host?:            string
		password?:        string
		port?:            int
		readTimeout?:     int
		username?:        string
	})

	#FtpDownloaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #FtpDownloader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #FtpDownloader}
	}

	#FtpUploader: close({
		active?:          #Active
		artifacts?:       bool
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		downloadUrl?:     string
		extraProperties?: #Properties
		files?:           bool
		host?:            string
		password?:        string
		path?:            string
		port?:            int
		readTimeout?:     int
		signatures?:      bool
		username?:        string
	})

	#FtpUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #FtpUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #FtpUploader}
	}

	#GenericGitReleaser: close({
		apiEndpoint?:      string
		artifacts?:        bool
		branch?:           string
		branchPush?:       string
		catalogs?:         bool
		changelog?:        #Changelog
		checksums?:        bool
		commitAuthor?:     #CommitAuthor
		commitUrl?:        string
		connectTimeout?:   int
		downloadUrl?:      string
		enabled?:          bool
		files?:            bool
		host?:             string
		issueTrackerUrl?:  string
		issues?:           #Issues
		latestReleaseUrl?: string
		milestone?:        #Milestone
		name?:             string
		overwrite?:        bool
		owner?:            string
		prerelease?:       #Prerelease
		previousTagName?:  string
		readTimeout?:      int
		releaseName?:      string
		releaseNotesUrl?:  string
		repoCloneUrl?:     string
		repoUrl?:          string
		sign?:             bool
		signatures?:       bool
		skipRelease?:      bool
		skipTag?:          bool
		srcUrl?:           string
		tagName?:          string
		token?:            string
		update?:           #Update
		uploadAssets?:     #Active
		username?:         string
	})

	#GiteaMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#GiteaMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #GiteaMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #GiteaMavenDeployer}
	}

	#GiteaReleaser: close({
		apiEndpoint?:      string
		artifacts?:        bool
		branch?:           string
		branchPush?:       string
		catalogs?:         bool
		changelog?:        #Changelog
		checksums?:        bool
		commitAuthor?:     #CommitAuthor
		commitUrl?:        string
		connectTimeout?:   int
		downloadUrl?:      string
		draft?:            bool
		enabled?:          bool
		files?:            bool
		host?:             string
		issueTrackerUrl?:  string
		issues?:           #Issues
		latestReleaseUrl?: string
		milestone?:        #Milestone
		name?:             string
		overwrite?:        bool
		owner?:            string
		prerelease?:       #Prerelease
		previousTagName?:  string
		readTimeout?:      int
		releaseName?:      string
		releaseNotesUrl?:  string
		repoCloneUrl?:     string
		repoUrl?:          string
		sign?:             bool
		signatures?:       bool
		skipRelease?:      bool
		skipTag?:          bool
		srcUrl?:           string
		tagName?:          string
		token?:            string
		update?:           #Update
		uploadAssets?:     #Active
		username?:         string
	})

	#GiteaUploader: close({
		active?:          #Active
		artifacts?:       bool
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		extraProperties?: #Properties
		files?:           bool
		host?:            string
		owner?:           string
		packageName?:     string
		packageVersion?:  string
		readTimeout?:     int
		signatures?:      bool
		token?:           string
	})

	#GiteaUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #GiteaUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #GiteaUploader}
	}

	#GithubCataloger: close({
		active?:          #Active
		artifacts?:       bool
		attestationName?: string
		deployables?:     bool
		excludes?: [...string]
		extraProperties?: #Properties
		files?:           bool
		includes?: [...string]
	})

	#GithubMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		repository?:        string
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#GithubMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #GithubMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #GithubMavenDeployer}
	}

	#GithubReleaser: close({
		apiEndpoint?:            string
		artifacts?:              bool
		branch?:                 string
		branchPush?:             string
		catalogs?:               bool
		changelog?:              #Changelog
		checksums?:              bool
		commitAuthor?:           #CommitAuthor
		commitUrl?:              string
		connectTimeout?:         int
		discussionCategoryName?: string
		downloadUrl?:            string
		draft?:                  bool
		enabled?:                bool
		files?:                  bool
		host?:                   string
		issueTrackerUrl?:        string
		issues?:                 #Issues
		latestReleaseUrl?:       string
		makeLatest?:             #MakeLatest
		milestone?:              #Milestone
		name?:                   string
		overwrite?:              bool
		owner?:                  string
		prerelease?:             #Prerelease
		previousTagName?:        string
		readTimeout?:            int
		releaseName?:            string
		releaseNotes?:           #ReleaseNotes
		releaseNotesUrl?:        string
		repoCloneUrl?:           string
		repoUrl?:                string
		sign?:                   bool
		signatures?:             bool
		skipRelease?:            bool
		skipTag?:                bool
		srcUrl?:                 string
		tagName?:                string
		token?:                  string
		update?:                 #Update
		uploadAssets?:           #Active
		username?:               string
	})

	#GitlabMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		projectIdentifier?: string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#GitlabMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #GitlabMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #GitlabMavenDeployer}
	}

	#GitlabReleaser: close({
		apiEndpoint?:       string
		artifacts?:         bool
		branch?:            string
		branchPush?:        string
		catalogs?:          bool
		changelog?:         #Changelog
		checksums?:         bool
		commitAuthor?:      #CommitAuthor
		commitUrl?:         string
		connectTimeout?:    int
		downloadUrl?:       string
		enabled?:           bool
		files?:             bool
		host?:              string
		issueTrackerUrl?:   string
		issues?:            #Issues
		latestReleaseUrl?:  string
		milestone?:         #Milestone
		name?:              string
		overwrite?:         bool
		owner?:             string
		prerelease?:        #Prerelease
		previousTagName?:   string
		projectIdentifier?: string
		readTimeout?:       int
		releaseName?:       string
		releaseNotesUrl?:   string
		repoCloneUrl?:      string
		repoUrl?:           string
		sign?:              bool
		signatures?:        bool
		skipRelease?:       bool
		skipTag?:           bool
		srcUrl?:            string
		tagName?:           string
		token?:             string
		update?:            #Update
		uploadAssets?:      #Active
		uploadLinks?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		username?: string
	})

	#GitlabUploader: close({
		active?:            #Active
		artifacts?:         bool
		catalogs?:          bool
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		files?:             bool
		host?:              string
		packageName?:       string
		packageVersion?:    string
		projectIdentifier?: string
		readTimeout?:       int
		signatures?:        bool
		token?:             string
	})

	#GitlabUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #GitlabUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #GitlabUploader}
	}

	#GitterAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		webhook?:         string
	})

	#Glob: close({
		active?:          #Active
		directory?:       string
		extraProperties?: #Properties
		pattern?:         string
		platform?:        string
	})

	#GofishPackager: close({
		active?:          #Active
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		repository?:      #GofishRepository
		skipPublishing?:  bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#GofishRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#GoogleChatAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		webhook?:         string
	})

	#Hide: close({
		categories?: [...string]
		contributors?: [...string]
		uncategorized?: bool
	})

	#HomebrewRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Hooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		command?:            #CommandHooks
		condition?:          string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		jbang?:  #JbangHooks
		matrix?: #Matrix
		script?: #ScriptHooks
	})

	#HttpAnnouncer: close({
		active?:          #Active
		authorization?:   #Authorization
		bearerKeyword?:   string
		connectTimeout?:  int
		extraProperties?: #Properties
		headers?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		method?:          #Method
		password?:        string
		payload?:         string
		payloadTemplate?: string
		readTimeout?:     int
		url?:             string
		username?:        string
	})

	#HttpAnnouncerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #HttpAnnouncer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #HttpAnnouncer}
	}

	#HttpAnnouncers: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		http?: matchN(2, [#HttpAnnouncerMap, null | {
			[string]: #HttpAnnouncer
		}]) & (null | {
			...
		})
		readTimeout?: int
	})

	#HttpDownloader: close({
		active?: #Active
		assets?: [...#Asset]
		authorization?:   #Authorization
		connectTimeout?:  int
		extraProperties?: #Properties
		headers?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		password?:    string
		readTimeout?: int
		username?:    string
	})

	#HttpDownloaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #HttpDownloader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #HttpDownloader}
	}

	#HttpUploader: close({
		active?:          #Active
		artifacts?:       bool
		authorization?:   #Authorization
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		downloadUrl?:     string
		extraProperties?: #Properties
		files?:           bool
		headers?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		method?:      #Method
		password?:    string
		readTimeout?: int
		signatures?:  bool
		uploadUrl?:   string
		username?:    string
	})

	#HttpUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #HttpUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #HttpUploader}
	}

	#Icon: close({
		extraProperties?: #Properties
		height?:          int
		primary?:         bool
		url?:             string
		width?:           int
	})

	#Installer: close({
		command?:      string
		dependencies?: #Dependencies
		modes?: [...#."Mode-1"]
		scope?:           #Scope
		type?:            #."Type-2"
		upgradeBehavior?: #UpgradeBehavior
	})

	#Issues: close({
		applyMilestone?: #Apply
		comment?:        string
		enabled?:        bool
		label?:          #Label
	})

	// JReleaser 1.20.0
	#JReleaserModel: close({
		announce?: #Announce
		assemble?: #Assemble
		catalog?:  #Catalog
		checksum?: #Checksum
		deploy?:   #Deploy
		distributions?: matchN(2, [#DistributionMap, null | {
			[string]: #Distribution
		}]) & (null | {
			...
		})
		download?:    #Download
		environment?: #Environment
		extensions?: matchN(2, [#ExtensionMap, null | {
			[string]: #Extension
		}]) & (null | {
			...
		})
		files?:     #Files
		hooks?:     #Hooks
		matrix?:    #Matrix
		packagers?: #Packagers
		platform?:  #Platform
		project?:   #Project
		release?:   #Release
		signing?:   #Signing
		upload?:    #Upload
	})

	#JavaArchive: close({
		libDirectoryName?: string
		mainJarName?:      string
		path?:             string
	})

	#JavaArchiveAssembler: close({
		active?:      #Active
		archiveName?: string
		artifacts?: [...#Artifact]
		executable?:      #Executable
		exported?:        bool
		extraProperties?: #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		formats?: [...#."Format-1"]
		jars?: [...#Glob]
		java?:     #."Java-1"
		mainJar?:  #Artifact
		options?:  #ArchiveOptions
		platform?: #Platform
		skipTemplates?: [...string]
		stereotype?:        #Stereotype
		swid?:              #SwidTag
		templateDirectory?: string
	})

	#JavaArchiveAssemblerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #JavaArchiveAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #JavaArchiveAssembler}
	}

	#Jbang: close({
		args?: [...string]
		jbangArgs?: [...string]
		script?: string
		trusts?: [...string]
		version?: string
	})

	#JbangHook: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		args?: [...string]
		condition?:       string
		continueOnError?: bool
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		filter?: #Filter
		jbangArgs?: [...string]
		matrix?: #Matrix
		name?:   string
		platforms?: [...string]
		script?: string
		trusts?: [...string]
		verbose?: bool
		version?: string
	})

	#JbangHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#JbangHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#JbangHook]
		groups?: matchN(2, [#NamedJbangHooksMap, null | {
			[string]: #NamedJbangHooks
		}]) & (null | {
			...
		})
		matrix?: #Matrix
		success?: [...#JbangHook]
		version?: string
	})

	#JbangPackager: close({
		active?:          #Active
		alias?:           string
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		repository?:      #JbangRepository
		skipPublishing?:  bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#JbangRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Jdeps: close({
		enabled?:           bool
		ignoreMissingDeps?: bool
		multiRelease?:      string
		targets?: [...string]
		useWildcardInPath?: bool
	})

	#JibPackager: close({
		active?:          #Active
		baseImage?:       string
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		creationTime?:    string
		downloadUrl?:     string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		exposedPorts?: [...string]
		extraProperties?: #Properties
		format?:          #."Format-4"
		imageNames?: [...string]
		labels?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		registries?: [...#."Registry-2"]
		repository?:     #JibRepository
		skipPublishing?: bool
		skipTemplates?: [...string]
		specs?: matchN(2, [#JibSpecMap, null | {
			[string]: #JibSpec
		}]) & (null | {
			...
		})
		templateDirectory?: string
		user?:              string
		version?:           string
		volumes?: [...string]
		workingDirectory?: string
	})

	#JibRepository: close({
		active?:              #Active
		branch?:              string
		branchPush?:          string
		commitMessage?:       string
		extraProperties?:     #Properties
		name?:                string
		owner?:               string
		tagName?:             string
		token?:               string
		username?:            string
		versionedSubfolders?: bool
	})

	#JibSpec: close({
		active?:       #Active
		artifact?:     #Artifact
		baseImage?:    string
		creationTime?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		exposedPorts?: [...string]
		extraProperties?: #Properties
		format?:          #."Format-4"
		imageNames?: [...string]
		labels?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		matchers?: #Properties
		name?:     string
		registries?: [...#."Registry-2"]
		skipTemplates?: [...string]
		templateDirectory?: string
		user?:              string
		volumes?: [...string]
		workingDirectory?: string
	})

	#JibSpecMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #JibSpec}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #JibSpec}
	}

	#JlinkAssembler: close({
		active?: #Active
		additionalModuleNames?: [...string]
		applyDefaultMatrix?: bool
		archiveFormat?:      #."Format-1"
		args?: [...string]
		artifacts?: [...#Artifact]
		copyJars?:        bool
		executable?:      string
		exported?:        bool
		extraProperties?: #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		imageName?:          string
		imageNameTransform?: string
		jars?: [...#Glob]
		java?:        #."Java-2"
		javaArchive?: #JavaArchive
		jdeps?:       #Jdeps
		jdk?:         #Artifact
		mainJar?:     #Artifact
		matrix?:      #Matrix
		moduleNames?: [...string]
		options?:  #ArchiveOptions
		platform?: #Platform
		skipTemplates?: [...string]
		stereotype?:       #Stereotype
		swid?:             #SwidTag
		targetJdkPattern?: #Artifact
		targetJdks?: [...#Artifact]
		templateDirectory?: string
	})

	#JlinkAssemblerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #JlinkAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #JlinkAssembler}
	}

	#JpackageAssembler: close({
		active?:             #Active
		applicationPackage?: #ApplicationPackage
		artifacts?: [...#Artifact]
		attachPlatform?:  bool
		executable?:      string
		exported?:        bool
		extraProperties?: #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		jars?: [...#Glob]
		java?:     #."Java-2"
		jlink?:    string
		launcher?: #Launcher
		linux?:    #Linux
		mainJar?:  #Artifact
		osx?:      #Osx
		platform?: #Platform
		runtimeImages?: [...#Artifact]
		skipTemplates?: [...string]
		stereotype?:        #Stereotype
		swid?:              #SwidTag
		templateDirectory?: string
		verbose?:           bool
		windows?:           #Windows
	})

	#JpackageAssemblerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #JpackageAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #JpackageAssembler}
	}

	#JvmOptions: close({
		linux?: [...string]
		osx?: [...string]
		universal?: [...string]
		unix?: [...string]
		windows?: [...string]
	})

	#Label: close({
		color?:       string
		description?: string
		name?:        string
	})

	#Labeler: close({
		body?:        string
		contributor?: string
		label?:       string
		order?:       int
		title?:       string
	})

	#Languages: close({
		java?: #."Java-2"
	})

	#Launcher: close({
		arguments?: [...string]
		javaOptions?: [...string]
		launchers?: [...string]
	})

	#LinkedinAnnouncer: close({
		accessToken?:     string
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		owner?:           string
		readTimeout?:     int
		subject?:         string
	})

	#Links: close({
		bugTracker?:    string
		contact?:       string
		contribute?:    string
		documentation?: string
		donation?:      string
		faq?:           string
		help?:          string
		homepage?:      string
		license?:       string
		translate?:     string
		vcsBrowser?:    string
	})

	#Linux: close({
		appCategory?:       string
		appName?:           string
		appRelease?:        string
		icon?:              string
		installDir?:        string
		jdk?:               #Artifact
		launcherAsService?: bool
		license?:           string
		maintainer?:        string
		menuGroup?:         string
		packageDeps?: [...string]
		packageName?: string
		platform?:    string
		resourceDir?: string
		shortcut?:    bool
		types?: [...string]
		validTypes?: [...string]
	})

	#LinuxArm: close({
		args?: [...string]
		platform?: string
	})

	#LinuxX86: close({
		args?: [...string]
		platform?: string
	})

	#MacosArm: close({
		args?: [...string]
		platform?: string
	})

	#MacosX86: close({
		args?: [...string]
		platform?: string
	})

	#MacportsPackager: close({
		active?: #Active
		categories?: [...string]
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		maintainers?: [...string]
		packageName?:    string
		repository?:     #MacportsRepository
		revision?:       int
		skipPublishing?: bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#MacportsRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#MakeLatest: "FALSE" | "TRUE" | "LEGACY"

	#MastodonAnnouncer: close({
		accessToken?:     string
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		host?:            string
		readTimeout?:     int
		status?:          string
		statusTemplate?:  string
		statuses?: [...string]
	})

	#Matrix: close({
		rows?: [...matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})]
		vars?: matchN(2, [#."Map(String,List(String))", null | {
			[string]: [...string]
		}]) & (null | {
			...
		})
	})

	#MattermostAnnouncer: close({
		active?:            #Active
		connectTimeout?:    int
		extraProperties?:   #Properties
		message?:           string
		messageTemplate?:   string
		readTimeout?:       int
		structuredMessage?: bool
		webhook?:           string
	})

	#Maven: close({
		active?: #Active
		artifactory?: matchN(2, [#ArtifactoryMavenDeployerMap, null | {
			[string]: #ArtifactoryMavenDeployer
		}]) & (null | {
			...
		})
		azure?: matchN(2, [#AzureMavenDeployerMap, null | {
			[string]: #AzureMavenDeployer
		}]) & (null | {
			...
		})
		forgejo?: matchN(2, [#ForgejoMavenDeployerMap, null | {
			[string]: #ForgejoMavenDeployer
		}]) & (null | {
			...
		})
		gitea?: matchN(2, [#GiteaMavenDeployerMap, null | {
			[string]: #GiteaMavenDeployer
		}]) & (null | {
			...
		})
		github?: matchN(2, [#GithubMavenDeployerMap, null | {
			[string]: #GithubMavenDeployer
		}]) & (null | {
			...
		})
		gitlab?: matchN(2, [#GitlabMavenDeployerMap, null | {
			[string]: #GitlabMavenDeployer
		}]) & (null | {
			...
		})
		mavenCentral?: matchN(2, [#MavenCentralMavenDeployerMap, null | {
			[string]: #MavenCentralMavenDeployer
		}]) & (null | {
			...
		})
		nexus2?: matchN(2, [#Nexus2MavenDeployerMap, null | {
			[string]: #Nexus2MavenDeployer
		}]) & (null | {
			...
		})
		nexus3?: matchN(2, [#Nexus3MavenDeployerMap, null | {
			[string]: #Nexus3MavenDeployer
		}]) & (null | {
			...
		})
		pomchecker?: #Pomchecker
	})

	#MavenCentralMavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		deploymentId?:      string
		extraProperties?:   #Properties
		javadocJar?:        bool
		maxRetries?:        int
		namespace?:         string
		password?:          string
		readTimeout?:       int
		retryDelay?:        int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stage?:             #."Stage-1"
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
		verifyUrl?: string
	})

	#MavenCentralMavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #MavenCentralMavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #MavenCentralMavenDeployer}
	}

	#Method: "PUT" | "POST"

	#Milestone: close({
		close?: bool
		name?:  string
	})

	#MimeType: "TEXT" | "HTML"

	#NamedCommandHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#CommandHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#CommandHook]
		matrix?: #Matrix
		name?:   string
		success?: [...#CommandHook]
	})

	#NamedCommandHooksMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #NamedCommandHooks}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #NamedCommandHooks}
	}

	#NamedJbangHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#JbangHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#JbangHook]
		matrix?: #Matrix
		name?:   string
		script?: string
		success?: [...#JbangHook]
		version?: string
	})

	#NamedJbangHooksMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #NamedJbangHooks}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #NamedJbangHooks}
	}

	#NamedScriptHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#ScriptHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#ScriptHook]
		matrix?: #Matrix
		name?:   string
		success?: [...#ScriptHook]
	})

	#NamedScriptHooksMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #NamedScriptHooks}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #NamedScriptHooks}
	}

	#NativeImageAssembler: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		archiving?:          #Archiving
		args?: [...string]
		artifacts?: [...#Artifact]
		components?: [...string]
		executable?:      string
		exported?:        bool
		extraProperties?: #Properties
		fileSets?: [...#FileSet]
		files?: [...#Glob]
		graal?:           #Artifact
		graalJdkPattern?: #Artifact
		graalJdks?: [...#Artifact]
		imageName?:          string
		imageNameTransform?: string
		jars?: [...#Glob]
		java?:     #."Java-2"
		linuxArm?: #LinuxArm
		linuxX86?: #LinuxX86
		macosArm?: #MacosArm
		macosX86?: #MacosX86
		mainJar?:  #Artifact
		matrix?:   #Matrix
		options?:  #ArchiveOptions
		platform?: #Platform
		skipTemplates?: [...string]
		stereotype?:        #Stereotype
		swid?:              #SwidTag
		templateDirectory?: string
		upx?:               #Upx
		windowsX86?:        #WindowsX86
	})

	#NativeImageAssemblerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #NativeImageAssembler}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #NativeImageAssembler}
	}

	#Nexus2MavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		closeRepository?:   bool
		connectTimeout?:    int
		endStage?:          #."Stage-2"
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		releaseRepository?: bool
		sign?:              bool
		snapshotSupported?: bool
		snapshotUrl?:       string
		sourceJar?:         bool
		stagingProfileId?:  string
		stagingRepositories?: [...string]
		stagingRepositoryId?:  string
		startStage?:           #."Stage-2"
		transitionDelay?:      int
		transitionMaxRetries?: int
		url?:                  string
		username?:             string
		verifyPom?:            bool
		verifyUrl?:            string
	})

	#Nexus2MavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #Nexus2MavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #Nexus2MavenDeployer}
	}

	#Nexus3MavenDeployer: close({
		active?:                 #Active
		applyMavenCentralRules?: bool
		artifactOverrides?: [...#ArtifactOverride]
		authorization?:     #Authorization
		checksums?:         bool
		connectTimeout?:    int
		extraProperties?:   #Properties
		javadocJar?:        bool
		password?:          string
		readTimeout?:       int
		sign?:              bool
		snapshotSupported?: bool
		sourceJar?:         bool
		stagingRepositories?: [...string]
		url?:       string
		username?:  string
		verifyPom?: bool
	})

	#Nexus3MavenDeployerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #Nexus3MavenDeployer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #Nexus3MavenDeployer}
	}

	#OpenCollectiveAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		host?:            string
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		slug?:            string
		title?:           string
		token?:           string
	})

	#Osx: close({
		appName?:              string
		icon?:                 string
		installDir?:           string
		jdk?:                  #Artifact
		launcherAsService?:    bool
		packageIdentifier?:    string
		packageName?:          string
		packageSigningPrefix?: string
		platform?:             string
		resourceDir?:          string
		sign?:                 bool
		signingKeyUsername?:   string
		signingKeychain?:      string
		types?: [...string]
		validTypes?: [...string]
	})

	#Pack: close({
		enabled?: bool
		name?:    string
	})

	#Package: close({
		identifier?: string
		name?:       string
		url?:        string
		version?:    string
	})

	#PackageDependency: close({
		minimumVersion?:    string
		packageIdentifier?: string
	})

	#Packagers: close({
		active?:     #Active
		appImage?:   #AppImagePackager
		asdf?:       #AsdfPackager
		brew?:       #BrewPackager
		chocolatey?: #ChocolateyPackager
		docker?:     #DockerPackager
		flatpak?:    #FlatpakPackager
		gofish?:     #GofishPackager
		jbang?:      #JbangPackager
		jib?:        #JibPackager
		macports?:   #MacportsPackager
		scoop?:      #ScoopPackager
		sdkman?:     #SdkmanPackager
		snap?:       #SnapPackager
		spec?:       #SpecPackager
		winget?:     #WingetPackager
	})

	#Platform: close({
		replacements?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
	})

	#Plug: close({
		attributes?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		name?: string
		reads?: [...string]
		writes?: [...string]
	})

	#Pomchecker: close({
		failOnError?:   bool
		failOnWarning?: bool
		strict?:        bool
		version?:       string
	})

	#Prerelease: close({
		enabled?: bool
		pattern?: string
	})

	#Priority: "REQUIRED" | "IMPORTANT" | "STANDARD" | "OPTIONAL"

	#Project: close({
		authors?: [...string]
		copyright?:       string
		description?:     string
		extraProperties?: #Properties
		icons?: [...#Icon]
		inceptionYear?:   string
		languages?:       #Languages
		license?:         string
		links?:           #Links
		longDescription?: string
		maintainers?: [...string]
		name?: string
		screenshots?: [...#Screenshot]
		snapshot?:   #Snapshot
		stereotype?: #Stereotype
		tags?: [...string]
		vendor?:         string
		version?:        string
		versionPattern?: #VersionPattern
	})

	#Properties: [string]: string

	#Provider: close({
		properties?: #Properties
		type?:       string
	})

	#Publisher: close({
		name?:       string
		supportUrl?: string
		url?:        string
	})

	#Release: close({
		codeberg?: #CodebergReleaser
		forgejo?:  #ForgejoReleaser
		generic?:  #GenericGitReleaser
		gitea?:    #GiteaReleaser
		github?:   #GithubReleaser
		gitlab?:   #GitlabReleaser
	})

	#ReleaseNotes: close({
		configurationFile?: string
		enabled?:           bool
	})

	#Replacer: close({
		replace?: string
		search?:  string
	})

	#Repository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Runtime: "FREEDESKTOP" | "GNOME" | "KDE" | "ELEMENTARY"

	#S3Uploader: close({
		accessKeyId?:     string
		active?:          #Active
		artifacts?:       bool
		bucket?:          string
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		downloadUrl?:     string
		endpoint?:        string
		extraProperties?: #Properties
		files?:           bool
		headers?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		path?:         string
		readTimeout?:  int
		region?:       string
		secretKey?:    string
		sessionToken?: string
		signatures?:   bool
	})

	#S3UploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #S3Uploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #S3Uploader}
	}

	#Sbom: close({
		active?:    #Active
		cyclonedx?: #CyclonedxSbomCataloger
		syft?:      #SyftSbomCataloger
	})

	#ScoopPackager: close({
		active?:          #Active
		autoupdateUrl?:   string
		checkverUrl?:     string
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		packageName?:     string
		repository?:      #ScoopRepository
		skipPublishing?:  bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#ScoopRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Scope: "USER" | "MACHINE"

	#ScpDownloader: close({
		active?: #Active
		assets?: [...#Asset]
		connectTimeout?:  int
		extraProperties?: #Properties
		fingerprint?:     string
		host?:            string
		knownHostsFile?:  string
		passphrase?:      string
		password?:        string
		port?:            int
		privateKey?:      string
		publicKey?:       string
		readTimeout?:     int
		username?:        string
	})

	#ScpDownloaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ScpDownloader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ScpDownloader}
	}

	#ScpUploader: close({
		active?:          #Active
		artifacts?:       bool
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		downloadUrl?:     string
		extraProperties?: #Properties
		files?:           bool
		fingerprint?:     string
		host?:            string
		knownHostsFile?:  string
		passphrase?:      string
		password?:        string
		path?:            string
		port?:            int
		privateKey?:      string
		publicKey?:       string
		readTimeout?:     int
		signatures?:      bool
		username?:        string
	})

	#ScpUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #ScpUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #ScpUploader}
	}

	#Screenshot: close({
		caption?:         string
		extraProperties?: #Properties
		height?:          int
		primary?:         bool
		type?:            #."Type-1"
		url?:             string
		width?:           int
	})

	#ScriptHook: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		condition?:          string
		continueOnError?:    bool
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		filter?: #Filter
		matrix?: #Matrix
		name?:   string
		platforms?: [...string]
		run?:     string
		shell?:   #Shell
		verbose?: bool
	})

	#ScriptHooks: close({
		active?:             #Active
		applyDefaultMatrix?: bool
		before?: [...#ScriptHook]
		condition?: string
		environment?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		failure?: [...#ScriptHook]
		groups?: matchN(2, [#NamedScriptHooksMap, null | {
			[string]: #NamedScriptHooks
		}]) & (null | {
			...
		})
		matrix?: #Matrix
		success?: [...#ScriptHook]
	})

	#SdkmanAnnouncer: close({
		active?:          #Active
		candidate?:       string
		command?:         #."Command-1"
		connectTimeout?:  int
		consumerKey?:     string
		consumerToken?:   string
		downloadUrl?:     string
		extraProperties?: #Properties
		readTimeout?:     int
		releaseNotesUrl?: string
	})

	#SdkmanPackager: close({
		active?:          #Active
		candidate?:       string
		command?:         #."Command-1"
		connectTimeout?:  int
		consumerKey?:     string
		consumerToken?:   string
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		readTimeout?:     int
		releaseNotesUrl?: string
		skipPublishing?:  bool
	})

	#Section: "ADMIN" | "CLI_MONO" | "COMM" | "DATABASE" | "DEBUG" | "DEVEL" | "DOC" | "EDITORS" | "EDUCATION" | "ELECTRONICS" | "EMBEDDED" | "FONTS" | "GAMES" | "GNOME" | "GNU_R" | "GNUSTEP" | "GRAPHICS" | "HAMRADIO" | "HASKELL" | "HTTPD" | "INTERPRETERS" | "INTROSPECTION" | "JAVA" | "JAVASCRIPT" | "KDE" | "KERNEL" | "LIBDEVEL" | "LIBS" | "LISP" | "LOCALIZATION" | "MAIL" | "MATH" | "METAPACKAGES" | "MISC" | "NET" | "NEWS" | "OCAML" | "OLDLIBS" | "OTHEROSFS" | "PERL" | "PHP" | "PYTHON" | "RUBY" | "RUST" | "SCIENCE" | "SHELLS" | "SOUND" | "TASKS" | "TEX" | "TEXT" | "UTILS" | "VCS" | "VIDEO" | "WEB" | "X11" | "XFCE" | "ZOPE"

	#SftpDownloader: close({
		active?: #Active
		assets?: [...#Asset]
		connectTimeout?:  int
		extraProperties?: #Properties
		fingerprint?:     string
		host?:            string
		knownHostsFile?:  string
		passphrase?:      string
		password?:        string
		port?:            int
		privateKey?:      string
		publicKey?:       string
		readTimeout?:     int
		username?:        string
	})

	#SftpDownloaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #SftpDownloader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #SftpDownloader}
	}

	#SftpUploader: close({
		active?:          #Active
		artifacts?:       bool
		catalogs?:        bool
		checksums?:       bool
		connectTimeout?:  int
		downloadUrl?:     string
		extraProperties?: #Properties
		files?:           bool
		fingerprint?:     string
		host?:            string
		knownHostsFile?:  string
		passphrase?:      string
		password?:        string
		path?:            string
		port?:            int
		privateKey?:      string
		publicKey?:       string
		readTimeout?:     int
		signatures?:      bool
		username?:        string
	})

	#SftpUploaderMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #SftpUploader}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #SftpUploader}
	}

	#Shell: "BASH" | "SH" | "CMD" | "PWSH" | "POWERSHELL"

	#Signing: close({
		active?:     #Active
		armored?:    bool
		artifacts?:  bool
		catalogs?:   bool
		checksums?:  bool
		command?:    #."Command-2"
		cosign?:     #Cosign
		files?:      bool
		mode?:       #."Mode-2"
		passphrase?: string
		publicKey?:  string
		secretKey?:  string
		verify?:     bool
	})

	#SlackAnnouncer: close({
		active?:  #Active
		channel?: string
		channels?: [...string]
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		token?:           string
		webhook?:         string
	})

	#Slot: close({
		attributes?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		name?: string
		reads?: [...string]
		writes?: [...string]
	})

	#SlsaCataloger: close({
		active?:          #Active
		artifacts?:       bool
		attestationName?: string
		deployables?:     bool
		excludes?: [...string]
		extraProperties?: #Properties
		files?:           bool
		includes?: [...string]
	})

	#SmtpAnnouncer: close({
		active?:          #Active
		auth?:            bool
		bcc?:             string
		cc?:              string
		connectTimeout?:  int
		extraProperties?: #Properties
		from?:            string
		host?:            string
		message?:         string
		messageTemplate?: string
		mimeType?:        #MimeType
		password?:        string
		port?:            int
		properties?: matchN(2, [#StringProperties, null | {
			[string]: string
		}]) & (null | {
			...
		})
		readTimeout?: int
		subject?:     string
		to?:          string
		transport?:   #Transport
		username?:    string
	})

	#SnapPackager: close({
		active?: #Active
		architectures?: [...#Architecture]
		base?:            string
		commitAuthor?:    #CommitAuthor
		confinement?:     string
		continueOnError?: bool
		downloadUrl?:     string
		exportedLogin?:   string
		extraProperties?: #Properties
		grade?:           string
		localPlugs?: [...string]
		localSlots?: [...string]
		packageName?: string
		plugs?: [...#Plug]
		remoteBuild?:    bool
		repository?:     #SnapRepository
		skipPublishing?: bool
		skipTemplates?: [...string]
		slots?: [...#Slot]
		templateDirectory?: string
	})

	#SnapRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Snapshot: close({
		fullChangelog?: bool
		label?:         string
		pattern?:       string
	})

	#Sort: "ASC" | "DESC"

	#SpecPackager: close({
		active?:          #Active
		commitAuthor?:    #CommitAuthor
		continueOnError?: bool
		downloadUrl?:     string
		extraProperties?: #Properties
		packageName?:     string
		release?:         string
		repository?:      #SpecRepository
		requires?: [...string]
		skipPublishing?: bool
		skipTemplates?: [...string]
		templateDirectory?: string
	})

	#SpecRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#Stereotype: "NONE" | "CLI" | "DESKTOP" | "WEB" | "MOBILE"

	#StringProperties: [string]: string

	#SwidTag: close({
		active?: #Active
		corpus?: bool
		entities?: [...#Entity]
		lang?:       string
		name?:       string
		patch?:      bool
		path?:       string
		tagId?:      string
		tagRef?:     string
		tagVersion?: int
	})

	#SwidTagMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #SwidTag}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #SwidTag}
	}

	#SyftSbomCataloger: close({
		active?:          #Active
		distributions?:   bool
		extraProperties?: #Properties
		files?:           bool
		formats?: [...#."Format-3"]
		pack?:    #Pack
		version?: string
	})

	#TarMode: "GNU" | "POSIX" | "ERROR" | "TRUNCATE"

	#TeamsAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		messageTemplate?: string
		readTimeout?:     int
		webhook?:         string
	})

	#TelegramAnnouncer: close({
		active?:          #Active
		chatId?:          string
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		token?:           string
	})

	#Transport: "SMTP" | "SMTPS"

	#TwitterAnnouncer: close({
		accessToken?:       string
		accessTokenSecret?: string
		active?:            #Active
		connectTimeout?:    int
		consumerKey?:       string
		consumerSecret?:    string
		extraProperties?:   #Properties
		readTimeout?:       int
		status?:            string
		statusTemplate?:    string
		statuses?: [...string]
	})

	#Unpack: close({
		enabled?:       bool
		skipRootEntry?: bool
	})

	#Update: close({
		enabled?: bool
		sections?: [...#UpdateSection]
	})

	#UpdateSection: "TITLE" | "BODY" | "ASSETS"

	#UpgradeBehavior: "INSTALL" | "UNINSTALL_PREVIOUS"

	#Upload: close({
		active?: #Active
		artifactory?: matchN(2, [#ArtifactoryUploaderMap, null | {
			[string]: #ArtifactoryUploader
		}]) & (null | {
			...
		})
		forgejo?: matchN(2, [#ForgejoUploaderMap, null | {
			[string]: #ForgejoUploader
		}]) & (null | {
			...
		})
		ftp?: matchN(2, [#FtpUploaderMap, null | {
			[string]: #FtpUploader
		}]) & (null | {
			...
		})
		gitea?: matchN(2, [#GiteaUploaderMap, null | {
			[string]: #GiteaUploader
		}]) & (null | {
			...
		})
		gitlab?: matchN(2, [#GitlabUploaderMap, null | {
			[string]: #GitlabUploader
		}]) & (null | {
			...
		})
		http?: matchN(2, [#HttpUploaderMap, null | {
			[string]: #HttpUploader
		}]) & (null | {
			...
		})
		s3?: matchN(2, [#S3UploaderMap, null | {
			[string]: #S3Uploader
		}]) & (null | {
			...
		})
		scp?: matchN(2, [#ScpUploaderMap, null | {
			[string]: #ScpUploader
		}]) & (null | {
			...
		})
		sftp?: matchN(2, [#SftpUploaderMap, null | {
			[string]: #SftpUploader
		}]) & (null | {
			...
		})
	})

	#Upx: close({
		active?: #Active
		args?: [...string]
		version?: string
	})

	#VersionPattern: close({
		format?: string
		type?:   #."Type-3"
	})

	#WebhookAnnouncer: close({
		active?:            #Active
		connectTimeout?:    int
		extraProperties?:   #Properties
		message?:           string
		messageProperty?:   string
		messageTemplate?:   string
		readTimeout?:       int
		structuredMessage?: bool
		webhook?:           string
	})

	#WebhookAnnouncerMap: {
		{[=~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$"]: #WebhookAnnouncer}
		{[!~"^[a-zA-Z][a-zA-Z0-9-]*[a-zA-Z0-9]?$" & !~"^()$"]: #WebhookAnnouncer}
	}

	#WebhooksAnnouncer: close({
		active?:          #Active
		connectTimeout?:  int
		extraProperties?: #Properties
		readTimeout?:     int
		webhooks?: matchN(2, [#WebhookAnnouncerMap, null | {
			[string]: #WebhookAnnouncer
		}]) & (null | {
			...
		})
	})

	#Windows: close({
		appName?:           string
		console?:           bool
		dirChooser?:        bool
		helpUrl?:           string
		icon?:              string
		installDir?:        string
		jdk?:               #Artifact
		launcherAsService?: bool
		menu?:              bool
		menuGroup?:         string
		perUserInstall?:    bool
		platform?:          string
		resourceDir?:       string
		shortcut?:          bool
		shortcutPrompt?:    bool
		types?: [...string]
		updateUrl?:   string
		upgradeUuid?: string
		validTypes?: [...string]
	})

	#WindowsX86: close({
		args?: [...string]
		platform?: string
	})

	#WingetPackager: close({
		active?:           #Active
		author?:           string
		commitAuthor?:     #CommitAuthor
		continueOnError?:  bool
		defaultLocale?:    string
		downloadUrl?:      string
		extraProperties?:  #Properties
		installer?:        #Installer
		minimumOsVersion?: string
		moniker?:          string
		package?:          #Package
		productCode?:      string
		publisher?:        #Publisher
		repository?:       #WingetRepository
		skipPublishing?:   bool
		skipTemplates?: [...string]
		tags?: [...string]
		templateDirectory?: string
	})

	#WingetRepository: close({
		active?:          #Active
		branch?:          string
		branchPush?:      string
		commitMessage?:   string
		extraProperties?: #Properties
		name?:            string
		owner?:           string
		tagName?:         string
		token?:           string
		username?:        string
	})

	#ZulipAnnouncer: close({
		account?:         string
		active?:          #Active
		apiHost?:         string
		apiKey?:          string
		channel?:         string
		connectTimeout?:  int
		extraProperties?: #Properties
		message?:         string
		messageTemplate?: string
		readTimeout?:     int
		subject?:         string
	})
}
