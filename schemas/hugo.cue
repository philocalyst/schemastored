// Hugo static site generator config file schema
package mypackage

import (
	"strings"
	"list"
)

#Hugo: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/hugo.json")

	// The directory to store archetype files
	// https://gohugo.io/getting-started/configuration/#archetypedir
	archetypeDir?: strings.MinRunes(1)

	// The directory to store asset files
	// https://gohugo.io/getting-started/configuration/#assetdir
	assetDir?: strings.MinRunes(1)

	// The hostname and the path to the root
	// https://gohugo.io/getting-started/configuration/#baseurl
	baseURL?: strings.MinRunes(1)

	// build options
	//
	// The build options
	// https://gohugo.io/getting-started/configuration/#configure-build
	build?: close({
		"_merge"?: #mergeType

		// The time when to use the cached resources in `/resources/_gen`
		// for `PostCSS` and `ToCSS`
		// https://gohugo.io/getting-started/configuration/#configure-build
		useResourceCacheWhen?: "never" | "always" | "fallback"

		// Enable/disable `hugo_stats.json` writing to the root project
		// directory.
		// Although still functional, the writeStats key will be
		// deprecated in a future release.
		// https://gohugo.io/getting-started/configuration/#configure-build
		writeStats?: bool

		// build stats
		//
		// When enabled, creates a hugo_stats.json file in the root of
		// your project.
		// https://gohugo.io/getting-started/configuration/#configure-build
		buildStats?: {
			enable?:         bool
			disableClasses?: bool
			disableIDs?:     bool
			disableTags?:    bool
			...
		}

		// Enable/disable `jsconfig.json` writing into your `/assets`
		// folder with mapping of imports from running `js.Build`
		// https://gohugo.io/getting-started/configuration/#configure-build
		noJSConfigInAssets?: bool

		// Cache busters
		//
		// Cache busters to support development using Tailwind 3.x's JIT
		// compiler
		// https://gohugo.io/getting-started/configuration/#configure-cache-busters
		cachebusters?: [...close({
			source?: string
			target?: string
		})]
	})

	// Include/exclude the drafts when building
	// https://gohugo.io/getting-started/configuration/#builddrafts-false
	buildDrafts?: bool

	// Include/exclude the content already expired
	// https://gohugo.io/getting-started/configuration/#buildexpired
	buildExpired?: bool

	// Include/exclude the content with `publishDate` in the future
	// https://gohugo.io/getting-started/configuration/#buildfuture
	buildFuture?: bool

	// The directory where cached files are stored
	// https://gohugo.io/configuration/all/#cachedir
	cacheDir?: strings.MinRunes(1)

	// cache options
	//
	// The cache options
	// https://gohugo.io/getting-started/configuration/#configure-file-caches
	caches?: {
		"_merge"?: #mergeType
		{[!~"^(_merge)$"]: close({
			// The duration before the cache entry will be evicted
			// https://gohugo.io/getting-started/configuration/#the-keywords-explained
			maxAge?: matchN(1, [int & >=-1, =~"^-?\\d+[smh]?$"])

			// The absolute path to store cache files
			// https://gohugo.io/getting-started/configuration/#the-keywords-explained
			dir?: strings.MinRunes(1)
		})
		}
	}

	// front matter options
	//
	// The front matter options
	// https://gohugo.io/content-management/front-matter#front-matter-cascade
	cascade?: matchN(1, [#cascade, [...#cascade]])

	// Enable/disable relative URLs to absolute conversion
	// https://gohugo.io/getting-started/configuration/#canonifyurls
	canonifyURLs?: bool

	// Enable/disable the automatic capitalize of list titles
	// https://gohugo.io/configuration/all/#capitalizelisttitles
	capitalizeListTitles?: bool

	// Enable/disable cleaning of the destination directory
	// https://gohugo.io/configuration/all/#cleandestinationdir
	cleanDestinationDir?: bool

	// The directory where content files are stored
	// https://gohugo.io/getting-started/configuration/#contentdir
	contentDir?: strings.MinRunes(1)

	// The copyright notice for your site
	// https://gohugo.io/getting-started/configuration/#copyright
	copyright?: string

	// The directory where data files are stored
	// https://gohugo.io/getting-started/configuration/#datadir
	dataDir?: strings.MinRunes(1)

	// The default content language for the content without language
	// indicator
	// https://gohugo.io/getting-started/configuration/#defaultcontentlanguage
	defaultContentLanguage?: strings.MinRunes(1)

	// Enable/disable rendering the default content language in subdir
	// https://gohugo.io/getting-started/configuration/#defaultcontentlanguageinsubdir
	defaultContentLanguageInSubdir?: bool

	// The default output format for the site
	// https://gohugo.io/configuration/all/#defaultoutputformat
	defaultOutputFormat?: strings.MinRunes(1)

	// Enable/disable generation of the alias redirects
	// https://gohugo.io/getting-started/configuration/#disablealiases
	disableAliases?: bool

	// Enable/disable generation of of the alias redirect to the
	// default language when DefaultContentLanguageInSubdir is true
	// https://gohugo.io/configuration/all/#disabledefaultlanguageredirect
	disableDefaultLanguateRedirect?: bool

	// Enable/disable injecting a generator meta tag in the HTML head
	// on the home page only
	// https://gohugo.io/getting-started/configuration/#disablehugogeneratorinject
	disableHugoGeneratorInject?: bool

	// Disabled kinds of pages
	// https://gohugo.io/getting-started/configuration/#disablekinds
	disableKinds?: list.UniqueItems() & [..."page" | "home" | "section" | "taxonomy" | "term" | "rss" | "sitemap" | "robotstxt" | "404"]

	// Enable/disable automatic live reloading of browser window
	// https://gohugo.io/getting-started/configuration/#disablelivereload
	disableLiveReload?: bool

	// Enable/disable the url/path to lowercase conversion
	// https://gohugo.io/getting-started/configuration/#disablepathtolower
	disablePathToLower?: bool

	// Enable/disable Emoji emoticons support for page content
	// https://gohugo.io/getting-started/configuration/#enableemoji
	enableEmoji?: bool

	// Enable/disable .GitInfo object for each page
	// https://gohugo.io/getting-started/configuration/#enablegitinfo
	enableGitInfo?: bool

	// Enable/disable inline shortcode support
	// https://gohugo.io/getting-started/configuration/#enableinlineshortcodes
	enableInlineShortcodes?: bool

	// Enable/disable placeholder substitution instead of the default
	// value or an empty string if a translation is missing
	// https://gohugo.io/getting-started/configuration/#enablemissingtranslationplaceholders
	enableMissingTranslationPlaceholders?: bool

	// Enable/disable generation of robots.txt file
	// https://gohugo.io/getting-started/configuration/#enablerobotstxt
	enableRobotsTXT?: bool

	// The build environment
	// https://gohugo.io/configuration/all/#environment
	environment?: strings.MinRunes(1)

	// front matter options
	//
	// The front matter options
	// https://gohugo.io/getting-started/configuration/#configure-front-matter
	frontmatter?: close({
		"_merge"?: #mergeType

		// https://gohugo.io/getting-started/configuration/#configure-dates
		date?: list.UniqueItems() & [...":default" | ":fileModTime" | ":filename" | ":git" | "date" | "lastmod" | "modified" | "pubdate" | "publishDate" | "publishdate"]

		// https://gohugo.io/getting-started/configuration/#configure-dates
		expiryDate?: list.UniqueItems() & [...":default" | "expirydate" | "expiryDate" | "unpublishdate" | "unpublishDate"]

		// https://gohugo.io/getting-started/configuration/#configure-dates
		lastmod?: list.UniqueItems() & [...":default" | ":fileModTime" | ":filename" | ":git" | "date" | "lastmod" | "modified" | "pubdate" | "publishDate" | "publishdate"]

		// https://gohugo.io/getting-started/configuration/#configure-dates
		publishDate?: list.UniqueItems() & [...":default" | ":fileModTime" | ":filename" | ":git" | "date" | "lastmod" | "modified" | "pubdate" | "publishDate" | "publishdate"]
	})

	// https://gohugo.io/configuration/http-cache/
	HTTPCache?: {
		cache?: {
			for?: {
				excludes?: #stringOrStringArray
				includes?: #stringOrStringArray
				...
			}
			...
		}
		polls?: [...{
			// Enable/disable polling for this configuration
			// https://gohugo.io/configuration/http-cache/#pollsdisable
			disable?: bool
			low?:     #duration
			high?:    #duration
			for?: {
				excludes?: #stringOrStringArray
				includes?: #stringOrStringArray
				...
			}
			...
		}]
		...
	}

	// The designated directory for translation tables
	// https://gohugo.io/configuration/all/#i18ndir
	i18nDir?: strings.MinRunes(1)

	// The prefix for footnote anchors
	// https://gohugo.io/getting-started/configuration/#footnoteanchorprefix
	footnoteAnchorPrefix?: string

	// The text to display for footnote return links
	// https://gohugo.io/getting-started/configuration/#footnotereturnlinkcontents
	footnoteReturnLinkContents?: string

	// The Google Analytics tracking ID
	// https://gohugo.io/getting-started/configuration/#googleanalytics
	googleAnalytics?: =~"(UA-\\d{4,9}-\\d)|(G-\\w+)"

	// Enable/disable auto-detecting Chinese/Japanese/Korean Languages
	// in the content
	// https://gohugo.io/getting-started/configuration/#hascjklanguage
	hasCJKLanguage?: bool

	// Enable/disable usage of the cache directory
	ignoreCache?: bool

	// Array of regular expression used to exclude files from a build
	// https://gohugo.io/configuration/all/#ignorefiles
	ignoreFiles?: [...strings.MinRunes(1)]

	// Array of of message identifiers used to suppress warnings and
	// errors
	// https://gohugo.io/configuration/all/#ignorelogs
	ignoreLogs?: [...strings.MinRunes(1)]

	// A glob pattern matching the module paths to exclude from the
	// _vendor directory
	// https://gohugo.io/configuration/all/#ignorevendorpaths
	ignoreVendorPaths?: strings.MinRunes(1)

	// The image processing options
	// https://gohugo.io/getting-started/configuration/#imaging
	imaging?: close({
		"_merge"?: #mergeType

		// The default resample filter
		// https://gohugo.io/content-management/image-processing/#resampling-filter
		resampleFilter?: "NearestNeighbor" | "Box" | "Linear" | "Hermite" | "MitchellNetravali" | "CatmullRom" | "BSpline" | "Gaussian" | "Lanczos" | "Hann" | "Hamming" | "Blackman" | "Bartlett" | "Welch" | "Cosine"

		// The default quality
		// https://gohugo.io/content-management/image-processing/#image-processing-config
		quality?: int & >=0 & <=100

		// The default hint about what type of image
		// https://gohugo.io/content-management/image-processing/#image-processing-config
		hint?: "picture" | "photo" | "drawing" | "icon" | "text"

		// The anchor used when cropping pictures with either .Fill or
		// .Crop
		// https://gohugo.io/content-management/image-processing/#image-processing-config
		anchor?: "Smart" | "TopLeft" | "Top" | "TopRight" | "Left" | "Center" | "Right" | "BottomLeft" | "Bottom" | "BottomRight"

		// The default background color
		// https://gohugo.io/content-management/image-processing/#image-processing-config
		bgColor?: =~"^#(\\d|[ABCDEFabcdef]){6}$"

		// Exif options
		//
		// Exif options
		// https://gohugo.io/content-management/image-processing/#image-processing-config
		exif?: close({
			// The regexp matching the included fields
			// https://gohugo.io/content-management/image-processing/#image-processing-config
			includeFields?: string

			// The regexp matching the excluded fields
			// https://gohugo.io/content-management/image-processing/#image-processing-config
			excludeFields?: string

			// Enable/disable extracting the 'photo taken' date/time into
			// .Date
			// https://gohugo.io/content-management/image-processing/#image-processing-config
			disableDate?: bool

			// Enable/disable extracting the 'photo taken where' into .Long
			// and .Lat
			// https://gohugo.io/content-management/image-processing/#image-processing-config
			disableLatLong?: bool
		})
	})

	// The language tag as defined by RFC 5646
	// https://gohugo.io/getting-started/configuration/#languagecode
	languageCode?: string

	// language options
	//
	// The language options
	// https://gohugo.io/content-management/multilingual/#configure-languages
	languages?: {
		"_merge"?: #mergeType
		{[!~"^(_merge)$"]: {
			...
		}}
	}

	// The directory containing layout templates
	// https://gohugo.io/configuration/all/#layoutdir
	layoutDir?:        strings.MinRunes(1)
	disableLanguages?: #uniqueStringArray
	mainSections?:     #stringOrStringArray

	// markdown options
	//
	// The markdown options
	// https://gohugo.io/getting-started/configuration-markup
	markup?: {
		"_merge"?: #mergeType

		// AsciidocExt options
		//
		// AsciidocExt options
		// https://docs.asciidoctor.org/asciidoctor/latest/cli/man1/asciidoctor/#processing-information
		asciidocExt?: close({
			// document attributes
			//
			// The document attributes
			// https://docs.asciidoctor.org/asciidoctor/latest/cli/man1/asciidoctor/#document-settings
			attributes?: [string]: string

			// The backend output file format
			// https://docs.asciidoctor.org/asciidoctor/latest/cli/man1/asciidoctor/#document-settings
			backend?: "html5" | "docbook5" | "manpage" | "html"

			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			extensions?: list.UniqueItems() & [...strings.MinRunes(1)]

			// The minimum logging level
			// https://docs.asciidoctor.org/asciidoctor/latest/cli/man1/asciidoctor/#processing-information
			failureLevel?: string

			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			noHeaderOrFooter?: bool

			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			preserveTOC?: bool

			// The safe mode
			// https://docs.asciidoctor.org/asciidoctor/latest/safe-modes/
			safeMode?: "unsafe" | "safe" | "server" | "secure"

			// Enable/disable section title's auto-numbering
			// https://docs.asciidoctor.org/asciidoctor.js/latest/cli/options/#document-conversion
			sectionNumbers?: bool

			// Include/exclude the backtrace information on errors
			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			trace?: bool

			// Enable/disable verbose error printing
			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			verbose?: bool

			// https://gohugo.io/getting-started/configuration-markup#configure-markup
			workingFolderCurrent?: bool
		})

		// Blackfriday options
		//
		// Blackfriday options
		// https://gohugo.io/getting-started/configuration-markup#blackfriday
		blackfriday?: close({
			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			angledQuotes?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			extensions?: null | list.UniqueItems() & [...strings.MinRunes(1)]

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			extensionsMask?: null | string

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			footnoteAnchorPrefix?: string

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			footnoteReturnLinkContents?: string

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			fractions?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			hrefTargetBlank?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			latexDashes?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			nofollowLinks?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			noreferrerLinks?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			plainIDAnchors?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			skipHTML?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			smartDashes?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			smartypants?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			smartypantsQuotesNBSP?: bool

			// https://gohugo.io/getting-started/configuration-markup#blackfriday
			taskLists?: bool
		})

		// The default markdown renderer
		// https://gohugo.io/getting-started/configuration-markup#blackfriday
		defaultMarkdownHandler?: "goldmark" | "blackfriday"

		// Goldmark options
		//
		// Goldmark options
		// https://gohugo.io/getting-started/configuration-markup#goldmark
		goldmark?: close({
			// Enable/disable duplication of resources per language
			// https://gohugo.io/configuration/markup/#duplicateresourcefiles
			duplicateResourceFiles?: bool

			// extension options
			//
			// The extension options
			// https://gohugo.io/getting-started/configuration-markup#goldmark
			extensions?: close({
				// https://gohugo.io/getting-started/configuration-markup#goldmark
				definitionList?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				footnote?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				linkify?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				linkifyProtocol?: string

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				strikethrough?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				table?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				taskList?: bool

				// https://github.com/yuin/goldmark?tab=readme-ov-file#cjk-extension
				cjk?: {
					enable?:                   bool
					eastAsianLineBreaks?:      bool
					eastAsianLineBreaksStyle?: string
					escapedSpace?:             bool
					...
				}

				// https://gohugo.io/configuration/markup/#passthrough
				passthrough?: {
					enable?: bool
					delimiters?: {
						// Array of pairs of open/closing block delimiters
						block?: [...list.MaxItems(2) & [_, _, ...] & [...strings.MinRunes(1)]]

						// Array of pairs of open/closing inline delimiters
						inline?: [...list.MaxItems(2) & [_, _, ...] & [...strings.MinRunes(1)]]
						...
					}
					...
				}

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				typographer?: matchN(1, [bool, {
					disable?:          bool
					ellipsis?:         string
					apostrophe?:       string
					enDash?:           string
					emDash?:           string
					leftAngleQuote?:   string
					leftDoubleQuote?:  string
					leftSingleQuote?:  string
					rightAngleQuote?:  string
					rightDoubleQuote?: string
					rightSingleQuote?: string
					...
				}])

				// https://gohugo.io/configuration/markup/#extras
				extras?: {
					// https://gohugo.io/configuration/markup/#extras
					delete?: {
						// https://gohugo.io/configuration/markup/#extras
						enable?: bool
						...
					}

					// https://gohugo.io/configuration/markup/#extras
					insert?: {
						// https://gohugo.io/configuration/markup/#extras
						enable?: bool
						...
					}

					// https://gohugo.io/configuration/markup/#extras
					mark?: {
						// https://gohugo.io/configuration/markup/#extras
						enable?: bool
						...
					}

					// https://gohugo.io/configuration/markup/#extras
					subscript?: {
						// https://gohugo.io/configuration/markup/#extras
						enable?: bool
						...
					}

					// https://gohugo.io/configuration/markup/#extras
					superscript?: {
						// https://gohugo.io/configuration/markup/#extras
						enable?: bool
						...
					}
					...
				}
			})

			// parser options
			//
			// The parser options
			// https://gohugo.io/getting-started/configuration-markup#goldmark
			parser?: close({
				// https://gohugo.io/getting-started/configuration-markup#goldmark
				attribute?: close({
					// https://gohugo.io/getting-started/configuration-markup#goldmark
					block?: bool

					// https://gohugo.io/getting-started/configuration-markup#goldmark
					title?: bool
				})

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				autoHeadingID?: bool

				// DEPRECATED.
				// https://gohugo.io/getting-started/configuration-markup#goldmark
				autoHeadingIDType?: string

				// Enable/disable automatically adding id attributes to
				// description list terms
				// https://gohugo.io/configuration/markup/#parserautodefinitiontermid
				autoDefinitionTermID?: bool

				// The strategy used to automatically generate id attributes
				// https://gohugo.io/configuration/markup/#parserautoidtype
				autoIDType?: "github" | "github-ascii" | "blackfriday"

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				wrapStandAloneImageWithinParagraph?: bool
			})
			renderHooks?: {
				image?: {
					// DEPRECATED.
					// https://gohugo.io/configuration/markup/#renderhooksimageenabledefault
					enableDefault?: bool

					// When to use the embedded image render hook
					// https://gohugo.io/configuration/markup/#renderhooksimageuseembedded
					useEmbedded?: "auto" | "never" | "always" | "fallback"
					...
				}
				link?: {
					// DEPRECATED.
					// https://gohugo.io/configuration/markup/#renderhookslinkenabledefault
					enableDefault?: bool

					// When to use the embedded link render hook
					// https://gohugo.io/configuration/markup/#renderhookslinkuseembedded
					useEmbedded?: "auto" | "never" | "always" | "fallback"
					...
				}
				...
			}

			// renderer options
			//
			// The renderer options
			// https://gohugo.io/getting-started/configuration-markup#goldmark
			renderer?: close({
				// https://gohugo.io/getting-started/configuration-markup#goldmark
				hardWraps?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				unsafe?: bool

				// https://gohugo.io/getting-started/configuration-markup#goldmark
				xhtml?: bool
			})
		})

		// highlighting options
		//
		// The highlighting options
		// https://gohugo.io/getting-started/configuration-markup#highlight
		highlight?: close({
			// Enable/disable anchors on line numbers
			// https://gohugo.io/getting-started/configuration-markup#highlight
			anchorLineNos?: bool

			// https://gohugo.io/getting-started/configuration-markup#highlight
			codeFences?: bool

			// https://gohugo.io/getting-started/configuration-markup#highlight
			guessSyntax?: bool

			// The highlighted line number range
			// https://gohugo.io/getting-started/configuration-markup#highlight
			hl_Lines?: matchN(1, [int & >=1, =~"^\\d+( \\d+(-\\d+)?)*$"])

			// Enable/disable rendering the highlighted code without a
			// wrapping container
			// https://gohugo.io/configuration/markup/#hl_inline
			hl_inline?: bool

			// The prefix for the anchors on line numbers
			// https://gohugo.io/getting-started/configuration-markup#highlight
			lineAnchors?: string

			// The first line
			// https://gohugo.io/getting-started/configuration-markup#highlight
			lineNoStart?: int & >=1

			// Enable/disable line numbers
			// https://gohugo.io/getting-started/configuration-markup#highlight
			lineNos?: matchN(1, [bool, "table" | "inline"])

			// https://gohugo.io/getting-started/configuration-markup#highlight
			lineNumbersInTable?: bool

			// https://gohugo.io/getting-started/configuration-markup#highlight
			noClasses?: bool

			// DEPRECATED.
			// https://gohugo.io/getting-started/configuration-markup#highlight
			noHl?: bool

			// https://gohugo.io/quick-reference/syntax-highlighting-styles/
			style?: "abap" | "algol" | "algol_nu" | "arduino" | "autumn" | "average" | "base16-snazzy" | "borland" | "bw" | "catppuccin-frappe" | "catppuccin-latte" | "catppuccin-macchiato" | "catppuccin-mocha" | "colorful" | "doom-one" | "doom-one2" | "dracula" | "emacs" | "friendly" | "fruity" | "github-dark" | "github" | "gruvbox-light" | "gruvbox" | "hr_high_contrast" | "hrdark" | "igor" | "lovelace" | "manni" | "modus-operandi" | "modus-vivendi" | "monokai" | "monokailight" | "murphy" | "native" | "nord" | "onedark" | "onesenterprise" | "paraiso-dark" | "paraiso-light" | "pastie" | "perldoc" | "pygments" | "rainbow_dash" | "rose-pine-dawn" | "rose-pine-moon" | "rose-pine" | "rrt" | "solarized-dark" | "solarized-dark256" | "solarized-light" | "swapoff" | "tango" | "trac" | "vim" | "vs" | "vulcan" | "witchhazel" | "xcode-dark" | "xcode"

			// https://gohugo.io/getting-started/configuration-markup#highlight
			tabWidth?: int & >=1

			// The class or classes to use for the outermost element of the
			// highlighted code
			// https://gohugo.io/configuration/markup/#wrapperclass
			wrapperClass?: string
		})

		// table of contents options
		//
		// The table of contents options
		// https://gohugo.io/getting-started/configuration-markup#table-of-contents
		tableOfContents?: close({
			// The start heading level
			// https://gohugo.io/getting-started/configuration-markup#table-of-contents
			startLevel?: int

			// The end heading level
			// https://gohugo.io/getting-started/configuration-markup#table-of-contents
			endLevel?: int

			// Enable/disable ordered list generation
			// https://gohugo.io/getting-started/configuration-markup#table-of-contents
			ordered?: bool
		})
		...
	}

	// media type's options
	//
	// The media type's options
	// https://gohugo.io/templates/output-formats/#media-types
	mediaTypes?: {
		"_merge"?: #mergeType

		// https://gohugo.io/templates/output-formats/#media-types
		"application/json"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/manifest+json"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/octet-stream"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/pdf"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/rss+xml"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/toml"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/wasm"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffix?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/xml"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"application/yaml"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"font/otf"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"font/ttf"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/bmp"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/gif"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/jpeg"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/png"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/svg+xml"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/tiff"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"image/webp"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/calendar"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/css"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/csv"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/html"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/javascript"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/jsx"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/markdown"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/plain"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/tsx"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/typescript"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/x-sass"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"text/x-scss"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/3gpp"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/mp4"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/mpeg"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/ogg"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/webm"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}

		// https://gohugo.io/templates/output-formats/#media-types
		"video/x-msvideo"?: {
			// https://gohugo.io/templates/output-formats/#media-types
			suffixes?: list.UniqueItems() & [...strings.MinRunes(1)]
			...
		}
		{[!~"^(_merge|application/json|application/manifest\\+json|application/octet-stream|application/pdf|application/rss\\+xml|application/toml|application/wasm|application/xml|application/yaml|font/otf|font/ttf|image/bmp|image/gif|image/jpeg|image/png|image/svg\\+xml|image/tiff|image/webp|text/calendar|text/css|text/csv|text/html|text/javascript|text/jsx|text/markdown|text/plain|text/tsx|text/typescript|text/x-sass|text/x-scss|video/3gpp|video/mp4|video/mpeg|video/ogg|video/webm|video/x-msvideo)$"]: {
			// https://gohugo.io/configuration/media-types/#delimiter
			delimiter?: string

			// https://gohugo.io/configuration/media-types/#suffixes
			suffixes?: [...string]
			...
		}}
	}
	menu?: _#defs."/properties/menus"

	// media menu options
	//
	// The menu options
	// https://gohugo.io/content-management/menus/#add-non-content-entries-to-a-menu
	menus?: _#defs."/properties/menus"

	// https://gohugo.io/getting-started/configuration/#configure-minify
	minify?: close({
		"_merge"?: #mergeType

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableCSS?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableHTML?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableJS?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableJSON?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableSVG?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		disableXML?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		minifyOutput?: bool

		// https://gohugo.io/getting-started/configuration/#configure-minify
		tdewolff?: close({
			// https://gohugo.io/getting-started/configuration/#configure-minify
			css?: close({
				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepCSS2?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				precision?: int
			})

			// https://gohugo.io/getting-started/configuration/#configure-minify
			html?: close({
				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepComments?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepConditionalComments?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepDefaultAttrVals?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepDocumentTags?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepEndTags?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepQuotes?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepWhitespace?: bool
			})

			// https://gohugo.io/getting-started/configuration/#configure-minify
			js?: close({
				// Keeps variable names as they are and omits shortening variable
				// names.
				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepVarNames?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				noNullishOperator?: bool

				// Number of significant digits to preserve for numbers, 0 means
				// no trimming.
				// https://gohugo.io/getting-started/configuration/#configure-minify
				precision?: int

				// ECMAScript version to use for output, 0 is the latest.
				// https://gohugo.io/getting-started/configuration/#configure-minify
				version?: int
			})

			// https://gohugo.io/getting-started/configuration/#configure-minify
			json?: close({
				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepNumbers?: bool

				// https://gohugo.io/getting-started/configuration/#configure-minify
				precision?: int
			})

			// https://gohugo.io/getting-started/configuration/#configure-minify
			svg?: close({
				// https://gohugo.io/getting-started/configuration/#configure-minify
				precision?:    int & >=0
				keepComments?: bool
			})

			// https://gohugo.io/getting-started/configuration/#configure-minify
			xml?: close({
				// https://gohugo.io/getting-started/configuration/#configure-minify
				keepWhitespace?: bool
			})
		})
	})

	// The module options
	// https://gohugo.io/hugo-modules/configuration/
	module?: close({
		"_merge"?: #mergeType

		// The glob pattern matching the paths to skip when vendoring
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		noVendor?: string

		// Enable/disable picking the vendored module closest to the
		// module using it
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		vendorClosest?: bool

		// The proxy server to download the remote modules
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		proxy?: string

		// The glob list of the matching paths that should not use the
		// proxy configured above
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		noProxy?: =~"^[^,]+(,[^,]+)*$"

		// The glob list of the matching paths that should be treated as
		// private
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		private?: =~"^[^,]+(,[^,]+)*$"

		// The workspace file to use. This enables Go workspace mode.
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		workspace?: string

		// The list of the module path to directory replacement mapping
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-top-level
		replacements?: =~"^[^,]+ -> [^,]+(,[^,]+ -> [^,]+)*$"

		// version
		//
		// The version
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-hugoversion
		hugoVersion?: close({
			min?: #hugoVersion
			max?: #hugoVersion

			// Enable/disable requiring the extended version
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-hugoversion
			extended?: bool
		})

		// import options
		//
		// The import options
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
		imports?: [...close({
			// The path
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			path!: strings.MinRunes(1)

			// Use/ignore the configuration file
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			ignoreConfig?: bool

			// Use/ignore the imports
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			ignoreImports?: bool

			// Enable/disable the module
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			disable?: bool

			// Enable/disable the folder mounting
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			noMounts?: bool

			// Enable/disable vendoring this import
			// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
			noVendor?: bool
			mounts?:   #mounts
		})]
		mounts?: #mounts
	})

	// The content editor
	// https://gohugo.io/getting-started/configuration/#newcontenteditor
	newContentEditor?: string

	// Enable/disable creation of the .hugo_build.lock file
	// https://gohugo.io/configuration/all/#nobuildlock
	noBuildLock?: bool

	// Enable/disable syncing permission mode of files
	// https://gohugo.io/getting-started/configuration/#nochmod
	noChmod?: bool

	// Enable/disable syncing modification time of files
	// https://gohugo.io/getting-started/configuration/#notimes
	noTimes?:       bool
	outputFormats?: #outputFormats

	// Enable/disable output formats per page kind
	// https://gohugo.io/configuration/outputs/
	outputs?: [string]: [...strings.MinRunes(1)]

	// UNDOCUMENTED.
	page?: {
		...
	}

	// The default number of elements per page in pagination
	// https://gohugo.io/getting-started/configuration/#paginate
	paginate?: int

	// The path element used during pagination
	// https://gohugo.io/getting-started/configuration/#paginatepath
	paginatePath?: strings.MinRunes(1)

	// Pagination settings
	// https://gohugo.io/configuration/pagination/
	pagination?: {
		// Enable/disable alias generation for the first pager
		// https://gohugo.io/configuration/pagination/#disablealiases
		disableAliases?: bool

		// The number of pages per pager
		// https://gohugo.io/configuration/pagination/#pagersize
		pagerSize?: int

		// The segment of each pager URL indicating that the target page
		// is a pager
		// https://gohugo.io/configuration/pagination/#path
		path?: string
		...
	}

	// Whether to panic on the first WARNING
	// https://gohugo.io/configuration/all/#paniconwarning
	panicOnWarning?: bool

	// Custom site parameters
	// https://gohugo.io/configuration/params/
	params?: {
		...
	}

	// permalink options
	//
	// The permalink options
	// https://gohugo.io/content-management/urls/#permalinks
	permalinks?: {
		"_merge"?: #mergeType
		page?:     #permalinkConfiguration
		section?:  #permalinkConfiguration
		term?:     #permalinkConfiguration
		...
	}

	// Pluralize/leave titles in lists
	// https://gohugo.io/getting-started/configuration/#pluralizelisttitles
	pluralizeListTitles?: bool

	// Enable/disable the logging WARNINGs for each missing
	// translation
	// https://gohugo.io/configuration/all/#printi18nwarnings
	printI18nWarnings?: bool

	// Enable/disable the logging of WARNINGs when publishing two or
	// more files to the same path
	// https://gohugo.io/configuration/all/#printpathwarnings
	printPathWarnings?: bool

	// Enable/disable the logging WARNINGs for each unused template
	// https://gohugo.io/configuration/all/#printunusedtemplates
	printUnusedTemplates?: bool

	// Privacy setting for embedded templates
	// https://gohugo.io/configuration/privacy/
	privacy?: {
		// Disqus embedded template privacy settings
		dispus?: {
			disable?: bool
			...
		}

		// Google analytics embedded template privacy settings
		googleAnalytics?: {
			disable?:           bool
			respectDoNotTrack?: bool
			...
		}

		// Instagram embedded template privacy settings
		instagram?: {
			disable?: bool
			simple?:  bool
			...
		}

		// DEPRECATED. Do not use. Deprecated in v0.141.0. Use the x
		// shortcode instead.
		twitter?: {
			disable?:   bool
			enableDNT?: bool
			simple?:    bool
			...
		}

		// Vimeo embedded template privacy settings
		vimeo?: {
			disable?:   bool
			enableDNT?: bool
			simple?:    bool
			...
		}

		// X embedded template privacy settings
		// https://gohugo.io/shortcodes/x/#privacy
		x?: {
			// Enable/disable the X shortcode
			// https://gohugo.io/shortcodes/x/#disable
			disable?: bool

			// Whether to prevent X from using post and embedded page data for
			// personalized suggestions and ads
			// https://gohugo.io/shortcodes/x/#enablednt
			enableDNT?: bool

			// Enable/disable usage of javascript in X shortcode
			// https://gohugo.io/shortcodes/x/#simple
			simple?: bool
			...
		}

		// Toutube embedded template privacy settings
		youtube?: {
			disable?:         bool
			privacyEnhanced?: bool
			...
		}
		...
	}

	// The directory where Hugo writes the final static site
	// https://gohugo.io/getting-started/configuration/#publishdir
	publishDir?: strings.MinRunes(1)

	// related content options
	//
	// The related content options
	// https://gohugo.io/getting-started/configuration/#related
	related?: close({
		"_merge"?: #mergeType

		// https://gohugo.io/content-management/related/#top-level-config-options
		threshold?: int & >=0 & <=100

		// Include/exclude the pages newer than the current page
		// https://gohugo.io/content-management/related/#top-level-config-options
		includeNewer?: bool

		// Enable/disable lowering the case keywords in both the indexes
		// and the queries
		// https://gohugo.io/content-management/related/#top-level-config-options
		toLower?: bool

		// related content option's entry
		//
		// The related content option's entry
		// https://gohugo.io/content-management/related/#config-options-per-index
		indices?: [...close({
			// The index name
			// https://gohugo.io/content-management/related/#config-options-per-index
			name?: strings.MinRunes(1)

			// The index type
			// https://gohugo.io/content-management/related/#config-options-per-index
			type?: "basic" | "fragments"

			// Apply a type specific filter to the result of a search. This is
			// currently only used for the fragments type
			// https://gohugo.io/content-management/related/#config-options-per-index
			applyFilter?: bool

			// The weight indicating how important this parameter is relative
			// to the other parameters
			// https://gohugo.io/content-management/related/#config-options-per-index
			weight?: int

			// A percentage (0-100) used to remove common keywords from the
			// index
			// https://gohugo.io/content-management/related/#config-options-per-index
			cardinalityThreshold?: int & >=0 & <=100

			// The date format
			// https://gohugo.io/content-management/related/#config-options-per-index
			pattern?: string

			// Enable/disable lowering the case keywords in both the indexes
			// and the queries
			// https://gohugo.io/content-management/related/#config-options-per-index
			toLower?: bool
		})]
	})

	// Enable/disable making all relative URLs relative to content
	// root
	// https://gohugo.io/getting-started/configuration/#relativeurls
	relativeURLs?: bool

	// The logging level for page links cannot be resolved
	// https://gohugo.io/getting-started/configuration/#reflinkserrorlevel
	refLinksErrorLevel?: "ERROR" | "WARNING"

	// The placeholder when a page reference cannot be found in `ref`
	// or `relref`
	// https://gohugo.io/getting-started/configuration/#reflinksnotfoundurl
	refLinksNotFoundURL?: string

	// Remove/leave non-spacing marks from composite characters in
	// content paths
	// https://gohugo.io/getting-started/configuration/#removepathaccents
	removePathAccents?: bool

	// Array of segments to render
	// https://gohugo.io/configuration/all/#rendersegments
	renderSegments?: [...strings.MinRunes(1)]

	// The designated directory for caching output from asset
	// pipelines
	// https://gohugo.io/configuration/all/#resourcedir
	resourceDir?: strings.MinRunes(1)

	// DEPRECATED. Use 'services.rss.limit' instead
	// https://gohugo.io/getting-started/configuration/#rsslimit
	rssLimit?: int & >=-1

	// https://gohugo.io/templates/menu-templates/#section-menu-for-lazy-bloggers
	sectionPagesMenu?: string

	// security options
	//
	// The security options
	// https://gohugo.io/about/security-model/#security-policy
	security?: close({
		"_merge"?: #mergeType

		// https://gohugo.io/about/security-model/#security-policy
		enableInlineShortcodes?: bool

		// https://gohugo.io/about/security-model/#security-policy
		exec?: close({
			// https://gohugo.io/about/security-model/#security-policy
			allow?: list.UniqueItems() & [...strings.MinRunes(1)]

			// https://gohugo.io/about/security-model/#security-policy
			osEnv?: list.UniqueItems() & [...strings.MinRunes(1)]
		})

		// https://gohugo.io/about/security-model/#security-policy
		funcs?: close({
			// https://gohugo.io/about/security-model/#security-policy
			getenv?: list.UniqueItems() & [...strings.MinRunes(1)]
		})

		// https://gohugo.io/about/security-model/#security-policy
		http?: close({
			// https://gohugo.io/about/security-model/#security-policy
			methods?: list.UniqueItems() & [...strings.MinRunes(1)]

			// https://gohugo.io/about/security-model/#security-policy
			urls?: list.UniqueItems() & [...strings.MinRunes(1)]
		})
	})

	// Map of named segments. Used to build portions of the site
	// independently
	// https://gohugo.io/configuration/segments/
	segments?: [string]: {
		// An array of glob matchers to exclude pages from the segment
		// https://gohugo.io/configuration/segments/
		excludes?: [...#segmentIncludesExcludes]

		// An array of glob matchers to include pages from the segment
		// https://gohugo.io/configuration/segments/
		includes?: [...#segmentIncludesExcludes]
		...
	}

	// Configuration for builtin development server
	// https://gohugo.io/configuration/server/
	server?: {
		// Array of redirects
		// https://gohugo.io/configuration/server/#redirects
		redirects?: [...{
			// Enable/disable redirecting even if there is existing content in
			// the path
			// https://gohugo.io/configuration/server/#force
			force?: bool

			// A glob pattern matching the requested URL
			// https://gohugo.io/configuration/server/#from
			from?: string

			// Map of glob patterns to march against the request headers
			// https://gohugo.io/configuration/server/#fromheaders
			formHeaders?: [string]: string

			// A regular expression used to match the requested URL
			// https://gohugo.io/configuration/server/#fromre
			fromRe?: string

			// The HTTP status code to use for the redirect
			// https://gohugo.io/configuration/server/#status
			status?: matchN(1, [int, string])

			// The URL to forward the request to
			// https://gohugo.io/configuration/server/#to
			to?: string
			...
		}]

		// Array of headers to add to every response
		// https://gohugo.io/configuration/server/#headers
		headers?: [...{
			// Glob pattern to match against request URL path
			// https://gohugo.io/configuration/server/#headers
			for?: string

			// Map of headers to add to the response
			values?: [string]: string
			...
		}]
		...
	}
	services?: {
		disqus?: {
			// https://gohugo.io/configuration/services/#disqusshortname
			shortname?: string
			...
		}
		googleAnalytics?: {
			// https://gohugo.io/configuration/services/#googleanalyticsid
			id?: string
			...
		}
		instagram?: {
			// DEPRECATED. Do not use. Deprecated in v0.123.0
			// https://gohugo.io/configuration/services/#instagramaccesstoken
			accessToken?: string

			// DEPRECATED. Do not use. Deprecated in v0.123.0
			// https://gohugo.io/configuration/services/#instagramdisableinlinecss
			disableInlineCSS?: bool
			...
		}
		rss?: {
			// The maximum number of items to include in an RSS feed
			// https://gohugo.io/configuration/services/#rsslimit
			limit?: int & >=-1
			...
		}

		// DEPRECATED. Do not use. Deprecated in v0.141.0. Use the x
		// shortcode instead
		twitter?: {
			disableInlineCSS?: bool
			...
		}
		x?: {
			// https://gohugo.io/configuration/services/#xdisableinlinecss
			disableInlineCSS?: bool
			...
		}
		...
	}

	// sitemap options
	//
	// The sitemap options
	// https://gohugo.io/templates/sitemap/#configuration
	sitemap?: close({
		"_merge"?: #mergeType

		// https://gohugo.io/configuration/sitemap/#changefreq
		changefreq?: "" | "always" | "hourly" | "daily" | "weekly" | "monthly" | "yearly" | "never"

		// https://gohugo.io/configuration/sitemap/#disable
		disable?: bool

		// https://gohugo.io/configuration/sitemap/#filename
		filename?: string

		// https://gohugo.io/configuration/sitemap/#priority
		priority?: matchN(1, [-1, >=0 & <=1])
	})

	// The designated directory for static files
	// https://gohugo.io/configuration/all/#staticdir
	staticDir?: strings.MinRunes(1)

	// The length of text in words to show in a .Summary
	// https://gohugo.io/getting-started/configuration/#summarylength
	summaryLength?: int & >=0

	// taxonomy options
	//
	// The taxonomy options
	// https://gohugo.io/content-management/taxonomies#configure-taxonomies
	taxonomies?: {
		"_merge"?: #mergeType

		// The default taxonomy
		// https://gohugo.io/content-management/taxonomies#configure-taxonomies
		tag?: strings.MinRunes(1)

		// The default taxonomy
		// https://gohugo.io/content-management/taxonomies#configure-taxonomies
		category?: strings.MinRunes(1)
		...
	}

	// Enable/disable printing template execution metrics to the
	// console
	// https://gohugo.io/troubleshooting/performance/#template-metrics
	templateMetrics?: bool

	// Enable/disable printing template execution improvement hints to
	// the console
	// https://gohugo.io/troubleshooting/performance/#template-metrics
	templateMetricsHints?: bool

	// Theme or Theme list
	// https://gohugo.io/hugo-modules/configuration/#module-configuration-imports
	theme?: matchN(>=1, [string, [...string]])

	// The directory where themes are stored
	// https://gohugo.io/getting-started/configuration/#themesdir
	themesDir?: strings.MinRunes(1)

	// The timeout for generating page contents
	// https://gohugo.io/getting-started/configuration/#timeout
	timeout?: =~"^\\d+s$"

	// The time zone
	// https://gohugo.io/getting-started/configuration/#timezone
	timeZone?: "Africa/Abidjan" | "Africa/Accra" | "Africa/Addis_Ababa" | "Africa/Algiers" | "Africa/Asmara" | "Africa/Asmera" | "Africa/Bamako" | "Africa/Bangui" | "Africa/Banjul" | "Africa/Bissau" | "Africa/Blantyre" | "Africa/Brazzaville" | "Africa/Bujumbura" | "Africa/Cairo" | "Africa/Casablanca" | "Africa/Ceuta" | "Africa/Conakry" | "Africa/Dakar" | "Africa/Dar_es_Salaam" | "Africa/Djibouti" | "Africa/Douala" | "Africa/El_Aaiun" | "Africa/Freetown" | "Africa/Gaborone" | "Africa/Harare" | "Africa/Johannesburg" | "Africa/Juba" | "Africa/Kampala" | "Africa/Khartoum" | "Africa/Kigali" | "Africa/Kinshasa" | "Africa/Lagos" | "Africa/Libreville" | "Africa/Lome" | "Africa/Luanda" | "Africa/Lubumbashi" | "Africa/Lusaka" | "Africa/Malabo" | "Africa/Maputo" | "Africa/Maseru" | "Africa/Mbabane" | "Africa/Mogadishu" | "Africa/Monrovia" | "Africa/Nairobi" | "Africa/Ndjamena" | "Africa/Niamey" | "Africa/Nouakchott" | "Africa/Ouagadougou" | "Africa/Porto-Novo" | "Africa/Sao_Tome" | "Africa/Timbuktu" | "Africa/Tripoli" | "Africa/Tunis" | "Africa/Windhoek" | "America/Adak" | "America/Anchorage" | "America/Anguilla" | "America/Antigua" | "America/Araguaina" | "America/Argentina/Buenos_Aires" | "America/Argentina/Catamarca" | "America/Argentina/ComodRivadavia" | "America/Argentina/Cordoba" | "America/Argentina/Jujuy" | "America/Argentina/La_Rioja" | "America/Argentina/Mendoza" | "America/Argentina/Rio_Gallegos" | "America/Argentina/Salta" | "America/Argentina/San_Juan" | "America/Argentina/San_Luis" | "America/Argentina/Tucuman" | "America/Argentina/Ushuaia" | "America/Aruba" | "America/Asuncion" | "America/Atikokan" | "America/Atka" | "America/Bahia" | "America/Bahia_Banderas" | "America/Barbados" | "America/Belem" | "America/Belize" | "America/Blanc-Sablon" | "America/Boa_Vista" | "America/Bogota" | "America/Boise" | "America/Buenos_Aires" | "America/Cambridge_Bay" | "America/Campo_Grande" | "America/Cancun" | "America/Caracas" | "America/Catamarca" | "America/Cayenne" | "America/Cayman" | "America/Chicago" | "America/Chihuahua" | "America/Coral_Harbour" | "America/Cordoba" | "America/Costa_Rica" | "America/Creston" | "America/Cuiaba" | "America/Curacao" | "America/Danmarkshavn" | "America/Dawson" | "America/Dawson_Creek" | "America/Denver" | "America/Detroit" | "America/Dominica" | "America/Edmonton" | "America/Eirunepe" | "America/El_Salvador" | "America/Ensenada" | "America/Fort_Nelson" | "America/Fort_Wayne" | "America/Fortaleza" | "America/Glace_Bay" | "America/Godthab" | "America/Goose_Bay" | "America/Grand_Turk" | "America/Grenada" | "America/Guadeloupe" | "America/Guatemala" | "America/Guayaquil" | "America/Guyana" | "America/Halifax" | "America/Havana" | "America/Hermosillo" | "America/Indiana/Indianapolis" | "America/Indiana/Knox" | "America/Indiana/Marengo" | "America/Indiana/Petersburg" | "America/Indiana/Tell_City" | "America/Indiana/Vevay" | "America/Indiana/Vincennes" | "America/Indiana/Winamac" | "America/Indianapolis" | "America/Inuvik" | "America/Iqaluit" | "America/Jamaica" | "America/Jujuy" | "America/Juneau" | "America/Kentucky/Louisville" | "America/Kentucky/Monticello" | "America/Knox_IN" | "America/Kralendijk" | "America/La_Paz" | "America/Lima" | "America/Los_Angeles" | "America/Louisville" | "America/Lower_Princes" | "America/Maceio" | "America/Managua" | "America/Manaus" | "America/Marigot" | "America/Martinique" | "America/Matamoros" | "America/Mazatlan" | "America/Mendoza" | "America/Menominee" | "America/Merida" | "America/Metlakatla" | "America/Mexico_City" | "America/Miquelon" | "America/Moncton" | "America/Monterrey" | "America/Montevideo" | "America/Montreal" | "America/Montserrat" | "America/Nassau" | "America/New_York" | "America/Nipigon" | "America/Nome" | "America/Noronha" | "America/North_Dakota/Beulah" | "America/North_Dakota/Center" | "America/North_Dakota/New_Salem" | "America/Nuuk" | "America/Ojinaga" | "America/Panama" | "America/Pangnirtung" | "America/Paramaribo" | "America/Phoenix" | "America/Port-au-Prince" | "America/Port_of_Spain" | "America/Porto_Acre" | "America/Porto_Velho" | "America/Puerto_Rico" | "America/Punta_Arenas" | "America/Rainy_River" | "America/Rankin_Inlet" | "America/Recife" | "America/Regina" | "America/Resolute" | "America/Rio_Branco" | "America/Rosario" | "America/Santa_Isabel" | "America/Santarem" | "America/Santiago" | "America/Santo_Domingo" | "America/Sao_Paulo" | "America/Scoresbysund" | "America/Shiprock" | "America/Sitka" | "America/St_Barthelemy" | "America/St_Johns" | "America/St_Kitts" | "America/St_Lucia" | "America/St_Thomas" | "America/St_Vincent" | "America/Swift_Current" | "America/Tegucigalpa" | "America/Thule" | "America/Thunder_Bay" | "America/Tijuana" | "America/Toronto" | "America/Tortola" | "America/Vancouver" | "America/Virgin" | "America/Whitehorse" | "America/Winnipeg" | "America/Yakutat" | "America/Yellowknife" | "Antarctica/Casey" | "Antarctica/Davis" | "Antarctica/DumontDUrville" | "Antarctica/Macquarie" | "Antarctica/Mawson" | "Antarctica/McMurdo" | "Antarctica/Palmer" | "Antarctica/Rothera" | "Antarctica/South_Pole" | "Antarctica/Syowa" | "Antarctica/Troll" | "Antarctica/Vostok" | "Arctic/Longyearbyen" | "Asia/Aden" | "Asia/Almaty" | "Asia/Amman" | "Asia/Anadyr" | "Asia/Aqtau" | "Asia/Aqtobe" | "Asia/Ashgabat" | "Asia/Ashkhabad" | "Asia/Atyrau" | "Asia/Baghdad" | "Asia/Bahrain" | "Asia/Baku" | "Asia/Bangkok" | "Asia/Barnaul" | "Asia/Beirut" | "Asia/Bishkek" | "Asia/Brunei" | "Asia/Calcutta" | "Asia/Chita" | "Asia/Choibalsan" | "Asia/Chongqing" | "Asia/Chungking" | "Asia/Colombo" | "Asia/Dacca" | "Asia/Damascus" | "Asia/Dhaka" | "Asia/Dili" | "Asia/Dubai" | "Asia/Dushanbe" | "Asia/Famagusta" | "Asia/Gaza" | "Asia/Harbin" | "Asia/Hebron" | "Asia/Ho_Chi_Minh" | "Asia/Hong_Kong" | "Asia/Hovd" | "Asia/Irkutsk" | "Asia/Istanbul" | "Asia/Jakarta" | "Asia/Jayapura" | "Asia/Jerusalem" | "Asia/Kabul" | "Asia/Kamchatka" | "Asia/Karachi" | "Asia/Kashgar" | "Asia/Kathmandu" | "Asia/Katmandu" | "Asia/Khandyga" | "Asia/Kolkata" | "Asia/Krasnoyarsk" | "Asia/Kuala_Lumpur" | "Asia/Kuching" | "Asia/Kuwait" | "Asia/Macao" | "Asia/Macau" | "Asia/Magadan" | "Asia/Makassar" | "Asia/Manila" | "Asia/Muscat" | "Asia/Nicosia" | "Asia/Novokuznetsk" | "Asia/Novosibirsk" | "Asia/Omsk" | "Asia/Oral" | "Asia/Phnom_Penh" | "Asia/Pontianak" | "Asia/Pyongyang" | "Asia/Qatar" | "Asia/Qostanay" | "Asia/Qyzylorda" | "Asia/Rangoon" | "Asia/Riyadh" | "Asia/Saigon" | "Asia/Sakhalin" | "Asia/Samarkand" | "Asia/Seoul" | "Asia/Shanghai" | "Asia/Singapore" | "Asia/Srednekolymsk" | "Asia/Taipei" | "Asia/Tashkent" | "Asia/Tbilisi" | "Asia/Tehran" | "Asia/Tel_Aviv" | "Asia/Thimbu" | "Asia/Thimphu" | "Asia/Tokyo" | "Asia/Tomsk" | "Asia/Ujung_Pandang" | "Asia/Ulaanbaatar" | "Asia/Ulan_Bator" | "Asia/Urumqi" | "Asia/Ust-Nera" | "Asia/Vientiane" | "Asia/Vladivostok" | "Asia/Yakutsk" | "Asia/Yangon" | "Asia/Yekaterinburg" | "Asia/Yerevan" | "Atlantic/Azores" | "Atlantic/Bermuda" | "Atlantic/Canary" | "Atlantic/Cape_Verde" | "Atlantic/Faeroe" | "Atlantic/Faroe" | "Atlantic/Jan_Mayen" | "Atlantic/Madeira" | "Atlantic/Reykjavik" | "Atlantic/South_Georgia" | "Atlantic/St_Helena" | "Atlantic/Stanley" | "Australia/ACT" | "Australia/Adelaide" | "Australia/Brisbane" | "Australia/Broken_Hill" | "Australia/Canberra" | "Australia/Currie" | "Australia/Darwin" | "Australia/Eucla" | "Australia/Hobart" | "Australia/LHI" | "Australia/Lindeman" | "Australia/Lord_Howe" | "Australia/Melbourne" | "Australia/North" | "Australia/NSW" | "Australia/Perth" | "Australia/Queensland" | "Australia/South" | "Australia/Sydney" | "Australia/Tasmania" | "Australia/Victoria" | "Australia/West" | "Australia/Yancowinna" | "Brazil/Acre" | "Brazil/DeNoronha" | "Brazil/East" | "Brazil/West" | "Canada/Atlantic" | "Canada/Central" | "Canada/Eastern" | "Canada/Mountain" | "Canada/Newfoundland" | "Canada/Pacific" | "Canada/Saskatchewan" | "Canada/Yukon" | "Chile/Continental" | "Chile/EasterIsland" | "Cuba" | "Egypt" | "Eire" | "Etc/GMT" | "Etc/GMT+0" | "Etc/GMT+1" | "Etc/GMT+10" | "Etc/GMT+11" | "Etc/GMT+12" | "Etc/GMT+2" | "Etc/GMT+3" | "Etc/GMT+4" | "Etc/GMT+5" | "Etc/GMT+6" | "Etc/GMT+7" | "Etc/GMT+8" | "Etc/GMT+9" | "Etc/GMT-0" | "Etc/GMT-1" | "Etc/GMT-10" | "Etc/GMT-11" | "Etc/GMT-12" | "Etc/GMT-13" | "Etc/GMT-14" | "Etc/GMT-2" | "Etc/GMT-3" | "Etc/GMT-4" | "Etc/GMT-5" | "Etc/GMT-6" | "Etc/GMT-7" | "Etc/GMT-8" | "Etc/GMT-9" | "Etc/GMT0" | "Etc/Greenwich" | "Etc/UCT" | "Etc/Universal" | "Etc/UTC" | "Etc/Zulu" | "Europe/Amsterdam" | "Europe/Andorra" | "Europe/Astrakhan" | "Europe/Athens" | "Europe/Belfast" | "Europe/Belgrade" | "Europe/Berlin" | "Europe/Bratislava" | "Europe/Brussels" | "Europe/Bucharest" | "Europe/Budapest" | "Europe/Busingen" | "Europe/Chisinau" | "Europe/Copenhagen" | "Europe/Dublin" | "Europe/Gibraltar" | "Europe/Guernsey" | "Europe/Helsinki" | "Europe/Isle_of_Man" | "Europe/Istanbul" | "Europe/Jersey" | "Europe/Kaliningrad" | "Europe/Kiev" | "Europe/Kirov" | "Europe/Lisbon" | "Europe/Ljubljana" | "Europe/London" | "Europe/Luxembourg" | "Europe/Madrid" | "Europe/Malta" | "Europe/Mariehamn" | "Europe/Minsk" | "Europe/Monaco" | "Europe/Moscow" | "Europe/Nicosia" | "Europe/Oslo" | "Europe/Paris" | "Europe/Podgorica" | "Europe/Prague" | "Europe/Riga" | "Europe/Rome" | "Europe/Samara" | "Europe/San_Marino" | "Europe/Sarajevo" | "Europe/Saratov" | "Europe/Simferopol" | "Europe/Skopje" | "Europe/Sofia" | "Europe/Stockholm" | "Europe/Tallinn" | "Europe/Tirane" | "Europe/Tiraspol" | "Europe/Ulyanovsk" | "Europe/Uzhgorod" | "Europe/Vaduz" | "Europe/Vatican" | "Europe/Vienna" | "Europe/Vilnius" | "Europe/Volgograd" | "Europe/Warsaw" | "Europe/Zagreb" | "Europe/Zaporozhye" | "Europe/Zurich" | "GB" | "GB-Eire" | "Hongkong" | "Iceland" | "Indian/Antananarivo" | "Indian/Chagos" | "Indian/Christmas" | "Indian/Cocos" | "Indian/Comoro" | "Indian/Kerguelen" | "Indian/Mahe" | "Indian/Maldives" | "Indian/Mauritius" | "Indian/Mayotte" | "Indian/Reunion" | "Iran" | "Israel" | "Jamaica" | "Japan" | "Kwajalein" | "Libya" | "Mexico/BajaNorte" | "Mexico/BajaSur" | "Mexico/General" | "Navajo" | "NZ" | "NZ-CHAT" | "Pacific/Apia" | "Pacific/Auckland" | "Pacific/Bougainville" | "Pacific/Chatham" | "Pacific/Chuuk" | "Pacific/Easter" | "Pacific/Efate" | "Pacific/Enderbury" | "Pacific/Fakaofo" | "Pacific/Fiji" | "Pacific/Funafuti" | "Pacific/Galapagos" | "Pacific/Gambier" | "Pacific/Guadalcanal" | "Pacific/Guam" | "Pacific/Honolulu" | "Pacific/Johnston" | "Pacific/Kanton" | "Pacific/Kiritimati" | "Pacific/Kosrae" | "Pacific/Kwajalein" | "Pacific/Majuro" | "Pacific/Marquesas" | "Pacific/Midway" | "Pacific/Nauru" | "Pacific/Niue" | "Pacific/Norfolk" | "Pacific/Noumea" | "Pacific/Pago_Pago" | "Pacific/Palau" | "Pacific/Pitcairn" | "Pacific/Pohnpei" | "Pacific/Ponape" | "Pacific/Port_Moresby" | "Pacific/Rarotonga" | "Pacific/Saipan" | "Pacific/Samoa" | "Pacific/Tahiti" | "Pacific/Tarawa" | "Pacific/Tongatapu" | "Pacific/Truk" | "Pacific/Wake" | "Pacific/Wallis" | "Pacific/Yap" | "Poland" | "Portugal" | "PRC" | "ROC" | "Singapore" | "US/Alaska" | "US/Aleutian" | "US/Arizona" | "US/Central" | "US/East-Indiana" | "US/Eastern" | "US/Hawaii" | "US/Indiana-Starke" | "US/Michigan" | "US/Mountain" | "US/Pacific" | "US/Samoa"

	// The site title
	// https://gohugo.io/getting-started/configuration/#title
	title?: string

	// The title case style
	// https://gohugo.io/getting-started/configuration/#titlecasestyle
	titleCaseStyle?: "ap" | "chicago" | "go" | "firstupper" | "none"

	// Enable/disable adding file extensions to urls
	// https://gohugo.io/getting-started/configuration/#uglyurls
	uglyURLs?: bool

	// Enable/disable watching filesystem for changes and recreating
	// as needed
	// https://gohugo.io/getting-started/configuration/#watch
	watch?: bool

	#cascade: {
		aliases?: #uniqueStringArray
		audio?:   #uniqueStringArray

		// https://gohugo.io/content-management/build-options/
		build?: {
			// https://gohugo.io/content-management/build-options/#list
			list?: "always" | "local" | "never"

			// https://gohugo.io/content-management/build-options/#publishresources
			publishResources?: bool

			// https://gohugo.io/content-management/build-options/#render
			render?: "always" | "link" | "never"
			...
		}

		// The datetime
		// https://gohugo.io/content-management/front-matter#predefined
		date?: strings.MinRunes(1)

		// The description
		// https://gohugo.io/content-management/front-matter#predefined
		description?: string

		// Specify that the content is (not) the draft
		// https://gohugo.io/content-management/front-matter#predefined
		draft?: bool

		// The expire date
		// https://gohugo.io/content-management/front-matter#predefined
		expiryDate?: strings.MinRunes(1)

		// Specify that the content is (not) the headless bundle
		// https://gohugo.io/content-management/front-matter#predefined
		headless?: bool
		images?:   #uniqueStringArray

		// Specify that the page language is (not) the CJK language
		// https://gohugo.io/content-management/front-matter#predefined
		isCJKLanguage?: bool
		keywords?:      #uniqueStringArray

		// The layout
		// https://gohugo.io/content-management/front-matter#predefined
		layout?: strings.MinRunes(1)

		// The last modification time
		// https://gohugo.io/content-management/front-matter#predefined
		lastmod?: strings.MinRunes(1)

		// The link title
		// https://gohugo.io/content-management/front-matter#predefined
		linkTitle?: strings.MinRunes(1)

		// https://gohugo.io/content-management/front-matter#predefined
		markup?: "rst" | "md"

		// https://gohugo.io/content-management/menus/
		menus?: matchN(1, [[...string], {
			[string]: {
				identifier?: string
				name?:       string
				params?: {
					...
				}
				parent?: string
				post?:   string
				pre?:    string
				weight?: matchN(0, [0]) & int
				...
			}
		}])

		// The last modification time
		// https://gohugo.io/content-management/front-matter#predefined
		modified?: strings.MinRunes(1)
		outputs?:  #outputFormats
		params?: {
			...
		}

		// The publish date
		// https://gohugo.io/content-management/front-matter#predefined
		pubdate?: strings.MinRunes(1)

		// The publish date
		// https://gohugo.io/content-management/front-matter#predefined
		publishDate?: strings.MinRunes(1)

		// The publish date
		// https://gohugo.io/content-management/front-matter#predefined
		published?: strings.MinRunes(1)

		// resource options
		//
		// The resource options
		// https://gohugo.io/content-management/front-matter#predefined
		resources?: close({
			// The value for `Name`
			// https://gohugo.io/content-management/page-resources/#page-resources-metadata
			name?: strings.MinRunes(1)

			// The value for `Title`
			// https://gohugo.io/content-management/page-resources/#page-resources-metadata
			title?: strings.MinRunes(1)

			// param options
			//
			// The param options
			// https://gohugo.io/content-management/page-resources/#page-resources-metadata
			params?: [string]: _
		})
		sitemap?: {
			// https://gohugo.io/configuration/sitemap/#changefreq
			changefreq?: "" | "always" | "hourly" | "daily" | "weekly" | "monthly" | "yearly" | "never"

			// https://gohugo.io/configuration/sitemap/#disable
			disable?: bool
			priority?: matchN(1, [-1, >=0 & <=1])
			...
		}
		series?: #uniqueStringArray

		// The slug
		// https://gohugo.io/content-management/front-matter#predefined
		slug?: strings.MinRunes(1)

		// The summary
		// https://gohugo.io/content-management/front-matter#predefined
		summary?: strings.MinRunes(1)

		// The front matter default
		// https://gohugo.io/content-management/front-matter#front-matter-cascade
		target?: close({
			environment?: strings.MinRunes(1)

			// The glob pattern matching the content path below /content
			// https://gohugo.io/content-management/front-matter#front-matter-cascade
			path?: strings.MinRunes(1)

			// The glob pattern matching the page's kind
			// https://gohugo.io/content-management/front-matter#front-matter-cascade
			kind?: strings.MinRunes(1)

			// The glob pattern matching the page's language
			// https://gohugo.io/content-management/front-matter#front-matter-cascade
			lang?: strings.MinRunes(1)
		})

		// The title
		// https://gohugo.io/content-management/front-matter#predefined
		title?:          strings.MinRunes(1)
		translationKey?: strings.MinRunes(1)

		// The type
		// https://gohugo.io/content-management/front-matter#predefined
		type?: strings.MinRunes(1)

		// The expire date
		// https://gohugo.io/content-management/front-matter#predefined
		unpublishdate?: strings.MinRunes(1)

		// The url
		// https://gohugo.io/content-management/front-matter#predefined
		url?:    strings.MinRunes(1)
		videos?: #uniqueStringArray

		// The weight
		// https://gohugo.io/content-management/front-matter#predefined
		weight?: int
		...
	}

	// Length of time expressed in seconds (s), minutes (m), and hours
	// (h)
	#duration: matchN(1, [=~"^[0-9smh]*$" & strings.MinRunes(1), 0 & int])

	#hugoVersion: =~"^\\d+\\.\\d+\\.\\d+.*$"

	// Merge configuration from themes
	// https://gohugo.io/getting-started/configuration/#merge-configuration-from-themes
	#mergeType: "none" | "shallow" | "deep"

	#mounts: [...close({
		// The source path
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		source!: strings.MinRunes(1)

		// The target path
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		target!: strings.MinRunes(1)

		// Whether to disable watching
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		disableWatch?: bool

		// The language code
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		lang?: strings.MinRunes(1)

		// The included files
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		includeFiles?: matchN(1, [string, list.UniqueItems() & [...string]])

		// The excluded files
		// https://gohugo.io/hugo-modules/configuration/#module-configuration-mounts
		excludeFiles?: matchN(1, [string, list.UniqueItems() & [...string]])
	})]

	#outputFormats: [string]: close({
		// The identifier
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		name?: strings.MinRunes(1)

		// The media type
		// https://gohugo.io/templates/output-formats/#media-types
		mediaType?: string

		// The path
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		path?: strings.MinRunes(1)

		// The base filename for the list filenames
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		baseName?: string

		// https://gohugo.io/templates/output-formats/#configure-output-formats
		rel?: string

		// The replacement for `http://` or `https://` in `baseURL`
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		protocol?: string

		// Enable/disable Go's plain text templates parser for the
		// templates
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		isPlainText?: bool

		// https://gohugo.io/templates/output-formats/#configure-output-formats
		isHTML?: bool

		// Enable/disable adding file extensions to urls
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		noUgly?: bool

		// Include/exclude this format in an AlternativeOutputFormats
		// format listing
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		notAlternative?: bool

		// Enable/disable .Permalink and .RelPermalink return the
		// rendering output format
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		permalinkable?: bool

		// The weight
		// https://gohugo.io/templates/output-formats/#configure-output-formats
		weight?: int
	})

	#permalinkConfiguration: matchN(1, [#permalinkDefinition, {
		[string]: #permalinkDefinition
	}])

	// A permalink
	#permalinkDefinition: string

	#segmentIncludesExcludes: {
		// A glob pattern matching the page kind
		// https://gohugo.io/configuration/segments/#kind
		kind?: string

		// A glob pattern matching the page language
		// https://gohugo.io/configuration/segments/#lang
		lang?: string

		// A glob pattern matching the page output format
		// https://gohugo.io/configuration/segments/#output
		output?: string

		// A glob pattern matching the page’s logical path
		// https://gohugo.io/configuration/segments/#path
		path?: string
		...
	}

	#stringOrStringArray: matchN(1, [strings.MinRunes(1), [...strings.MinRunes(1)]])

	#uniqueStringArray: list.UniqueItems() & [...strings.MinRunes(1)]

	// media menu options
	//
	// The menu options
	// https://gohugo.io/content-management/menus/#add-non-content-entries-to-a-menu
	_#defs: "/properties/menus": {
		"_merge"?: #mergeType
		{[!~"^(_merge)$"]: [...close({
			// Required when two or more menu entries have the same name
			// https://gohugo.io/content-management/menus/#properties-front-matter
			identifier?: strings.MinRunes(1)

			// The text to display when rendering the menu entry.
			// https://gohugo.io/content-management/menus/#properties-front-matter
			name?: strings.MinRunes(1)

			// Required for child entries in a nested menu.
			// https://gohugo.io/content-management/menus/#properties-front-matter
			parent?: string

			// https://gohugo.io/content-management/menus/#add-non-content-entries-to-a-menu
			post?: string

			// https://gohugo.io/content-management/menus/#add-non-content-entries-to-a-menu
			pre?: string

			// https://gohugo.io/content-management/menus/#add-non-content-entries-to-a-menu
			title?: string

			// A non-zero integer indicating the entry's position relative the
			// root of the menu, or to its parent for a child entry
			// https://gohugo.io/content-management/menus/#properties-front-matter
			weight?: int

			// Required for internal links.
			// https://gohugo.io/content-management/menus/#properties-site-configuration
			pageRef?: string

			// Required for external links.
			// https://gohugo.io/content-management/menus/#properties-site-configuration
			url?: string

			// User-defined properties for the menu entry.
			// https://gohugo.io/content-management/menus/#properties-front-matter
			params?: {
				...
			}
		})]}
	}
	...
}
