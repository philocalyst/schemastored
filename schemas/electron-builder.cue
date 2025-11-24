// Configuration Options
package mypackage

#Electron_builder: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/electron-builder.json")
	close({
		// JSON Schema for this document.
		$schema?: null | string

		// The function (or path to file or module id) to be [run after
		// all artifacts are build](#afterAllArtifactBuild).
		afterAllArtifactBuild?: matchN(>=1, [_, null | string])

		// The function (or path to file or module id) to be [run after
		// pack](#afterpack) (but before pack into distributable format
		// and sign).
		afterPack?: matchN(>=1, [_, null | string])

		// The function (or path to file or module id) to be [run after
		// pack and sign](#aftersign) (but before pack into distributable
		// format).
		afterSign?: matchN(>=1, [_, null | string])
		apk?: matchN(>=1, [#LinuxTargetSpecificOptions, null])

		// The application id. Used as
		// [CFBundleIdentifier](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-102070)
		// for MacOS and as
		// [Application User Model
		// ID](https://msdn.microsoft.com/en-us/library/windows/desktop/dd378459(v=vs.85).aspx)
		// for Windows (NSIS target only, Squirrel.Windows not
		// supported). It is strongly recommended that an explicit ID is
		// set.
		appId?: null | string

		// AppImage options.
		appImage?: matchN(>=1, [#AppImageOptions, null])
		appx?: matchN(>=1, [#AppXOptions, null])

		// The function (or path to file or module id) to be run on
		// artifact build completed.
		artifactBuildCompleted?: matchN(>=1, [_, null | string])

		// The function (or path to file or module id) to be run on
		// artifact build start.
		artifactBuildStarted?: matchN(>=1, [_, null | string])

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName}-${version}.${ext}` (some target
		// can have other defaults, see corresponding options).
		artifactName?: null | string

		// Whether to package the application's source code into an
		// archive, using [Electron's archive
		// format](http://electron.atom.io/docs/tutorial/application-packaging/).
		//
		// Node modules, that must be unpacked, will be detected
		// automatically, you don't need to explicitly set
		// [asarUnpack](#configuration-asarUnpack) - please file an issue
		// if this doesn't work.
		asar?: matchN(>=1, [#AsarOptions, null | bool])

		// A [glob patterns](/file-patterns) relative to the [app
		// directory](#MetadataDirectories-app), which specifies which
		// files to unpack when creating the
		// [asar](http://electron.atom.io/docs/tutorial/application-packaging/)
		// archive.
		asarUnpack?: matchN(>=1, [[...string], null | string])

		// The function (or path to file or module id) to be run before
		// dependencies are installed or rebuilt. Works when `npmRebuild`
		// is set to `true`. Resolving to `false` will skip dependencies
		// install or rebuild.
		//
		// If provided and `node_modules` are missing, it will not invoke
		// production dependencies check.
		beforeBuild?: matchN(>=1, [_, null | string])

		// Whether to build the application native dependencies from
		// source.
		buildDependenciesFromSource?: bool

		// The build version. Maps to the `CFBundleVersion` on macOS, and
		// `FileVersion` metadata property on Windows. Defaults to the
		// `version`.
		// If `TRAVIS_BUILD_NUMBER` or `APPVEYOR_BUILD_NUMBER` or
		// `CIRCLE_BUILD_NUM` or `BUILD_NUMBER` or `bamboo.buildNumber`
		// env defined, it will be used as a build version
		// (`version.build_number`).
		buildVersion?: null | string

		// The compression level. If you want to rapidly test build,
		// `store` can reduce build time significantly. `maximum` doesn't
		// lead to noticeable size difference, but increase build time.
		compression?: matchN(>=1, ["maximum" | "normal" | "store", null])

		// The human-readable copyright line for the app.
		copyright?:      null | string
		cscKeyPassword?: null | string
		cscLink?:        null | string

		// Debian package options.
		deb?: matchN(>=1, [#DebOptions, null])

		// Whether to infer update channel from application version
		// pre-release components. e.g. if version `0.12.1-alpha.1`,
		// channel will be set to `alpha`. Otherwise to `latest`.
		detectUpdateChannel?: bool
		directories?: matchN(>=1, [#MetadataDirectories, null])

		// macOS DMG options.
		dmg?: matchN(>=1, [#DmgOptions, null])

		// Whether to use
		// [electron-compile](http://github.com/electron/electron-compile)
		// to compile app. Defaults to `true` if `electron-compile` in
		// the dependencies. And `false` if in the `devDependencies` or
		// doesn't specified.
		electronCompile?: bool

		// The path to custom Electron build (e.g. `~/electron/out/R`).
		electronDist?:     string
		electronDownload?: #ElectronDownloadOptions

		// The [electron-updater
		// compatibility](/auto-update#compatibility) semver range.
		electronUpdaterCompatibility?: null | string

		// The version of electron you are packaging for. Defaults to
		// version of `electron`, `electron-prebuilt` or
		// `electron-prebuilt-compile` dependency.
		electronVersion?: null | string

		// The name of a built-in configuration preset or path to config
		// file (relative to project dir). Currently, only `react-cra` is
		// supported.
		//
		// If `react-scripts` in the app dependencies, `react-cra` will be
		// set automatically. Set to `null` to disable automatic
		// detection.
		extends?: null | string
		extraFiles?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Inject properties to `package.json`.
		extraMetadata?: _
		extraResources?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// The file associations.
		fileAssociations?: matchN(>=1, [#FileAssociation, [...#FileAssociation]])
		files?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Whether to fail if app will be not code signed.
		forceCodeSigning?: bool

		// The framework name. One of `electron`, `proton-native`,
		// `libui`. Defaults to `electron`.
		framework?: null | string
		freebsd?: matchN(>=1, [#LinuxTargetSpecificOptions, null])

		// Please see [Building and Releasing using
		// Channels](https://github.com/electron-userland/electron-builder/issues/1182#issuecomment-324947139).
		generateUpdatesFilesForAllChannels?: bool
		icon?:                               null | string

		// Whether to include PDB files.
		includePdb?: bool

		// *libui-based frameworks only* The version of LaunchUI you are
		// packaging for. Applicable for Windows only. Defaults to
		// version suitable for used framework version.
		launchUiVersion?: null | bool | string

		// Options related to how build Linux targets.
		linux?: matchN(>=1, [#LinuxConfiguration, null])

		// Options related to how build macOS targets.
		mac?: matchN(>=1, [#MacConfiguration, null])

		// MAS (Mac Application Store) options.
		mas?: matchN(>=1, [#MasConfiguration, null])
		msi?: matchN(>=1, [#MsiOptions, null])

		// The version of muon you are packaging for.
		muonVersion?: null | string

		// Whether to execute `node-gyp rebuild` before starting to
		// package the app.
		//
		// Don't
		// [use](https://github.com/electron-userland/electron-builder/issues/683#issuecomment-241214075)
		// [npm](http://electron.atom.io/docs/tutorial/using-native-node-modules/#using-npm)
		// (neither `.npmrc`) for configuring electron headers. Use
		// `electron-builder node-gyp-rebuild` instead.
		nodeGypRebuild?: bool

		// *libui-based frameworks only* The version of NodeJS you are
		// packaging for.
		// You can set it to `current` to set the Node.js version that you
		// use to run.
		nodeVersion?: null | string

		// Additional command line arguments to use when installing app
		// native deps.
		npmArgs?: matchN(>=1, [[...string], null | string])

		// Whether to [rebuild](https://docs.npmjs.com/cli/rebuild) native
		// dependencies before starting to package the app.
		npmRebuild?:             bool
		npmSkipBuildFromSource?: bool
		nsis?: matchN(>=1, [#NsisOptions, null])
		nsisWeb?: matchN(>=1, [#NsisWebOptions, null])

		// The function (or path to file or module id) to be [run on each
		// node module](#onnodemodulefile) file.
		onNodeModuleFile?: matchN(>=1, [_, null | string])
		p5p?: matchN(>=1, [#LinuxTargetSpecificOptions, null])
		pacman?: matchN(>=1, [#LinuxTargetSpecificOptions, null])

		// macOS PKG options.
		pkg?: matchN(>=1, [#PkgOptions, null])
		portable?: matchN(>=1, [#PortableOptions, null])

		// As [name](#Metadata-name), but allows you to specify a product
		// name for your executable which contains spaces and other
		// special characters not allowed in the [name
		// property](https://docs.npmjs.com/files/package.json#name).
		productName?: null | string

		// The URL protocol schemes.
		protocols?: matchN(>=1, [#Protocol, [...#Protocol]])
		protonNodeVersion?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// Whether to fail if the application is not signed (to prevent
		// unsigned app if code signing configuration is not correct).
		readonly?:    bool
		releaseInfo?: #ReleaseInfo

		// Whether to build using Electron Build Service if target not
		// supported on current OS.
		remoteBuild?: bool

		// Whether to remove `scripts` field from `package.json` files.
		removePackageScripts?: bool
		rpm?: matchN(>=1, [#LinuxTargetSpecificOptions, null])

		// Snap options.
		snap?: matchN(>=1, [#SnapOptions, null])
		squirrelWindows?: matchN(>=1, [#SquirrelWindowsOptions, null])
		target?: matchN(>=1, [#TargetConfiguration, [...matchN(>=1, [#TargetConfiguration, string])], null | string])

		// Options related to how build Windows targets.
		win?: matchN(>=1, [#WindowsConfiguration, null])
	})

	// AppImageOptions
	#AppImageOptions: close({
		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The [application
		// category](https://specifications.freedesktop.org/menu-spec/latest/apa.html#main-category-registry).
		category?: null | string

		// As
		// [description](/configuration/configuration#Metadata-description)
		// from application package.json, but allows you to specify
		// different for Linux.
		description?: null | string

		// The [Desktop
		// file](https://developer.gnome.org/integration-guide/stable/desktop-files.html.en)
		// entries (name to value).
		desktop?: _

		// The path to EULA license file. Defaults to `license.txt` or
		// `eula.txt` (or uppercase variants). Only plain text is
		// supported.
		license?: null | string

		// The mime types in addition to specified in the file
		// associations. Use it if you don't want to register a new mime
		// type, but reuse existing.
		mimeTypes?: matchN(>=1, [[...string], null])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The [short
		// description](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Description).
		synopsis?: null | string

		// The system integration installation.
		systemIntegration?: "ask" | "doNotAsk"
	})

	// AppXOptions
	#AppXOptions: close({
		// Whether to add auto launch extension. Defaults to `true` if
		// [electron-winstore-auto-launch](https://github.com/felixrieseberg/electron-winstore-auto-launch)
		// in the dependencies.
		addAutoLaunchExtension?: bool

		// The application id. Defaults to `identityName`. Can't start
		// with numbers.
		applicationId?: string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The background color of the app tile. See [Visual
		// Elements](https://msdn.microsoft.com/en-us/library/windows/apps/br211471.aspx).
		backgroundColor?: null | string

		// A friendly name that can be displayed to users. Corresponds to
		// [Properties.DisplayName](https://msdn.microsoft.com/en-us/library/windows/apps/br211432.aspx).
		// Defaults to the application product name.
		displayName?:          null | string
		electronUpdaterAware?: bool

		// The name. Corresponds to
		// [Identity.Name](https://msdn.microsoft.com/en-us/library/windows/apps/br211441.aspx).
		// Defaults to the [application
		// name](/configuration/configuration#Metadata-name).
		identityName?: null | string

		// The list of [supported
		// languages](https://docs.microsoft.com/en-us/windows/uwp/globalizing/manage-language-and-region#specify-the-supported-languages-in-the-apps-manifest)
		// that will be listed in the Windows Store.
		// The first entry (index 0) will be the default language.
		// Defaults to en-US if omitted.
		languages?: matchN(>=1, [[...string], null | string])
		makeappxArgs?: matchN(>=1, [[...string], null])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The Windows Store publisher. Not used if AppX is build for
		// testing. See [AppX Package Code
		// Signing](#appx-package-code-signing) below.
		publisher?: null | string

		// A friendly name for the publisher that can be displayed to
		// users. Corresponds to
		// [Properties.PublisherDisplayName](https://msdn.microsoft.com/en-us/library/windows/apps/br211460.aspx).
		// Defaults to company name from the application metadata.
		publisherDisplayName?: null | string

		// Whether to overlay the app's name on top of tile images on the
		// Start screen. Defaults to `false`.
		// (https://docs.microsoft.com/en-us/uwp/schemas/appxpackage/uapmanifestschema/element-uap-shownameontiles)
		// in the dependencies.
		showNameOnTiles?: bool

		// Whether to set build number. See
		// https://github.com/electron-userland/electron-builder/issues/3875
		setBuildNumber?: bool
	})

	// AsarOptions
	#AsarOptions: close({
		// Allows external asar files.
		externalAllowed?: bool
		ordering?:        null | string

		// Whether to automatically unpack executables files.
		smartUnpack?: bool
	})

	// BintrayOptions
	//
	// [Bintray](https://bintray.com/) options. Requires an API key.
	// An API key can be obtained from the user
	// [profile](https://bintray.com/profile/edit) page ("Edit Your
	// Profile" -> API Key).
	// Define `BT_TOKEN` environment variable.
	#BintrayOptions: close({
		// The Bintray component (Debian only).
		component?: null | string

		// The Bintray distribution (Debian only).
		distribution?: null | string

		// The owner.
		owner?: null | string

		// The Bintray package name.
		package?: null | string

		// The provider. Must be `bintray`.
		provider!: "bintray"

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])

		// The Bintray repository name.
		repo?:                null | string
		token?:               null | string
		updaterCacheDirName?: null | string

		// The Bintray user account. Used in cases where the owner is an
		// organization.
		user?: null | string
	})

	// CustomPublishOptions
	#CustomPublishOptions: {
		provider!: #PublishProvider

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])
		updaterCacheDirName?: null | string
		{[!~"^(provider|publishAutoUpdate|publisherName|updaterCacheDirName)$"]: _}
	}

	// DebOptions
	#DebOptions: close({
		afterInstall?: null | string
		afterRemove?:  null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The [application
		// category](https://specifications.freedesktop.org/menu-spec/latest/apa.html#main-category-registry).
		category?: null | string

		// The compression type.
		compression?: matchN(>=1, ["bzip2" | "gz" | "xz", null])

		// Package dependencies. Defaults to `["gconf2", "gconf-service",
		// "libnotify4", "libappindicator1", "libxtst6", "libnss3"]`.
		depends?: matchN(>=1, [[...string], null])

		// As
		// [description](/configuration/configuration#Metadata-description)
		// from application package.json, but allows you to specify
		// different for Linux.
		description?: null | string

		// The [Desktop
		// file](https://developer.gnome.org/integration-guide/stable/desktop-files.html.en)
		// entries (name to value).
		desktop?: _

		// *Advanced only* The
		// [fpm](https://github.com/jordansissel/fpm/wiki#usage) options.
		//
		// Example: `["--before-install=build/deb-preinstall.sh",
		// "--after-upgrade=build/deb-postinstall.sh"]`
		fpm?: matchN(>=1, [[...string], null])
		icon?:       string
		maintainer?: null | string

		// The mime types in addition to specified in the file
		// associations. Use it if you don't want to register a new mime
		// type, but reuse existing.
		mimeTypes?: matchN(>=1, [[...string], null])

		// The [package
		// category](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Section).
		packageCategory?: null | string

		// The
		// [Priority](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Priority)
		// attribute.
		priority?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The [short
		// description](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Description).
		synopsis?: null | string
		vendor?:   null | string
	})

	// DmgContent
	#DmgContent: close({
		// The name of the file within the DMG. Defaults to basename of
		// `path`.
		name?: string

		// The path of the file within the DMG.
		path?: string
		type?: "dir" | "file" | "link"
		x!:    number
		y!:    number
	})

	// DmgOptions
	#DmgOptions: close({
		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The path to background image (default: `build/background.tiff`
		// or `build/background.png` if exists). The resolution of this
		// file determines the resolution of the installer window.
		// If background is not specified, use `window.size`. Default
		// locations expected background size to be 540x380.
		background?: null | string

		// The background color (accepts css colors). Defaults to
		// `#ffffff` (white) if no background image.
		backgroundColor?: null | string

		// The content — to customize icon locations.
		contents?: [...#DmgContent]

		// The disk image format. `ULFO` (lzfse-compressed image (OS X
		// 10.11+ only)).
		format?: "UDBZ" | "UDCO" | "UDRO" | "UDRW" | "UDZO" | "ULFO"

		// The path to DMG icon (volume icon), which will be shown when
		// mounted, relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to the application icon (`build/icon.icns`).
		icon?: null | string

		// The size of all the icons inside the DMG.
		iconSize?: null | number

		// The size of all the icon texts inside the DMG.
		iconTextSize?: null | number

		// Whether to create internet-enabled disk image (when it is
		// downloaded using a browser it will automatically decompress
		// the image, put the application on the desktop, unmount and
		// remove the disk image file).
		internetEnabled?: bool
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The title of the produced DMG, which will be shown when mounted
		// (volume name).
		//
		// Macro `${productName}`, `${version}` and `${name}` are
		// supported.
		title?:  null | string
		window?: #DmgWindow
	})

	// DmgWindow
	#DmgWindow: close({
		// The height. Defaults to background image height or 380.
		height?: number

		// The width. Defaults to background image width or 540.
		width?: number

		// The X position relative to left of the screen.
		x?: number

		// The Y position relative to top of the screen.
		y?: number
	})

	// ElectronDownloadOptions
	#ElectronDownloadOptions: close({
		arch?: string

		// The [cache
		// location](https://github.com/electron-userland/electron-download#cache-location).
		cache?:            null | string
		customDir?:        null | string
		customFilename?:   null | string
		isVerifyChecksum?: bool

		// The mirror.
		mirror?:    null | string
		platform?:  "darwin" | "linux" | "mas" | "win32"
		strictSSL?: bool
		version?:   string
	})

	// FileAssociation
	//
	// File associations.
	//
	// macOS (corresponds to
	// [CFBundleDocumentTypes](https://developer.apple.com/library/content/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-101685))
	// and NSIS only.
	//
	// On Windows works only if
	// [nsis.perMachine](https://electron.build/configuration/configuration#NsisOptions-perMachine)
	// is set to `true`.
	#FileAssociation: close({
		// *windows-only.* The description.
		description?: null | string

		// The extension (minus the leading period). e.g. `png`.
		ext!: matchN(>=1, [[...string], string])

		// The path to icon (`.icns` for MacOS and `.ico` for Windows),
		// relative to `build` (build resources directory). Defaults to
		// `${firstExt}.icns`/`${firstExt}.ico` (if several extensions
		// specified, first is used) or to application icon.
		//
		// Not supported on Linux, file issue if need (default icon will
		// be `x-office-document`).
		icon?: null | string

		// *macOS-only* Whether the document is distributed as a bundle.
		// If set to true, the bundle directory is treated as a file.
		// Corresponds to `LSTypeIsPackage`.
		isPackage?: bool

		// *linux-only.* The mime-type.
		mimeType?: null | string

		// The name. e.g. `PNG`. Defaults to `ext`.
		name?: null | string

		// *macOS-only* The app's role with respect to the type. The value
		// can be `Editor`, `Viewer`, `Shell`, or `None`. Corresponds to
		// `CFBundleTypeRole`.
		role?: string
	})

	// FileSet
	#FileSet: close({
		// The [glob patterns](/file-patterns).
		filter?: matchN(>=1, [[...string], string])

		// The source path relative to the project directory.
		from?: string

		// The destination path relative to the app's content directory
		// for `extraFiles` and the app's resource directory for
		// `extraResources`.
		to?: string
	})

	// GenericServerOptions
	//
	// Generic (any HTTP(S) server) options.
	// In all publish options [File
	// Macros](/file-patterns#file-macros) are supported.
	#GenericServerOptions: close({
		// The channel.
		channel?: null | string

		// The provider. Must be `generic`.
		provider!: "generic"

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])
		updaterCacheDirName?: null | string

		// The base url. e.g. `https://bucket_name.s3.amazonaws.com`.
		url!: string

		// Whether to use multiple range requests for differential update.
		// Defaults to `true` if `url` doesn't contain
		// `s3.amazonaws.com`.
		useMultipleRangeRequest?: bool
	})

	// GithubOptions
	//
	// [GitHub](https://help.github.com/articles/about-releases/)
	// options.
	//
	// GitHub [personal access
	// token](https://help.github.com/articles/creating-an-access-token-for-command-line-use/)
	// is required. You can generate by going to
	// [https://github.com/settings/tokens/new](https://github.com/settings/tokens/new).
	// The access token should have the repo scope/permission.
	// Define `GH_TOKEN` environment variable.
	#GithubOptions: close({
		// The host (including the port if need).
		host?: null | string

		// The owner.
		owner?: null | string

		// Whether to use private github auto-update provider if
		// `GH_TOKEN` environment variable is defined. See [Private
		// GitHub Update Repo](/auto-update#private-github-update-repo).
		private?: null | bool

		// The protocol. GitHub Publisher supports only `https`.
		protocol?: matchN(>=1, ["http" | "https", null])

		// The provider. Must be `github`.
		provider!: "github"

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])

		// The type of release. By default `draft` release will be
		// created.
		//
		// Also you can set release type using environment variable. If
		// `EP_DRAFT`is set to `true` — `draft`, if `EP_PRE_RELEASE`is
		// set to `true` — `prerelease`.
		releaseType?: matchN(>=1, ["draft" | "prerelease" | "release", null])

		// The repository name. [Detected
		// automatically](#github-repository-and-bintray-package).
		repo?: null | string

		// The access token to support auto-update from private github
		// repositories. Never specify it in the configuration files.
		// Only for
		// [setFeedURL](/auto-update#appupdatersetfeedurloptions).
		token?:               null | string
		updaterCacheDirName?: null | string

		// Whether to use `v`-prefixed tag name.
		vPrefixedTagName?: bool
	})

	// LinuxConfiguration
	#LinuxConfiguration: close({
		// The application id. Used as
		// [CFBundleIdentifier](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-102070)
		// for MacOS and as
		// [Application User Model
		// ID](https://msdn.microsoft.com/en-us/library/windows/desktop/dd378459(v=vs.85).aspx)
		// for Windows (NSIS target only, Squirrel.Windows not
		// supported). It is strongly recommended that an explicit ID is
		// set.
		appId?: null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName}-${version}.${ext}` (some target
		// can have other defaults, see corresponding options).
		artifactName?: null | string

		// Whether to package the application's source code into an
		// archive, using [Electron's archive
		// format](http://electron.atom.io/docs/tutorial/application-packaging/).
		//
		// Node modules, that must be unpacked, will be detected
		// automatically, you don't need to explicitly set
		// [asarUnpack](#configuration-asarUnpack) - please file an issue
		// if this doesn't work.
		asar?: matchN(>=1, [#AsarOptions, null | bool])

		// A [glob patterns](/file-patterns) relative to the [app
		// directory](#MetadataDirectories-app), which specifies which
		// files to unpack when creating the
		// [asar](http://electron.atom.io/docs/tutorial/application-packaging/)
		// archive.
		asarUnpack?: matchN(>=1, [[...string], null | string])

		// The [application
		// category](https://specifications.freedesktop.org/menu-spec/latest/apa.html#main-category-registry).
		category?: null | string

		// The compression level. If you want to rapidly test build,
		// `store` can reduce build time significantly. `maximum` doesn't
		// lead to noticeable size difference, but increase build time.
		compression?: matchN(>=1, ["maximum" | "normal" | "store", null])
		cscKeyPassword?: null | string
		cscLink?:        null | string
		depends?: matchN(>=1, [[...string], null])

		// As
		// [description](/configuration/configuration#Metadata-description)
		// from application package.json, but allows you to specify
		// different for Linux.
		description?: null | string

		// The [Desktop
		// file](https://developer.gnome.org/integration-guide/stable/desktop-files.html.en)
		// entries (name to value).
		desktop?: _

		// Whether to infer update channel from application version
		// pre-release components. e.g. if version `0.12.1-alpha.1`,
		// channel will be set to `alpha`. Otherwise to `latest`.
		detectUpdateChannel?: bool

		// The [electron-updater
		// compatibility](/auto-update#compatibility) semver range.
		electronUpdaterCompatibility?: null | string

		// The executable name. Defaults to `productName`.
		// Cannot be specified per target, allowed only in the `linux`.
		executableName?: null | string
		extraFiles?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])
		extraResources?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// The file associations.
		fileAssociations?: matchN(>=1, [#FileAssociation, [...#FileAssociation]])
		files?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Whether to fail if app will be not code signed.
		forceCodeSigning?: bool

		// Please see [Building and Releasing using
		// Channels](https://github.com/electron-userland/electron-builder/issues/1182#issuecomment-324947139).
		generateUpdatesFilesForAllChannels?: bool

		// The path to icon set directory or one png file, relative to the
		// [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory. The icon filename must contain
		// the size (e.g. 32x32.png) of the icon.
		// By default will be generated automatically based on the macOS
		// icns file.
		icon?: string

		// The maintainer. Defaults to
		// [author](/configuration/configuration#Metadata-author).
		maintainer?: null | string

		// The mime types in addition to specified in the file
		// associations. Use it if you don't want to register a new mime
		// type, but reuse existing.
		mimeTypes?: matchN(>=1, [[...string], null])

		// backward compatibility + to allow specify fpm-only category for
		// all possible fpm targets in one place
		packageCategory?: null | string

		// The URL protocol schemes.
		protocols?: matchN(>=1, [#Protocol, [...#Protocol]])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])
		releaseInfo?: #ReleaseInfo

		// The [short
		// description](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Description).
		synopsis?: null | string

		// Target package type: list of `AppImage`, `snap`, `deb`, `rpm`,
		// `freebsd`, `pacman`, `p5p`, `apk`, `7z`, `zip`, `tar.xz`,
		// `tar.lz`, `tar.gz`, `tar.bz2`, `dir`.
		//
		// electron-builder [docker image](/multi-platform-build#docker)
		// can be used to build Linux targets on any platform.
		//
		// Please [do not put an AppImage into another
		// archive](https://github.com/probonopd/AppImageKit/wiki/Creating-AppImages#common-mistake)
		// like a .zip or .tar.gz.
		target?: matchN(>=1, [#TargetConfiguration, [...matchN(>=1, [#TargetConfiguration, string])], null | string])

		// The vendor. Defaults to
		// [author](/configuration/configuration#Metadata-author).
		vendor?: null | string
	})

	// LinuxTargetSpecificOptions
	#LinuxTargetSpecificOptions: close({
		afterInstall?: null | string
		afterRemove?:  null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The [application
		// category](https://specifications.freedesktop.org/menu-spec/latest/apa.html#main-category-registry).
		category?: null | string

		// The compression type.
		compression?: matchN(>=1, ["bzip2" | "gz" | "xz", null])

		// Package dependencies.
		depends?: matchN(>=1, [[...string], null])

		// As
		// [description](/configuration/configuration#Metadata-description)
		// from application package.json, but allows you to specify
		// different for Linux.
		description?: null | string

		// The [Desktop
		// file](https://developer.gnome.org/integration-guide/stable/desktop-files.html.en)
		// entries (name to value).
		desktop?: _

		// *Advanced only* The
		// [fpm](https://github.com/jordansissel/fpm/wiki#usage) options.
		//
		// Example: `["--before-install=build/deb-preinstall.sh",
		// "--after-upgrade=build/deb-postinstall.sh"]`
		fpm?: matchN(>=1, [[...string], null])
		icon?:       string
		maintainer?: null | string

		// The mime types in addition to specified in the file
		// associations. Use it if you don't want to register a new mime
		// type, but reuse existing.
		mimeTypes?: matchN(>=1, [[...string], null])

		// The package category.
		packageCategory?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The [short
		// description](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Description).
		synopsis?: null | string
		vendor?:   null | string
	})

	// MacConfiguration
	#MacConfiguration: close({
		// The application id. Used as
		// [CFBundleIdentifier](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-102070)
		// for MacOS and as
		// [Application User Model
		// ID](https://msdn.microsoft.com/en-us/library/windows/desktop/dd378459(v=vs.85).aspx)
		// for Windows (NSIS target only, Squirrel.Windows not
		// supported). It is strongly recommended that an explicit ID is
		// set.
		appId?: null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName}-${version}.${ext}` (some target
		// can have other defaults, see corresponding options).
		artifactName?: null | string

		// Whether to package the application's source code into an
		// archive, using [Electron's archive
		// format](http://electron.atom.io/docs/tutorial/application-packaging/).
		//
		// Node modules, that must be unpacked, will be detected
		// automatically, you don't need to explicitly set
		// [asarUnpack](#configuration-asarUnpack) - please file an issue
		// if this doesn't work.
		asar?: matchN(>=1, [#AsarOptions, null | bool])

		// A [glob patterns](/file-patterns) relative to the [app
		// directory](#MetadataDirectories-app), which specifies which
		// files to unpack when creating the
		// [asar](http://electron.atom.io/docs/tutorial/application-packaging/)
		// archive.
		asarUnpack?: matchN(>=1, [[...string], null | string])

		// Paths of any extra binaries that need to be signed.
		binaries?: matchN(>=1, [[...string], null])

		// The `CFBundleShortVersionString`. Do not use it unless you need
		// to.
		bundleShortVersion?: null | string

		// The `CFBundleVersion`. Do not use it unless [you need
		// to](https://github.com/electron-userland/electron-builder/issues/565#issuecomment-230678643).
		bundleVersion?: null | string

		// The application category type, as shown in the Finder via *View
		// -> Arrange by Application Category* when viewing the
		// Applications directory.
		//
		// For example, `"category":
		// "public.app-category.developer-tools"` will set the
		// application category to *Developer Tools*.
		//
		// Valid values are listed in [Apple's
		// documentation](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/LaunchServicesKeys.html#//apple_ref/doc/uid/TP40009250-SW8).
		category?: null | string

		// The compression level. If you want to rapidly test build,
		// `store` can reduce build time significantly. `maximum` doesn't
		// lead to noticeable size difference, but increase build time.
		compression?: matchN(>=1, ["maximum" | "normal" | "store", null])
		cscInstallerKeyPassword?: null | string
		cscInstallerLink?:        null | string
		cscKeyPassword?:          null | string
		cscLink?:                 null | string

		// Whether a dark mode is supported. If your app does have a dark
		// mode, you can make your app follow the system-wide dark mode
		// setting.
		darkModeSupport?: bool

		// Whether your app has to be signed with hardened runtime.
		hardenedRuntime?: bool

		// Whether to let electron-osx-sign validate the signing or not.
		gatekeeperAssess?: bool

		// Whether to infer update channel from application version
		// pre-release components. e.g. if version `0.12.1-alpha.1`,
		// channel will be set to `alpha`. Otherwise to `latest`.
		detectUpdateChannel?: bool

		// The electron locales. By default Electron locales used as is.
		electronLanguages?: matchN(>=1, [[...string], string])

		// The [electron-updater
		// compatibility](/auto-update#compatibility) semver range.
		electronUpdaterCompatibility?: null | string

		// The path to entitlements file for signing the app.
		// `build/entitlements.mac.plist` will be used if exists (it is a
		// recommended way to set).
		// MAS entitlements is specified in the [mas](/configuration/mas).
		entitlements?: null | string

		// The path to child entitlements which inherit the security
		// settings for signing frameworks and bundles of a distribution.
		// `build/entitlements.mac.inherit.plist` will be used if exists
		// (it is a recommended way to set).
		// Otherwise
		// [default](https://github.com/electron-userland/electron-osx-sign/blob/master/default.entitlements.darwin.inherit.plist).
		//
		// This option only applies when signing with `entitlements`
		// provided.
		entitlementsInherit?: null | string

		// The extra entries for `Info.plist`.
		extendInfo?: _

		// Extra files to put in archive. Not applicable for `tar.*`.
		extraDistFiles?: matchN(>=1, [[...string], null | string])
		extraFiles?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])
		extraResources?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// The file associations.
		fileAssociations?: matchN(>=1, [#FileAssociation, [...#FileAssociation]])
		files?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Whether to fail if app will be not code signed.
		forceCodeSigning?: bool

		// Please see [Building and Releasing using
		// Channels](https://github.com/electron-userland/electron-builder/issues/1182#issuecomment-324947139).
		generateUpdatesFilesForAllChannels?: bool

		// The bundle identifier to use in the application helper's plist.
		helperBundleId?: null | string

		// The path to application icon.
		icon?: null | string

		// The name of certificate to use when signing. Consider using
		// environment variables [CSC_LINK or CSC_NAME](/code-signing)
		// instead of specifying this option.
		// MAS installer identity is specified in the
		// [mas](/configuration/mas).
		identity?: null | string

		// The minimum version of macOS required for the app to run.
		// Corresponds to `LSMinimumSystemVersion`.
		minimumSystemVersion?: null | string

		// The URL protocol schemes.
		protocols?: matchN(>=1, [#Protocol, [...#Protocol]])

		// The path to the provisioning profile to use when signing,
		// absolute or relative to the app root.
		provisioningProfile?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])
		releaseInfo?: #ReleaseInfo

		// Path of [requirements
		// file](https://developer.apple.com/library/mac/documentation/Security/Conceptual/CodeSigningGuide/RequirementLang/RequirementLang.html)
		// used in signing. Not applicable for MAS.
		requirements?: null | string

		// The target package type: list of `default`, `dmg`, `mas`,
		// `mas-dev`, `pkg`, `7z`, `zip`, `tar.xz`, `tar.lz`, `tar.gz`,
		// `tar.bz2`, `dir`. Defaults to `default` (dmg and zip for
		// Squirrel.Mac).
		target?: matchN(>=1, [#TargetConfiguration, [...matchN(>=1, [#TargetConfiguration, "7z" | "default" | "dir" | "dmg" | "mas" | "mas-dev" | "pkg" | "tar.bz2" | "tar.gz" | "tar.lz" | "tar.xz" | "zip"])], "7z" | "default" | "dir" | "dmg" | "mas" | "mas-dev" | "pkg" | "tar.bz2" | "tar.gz" | "tar.lz" | "tar.xz" | "zip", null])

		// Whether to sign app for development or for distribution.
		type?: matchN(>=1, ["development" | "distribution", null])
	})

	// MasConfiguration
	#MasConfiguration: close({
		// The application id. Used as
		// [CFBundleIdentifier](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-102070)
		// for MacOS and as
		// [Application User Model
		// ID](https://msdn.microsoft.com/en-us/library/windows/desktop/dd378459(v=vs.85).aspx)
		// for Windows (NSIS target only, Squirrel.Windows not
		// supported). It is strongly recommended that an explicit ID is
		// set.
		appId?: null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName}-${version}.${ext}` (some target
		// can have other defaults, see corresponding options).
		artifactName?: null | string

		// Whether to package the application's source code into an
		// archive, using [Electron's archive
		// format](http://electron.atom.io/docs/tutorial/application-packaging/).
		//
		// Node modules, that must be unpacked, will be detected
		// automatically, you don't need to explicitly set
		// [asarUnpack](#configuration-asarUnpack) - please file an issue
		// if this doesn't work.
		asar?: matchN(>=1, [#AsarOptions, null | bool])

		// A [glob patterns](/file-patterns) relative to the [app
		// directory](#MetadataDirectories-app), which specifies which
		// files to unpack when creating the
		// [asar](http://electron.atom.io/docs/tutorial/application-packaging/)
		// archive.
		asarUnpack?: matchN(>=1, [[...string], null | string])

		// Paths of any extra binaries that need to be signed.
		binaries?: matchN(>=1, [[...string], null])

		// The `CFBundleShortVersionString`. Do not use it unless you need
		// to.
		bundleShortVersion?: null | string

		// The `CFBundleVersion`. Do not use it unless [you need
		// to](https://github.com/electron-userland/electron-builder/issues/565#issuecomment-230678643).
		bundleVersion?: null | string

		// The application category type, as shown in the Finder via *View
		// -> Arrange by Application Category* when viewing the
		// Applications directory.
		//
		// For example, `"category":
		// "public.app-category.developer-tools"` will set the
		// application category to *Developer Tools*.
		//
		// Valid values are listed in [Apple's
		// documentation](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/LaunchServicesKeys.html#//apple_ref/doc/uid/TP40009250-SW8).
		category?: null | string

		// The compression level. If you want to rapidly test build,
		// `store` can reduce build time significantly. `maximum` doesn't
		// lead to noticeable size difference, but increase build time.
		compression?: matchN(>=1, ["maximum" | "normal" | "store", null])
		cscInstallerKeyPassword?: null | string
		cscInstallerLink?:        null | string
		cscKeyPassword?:          null | string
		cscLink?:                 null | string

		// Whether a dark mode is supported. If your app does have a dark
		// mode, you can make your app follow the system-wide dark mode
		// setting.
		darkModeSupport?: bool

		// Whether your app has to be signed with hardened runtime.
		hardenedRuntime?: bool

		// Whether to infer update channel from application version
		// pre-release components. e.g. if version `0.12.1-alpha.1`,
		// channel will be set to `alpha`. Otherwise to `latest`.
		detectUpdateChannel?: bool

		// The electron locales. By default Electron locales used as is.
		electronLanguages?: matchN(>=1, [[...string], string])

		// The [electron-updater
		// compatibility](/auto-update#compatibility) semver range.
		electronUpdaterCompatibility?: null | string

		// The path to entitlements file for signing the app.
		// `build/entitlements.mas.plist` will be used if exists (it is a
		// recommended way to set).
		// Otherwise
		// [default](https://github.com/electron-userland/electron-osx-sign/blob/master/default.entitlements.mas.plist).
		entitlements?: null | string

		// The path to child entitlements which inherit the security
		// settings for signing frameworks and bundles of a distribution.
		// `build/entitlements.mas.inherit.plist` will be used if exists
		// (it is a recommended way to set).
		// Otherwise
		// [default](https://github.com/electron-userland/electron-osx-sign/blob/master/default.entitlements.mas.inherit.plist).
		entitlementsInherit?: null | string

		// The extra entries for `Info.plist`.
		extendInfo?: _

		// Extra files to put in archive. Not applicable for `tar.*`.
		extraDistFiles?: matchN(>=1, [[...string], null | string])
		extraFiles?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])
		extraResources?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// The file associations.
		fileAssociations?: matchN(>=1, [#FileAssociation, [...#FileAssociation]])
		files?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Whether to fail if app will be not code signed.
		forceCodeSigning?: bool

		// Please see [Building and Releasing using
		// Channels](https://github.com/electron-userland/electron-builder/issues/1182#issuecomment-324947139).
		generateUpdatesFilesForAllChannels?: bool

		// The bundle identifier to use in the application helper's plist.
		helperBundleId?: null | string

		// The path to application icon.
		icon?: null | string

		// The name of certificate to use when signing. Consider using
		// environment variables [CSC_LINK or CSC_NAME](/code-signing)
		// instead of specifying this option.
		// MAS installer identity is specified in the
		// [mas](/configuration/mas).
		identity?: null | string

		// The minimum version of macOS required for the app to run.
		// Corresponds to `LSMinimumSystemVersion`.
		minimumSystemVersion?: null | string

		// The URL protocol schemes.
		protocols?: matchN(>=1, [#Protocol, [...#Protocol]])

		// The path to the provisioning profile to use when signing,
		// absolute or relative to the app root.
		provisioningProfile?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])
		releaseInfo?: #ReleaseInfo

		// Path of [requirements
		// file](https://developer.apple.com/library/mac/documentation/Security/Conceptual/CodeSigningGuide/RequirementLang/RequirementLang.html)
		// used in signing. Not applicable for MAS.
		requirements?: null | string

		// The target package type: list of `default`, `dmg`, `mas`,
		// `mas-dev`, `pkg`, `7z`, `zip`, `tar.xz`, `tar.lz`, `tar.gz`,
		// `tar.bz2`, `dir`. Defaults to `default` (dmg and zip for
		// Squirrel.Mac).
		target?: matchN(>=1, [#TargetConfiguration, [...matchN(>=1, [#TargetConfiguration, "7z" | "default" | "dir" | "dmg" | "mas" | "mas-dev" | "pkg" | "tar.bz2" | "tar.gz" | "tar.lz" | "tar.xz" | "zip"])], "7z" | "default" | "dir" | "dmg" | "mas" | "mas-dev" | "pkg" | "tar.bz2" | "tar.gz" | "tar.lz" | "tar.xz" | "zip", null])

		// Whether to sign app for development or for distribution.
		type?: matchN(>=1, ["development" | "distribution", null])
	})

	// MetadataDirectories
	#MetadataDirectories: close({
		// The application directory (containing the application
		// package.json), defaults to `app`, `www` or working directory.
		app?: null | string

		// The path to build resources.
		//
		// Please note — build resources is not packed into the app. If
		// you need to use some files, e.g. as tray icon, please include
		// required files explicitly: `"files": ["**\/*",
		// "build/icon.*"]`
		buildResources?: null | string

		// The output directory. [File macros](/file-patterns#file-macros)
		// are supported.
		output?: null | string
	})

	// MsiOptions
	#MsiOptions: close({
		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// Whether to create desktop shortcut. Set to `always` if to
		// recreate also on reinstall (even if removed by user).
		createDesktopShortcut?: "always" | false | true

		// Whether to create start menu shortcut.
		createStartMenuShortcut?: bool

		// Whether to create submenu for start menu shortcut and program
		// files directory. If `true`, company name will be used. Or
		// string value.
		menuCategory?: bool | string

		// One-click installation.
		oneClick?: bool

		// Whether to install per all users (per-machine).
		perMachine?: bool
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// Whether to run the installed application after finish. For
		// assisted installer corresponding checkbox will be removed.
		runAfterFinish?: bool

		// The name that will be used for all shortcuts. Defaults to the
		// application name.
		shortcutName?: null | string

		// The [upgrade
		// code](https://msdn.microsoft.com/en-us/library/windows/desktop/aa372375(v=vs.85).aspx).
		// Optional, by default generated using app id.
		upgradeCode?: null | string

		// If `warningsAsErrors` is `true` (default): treat warnings as
		// errors. If `warningsAsErrors` is `false`: allow warnings.
		warningsAsErrors?: bool
	})

	// NsisOptions
	#NsisOptions: close({
		// *assisted installer only.* Allow requesting for elevation. If
		// false, user will have to restart installer with elevated
		// permissions.
		allowElevation?: bool

		// *assisted installer only.* Whether to allow user to change
		// installation directory.
		allowToChangeInstallationDirectory?: bool

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName} Setup ${version}.${ext}`.
		artifactName?: null | string

		// Whether to create desktop shortcut. Set to `always` if to
		// recreate also on reinstall (even if removed by user).
		createDesktopShortcut?: "always" | false | true

		// Whether to create start menu shortcut.
		createStartMenuShortcut?: bool

		// *one-click installer only.* Whether to delete app data on
		// uninstall.
		deleteAppDataOnUninstall?: bool

		// Defaults to `true` for web installer (`nsis-web`)
		differentialPackage?: bool

		// Whether to display a language selection dialog. Not recommended
		// (by default will be detected using OS language).
		displayLanguageSelector?: bool

		// See [GUID vs Application
		// Name](../configuration/nsis#guid-vs-application-name).
		guid?: null | string

		// The path to NSIS include script to customize installer.
		// Defaults to `build/installer.nsh`. See [Custom NSIS
		// script](#custom-nsis-script).
		include?: null | string

		// *assisted installer only.* `MUI_HEADERIMAGE`, relative to the
		// [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		installerHeader?: null | string

		// *one-click installer only.* The path to header icon (above the
		// progress bar), relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerHeaderIcon.ico` or application
		// icon.
		installerHeaderIcon?: null | string

		// The path to installer icon, relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerIcon.ico` or application icon.
		installerIcon?: null | string

		// The installer languages (e.g. `en_US`, `de_DE`). Change only if
		// you understand what do you do and for what.
		installerLanguages?: matchN(>=1, [[...string], null | string])

		// *assisted installer only.* `MUI_WELCOMEFINISHPAGE_BITMAP`,
		// relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerSidebar.bmp` or
		// `${NSISDIR}\\Contrib\\Graphics\\Wizard\\nsis3-metro.bmp`.
		// Image size 164 × 314 pixels.
		installerSidebar?: null | string

		// [LCID
		// Dec](https://msdn.microsoft.com/en-au/goglobal/bb964664.aspx),
		// defaults to `1033`(`English - United States`).
		language?: null | string

		// The path to EULA license file. Defaults to `license.txt` or
		// `eula.txt` (or uppercase variants). In addition to `txt, `rtf`
		// and `html` supported (don't forget to use `target="_blank"`
		// for links).
		//
		// Multiple license files in different languages are supported —
		// use lang postfix (e.g. `_de`, `_ru`)). For example, create
		// files `license_de.txt` and `license_en.txt` in the build
		// resources.
		// If OS language is german, `license_de.txt` will be displayed.
		// See map of [language code to
		// name](https://github.com/meikidd/iso-639-1/blob/master/src/data.js).
		//
		// Appropriate license file will be selected by user OS language.
		license?: null | string

		// Whether to create submenu for start menu shortcut and program
		// files directory. If `true`, company name will be used. Or
		// string value.
		menuCategory?: bool | string

		// Whether to create multi-language installer. Defaults to
		// `unicode` option value.
		multiLanguageInstaller?: bool

		// Whether to create one-click installer or assisted.
		oneClick?: bool

		// Whether to pack the elevate executable (required for
		// electron-updater if per-machine installer used or can be used
		// in the future). Ignored if `perMachine` is set to `true`.
		packElevateHelper?: bool

		// Whether to show install mode installer page (choice per-machine
		// or per-user) for assisted installer. Or whether installation
		// always per all users (per-machine).
		//
		// If `oneClick` is `true` (default): Whether to install per all
		// users (per-machine).
		//
		// If `oneClick` is `false` and `perMachine` is `true`: no install
		// mode installer page, always install per-machine.
		//
		// If `oneClick` is `false` and `perMachine` is `false` (default):
		// install mode installer page.
		perMachine?: bool

		// The file extension of files that will be not compressed.
		// Applicable only for `extraResources` and `extraFiles` files.
		preCompressedFileExtensions?: matchN(>=1, [[...string], null | string])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// Whether to run the installed application after finish. For
		// assisted installer corresponding checkbox will be removed.
		runAfterFinish?: bool

		// The path to NSIS script to customize installer. Defaults to
		// `build/installer.nsi`. See [Custom NSIS
		// script](#custom-nsis-script).
		script?: null | string

		// The name that will be used for all shortcuts. Defaults to the
		// application name.
		shortcutName?: null | string

		// Whether to create [Unicode
		// installer](http://nsis.sourceforge.net/Docs/Chapter1.html#intro-unicode).
		unicode?: bool

		// The uninstaller display name in the control panel.
		uninstallDisplayName?: string

		// The path to uninstaller icon, relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/uninstallerIcon.ico` or application icon.
		uninstallerIcon?: null | string

		// *assisted installer only.* `MUI_UNWELCOMEFINISHPAGE_BITMAP`,
		// relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `installerSidebar` option or
		// `build/uninstallerSidebar.bmp` or `build/installerSidebar.bmp`
		// or `${NSISDIR}\\Contrib\\Graphics\\Wizard\\nsis3-metro.bmp`
		uninstallerSidebar?: null | string
		useZip?:             bool

		// If `warningsAsErrors` is `true` (default): NSIS will treat
		// warnings as errors. If `warningsAsErrors` is `false`: NSIS
		// will allow warnings.
		warningsAsErrors?: bool
	})

	// NsisWebOptions
	//
	// Web Installer options.
	#NsisWebOptions: close({
		// *assisted installer only.* Allow requesting for elevation. If
		// false, user will have to restart installer with elevated
		// permissions.
		allowElevation?: bool

		// *assisted installer only.* Whether to allow user to change
		// installation directory.
		allowToChangeInstallationDirectory?: bool

		// The application package download URL. Optional — by default
		// computed using publish configuration.
		//
		// URL like `https://example.com/download/latest` allows web
		// installer to be version independent (installer will download
		// latest application package).
		// Please note — it is [full
		// URL](https://github.com/electron-userland/electron-builder/issues/1810#issuecomment-317650878).
		//
		// Custom `X-Arch` http header is set to `32` or `64`.
		appPackageUrl?: null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName} Web Setup ${version}.${ext}`.
		artifactName?: null | string

		// Whether to create desktop shortcut. Set to `always` if to
		// recreate also on reinstall (even if removed by user).
		createDesktopShortcut?: "always" | false | true

		// Whether to create start menu shortcut.
		createStartMenuShortcut?: bool

		// *one-click installer only.* Whether to delete app data on
		// uninstall.
		deleteAppDataOnUninstall?: bool

		// Defaults to `true` for web installer (`nsis-web`)
		differentialPackage?: bool

		// Whether to display a language selection dialog. Not recommended
		// (by default will be detected using OS language).
		displayLanguageSelector?: bool

		// See [GUID vs Application
		// Name](../configuration/nsis#guid-vs-application-name).
		guid?: null | string

		// The path to NSIS include script to customize installer.
		// Defaults to `build/installer.nsh`. See [Custom NSIS
		// script](#custom-nsis-script).
		include?: null | string

		// *assisted installer only.* `MUI_HEADERIMAGE`, relative to the
		// [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		installerHeader?: null | string

		// *one-click installer only.* The path to header icon (above the
		// progress bar), relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerHeaderIcon.ico` or application
		// icon.
		installerHeaderIcon?: null | string

		// The path to installer icon, relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerIcon.ico` or application icon.
		installerIcon?: null | string

		// The installer languages (e.g. `en_US`, `de_DE`). Change only if
		// you understand what do you do and for what.
		installerLanguages?: matchN(>=1, [[...string], null | string])

		// *assisted installer only.* `MUI_WELCOMEFINISHPAGE_BITMAP`,
		// relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/installerSidebar.bmp` or
		// `${NSISDIR}\\Contrib\\Graphics\\Wizard\\nsis3-metro.bmp`.
		// Image size 164 × 314 pixels.
		installerSidebar?: null | string

		// [LCID
		// Dec](https://msdn.microsoft.com/en-au/goglobal/bb964664.aspx),
		// defaults to `1033`(`English - United States`).
		language?: null | string

		// The path to EULA license file. Defaults to `license.txt` or
		// `eula.txt` (or uppercase variants). In addition to `txt, `rtf`
		// and `html` supported (don't forget to use `target="_blank"`
		// for links).
		//
		// Multiple license files in different languages are supported —
		// use lang postfix (e.g. `_de`, `_ru`)). For example, create
		// files `license_de.txt` and `license_en.txt` in the build
		// resources.
		// If OS language is german, `license_de.txt` will be displayed.
		// See map of [language code to
		// name](https://github.com/meikidd/iso-639-1/blob/master/src/data.js).
		//
		// Appropriate license file will be selected by user OS language.
		license?: null | string

		// Whether to create submenu for start menu shortcut and program
		// files directory. If `true`, company name will be used. Or
		// string value.
		menuCategory?: bool | string

		// Whether to create multi-language installer. Defaults to
		// `unicode` option value.
		multiLanguageInstaller?: bool

		// Whether to create one-click installer or assisted.
		oneClick?: bool

		// Whether to pack the elevate executable (required for
		// electron-updater if per-machine installer used or can be used
		// in the future). Ignored if `perMachine` is set to `true`.
		packElevateHelper?: bool

		// Whether to show install mode installer page (choice per-machine
		// or per-user) for assisted installer. Or whether installation
		// always per all users (per-machine).
		//
		// If `oneClick` is `true` (default): Whether to install per all
		// users (per-machine).
		//
		// If `oneClick` is `false` and `perMachine` is `true`: no install
		// mode installer page, always install per-machine.
		//
		// If `oneClick` is `false` and `perMachine` is `false` (default):
		// install mode installer page.
		perMachine?: bool

		// The file extension of files that will be not compressed.
		// Applicable only for `extraResources` and `extraFiles` files.
		preCompressedFileExtensions?: matchN(>=1, [[...string], null | string])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// Whether to run the installed application after finish. For
		// assisted installer corresponding checkbox will be removed.
		runAfterFinish?: bool

		// The path to NSIS script to customize installer. Defaults to
		// `build/installer.nsi`. See [Custom NSIS
		// script](#custom-nsis-script).
		script?: null | string

		// The name that will be used for all shortcuts. Defaults to the
		// application name.
		shortcutName?: null | string

		// Whether to create [Unicode
		// installer](http://nsis.sourceforge.net/Docs/Chapter1.html#intro-unicode).
		unicode?: bool

		// The uninstaller display name in the control panel.
		uninstallDisplayName?: string

		// The path to uninstaller icon, relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `build/uninstallerIcon.ico` or application icon.
		uninstallerIcon?: null | string

		// *assisted installer only.* `MUI_UNWELCOMEFINISHPAGE_BITMAP`,
		// relative to the [build
		// resources](/configuration/configuration#MetadataDirectories-buildResources)
		// or to the project directory.
		// Defaults to `installerSidebar` option or
		// `build/uninstallerSidebar.bmp` or `build/installerSidebar.bmp`
		// or `${NSISDIR}\\Contrib\\Graphics\\Wizard\\nsis3-metro.bmp`
		uninstallerSidebar?: null | string
		useZip?:             bool

		// If `warningsAsErrors` is `true` (default): NSIS will treat
		// warnings as errors. If `warningsAsErrors` is `false`: NSIS
		// will allow warnings.
		warningsAsErrors?: bool
	})

	// PkgBackgroundOptions
	//
	// Options for the background image in a PKG installer
	#PkgBackgroundOptions: close({
		// Alignment of the background image.
		// Options are: center, left, right, top, bottom, topleft,
		// topright, bottomleft, bottomright
		alignment?: matchN(>=1, ["bottom" | "bottomleft" | "bottomright" | "center" | "left" | "right" | "top" | "topleft" | "topright", null])

		// Path to the image to use as an installer background.
		file?: string

		// Scaling of the background image.
		// Options are: tofit, none, proportional
		scaling?: matchN(>=1, ["none" | "proportional" | "tofit", null])
	})

	// PkgOptions
	//
	// macOS product archive options.
	#PkgOptions: close({
		// Whether can be installed at the root of any volume, including
		// non-system volumes. Otherwise, it cannot be installed at the
		// root of a volume.
		//
		// Corresponds to
		// [enable_anywhere](https://developer.apple.com/library/content/documentation/DeveloperTools/Reference/DistributionDefinitionRef/Chapters/Distribution_XML_Ref.html#//apple_ref/doc/uid/TP40005370-CH100-SW70).
		allowAnywhere?: null | bool

		// Whether can be installed into the current user's home
		// directory.
		// A home directory installation is done as the current user (not
		// as root), and it cannot write outside of the home directory.
		// If the product cannot be installed in the user's home directory
		// and be not completely functional from user's home directory.
		//
		// Corresponds to
		// [enable_currentUserHome](https://developer.apple.com/library/content/documentation/DeveloperTools/Reference/DistributionDefinitionRef/Chapters/Distribution_XML_Ref.html#//apple_ref/doc/uid/TP40005370-CH100-SW70).
		allowCurrentUserHome?: null | bool

		// Whether can be installed into the root directory. Should
		// usually be `true` unless the product can be installed only to
		// the user's home directory.
		//
		// Corresponds to
		// [enable_localSystem](https://developer.apple.com/library/content/documentation/DeveloperTools/Reference/DistributionDefinitionRef/Chapters/Distribution_XML_Ref.html#//apple_ref/doc/uid/TP40005370-CH100-SW70).
		allowRootDirectory?: null | bool

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// Options for the background image for the installer.
		background?: matchN(>=1, [#PkgBackgroundOptions, null])

		// The path to the conclusion file. This may be used to customize
		// the text on the final "Summary" page of the installer.
		conclusion?: null | string

		// Require identical bundle identifiers at install path?
		hasStrictIdentifier?: null | bool

		// The name of certificate to use when signing. Consider using
		// environment variables [CSC_LINK or CSC_NAME](/code-signing)
		// instead of specifying this option.
		identity?: null | string

		// The install location. [Do not use
		// it](https://stackoverflow.com/questions/12863944/how-do-you-specify-a-default-install-location-to-home-with-pkgbuild)
		// to create per-user package.
		// Mostly never you will need to change this option.
		// `/Applications` would install it as expected into
		// `/Applications` if the local system domain is chosen, or into
		// `$HOME/Applications` if the home installation is chosen.
		installLocation?: null | string

		// Install bundle over previous version if moved by user?
		isRelocatable?: null | bool

		// Don't install bundle if newer version on disk?
		isVersionChecked?: null | bool

		// The path to EULA license file. Defaults to `license.txt` or
		// `eula.txt` (or uppercase variants). In addition to `txt, `rtf`
		// and `html` supported (don't forget to use `target="_blank"`
		// for links).
		license?: null | string

		// Specifies how an existing version of the bundle on disk should
		// be handled when the version in
		// the package is installed.
		//
		// If you specify upgrade, the bundle in the package atomi-cally
		// replaces any version on disk;
		// this has the effect of deleting old paths that no longer exist
		// in the new version of
		// the bundle.
		//
		// If you specify update, the bundle in the package overwrites the
		// version on disk, and any files
		// not contained in the package will be left intact; this is
		// appropriate when you are delivering
		// an update-only package.
		//
		// Another effect of update is that the package bundle will not be
		// installed at all if there is
		// not already a version on disk; this allows a package to deliver
		// an update for an app that
		// the user might have deleted.
		overwriteAction?: matchN(>=1, ["update" | "upgrade", null])

		// should be not documented, only to experiment
		productbuild?: matchN(>=1, [[...string], null])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The scripts directory, relative to `build` (build resources
		// directory).
		// The scripts can be in any language so long as the files are
		// marked executable and have the appropriate shebang indicating
		// the path to the interpreter.
		// Scripts are required to be executable (`chmod +x file`).
		scripts?: null | string

		// The path to the welcome file. This may be used to customize the
		// text on the Introduction page of the installer.
		welcome?: null | string
	})

	// PlugDescriptor
	#PlugDescriptor: [string]: matchN(>=1, [{
		...
	}, null])

	// PortableOptions
	//
	// Portable options.
	#PortableOptions: close({
		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// See [GUID vs Application
		// Name](../configuration/nsis#guid-vs-application-name).
		guid?: null | string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The [requested execution
		// level](http://nsis.sourceforge.net/Reference/RequestExecutionLevel)
		// for Windows.
		requestExecutionLevel?: "admin" | "highest" | "user"

		// Whether to create [Unicode
		// installer](http://nsis.sourceforge.net/Docs/Chapter1.html#intro-unicode).
		unicode?: bool
		useZip?:  bool

		// If `warningsAsErrors` is `true` (default): NSIS will treat
		// warnings as errors. If `warningsAsErrors` is `false`: NSIS
		// will allow warnings.
		warningsAsErrors?: bool

		// The unpack directory name in
		// [TEMP](https://www.askvg.com/where-does-windows-store-temporary-files-and-how-to-change-temp-folder-location/)
		// directory.
		//
		// Defaults to [uuid](https://github.com/segmentio/ksuid) of build
		// (changed on each build of portable executable).
		unpackDirName?: string
	})

	// Protocol
	//
	// URL Protocol Schemes. Protocols to associate the app with.
	// macOS only.
	//
	// Please note — on macOS [you need to register an `open-url`
	// event
	// handler](http://electron.atom.io/docs/api/app/#event-open-url-macos).
	#Protocol: close({
		// The name. e.g. `IRC server URL`.
		name!: string

		// *macOS-only* The app's role with respect to the type.
		role?: "Editor" | "None" | "Shell" | "Viewer"

		// The schemes. e.g. `["irc", "ircs"]`.
		schemes!: [...string]
	})

	// PublishProvider
	#PublishProvider: "bintray" | "custom" | "generic" | "github" | "s3" | "spaces"

	// ReleaseInfo
	#ReleaseInfo: close({
		// The release date.
		releaseDate?: string

		// The release name.
		releaseName?: null | string

		// The release notes.
		releaseNotes?: null | string

		// The path to release notes file. Defaults to
		// `release-notes-${platform}.md` (where `platform` it is current
		// platform — `mac`, `linux` or `windows`) or `release-notes.md`
		// in the [build resources](#MetadataDirectories-buildResources).
		releaseNotesFile?: null | string
	})

	// S3Options
	#S3Options: close({
		// The ACL. Set to `null` to not
		// [add](https://github.com/electron-userland/electron-builder/issues/1822).
		//
		// Please see [required permissions for the S3
		// provider](https://github.com/electron-userland/electron-builder/issues/1618#issuecomment-314679128).
		acl?: matchN(>=1, ["private" | "public-read", null])

		// The bucket name.
		bucket!: string

		// The update channel.
		channel?: null | string

		// Server-side encryption algorithm to use for the object.
		encryption?: matchN(>=1, ["AES256" | "aws:kms", null])

		// The endpoint URI to send requests to. The default endpoint is
		// built from the configured region.
		// The endpoint should be a string like
		// `https://{service}.{region}.amazonaws.com`.
		endpoint?: null | string

		// The directory path.
		path?: null | string

		// The provider. Must be `s3`.
		provider!: "s3"

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])

		// The region. Is determined and set automatically when
		// publishing.
		region?: null | string

		// The type of storage to use for the object.
		storageClass?: matchN(>=1, ["REDUCED_REDUNDANCY" | "STANDARD" | "STANDARD_IA", null])
		updaterCacheDirName?: null | string
	})

	// SnapOptions
	#SnapOptions: close({
		// Specifies any
		// [parts](https://snapcraft.io/docs/reference/parts) that should
		// be built before this part.
		// Defaults to `["desktop-gtk2""]`.
		//
		// If list contains `default`, it will be replaced to default
		// list, so, `["default", "foo"]` can be used to add custom parts
		// `foo` in addition to defaults.
		after?: matchN(>=1, [[...string], null])

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// The list of features that must be supported by the core in
		// order for this snap to install.
		assumes?: matchN(>=1, [[...string], null | string])

		// The list of debian packages needs to be installed for building
		// this snap.
		buildPackages?: matchN(>=1, [[...string], null])

		// The [application
		// category](https://specifications.freedesktop.org/menu-spec/latest/apa.html#main-category-registry).
		category?: null | string

		// The type of
		// [confinement](https://snapcraft.io/docs/reference/confinement)
		// supported by the snap.
		confinement?: matchN(>=1, ["classic" | "devmode" | "strict", null])

		// As
		// [description](/configuration/configuration#Metadata-description)
		// from application package.json, but allows you to specify
		// different for Linux.
		description?: null | string

		// The [Desktop
		// file](https://developer.gnome.org/integration-guide/stable/desktop-files.html.en)
		// entries (name to value).
		desktop?: _

		// The custom environment. Defaults to `{"TMPDIR:
		// "$XDG_RUNTIME_DIR"}`. If you set custom, it will be merged
		// with default.
		environment?: matchN(>=1, [_, null])

		// The quality grade of the snap. It can be either `devel` (i.e. a
		// development version of the snap, so not to be published to the
		// "stable" or "candidate" channels) or "stable" (i.e. a stable
		// release or release candidate, which can be released to all
		// channels).
		grade?: matchN(>=1, ["devel" | "stable", null])

		// The [hooks](https://docs.snapcraft.io/build-snaps/hooks)
		// directory, relative to `build` (build resources directory).
		hooks?: null | string

		// The mime types in addition to specified in the file
		// associations. Use it if you don't want to register a new mime
		// type, but reuse existing.
		mimeTypes?: matchN(>=1, [[...string], null])

		// The list of
		// [plugs](https://snapcraft.io/docs/reference/interfaces).
		// Defaults to `["desktop", "desktop-legacy", "home", "x11",
		// "unity7", "browser-support", "network", "gsettings",
		// "pulseaudio", "opengl"]`.
		//
		// If list contains `default`, it will be replaced to default
		// list, so, `["default", "foo"]` can be used to add custom plug
		// `foo` in addition to defaults.
		//
		// Additional attributes can be specified using object instead of
		// just name of plug:
		// ```
		// [
		// {
		// "browser-sandbox": {
		// "interface": "browser-support",
		// "allow-sandbox": true
		// },
		// },
		// "another-simple-plug-name"
		// ]
		// ```
		plugs?: matchN(>=1, [#PlugDescriptor, [...matchN(>=1, [#PlugDescriptor, string])], null])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// The list of Ubuntu packages to use that are needed to support
		// the `app` part creation. Like `depends` for `deb`.
		// Defaults to `["libasound2", "libgconf2-4", "libnotify4",
		// "libnspr4", "libnss3", "libpcre3", "libpulse0", "libxss1",
		// "libxtst6"]`.
		//
		// If list contains `default`, it will be replaced to default
		// list, so, `["default", "foo"]` can be used to add custom
		// package `foo` in addition to defaults.
		stagePackages?: matchN(>=1, [[...string], null])

		// The 78 character long summary. Defaults to
		// [productName](/configuration/configuration#Configuration-productName).
		summary?: null | string

		// The [short
		// description](https://www.debian.org/doc/debian-policy/ch-controlfields.html#s-f-Description).
		synopsis?: null | string

		// Whether to use template snap. Defaults to `true` if
		// `stagePackages` not specified.
		useTemplateApp?: bool
	})

	// SpacesOptions
	//
	// [DigitalOcean
	// Spaces](https://www.digitalocean.com/community/tutorials/an-introduction-to-digitalocean-spaces)
	// options.
	// Access key is required, define `DO_KEY_ID` and `DO_SECRET_KEY`
	// environment variables.
	#SpacesOptions: close({
		// The ACL. Set to `null` to not
		// [add](https://github.com/electron-userland/electron-builder/issues/1822).
		acl?: matchN(>=1, ["private" | "public-read", null])

		// The update channel.
		channel?: null | string

		// The space name.
		name!: string

		// The directory path.
		path?: null | string

		// The provider. Must be `spaces`.
		provider!: "spaces"

		// Whether to publish auto update info files.
		//
		// Auto update relies only on the first provider in the list (you
		// can specify several publishers).
		// Thus, probably, there`s no need to upload the metadata files
		// for the other configured providers. But by default will be
		// uploaded.
		publishAutoUpdate?: bool
		publisherName?: matchN(>=1, [[...string], null])

		// The region (e.g. `nyc3`).
		region!:              string
		updaterCacheDirName?: null | string
	})

	// SquirrelWindowsOptions
	#SquirrelWindowsOptions: close({
		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		artifactName?: null | string

		// A URL to an ICO file to use as the application icon (displayed
		// in Control Panel > Programs and Features). Defaults to the
		// Electron icon.
		//
		// Please note — [local icon file url is not
		// accepted](https://github.com/atom/grunt-electron-installer/issues/73),
		// must be https/http.
		//
		// If you don't plan to build windows installer, you can omit it.
		// If your project repository is public on GitHub, it will be
		// `https://github.com/${u}/${p}/blob/master/build/icon.ico?raw=true`
		// by default.
		iconUrl?: null | string

		// The path to a .gif file to display during install.
		// `build/install-spinner.gif` will be used if exists (it is a
		// recommended way to set)
		// (otherwise
		// [default](https://github.com/electron/windows-installer/blob/master/resources/install-spinner.gif)).
		loadingGif?: null | string

		// Whether to create an MSI installer. Defaults to `false` (MSI is
		// not created).
		msi?: bool

		// https://github.com/electron-userland/electron-builder/issues/1743
		name?: string
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// A URL to your existing updates. Or `true` to automatically set
		// to your GitHub repository. If given, these will be downloaded
		// to create delta updates.
		remoteReleases?: null | bool | string

		// Authentication token for remote updates
		remoteToken?: null | string

		// Use `appId` to identify package instead of `name`.
		useAppIdAsId?: bool
	})

	// TargetConfiguration
	#TargetConfiguration: close({
		// The arch or list of archs.
		arch?: matchN(>=1, [[..."arm64" | "armv7l" | "ia32" | "x64"], "arm64" | "armv7l" | "ia32" | "x64"])

		// The target name. e.g. `snap`.
		target!: string
	})

	// WindowsConfiguration
	#WindowsConfiguration: close({
		// The path to an additional certificate file you want to add to
		// the signature block.
		additionalCertificateFile?: null | string

		// The application id. Used as
		// [CFBundleIdentifier](https://developer.apple.com/library/ios/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html#//apple_ref/doc/uid/20001431-102070)
		// for MacOS and as
		// [Application User Model
		// ID](https://msdn.microsoft.com/en-us/library/windows/desktop/dd378459(v=vs.85).aspx)
		// for Windows (NSIS target only, Squirrel.Windows not
		// supported). It is strongly recommended that an explicit ID is
		// set.
		appId?: null | string

		// The [artifact file name
		// template](/configuration/configuration#artifact-file-name-template).
		// Defaults to `${productName}-${version}.${ext}` (some target
		// can have other defaults, see corresponding options).
		artifactName?: null | string

		// Whether to package the application's source code into an
		// archive, using [Electron's archive
		// format](http://electron.atom.io/docs/tutorial/application-packaging/).
		//
		// Node modules, that must be unpacked, will be detected
		// automatically, you don't need to explicitly set
		// [asarUnpack](#configuration-asarUnpack) - please file an issue
		// if this doesn't work.
		asar?: matchN(>=1, [#AsarOptions, null | bool])

		// A [glob patterns](/file-patterns) relative to the [app
		// directory](#MetadataDirectories-app), which specifies which
		// files to unpack when creating the
		// [asar](http://electron.atom.io/docs/tutorial/application-packaging/)
		// archive.
		asarUnpack?: matchN(>=1, [[...string], null | string])

		// The path to the *.pfx certificate you want to sign with. Please
		// use it only if you cannot use env variable `CSC_LINK`
		// (`WIN_CSC_LINK`) for some reason.
		// Please see [Code Signing](/code-signing).
		certificateFile?: null | string

		// The password to the certificate provided in `certificateFile`.
		// Please use it only if you cannot use env variable
		// `CSC_KEY_PASSWORD` (`WIN_CSC_KEY_PASSWORD`) for some reason.
		// Please see [Code Signing](/code-signing).
		certificatePassword?: null | string

		// The SHA1 hash of the signing certificate. The SHA1 hash is
		// commonly specified when multiple certificates satisfy the
		// criteria specified by the remaining switches. Works only on
		// Windows (or on macOS if [Parallels
		// Desktop](https://www.parallels.com/products/desktop/) Windows
		// 10 virtual machines exits).
		certificateSha1?: null | string

		// The name of the subject of the signing certificate. Required
		// only for EV Code Signing and works only on Windows (or on
		// macOS if [Parallels
		// Desktop](https://www.parallels.com/products/desktop/) Windows
		// 10 virtual machines exits).
		certificateSubjectName?: null | string

		// The compression level. If you want to rapidly test build,
		// `store` can reduce build time significantly. `maximum` doesn't
		// lead to noticeable size difference, but increase build time.
		compression?: matchN(>=1, ["maximum" | "normal" | "store", null])
		cscKeyPassword?: null | string
		cscLink?:        null | string

		// Whether to infer update channel from application version
		// pre-release components. e.g. if version `0.12.1-alpha.1`,
		// channel will be set to `alpha`. Otherwise to `latest`.
		detectUpdateChannel?: bool

		// The [electron-updater
		// compatibility](/auto-update#compatibility) semver range.
		electronUpdaterCompatibility?: null | string
		extraFiles?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])
		extraResources?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// The file associations.
		fileAssociations?: matchN(>=1, [#FileAssociation, [...#FileAssociation]])
		files?: matchN(>=1, [#FileSet, [...matchN(>=1, [#FileSet, string])], null | string])

		// Whether to fail if app will be not code signed.
		forceCodeSigning?: bool

		// Please see [Building and Releasing using
		// Channels](https://github.com/electron-userland/electron-builder/issues/1182#issuecomment-324947139).
		generateUpdatesFilesForAllChannels?: bool

		// The path to application icon.
		icon?: null | string

		// The trademarks and registered trademarks.
		legalTrademarks?: null | string

		// The URL protocol schemes.
		protocols?: matchN(>=1, [#Protocol, [...#Protocol]])
		publish?: matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, [...matchN(>=1, [#GithubOptions, #S3Options, #SpacesOptions, #GenericServerOptions, #BintrayOptions, #CustomPublishOptions, string])], null | string])

		// [The publisher
		// name](https://github.com/electron-userland/electron-builder/issues/1187#issuecomment-278972073),
		// exactly as in your code signed certificate. Several names can
		// be provided.
		// Defaults to common name from your code signing certificate.
		publisherName?: matchN(>=1, [[...string], null | string])
		releaseInfo?: #ReleaseInfo

		// The [security
		// level](https://msdn.microsoft.com/en-us/library/6ad1fshk.aspx#Anchor_9)
		// at which the application requests to be executed.
		// Cannot be specified per target, allowed only in the `win`.
		requestedExecutionLevel?: matchN(>=1, ["asInvoker" | "highestAvailable" | "requireAdministrator", null])

		// The URL of the RFC 3161 time stamp server.
		rfc3161TimeStampServer?: null | string

		// The custom function (or path to file or module id) to sign
		// Windows executable.
		sign?: matchN(>=1, [_, null | string])

		// Whether to sign and add metadata to executable. Advanced
		// option.
		signAndEditExecutable?: bool

		// Whether to sign DLL files. Advanced option.
		signDlls?: bool

		// Array of signing algorithms used. For AppX `sha256` is always
		// used.
		signingHashAlgorithms?: matchN(>=1, [[..."sha1" | "sha256"], null])

		// The target package type: list of `nsis`, `nsis-web` (Web
		// installer), `portable`
		// ([portable](/configuration/nsis#portable) app without
		// installation), `appx`, `msi`, `squirrel`, `7z`, `zip`,
		// `tar.xz`, `tar.lz`, `tar.gz`, `tar.bz2`, `dir`.
		// AppX package can be built only on Windows 10.
		//
		// To use Squirrel.Windows please install
		// `electron-builder-squirrel-windows` dependency.
		target?: matchN(>=1, [#TargetConfiguration, [...matchN(>=1, [#TargetConfiguration, string])], null | string])

		// The URL of the time stamp server.
		timeStampServer?: null | string

		// Whether to verify the signature of an available update before
		// installation.
		// The [publisher name](#publisherName) will be used for the
		// signature verification.
		verifyUpdateCodeSignature?: bool
	})
}
