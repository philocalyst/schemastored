// dein.vim
//
// A schema for config of dein.vim
// (https://github.com/Shougo/dein.vim/blob/f93be8c/doc/dein.txt#L963)
package mypackage

#Dein: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/dein.json")
	close({
		// Definition properties table for installing a vim plugin
		//
		// Definition properties table for installing a vim plugin.
		// It is converted to |dein#add()|.
		plugins!: [...#Plugin]

		// ftplugin definition
		//
		// '_' key is executed after all ftplugin.
		// '{filetype}' key is executed {filetype} ftplugin.
		// You can define multiple filetypes by '{filetype1}_{filetype2}'
		// key.
		ftplugin?: close({
			// all filetypes
			//
			// '_' key is executed after all ftplugin.
			"_"?: string

			{[=~"^[0-9a-zA-Z].+$" & !~"^(_)$"]: string}
		})

		// hook_add definition
		//
		// It is the global |dein-options-hook_add|.
		// It is executed in |dein#end()|.
		hook_add?: string

		// It is converted to |dein-toml-hook_add|
		//
		// It is converted to |dein-toml-hook_add|
		// "plugins" key is needed.
		multiple_plugins?: [...#MultiplePlugins]
	})

	#: "on_map-array": matchN(1, [#."on_map-array1", #."on_map-array2"])

	#: "on_map-array1": [...#."on_map-string"]

	#: "on_map-array2": [...#."vim-mode-key-mapping-string"]

	#: "on_map-dict": close({
		{[=~"^[nvxsomilct]+$"]: matchN(1, [#."vim-mode-key-mapping-string", #."on_map-array2"])}
	})

	#: "on_map-string": matchN(1, [#."vim-mode-key-pattern-string" & string, #."vim-mode-key-mapping-string" & string])

	// repo name pattern
	//
	// If {repo} starts with github user name (ex:'Shougo/dein.vim'),
	// dein will install github plugins.
	#: "repo-string-pattern": =~"^[a-zA-Z-_0-9]+/[a-zA-Z-_0-9\\.]+$"

	#: "vim-mode-key-mapping-string": string

	#: "vim-mode-key-pattern-string": =~"^[nvxsomilct]+$"

	#ArrayOrString: matchN(1, [[...string], string])

	#Boolean: matchN(1, [bool, 0 | 1])

	// Pattern for multiple definition of vim plugin
	#MultiplePlugins: close({
		// plugins
		//
		// The repository URI or local repository directory path.
		plugins!: [...#."repo-string-pattern"]
	})

	// path
	#Path: =~"^[~|/][a-zA-Z-_0-9/\\.~]+$"

	// Pattern for a definition of vim plugin
	#Plugin: close({
		// repository.
		//
		// The repository URI or local repository directory path.
		repo!: matchN(1, [#Url, #Path, #."repo-string-pattern"])

		// An augroup name that the plugin uses for |VimEnter| or
		// |GUIEnter| autocmd events.
		augroup?: string

		// Specify the build script. This command is executed by
		// |system()| in the plugin runtimepath. Note: In previous
		// versions of dein, build could also be of type dictionary, but
		// that is now deprecated. Please use
		// |dein-options-hook_post_update| instead.
		build?:   string
		depends?: #ArrayOrString
		frozen?:  #Boolean

		// '_' key is executed after all ftplugin. '{filetype}' key is
		// executed {filetype} ftplugin.
		ftplugin?: close({
			// all filetypes
			//
			// '_' key is executed after all ftplugin.
			"_"?: string

			{[=~"^[0-9a-zA-Z].+$" & !~"^(_)$"]: string}
		})

		// If set to v:false, dein doesn't register the plugin, i.e. the
		// plugin will be disabled. If it is String, dein will eval it.
		// If you don't set it, dein will register (enable) the plugin
		if?: matchN(>=1, [bool, int, string])

		// If set to v:true, dein doesn't add the path to 'runtimepath'
		// automatically. If you don't set it, dein will set it
		// automatically when the conditions are met. Note: You should
		// not specify the plugins which have no 'plugin/' directory as
		// lazy load plugins. It is meaningless and just increases the
		// overhead. You can get the no meaning lazy plugins by
		// |dein#check_lazy_plugins()|.
		lazy?: matchN(>=1, [bool, int])
		merged?:         #Boolean
		merge_ftdetect?: #Boolean

		// Specify the name of the plugin. This is used for dein
		// management and other functions. If it is omitted, the tail of
		// the repository name will be used. Note: Must be unique across
		// the all plugin. If the plugin name conflicts with another
		// plugin, dein will overwrite the previous settings with the new
		// one. If the repo tail is bound to conflict, you can set the
		// 'name' option manually to prevent overwriting an existing
		// plugin setting.
		name?: string

		// Specify the normalized name of the plugin. If omitted, dein
		// will normalize the tail of the repository name. Note: Must be
		// unique across all plugins.
		normalized_name?: string
		on_cmd?:          #ArrayOrString
		on_event?:        #ArrayOrString
		on_func?:         #ArrayOrString
		on_ft?:           #ArrayOrString

		// If it is evaluated and it is non-zero, dein will
		// call|dein#source()|.The default evaluate timings are
		// 'BufRead', 'BufNewFile','VimEnter' and 'FileType'.If
		// |dein-options-on_event| exists, it is evaluated
		// when|dein-options-on_event|.
		on_if?:  string
		on_lua?: #ArrayOrString

		// If it is the Dictionary, the key is {mode} and the items
		// are{mapping} or [{mapping1}, {mapping2}, ...].If it is the
		// List, the items are {mapping} or [{mode},{mapping1},
		// [{mapping2}, ...]].If {mode} is omitted, 'nx' is used.
		on_map?: matchN(1, [#."on_map-dict", #."on_map-array", #."on_map-string"])
		on_path?:   #ArrayOrString
		on_source?: #ArrayOrString
		overwrite?: #Boolean

		// Specify the plugin downloaded path.
		path?: string

		// Specify a revision number or branch/tag name. If it is '*' in
		// 'git' type, dein will use latest released tag.You can specify
		// the wildcards like '0.*'.Note: If the type is 'raw', rev must
		// be hash number.
		rev?: string

		// Specify the runtime path. You can use it when the repository
		// has the Vim plugin in a subdirectory.For example:
		// https://github.com/rstacruz/sparkup If it is empty string,
		// dein will not add the path to'runtimepath'
		rtp?: string

		// Specify the script type. It is useful for non-official
		// categorized plugins. For example: 'indent', 'plugin',
		// 'ftplugin', ... Note: You must not specify it for categorized
		// plugins.
		script_type?: "indent" | "plugin" | "colors" | "ftplugin"

		// The time of timeout seconds when updating/installing plugins.
		// If omit it, |g:dein#install_process_timeout| will be used.
		timeout?: int
		trusted?: #Boolean

		// Specify the repository type. If it is omitted, a guess is made
		// based on {repository}.
		type?: "none" | "raw" | "git"

		// The history depth for 'git clone'.
		// If omitted, |g:dein#types#git#clone_depth| is used. If it is
		// than 0, dein clones the repository by shallow clone. Shallow
		// clone feature saves your repository clone time. But it has
		// problems in some repository.
		// Note: This attribute is available in git type only.
		//
		// https://github.com/Shougo/neobundle.vim/issues/81
		// https://github.com/Homebrew/homebrew/issues/12024
		type__depth?: int

		// It is executed after the line is parsed. Note: You cannot call
		// plugin function in 'hook_add'. Because the plugin is not
		// sourced when 'hook_add'.
		hook_add?: string

		// It is executed after the all plugins are updated.
		hook_done_update?: string

		// It is executed after plugins are sourced. Note: In Vim
		// initializing, you must call the 'hook_post_source' hooks
		// manually in |VimEnter| if needed.
		hook_post_source?: string

		// It is executed after the plugins are updated.
		hook_post_update?: string

		// It is executed before plugins are sourced. Note: The 'sourced'
		// means after |dein#end()| or when |VimEnter| or autoloaded.
		// 'type': 'string',
		hook_source?: string

		// Lua language string hook instead of Vim script.
		// It is converted to "hook_add" key.
		lua_add?: string

		// Lua language string hook instead of Vim script.
		// It is converted to "hook_source" key.
		lua_source?: string
	})

	// path
	#Url: =~"^https?:\\/\\/(www\\.)?[-a-zA-Z0-9@:%._\\+~#=]{1,256}\\.[a-zA-Z0-9()]{1,6}\\b([-a-zA-Z0-9()@:%_\\+.~#?&//=]*)$"
}
