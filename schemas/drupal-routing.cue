// JSON schema for Drupal routing file
package mypackage

import "list"

#Drupal_routing: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-routing.json")

	// List of callbacks to provide routes
	route_callbacks?: list.UniqueItems() & [...string]
	{[!~"^(route_callbacks)$"]: close({
		// Route path
		path?: string

		// Default route parameters
		defaults?: {
			// A controller to execute when the route is matched
			"_controller"?: string, "_form"?: string, "_title"?: string, "_title_callback"?: string, "_access"?: string, "_entity_list"?: string, "_entity_form"?: string, "_entity_view"?: string, ...
		}

		// List of requirements that makes a specific route only match
		// under specific conditions
		requirements?: {
			"_access"?: string, "_custom_access"?: string, "_format"?: string, "_entity_access"?: string, "_entity_create_access"?: string, "_entity_delete_multiple_access"?: string, "_module_dependencies"?: string, "_csrf_token"?: string, "_user_is_logged_in"?: string, "_access_theme"?: string, "_permission"?: string, ...
		}

		// Method of the incoming request to match the route
		methods?: list.UniqueItems() & [..."GET" | "POST" | "PATCH" | "PUT" | "DELETE"]

		// Additional route options
		options?: {
			no_cache?: bool, "_admin_route"?: bool, "_no_path"?: bool, "_maintenance_access"?: bool, "_node_operation_route"?: bool, parameters?: {
					...
			}
			"_auth"?: list.UniqueItems() & [...string]
			...
		}
	})
	}
}
