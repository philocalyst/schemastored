package mypackage

#Ctfd: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://json.schemastore.org/ctfd.json")
	#Config

	// Accounts parameters, like rate limiting or default permissions.
	#Accounts: close({
		// The domain whitelist (a list separated by colons) to allow
		// users to have email addresses from.
		domain_whitelist?: string

		// The domain blacklist (a list separated by colons) to blocks
		// users to have email addresses from.
		domain_blacklist?: string

		// Whether to verify emails once a user register or not.
		verify_emails?: bool

		// Whether to allow team creation by players or not.
		team_creation?: bool

		// Maximum size (number of players) in a team.
		team_size?: int

		// Minimal length of passwords.
		password_min_length?: int

		// The total number of teams allowed.
		num_teams?: int

		// The total number of users allowed.
		num_users?: int

		// Whether to allow teams to be disbanded or not. Could be
		// inactive_only or disabled.
		team_disbanding?: string

		// Maximum number of invalid submissions per minute (per
		// user/team). We suggest you use it as part of an
		// anti-brute-force strategy (rate limiting).
		incorrect_submissions_per_minute?: int

		// Whether a user can change its name or not.
		name_changes?: bool
	})

	// Admin accesses.
	#Admin: close({
		// The administrator name. Immutable, or need the administrator to
		// change the CTFd data AND the configuration file.
		name!: string

		// The administrator email address. Immutable, or need the
		// administrator to change the CTFd data AND the configuration
		// file.
		email!: string

		// The administrator password, recommended to use the varenvs.
		// Immutable, or need the administrator to change the CTFd data
		// AND the configuration file.
		password!: #FromEnv
	})

	// Appearance of the CTFd.
	#Appearance: close({
		// The name of your CTF, displayed as is.
		name!: string

		// The description of your CTF, displayed as is.
		description!: string

		// The default language for the users.
		default_locale?: string
	})

	// Challenge-related configurations.
	#Challenges: close({
		// Whether a player can see itw own previous submissions.
		view_self_submissions!: bool

		// The behavior to adopt in case a player reached the submission
		// rate limiting.
		max_attempts_behavior!: "lockout" | "timeout"

		// The duration of the submission rate limit for further
		// submissions.
		max_attempts_timeout!: int

		// Control whether users must be logged in to see free hints.
		hints_free_public_access!: bool

		// Who can see and submit challenge ratings.
		challenge_ratings!: "public" | "private" | "disabled"
	})

	#Config: close({
		appearance!:         #Appearance
		theme?:              #Theme
		accounts?:           #Accounts
		challenges?:         #Challenges
		pages?:              #Pages
		major_league_cyber?: #MajorLeagueCyber
		settings?:           #Settings
		security?:           #Security
		email?:              #Email
		time?:               #Time
		social?:             #Social
		legal?:              #Legal
		admin!:              #Admin

		// The mode of your CTFd, either users or teams.
		mode?: "users" | "teams"
		uploads?: [...#Upload]
	})

	// Email rules and server credentials.
	#Email: close({
		// The registration email.
		registration?: #EmailContent

		// The confirmation email.
		confirmation?: #EmailContent

		// The new account email.
		new_account?: #EmailContent

		// The password reset email.
		password_reset?: #EmailContent

		// The password reset confirmation email.
		password_reset_confirmation?: #EmailContent

		// The 'From:' to sent to mail with.
		from?: string

		// The mail server to use.
		server?: string

		// The mail server port to reach.
		port?: string

		// The username to log in to the mail server.
		username?: string

		// The password to log in to the mail server.
		password?: string

		// Whether to turn on TLS/SSL or not.
		tls_ssl?: bool

		// Whether to turn on STARTTLS or not.
		starttls?: bool
	})

	#EmailContent: close({
		// Subject of the email.
		subject?: string

		// Body (or content) or the email.
		body?: string
	})

	#ExternalReference: close({
		// The URL to access the content.
		url?: string

		// The content of the reference.
		content?: #File
	})

	#File: matchN(1, [{
		// The file to import content from.
		from_file?: string
		...
	}, string])

	#FromEnv: matchN(1, [{
		// The environment variable to look at.
		from_env?: string
		...
	}, string])

	// Legal contents for players.
	#Legal: close({
		// The Terms of Services.
		tos?: #ExternalReference

		// The Privacy Policy.
		privacy_policy?: #ExternalReference
	})

	// MajorLeagueCyber credentials to register the CTF.
	#MajorLeagueCyber: close({
		// The MajorLeagueCyber OAuth ClientID.
		client_id?: string

		// The MajorLeagueCyber OAuth Client Secret.
		client_secret?: string
	})

	// Page to configure and display on the CTFd.
	#Page: close({
		// Title of the page.
		title!: string

		// Route to serve.
		route!: string

		// Format to consume the content.
		format?: "markdown" | "html"

		// The page content. If you need to use images, please use an
		// external CDN to make sure the content is replicable.
		content!: #File

		// Set the page as a draft.
		draft?: bool

		// Hide or show the page to users.
		hidden?: bool

		// Configure whether the page require authentication or not.
		auth_required?: bool
	})

	// Pages global configuration.
	#Pages: close({
		// Define the /robots.txt file content, for web crawlers indexing.
		robots_txt?: #File
		additional?: [...#Page]
	})

	// Security of contents and accesses.
	#Security: close({
		// Whether to turn on HTML sanitization or not.
		html_sanitization?: bool

		// The registration code (secret) to join the CTF.
		registration_code?: string
	})

	// Settings for resources visibility.
	#Settings: close({
		// The visibility for the challenges. Please refer to CTFd
		// documentation
		// (https://docs.ctfd.io/docs/settings/visibility-settings/).
		challenge_visibility?: "public" | "private" | "admins"

		// The visibility for the accounts. Please refer to CTFd
		// documentation
		// (https://docs.ctfd.io/docs/settings/visibility-settings/).
		account_visibility?: "public" | "private" | "admins"

		// The visibility for the scoreboard. Please refer to CTFd
		// documentation
		// (https://docs.ctfd.io/docs/settings/visibility-settings/).
		score_visibility?: "public" | "private" | "admins"

		// The visibility for the registration. Please refer to CTFd
		// documentation
		// (https://docs.ctfd.io/docs/settings/visibility-settings/).
		registration_visibility?: "public" | "private" | "admins"

		// Whether the CTFd is paused or not.
		paused?: bool
	})

	// Social network configuration.
	#Social: close({
		// Whether to enable users share they solved a challenge or not.
		shares?: bool

		// A template for social shares.
		template?: #File
	})

	// Theme displayed to end-users.
	#Theme: close({
		// The frontend logo.
		logo?: #File

		// The frontend small icon.
		small_icon?: #File

		// The frontend theme name.
		name?: string

		// The frontend theme color.
		color?: string

		// The frontend header.
		header?: #File

		// The frontend footer.
		footer?: #File

		// The frontend settings (JSON).
		settings?: #File
	})

	// Time settings of the CTF.
	#Time: close({
		// The start timestamp at which the CTFd will open.
		start?: string

		// The end timestamp at which the CTFd will close.
		end?: string

		// The freeze timestamp at which the CTFd will remain open but
		// won't accept any further submissions.
		freeze?: string

		// Whether allows users to view challenges after end or not.
		view_after?: bool
	})

	// Upload defines a file or content to upload as per the setup.
	#Upload: close({
		file!: #File

		// Where to upload it.
		// This enables to use a file at a static location in, e.g.,
		// custom pages.
		location!: string
	})
}
