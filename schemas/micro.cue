// A micro editor config schema
package mypackage

import (
	"strings"
	"list"
)

#Micro: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/micro.json")
	close({
		// Whether to use the same indentation as a previous line
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		autoindent?: bool

		// A delay between automatic saves
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		autosave?: int & >=0

		// Whether attempt to use super user privileges
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		autosu?: bool

		// Whether to backup all open buffers
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		backup?: bool

		// A directory to store backups
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		backupdir?: string

		// Whether to show a basename instead of a full path
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		basename?: bool

		// A way to access the system clipboard
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		clipboard?: "external" | "terminal" | "internal"

		// A position to display a column
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		colorcolumn?: int & >=0

		// A color scheme
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		colorscheme?: "atom-dark" | "bubblegum" | "cmc-16" | "cmc-tc" | "darcula" | "default" | "dracula-tc" | "dukedark-tc" | "dukelight-tc" | "dukeubuntu-tc" | "geany" | "gotham" | "gruvbox" | "gruvbox-tc" | "material-tc" | "monokai-dark" | "monokai" | "one-dark" | "railscast" | "simple" | "solarized" | "solarized-tc" | "sunny-day" | "twilight" | "zenburn"

		// Whether to highlight a line with a cursor with a different
		// color
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		cursorline?: bool

		// Whether to display diff inticators before lines
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		diffgutter?: bool

		// Divider chars for vertical and horizontal splits
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		divchars?: string

		// Whether to use inversed color scheme colors for splits
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		divreverse?: bool

		// An encoding used to open and save files
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		encoding?: string

		// Whether to add a missing trailing new line
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		eofnewline?: bool

		// Whether to use a fast algorithm to determine whether a file is
		// changed
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		fastdirty?: bool

		// A line ending format
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		fileformat?: "unix" | "dos"

		// A filetype for the current buffer
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		filetype?: string

		// Whether to highlight all instances of a searched text after a
		// successful search
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		hlsearch?: bool

		// Whether to enable an incremental search in `Find` prompt
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		incsearch?: bool

		// Whether to perform case-insensitive searches
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		ignorecase?: bool

		// An indentation character
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		indentchar?: strings.MaxRunes(1)

		// Whether to enable a line at the bottom where messages are
		// printed
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		infobar?: bool

		// Whether add a whitespace while using autoindent
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		keepautoindent?: bool

		// Whether to display nano-style key menu at the bottom
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		keymenu?: bool

		// Whether to underline matching braces
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		matchbrace?: bool

		// Whether to create missing directories
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		mkparents?: bool

		// Whether to enable mouse support
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		mouse?: bool

		// Whether to treat characters sent from the terminal in a single
		// chunk as a paste event
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		paste?: bool

		// Whether to extract a line number and a column to open files
		// with from file names
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		parsecursor?: bool

		// Whether to permanently save backups
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		permbackup?: bool

		// A file with list of plugin channels
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		pluginchannels?: string

		// Plugin repositories
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		pluginrepos?: list.UniqueItems() & [...string]

		// Whether to forbid buffer editing
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		readonly?: bool

		// Whether to remove trailing whitespaces
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		rmtrailingws?: bool

		// Whether to display line numbers
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		ruler?: bool

		// Whether to display relative line numbers
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		relativeruler?: bool

		// Whether to save cursor position in files
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		savecursor?: bool

		// Whether to save command history between closing and re-opening
		// editor
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		savehistory?: bool

		// Whether to save undo after closing file
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		saveundo?: bool

		// Whether to save undo after closing file
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		scrollbar?: bool

		// A margin at which a view starts scrolling when a cursor
		// approaches an edge of a view
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		scrollmargin?: int

		// Line count to scroll for one scroll event
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		scrollspeed?: int

		// Whether to add a leading whitespace while pasting multiple
		// lines
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		smartpaste?: bool

		// Whether to wrap long lines
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		softwrap?: bool

		// Whether to create a new horizontal split below the current one
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		splitbottom?: bool

		// Whether to create a new vertical split right of the current one
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		splitright?: bool

		// Format string of left-justified part of the statusline
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		statusformatl?: string

		// Format string of right-justified part of the statusline
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		statusformatr?: string

		// Whether to display a status line
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		statusline?: string

		// A super user command
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		sucmd?: string

		// Whether to enable a syntax highlighting
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		syntax?: bool

		// Whether to navigate spaces at the beginning of lines as if they
		// are tabs
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		tabmovement?: bool

		// Whether to invert tab character colors
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		tabhighlight?: bool

		// Whether to reverse tab bar colors
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		tabreverse?: bool

		// A tab size
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		tabsize?: int

		// Whether to use spaces instead of tabs
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		tabstospaces?: bool

		// Whether to use primary clipboard to copy selections in the
		// background
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		useprimary?: bool

		// Whether to wrap long lines by words
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		wordwrap?: bool

		// Whether to assume that the current terminal is `xterm`
		// https://github.com/zyedidia/micro/blob/master/runtime/help/options.md#options
		xterm?: bool
	})
}
