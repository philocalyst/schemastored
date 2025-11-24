// Minecraft Custom Main Menu Mod Schema
//
// A schema describing the structure of the JSON configuration
// files used by the Custom Main Menu Minecraft mod.
package mypackage

import "list"

#Minecraft_custom_main_menu_mod: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-custom-main-menu-mod.json")

	// A dictionary of image definitions which specify images to be
	// displayed on the current menu.
	images?: close({
		{[=~"^.*$"]: #image}
	})

	// A dictionary of button definitions which specify buttons to be
	// displayed on the current menu.
	buttons?: close({
		{[=~"^.*$"]: #button}
	})

	// A dictionary of label definitions which specify text labels to
	// be displayed on the current menu.
	labels?: close({
		{[=~"^.*$"]: #label}
	})

	// A dictionary of special properties such as splash texts,
	// backgrounds, and panoramas.
	other?: matchN(4, [{
		"splash-text"?: #splashText
		...
	}, {
		background?: #background
		...
	}, {
		panorama?: #panorama
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		background!: _
		panorama!:   _
		...
	}]) & {
		...
	}])

	#alignment: {
		// The alignment of the element relative to the screen.
		alignment?: "top_right" | "top_left" | "top_center" | "right_center" | "left_center" | "center" | "button" | "bottom_right" | "bottom_left" | "bottom_center"
		...
	}

	// A regular background of the current menu. Can be a static
	// image, a slideshow, or the default background of eg. the
	// options menu.
	//
	// Notice that you cannot have both a background image and a
	// panorama at the same time.
	#background: matchN(1, [{
		// An image resource identifier representing an an image to be
		// displayed.
		image!: string

		// The image sizing/positioning mode.
		mode?: matchN(>=1, ["fill", "stretch", "center", "tile"])
		slideshow?: #slideshow
		...
	}, "options"])

	// A button definition. Buttons execute actions when clicked,
	// which can be: opening a GUI (including custom ones),
	// connecting to a server, opening a link, or loading a world.
	#button: matchN(3, [#rect & {
		...
	}, #alignment & {
		...
	}, {
		// A text resource identifier representing the text to be
		// displayed on the button. Can be an empty string - this is
		// useful when you want to create an 'icon button' through the
		// 'texture' property.
		text!: string

		// A text resource identifier representing the text to be
		// displayed on the button when the mouse hovers over it.
		hoverText?: string

		// The color of the text on the button. Has to be a hexadecimal
		// color value represented as a decimal number.
		normalTextColor?: int

		// The color of the text on the button when the mouse hovers over
		// it. Has to be a hexadecimal color value represented as a
		// decimal number.
		hoverTextColor?: int

		// The offset on the X-axis of the text inside the button.
		textOffsetX?: int

		// The offset on the Y-axis of the text inside the button.
		textOffsetY?: int

		// An image resource identifier representing the image to be
		// displayed on the button i.e. the button's texture/background
		// image. The image has to contain a normal and a hovered version
		// of the button, one on top of the other.
		texture?: string

		// The width of the button's texture/background image in pixels.
		// By default it is the same width as the button.
		imageWidth?: int

		// The height of the button's texture/background image in pixels.
		// By default it is the same height as the button.
		imageHeight?: int

		// An audio resource identifier representing the sound to be
		// played when the button is pressed.
		pressSound?: string

		// An audio resource identifier representing the sound to be
		// played when the mouse hovers over the button.
		hoverSound?: string

		// A text resource identifier representing the text to be
		// displayed in a tooltip when the mouse hovers over the button.
		tooltip?: string
		action?:  #buttonAction

		// The ID of a button added by another mod.
		//
		// Custom Main Menu removes all buttons added by other mods
		// because they don't fit the schema used by CMM.
		//
		// Using Wrapped Buttons you can create buttons that mimic the
		// functionality of those removed buttons, with the added
		// capability of being able to define and customize them like any
		// other CMM button.
		//
		// For them to work you need to find out the button ID of the
		// button you want to re-add - look into your latest FML client
		// log and search for 'wrapped button'. All removed mod buttons
		// are logged with their respective button ID.
		wrappedButton?: string
		...
	}])

	// The action to be executed when the button is clicked.
	#buttonAction: matchN(5, [matchIf({
		type!: "openLink"
		...
	}, {
		// The URL to be opened.
		link!: string
		...
	}, _) & {
		...
	}, matchIf({
		type!: "openGui"
		...
	}, {
		// The name of the GUI to be opened. Can also be a custom GUI ID.
		gui!: "mods" | "singleplayer" | "singleplayer.createworld" | "multiplayer" | "options" | "languages" | "options.resourcepacks" | "options.snooper" | "options.sounds" | "options.video" | "options.controls" | "options.multiplayer"
		...
	}, _) & {
		...
	}, matchIf({
		type!: "connectToServer"
		...
	}, {
		// The IP address of the server to connect to.
		ip!: string
		...
	}, _) & {
		...
	}, matchIf({
		type!: "loadWorld"
		...
	}, {
		// The name of the directory the save is located in (in the saves
		// folder).
		dirName!: string

		// Not really necessary, but might appear as the name of the save
		// in certain dialogs while loading the world.
		saveName?: string
		...
	}, _) & {
		...
	}, matchIf({
		type!: "openFolder"
		...
	}, {
		// The name of the folder to be opened (with the .minecraft folder
		// as the root).
		folderName!: string
		...
	}, _) & {
		...
	}]) & {
		type?: matchN(>=1, ["openLink", "openGui", "connectToServer", "loadWorld", "openFolder", "quit", "refresh"])
		...
	}

	// An image definition.
	#image: matchN(3, [#rect & {
		...
	}, #alignment & {
		...
	}, {
		// An image resource identifier representing the image to be
		// displayed.
		image!: string

		// An image resource identifier representing the image to be
		// displayed when the mouse hovers over the image.
		hoverImage?: string
		slideshow?:  #slideshow
		...
	}])

	// A label definition. Labels are used to display text on the
	// screen.
	#label: matchN(3, [#size & {
		...
	}, #alignment & {
		...
	}, {
		// A text resource identifier representing the text to be
		// displayed.
		text!: string

		// A text resource identifier representing the text to be
		// displayed when the mouse hovers over it.
		hoverText?: string

		// The multiplier of the font size. 2 would be twice as big, 0.5
		// would be half as big, etc. The default font size is 1.
		fontSize?: int

		// The color of the text. Has to be a hexadecimal color value
		// represented as a decimal number.
		color?: int

		// The color of the text when the mouse hovers over it. Has to be
		// a hexadecimal color value represented as a decimal number.
		hoverColor?: int

		// The anchor of the text. Makes the text left, center, or right
		// aligned.
		anchor?: "start" | "middle" | "end"

		// An audio resource identifier representing a sound to play when
		// the label is pressed.
		pressSound?: string

		// An audio resource identifier representing a sound to play when
		// the mouse hovers over the label.
		hoverSound?: string
		...
	}])

	// A panorama background of the current menu, made up of 6 images.
	//
	// Notice that you cannot have both a background image and a
	// panorama at the same time
	#panorama: {
		// Either a list of image resource identifiers representing images
		// to be displayed in the panorama, or a single image resource
		// identifier in the form of a string.
		images?: matchN(1, [list.MaxItems(6) & [...string] & [_, _, _, _, _, _, ...], string])

		// Whether the panorama should be blurred.
		blur?: bool

		// Whether the panorama should have a top-to-bottom white-to-back
		// gradient overlay.
		gradient?: bool

		// Whether the panorama should spin like normal.
		animate?: bool

		// The integer multiple of the speed of the panorama animation. 1
		// is the default speed, 2 is double the speed, -1 makes it play
		// in reverse, etc.
		animationSpeed?: int

		// At which position the panorama should start from (or stay at,
		// if 'animate' is false).
		//
		// TODO: What is the range and step of this property?
		position?: int

		// Synced is a property for slideshows, panoramas and splash texts
		// on the current menu.
		//
		// If it is set to true, instead of creating a new
		// slideshow/panorama/splash text instance each time, the current
		// menu will use the same one as the main menu. Therefore the
		// panorama and/or the slideshow will continue to run where they
		// left off when switching GUIs, and the splash text will stay
		// the same.
		//
		// Notice that this property should only be set on the GUIs you
		// want synced to the main menu, not on the main menu itself.
		// Also if the main menu doesn't have a slideshow/panorama/splash
		// text but you set it to sync in another menu, your game will
		// probably crash.
		//
		// Notice that synced only works on a background slideshow, it
		// will have no effect on an image that is a slideshow.
		synced?: bool
		...
	}

	// A definition for the position of an element.
	#position: {
		// The offset on the X-axis of the element on the screen from the
		// alignment position.
		// For example: if the alignment is set to 'top_center' and the
		// posX is set to 0, the element's left edge will be aligned with
		// the center of the screen.
		// If posY is also set to 0, the element's top edge will be at the
		// top of the screen.
		posX?: int

		// The offset on the Y-axis of the element on the screen from the
		// alignment position.
		// For example: if the alignment is set to 'top_center' and the
		// posX is set to 0, the element's left edge will be aligned with
		// the center of the screen.
		// If posY is also set to 0, the element's top edge will be at the
		// top of the screen.
		posY?: int
		...
	}

	// A definition for a rectangular area. Can be used to define the
	// position and size of buttons, images, and other elements.
	#rect: matchN(2, [#size & {
		...
	}, #position & {
		...
	}])

	// A definition for the size of an element.
	#size: {
		// The width of the element in pixels.
		width?: int

		// The height of the element in pixels.
		height?: int
		...
	}

	// Defines the image as a slideshow, which cycles through various
	// images, having a fading transition between them.
	#slideshow: {
		// A list of An image resource identifiers representing the images
		// to be displayed in the slideshow.
		images!: [...string]

		// The duration in Minecraft ticks that each image in the
		// slideshow is displayed for before transitioning to the next.
		displayDuration!: int

		// The duration in Minecraft ticks that the transition between
		// images in the slideshow lasts for.
		fadeDuration!: int

		// Whether the order of the images should be shuffled each time
		// Minecraft runs.
		shuffle?: bool

		// Synced is a property for slideshows, panoramas and splash texts
		// on the current menu.
		//
		// If it is set to true, instead of creating a new
		// slideshow/panorama/splash text instance each time, the current
		// menu will use the same one as the main menu. Therefore the
		// panorama and/or the slideshow will continue to run where they
		// left off when switching GUIs, and the splash text will stay
		// the same.
		//
		// Notice that this property should only be set on the GUIs you
		// want synced to the main menu, not on the main menu itself.
		// Also if the main menu doesn't have a slideshow/panorama/splash
		// text but you set it to sync in another menu, your game will
		// probably crash.
		//
		// Notice that synced only works on a background slideshow, it
		// will have no effect on an image that is a slideshow.
		synced?: bool
		...
	}

	// A splash text definition. Splash texts are the random text that
	// appears on the main menu.
	#splashText: matchN(3, [#position & {
		...
	}, #alignment & {
		...
	}, {
		// The color of the text. Has to be a hexadecimal color value
		// represented as a decimal number.
		color?: int

		// A text resource identifier representing the text to be
		// displayed. Separate splash texts are separated by newlines.
		texts?: string

		// Synced is a property for slideshows, panoramas and splash texts
		// on the current menu.
		//
		// If it is set to true, instead of creating a new
		// slideshow/panorama/splash text instance each time, the current
		// menu will use the same one as the main menu. Therefore the
		// panorama and/or the slideshow will continue to run where they
		// left off when switching GUIs, and the splash text will stay
		// the same.
		//
		// Notice that this property should only be set on the GUIs you
		// want synced to the main menu, not on the main menu itself.
		// Also if the main menu doesn't have a slideshow/panorama/splash
		// text but you set it to sync in another menu, your game will
		// probably crash.
		//
		// Notice that synced only works on a background slideshow, it
		// will have no effect on an image that is a slideshow.
		synced?: bool
		...
	}])

	// A text resource identifier representing the text to be
	// displayed.
	#text: string
	...
}
