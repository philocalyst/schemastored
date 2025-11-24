package mypackage

import "time"

#Kubernetes_definitions: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/kubernetes-definitions.json")
	_

	// MutatingWebhook describes an admission webhook and the
	// resources and operations it applies to.
	#: "io.k8s.api.admissionregistration.v1.MutatingWebhook": {
		// AdmissionReviewVersions is an ordered list of preferred
		// `AdmissionReview` versions the Webhook expects. API server
		// will try to use first version in the list which it supports.
		// If none of the versions specified in this list supported by
		// API server, validation will fail for this object. If a
		// persisted webhook configuration specifies allowed versions and
		// does not include any versions known to the API Server, calls
		// to the webhook will fail and be subject to the failure policy.
		admissionReviewVersions!: [...string]
		clientConfig!: #."io.k8s.api.admissionregistration.v1.WebhookClientConfig"

		// FailurePolicy defines how unrecognized errors from the
		// admission endpoint are handled - allowed values are Ignore or
		// Fail. Defaults to Fail.
		failurePolicy?: string

		// matchPolicy defines how the "rules" list is used to match
		// incoming requests. Allowed values are "Exact" or "Equivalent".
		//
		// - Exact: match a request only if it exactly matches a specified
		// rule. For example, if deployments can be modified via apps/v1,
		// apps/v1beta1, and extensions/v1beta1, but "rules" only
		// included `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would not be sent to the webhook.
		//
		// - Equivalent: match a request if modifies a resource listed in
		// rules, even via another API group or version. For example, if
		// deployments can be modified via apps/v1, apps/v1beta1, and
		// extensions/v1beta1, and "rules" only included
		// `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would be converted to apps/v1 and sent to
		// the webhook.
		//
		// Defaults to "Equivalent"
		matchPolicy?: string

		// The name of the admission webhook. Name should be fully
		// qualified, e.g., imagepolicy.kubernetes.io, where
		// "imagepolicy" is the name of the webhook, and kubernetes.io is
		// the name of the organization. Required.
		name!:              string
		namespaceSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		objectSelector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// reinvocationPolicy indicates whether this webhook should be
		// called multiple times as part of a single admission
		// evaluation. Allowed values are "Never" and "IfNeeded".
		//
		// Never: the webhook will not be called more than once in a
		// single admission evaluation.
		//
		// IfNeeded: the webhook will be called at least one additional
		// time as part of the admission evaluation if the object being
		// admitted is modified by other admission plugins after the
		// initial webhook call. Webhooks that specify this option *must*
		// be idempotent, able to process objects they previously
		// admitted. Note: * the number of additional invocations is not
		// guaranteed to be exactly one. * if additional invocations
		// result in further modifications to the object, webhooks are
		// not guaranteed to be invoked again. * webhooks that use this
		// option may be reordered to minimize the number of additional
		// invocations. * to validate an object after all mutations are
		// guaranteed complete, use a validating admission webhook
		// instead.
		//
		// Defaults to "Never".
		reinvocationPolicy?: string

		// Rules describes what operations on what resources/subresources
		// the webhook cares about. The webhook cares about an operation
		// if it matches _any_ Rule. However, in order to prevent
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks from
		// putting the cluster in a state which cannot be recovered from
		// without completely disabling the plugin,
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks are
		// never called on admission requests for
		// ValidatingWebhookConfiguration and
		// MutatingWebhookConfiguration objects.
		rules?: [...#."io.k8s.api.admissionregistration.v1.RuleWithOperations"]

		// SideEffects states whether this webhook has side effects.
		// Acceptable values are: None, NoneOnDryRun (webhooks created
		// via v1beta1 may also specify Some or Unknown). Webhooks with
		// side effects MUST implement a reconciliation system, since a
		// request may be rejected by a future step in the admission
		// change and the side effects therefore need to be undone.
		// Requests with the dryRun attribute will be auto-rejected if
		// they match a webhook with sideEffects == Unknown or Some.
		sideEffects!: string

		// TimeoutSeconds specifies the timeout for this webhook. After
		// the timeout passes, the webhook call will be ignored or the
		// API call will fail based on the failure policy. The timeout
		// value must be between 1 and 30 seconds. Default to 10 seconds.
		timeoutSeconds?: int
		...
	}

	// MutatingWebhookConfiguration describes the configuration of and
	// admission webhook that accept or reject and may change the
	// object.
	#: "io.k8s.api.admissionregistration.v1.MutatingWebhookConfiguration": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "MutatingWebhookConfiguration"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Webhooks is a list of webhooks and the affected resources and
		// operations.
		webhooks?: [...#."io.k8s.api.admissionregistration.v1.MutatingWebhook"]
		...
	}

	// MutatingWebhookConfigurationList is a list of
	// MutatingWebhookConfiguration.
	#: "io.k8s.api.admissionregistration.v1.MutatingWebhookConfigurationList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of MutatingWebhookConfiguration.
		items!: [...#."io.k8s.api.admissionregistration.v1.MutatingWebhookConfiguration"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "MutatingWebhookConfigurationList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RuleWithOperations is a tuple of Operations and Resources. It
	// is recommended to make sure that all the tuple expansions are
	// valid.
	#: "io.k8s.api.admissionregistration.v1.RuleWithOperations": {
		// APIGroups is the API groups the resources belong to. '*' is all
		// groups. If '*' is present, the length of the slice must be
		// one. Required.
		apiGroups?: [...string]

		// APIVersions is the API versions the resources belong to. '*' is
		// all versions. If '*' is present, the length of the slice must
		// be one. Required.
		apiVersions?: [...string]

		// Operations is the operations the admission hook cares about -
		// CREATE, UPDATE, or * for all operations. If '*' is present,
		// the length of the slice must be one. Required.
		operations?: [...string]

		// Resources is a list of resources this rule applies to.
		//
		// For example: 'pods' means pods. 'pods/log' means the log
		// subresource of pods. '*' means all resources, but not
		// subresources. 'pods/*' means all subresources of pods.
		// '*/scale' means all scale subresources. '*/*' means all
		// resources and their subresources.
		//
		// If wildcard is present, the validation rule will ensure
		// resources do not overlap with each other.
		//
		// Depending on the enclosing object, subresources might not be
		// allowed. Required.
		resources?: [...string]

		// scope specifies the scope of this rule. Valid values are
		// "Cluster", "Namespaced", and "*" "Cluster" means that only
		// cluster-scoped resources will match this rule. Namespace API
		// objects are cluster-scoped. "Namespaced" means that only
		// namespaced resources will match this rule. "*" means that
		// there are no scope restrictions. Subresources match the scope
		// of their parent resource. Default is "*".
		scope?: string
		...
	}

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.api.admissionregistration.v1.ServiceReference": {
		// `name` is the name of the service. Required
		name!: string

		// `namespace` is the namespace of the service. Required
		namespace!: string

		// `path` is an optional URL path which will be sent in any
		// request to this service.
		path?: string

		// If specified, the port on the service that hosting webhook.
		// Default to 443 for backward compatibility. `port` should be a
		// valid port number (1-65535, inclusive).
		port?: int
		...
	}

	// ValidatingWebhook describes an admission webhook and the
	// resources and operations it applies to.
	#: "io.k8s.api.admissionregistration.v1.ValidatingWebhook": {
		// AdmissionReviewVersions is an ordered list of preferred
		// `AdmissionReview` versions the Webhook expects. API server
		// will try to use first version in the list which it supports.
		// If none of the versions specified in this list supported by
		// API server, validation will fail for this object. If a
		// persisted webhook configuration specifies allowed versions and
		// does not include any versions known to the API Server, calls
		// to the webhook will fail and be subject to the failure policy.
		admissionReviewVersions!: [...string]
		clientConfig!: #."io.k8s.api.admissionregistration.v1.WebhookClientConfig"

		// FailurePolicy defines how unrecognized errors from the
		// admission endpoint are handled - allowed values are Ignore or
		// Fail. Defaults to Fail.
		failurePolicy?: string

		// matchPolicy defines how the "rules" list is used to match
		// incoming requests. Allowed values are "Exact" or "Equivalent".
		//
		// - Exact: match a request only if it exactly matches a specified
		// rule. For example, if deployments can be modified via apps/v1,
		// apps/v1beta1, and extensions/v1beta1, but "rules" only
		// included `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would not be sent to the webhook.
		//
		// - Equivalent: match a request if modifies a resource listed in
		// rules, even via another API group or version. For example, if
		// deployments can be modified via apps/v1, apps/v1beta1, and
		// extensions/v1beta1, and "rules" only included
		// `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would be converted to apps/v1 and sent to
		// the webhook.
		//
		// Defaults to "Equivalent"
		matchPolicy?: string

		// The name of the admission webhook. Name should be fully
		// qualified, e.g., imagepolicy.kubernetes.io, where
		// "imagepolicy" is the name of the webhook, and kubernetes.io is
		// the name of the organization. Required.
		name!:              string
		namespaceSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		objectSelector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// Rules describes what operations on what resources/subresources
		// the webhook cares about. The webhook cares about an operation
		// if it matches _any_ Rule. However, in order to prevent
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks from
		// putting the cluster in a state which cannot be recovered from
		// without completely disabling the plugin,
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks are
		// never called on admission requests for
		// ValidatingWebhookConfiguration and
		// MutatingWebhookConfiguration objects.
		rules?: [...#."io.k8s.api.admissionregistration.v1.RuleWithOperations"]

		// SideEffects states whether this webhook has side effects.
		// Acceptable values are: None, NoneOnDryRun (webhooks created
		// via v1beta1 may also specify Some or Unknown). Webhooks with
		// side effects MUST implement a reconciliation system, since a
		// request may be rejected by a future step in the admission
		// change and the side effects therefore need to be undone.
		// Requests with the dryRun attribute will be auto-rejected if
		// they match a webhook with sideEffects == Unknown or Some.
		sideEffects!: string

		// TimeoutSeconds specifies the timeout for this webhook. After
		// the timeout passes, the webhook call will be ignored or the
		// API call will fail based on the failure policy. The timeout
		// value must be between 1 and 30 seconds. Default to 10 seconds.
		timeoutSeconds?: int
		...
	}

	// ValidatingWebhookConfiguration describes the configuration of
	// and admission webhook that accept or reject and object without
	// changing it.
	#: "io.k8s.api.admissionregistration.v1.ValidatingWebhookConfiguration": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ValidatingWebhookConfiguration"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Webhooks is a list of webhooks and the affected resources and
		// operations.
		webhooks?: [...#."io.k8s.api.admissionregistration.v1.ValidatingWebhook"]
		...
	}

	// ValidatingWebhookConfigurationList is a list of
	// ValidatingWebhookConfiguration.
	#: "io.k8s.api.admissionregistration.v1.ValidatingWebhookConfigurationList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of ValidatingWebhookConfiguration.
		items!: [...#."io.k8s.api.admissionregistration.v1.ValidatingWebhookConfiguration"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ValidatingWebhookConfigurationList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// WebhookClientConfig contains the information to make a TLS
	// connection with the webhook
	#: "io.k8s.api.admissionregistration.v1.WebhookClientConfig": {
		// `caBundle` is a PEM encoded CA bundle which will be used to
		// validate the webhook's server certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string
		service?:  #."io.k8s.api.admissionregistration.v1.ServiceReference"

		// `url` gives the location of the webhook, in standard URL form
		// (`scheme://host:port/path`). Exactly one of `url` or `service`
		// must be specified.
		//
		// The `host` should not refer to a service running in the
		// cluster; use the `service` field instead. The host might be
		// resolved via external DNS in some apiservers (e.g.,
		// `kube-apiserver` cannot resolve in-cluster DNS as that would
		// be a layering violation). `host` may also be an IP address.
		//
		// Please note that using `localhost` or `127.0.0.1` as a `host`
		// is risky unless you take great care to run this webhook on all
		// hosts which run an apiserver which might need to make calls to
		// this webhook. Such installs are likely to be non-portable,
		// i.e., not easy to turn up in a new cluster.
		//
		// The scheme must be "https"; the URL must begin with "https://".
		//
		// A path is optional, and if present may be any string
		// permissible in a URL. You may use the path to pass an
		// arbitrary string to the webhook, for example, a cluster
		// identifier.
		//
		// Attempting to use a user or basic auth e.g. "user:password@" is
		// not allowed. Fragments ("#...") and query parameters ("?...")
		// are not allowed, either.
		url?: string
		...
	}

	// MutatingWebhook describes an admission webhook and the
	// resources and operations it applies to.
	#: "io.k8s.api.admissionregistration.v1beta1.MutatingWebhook": {
		// AdmissionReviewVersions is an ordered list of preferred
		// `AdmissionReview` versions the Webhook expects. API server
		// will try to use first version in the list which it supports.
		// If none of the versions specified in this list supported by
		// API server, validation will fail for this object. If a
		// persisted webhook configuration specifies allowed versions and
		// does not include any versions known to the API Server, calls
		// to the webhook will fail and be subject to the failure policy.
		// Default to `['v1beta1']`.
		admissionReviewVersions?: [...string]
		clientConfig!: #."io.k8s.api.admissionregistration.v1beta1.WebhookClientConfig"

		// FailurePolicy defines how unrecognized errors from the
		// admission endpoint are handled - allowed values are Ignore or
		// Fail. Defaults to Ignore.
		failurePolicy?: string

		// matchPolicy defines how the "rules" list is used to match
		// incoming requests. Allowed values are "Exact" or "Equivalent".
		//
		// - Exact: match a request only if it exactly matches a specified
		// rule. For example, if deployments can be modified via apps/v1,
		// apps/v1beta1, and extensions/v1beta1, but "rules" only
		// included `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would not be sent to the webhook.
		//
		// - Equivalent: match a request if modifies a resource listed in
		// rules, even via another API group or version. For example, if
		// deployments can be modified via apps/v1, apps/v1beta1, and
		// extensions/v1beta1, and "rules" only included
		// `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would be converted to apps/v1 and sent to
		// the webhook.
		//
		// Defaults to "Exact"
		matchPolicy?: string

		// The name of the admission webhook. Name should be fully
		// qualified, e.g., imagepolicy.kubernetes.io, where
		// "imagepolicy" is the name of the webhook, and kubernetes.io is
		// the name of the organization. Required.
		name!:              string
		namespaceSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		objectSelector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// reinvocationPolicy indicates whether this webhook should be
		// called multiple times as part of a single admission
		// evaluation. Allowed values are "Never" and "IfNeeded".
		//
		// Never: the webhook will not be called more than once in a
		// single admission evaluation.
		//
		// IfNeeded: the webhook will be called at least one additional
		// time as part of the admission evaluation if the object being
		// admitted is modified by other admission plugins after the
		// initial webhook call. Webhooks that specify this option *must*
		// be idempotent, able to process objects they previously
		// admitted. Note: * the number of additional invocations is not
		// guaranteed to be exactly one. * if additional invocations
		// result in further modifications to the object, webhooks are
		// not guaranteed to be invoked again. * webhooks that use this
		// option may be reordered to minimize the number of additional
		// invocations. * to validate an object after all mutations are
		// guaranteed complete, use a validating admission webhook
		// instead.
		//
		// Defaults to "Never".
		reinvocationPolicy?: string

		// Rules describes what operations on what resources/subresources
		// the webhook cares about. The webhook cares about an operation
		// if it matches _any_ Rule. However, in order to prevent
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks from
		// putting the cluster in a state which cannot be recovered from
		// without completely disabling the plugin,
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks are
		// never called on admission requests for
		// ValidatingWebhookConfiguration and
		// MutatingWebhookConfiguration objects.
		rules?: [...#."io.k8s.api.admissionregistration.v1beta1.RuleWithOperations"]

		// SideEffects states whether this webhook has side effects.
		// Acceptable values are: Unknown, None, Some, NoneOnDryRun
		// Webhooks with side effects MUST implement a reconciliation
		// system, since a request may be rejected by a future step in
		// the admission change and the side effects therefore need to be
		// undone. Requests with the dryRun attribute will be
		// auto-rejected if they match a webhook with sideEffects ==
		// Unknown or Some. Defaults to Unknown.
		sideEffects?: string

		// TimeoutSeconds specifies the timeout for this webhook. After
		// the timeout passes, the webhook call will be ignored or the
		// API call will fail based on the failure policy. The timeout
		// value must be between 1 and 30 seconds. Default to 30 seconds.
		timeoutSeconds?: int
		...
	}

	// MutatingWebhookConfiguration describes the configuration of and
	// admission webhook that accept or reject and may change the
	// object. Deprecated in v1.16, planned for removal in v1.19. Use
	// admissionregistration.k8s.io/v1 MutatingWebhookConfiguration
	// instead.
	#: "io.k8s.api.admissionregistration.v1beta1.MutatingWebhookConfiguration": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "MutatingWebhookConfiguration"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Webhooks is a list of webhooks and the affected resources and
		// operations.
		webhooks?: [...#."io.k8s.api.admissionregistration.v1beta1.MutatingWebhook"]
		...
	}

	// MutatingWebhookConfigurationList is a list of
	// MutatingWebhookConfiguration.
	#: "io.k8s.api.admissionregistration.v1beta1.MutatingWebhookConfigurationList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of MutatingWebhookConfiguration.
		items!: [...#."io.k8s.api.admissionregistration.v1beta1.MutatingWebhookConfiguration"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "MutatingWebhookConfigurationList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RuleWithOperations is a tuple of Operations and Resources. It
	// is recommended to make sure that all the tuple expansions are
	// valid.
	#: "io.k8s.api.admissionregistration.v1beta1.RuleWithOperations": {
		// APIGroups is the API groups the resources belong to. '*' is all
		// groups. If '*' is present, the length of the slice must be
		// one. Required.
		apiGroups?: [...string]

		// APIVersions is the API versions the resources belong to. '*' is
		// all versions. If '*' is present, the length of the slice must
		// be one. Required.
		apiVersions?: [...string]

		// Operations is the operations the admission hook cares about -
		// CREATE, UPDATE, or * for all operations. If '*' is present,
		// the length of the slice must be one. Required.
		operations?: [...string]

		// Resources is a list of resources this rule applies to.
		//
		// For example: 'pods' means pods. 'pods/log' means the log
		// subresource of pods. '*' means all resources, but not
		// subresources. 'pods/*' means all subresources of pods.
		// '*/scale' means all scale subresources. '*/*' means all
		// resources and their subresources.
		//
		// If wildcard is present, the validation rule will ensure
		// resources do not overlap with each other.
		//
		// Depending on the enclosing object, subresources might not be
		// allowed. Required.
		resources?: [...string]

		// scope specifies the scope of this rule. Valid values are
		// "Cluster", "Namespaced", and "*" "Cluster" means that only
		// cluster-scoped resources will match this rule. Namespace API
		// objects are cluster-scoped. "Namespaced" means that only
		// namespaced resources will match this rule. "*" means that
		// there are no scope restrictions. Subresources match the scope
		// of their parent resource. Default is "*".
		scope?: string
		...
	}

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.api.admissionregistration.v1beta1.ServiceReference": {
		// `name` is the name of the service. Required
		name!: string

		// `namespace` is the namespace of the service. Required
		namespace!: string

		// `path` is an optional URL path which will be sent in any
		// request to this service.
		path?: string

		// If specified, the port on the service that hosting webhook.
		// Default to 443 for backward compatibility. `port` should be a
		// valid port number (1-65535, inclusive).
		port?: int
		...
	}

	// ValidatingWebhook describes an admission webhook and the
	// resources and operations it applies to.
	#: "io.k8s.api.admissionregistration.v1beta1.ValidatingWebhook": {
		// AdmissionReviewVersions is an ordered list of preferred
		// `AdmissionReview` versions the Webhook expects. API server
		// will try to use first version in the list which it supports.
		// If none of the versions specified in this list supported by
		// API server, validation will fail for this object. If a
		// persisted webhook configuration specifies allowed versions and
		// does not include any versions known to the API Server, calls
		// to the webhook will fail and be subject to the failure policy.
		// Default to `['v1beta1']`.
		admissionReviewVersions?: [...string]
		clientConfig!: #."io.k8s.api.admissionregistration.v1beta1.WebhookClientConfig"

		// FailurePolicy defines how unrecognized errors from the
		// admission endpoint are handled - allowed values are Ignore or
		// Fail. Defaults to Ignore.
		failurePolicy?: string

		// matchPolicy defines how the "rules" list is used to match
		// incoming requests. Allowed values are "Exact" or "Equivalent".
		//
		// - Exact: match a request only if it exactly matches a specified
		// rule. For example, if deployments can be modified via apps/v1,
		// apps/v1beta1, and extensions/v1beta1, but "rules" only
		// included `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would not be sent to the webhook.
		//
		// - Equivalent: match a request if modifies a resource listed in
		// rules, even via another API group or version. For example, if
		// deployments can be modified via apps/v1, apps/v1beta1, and
		// extensions/v1beta1, and "rules" only included
		// `apiGroups:["apps"], apiVersions:["v1"], resources:
		// ["deployments"]`, a request to apps/v1beta1 or
		// extensions/v1beta1 would be converted to apps/v1 and sent to
		// the webhook.
		//
		// Defaults to "Exact"
		matchPolicy?: string

		// The name of the admission webhook. Name should be fully
		// qualified, e.g., imagepolicy.kubernetes.io, where
		// "imagepolicy" is the name of the webhook, and kubernetes.io is
		// the name of the organization. Required.
		name!:              string
		namespaceSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		objectSelector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// Rules describes what operations on what resources/subresources
		// the webhook cares about. The webhook cares about an operation
		// if it matches _any_ Rule. However, in order to prevent
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks from
		// putting the cluster in a state which cannot be recovered from
		// without completely disabling the plugin,
		// ValidatingAdmissionWebhooks and MutatingAdmissionWebhooks are
		// never called on admission requests for
		// ValidatingWebhookConfiguration and
		// MutatingWebhookConfiguration objects.
		rules?: [...#."io.k8s.api.admissionregistration.v1beta1.RuleWithOperations"]

		// SideEffects states whether this webhook has side effects.
		// Acceptable values are: Unknown, None, Some, NoneOnDryRun
		// Webhooks with side effects MUST implement a reconciliation
		// system, since a request may be rejected by a future step in
		// the admission change and the side effects therefore need to be
		// undone. Requests with the dryRun attribute will be
		// auto-rejected if they match a webhook with sideEffects ==
		// Unknown or Some. Defaults to Unknown.
		sideEffects?: string

		// TimeoutSeconds specifies the timeout for this webhook. After
		// the timeout passes, the webhook call will be ignored or the
		// API call will fail based on the failure policy. The timeout
		// value must be between 1 and 30 seconds. Default to 30 seconds.
		timeoutSeconds?: int
		...
	}

	// ValidatingWebhookConfiguration describes the configuration of
	// and admission webhook that accept or reject and object without
	// changing it. Deprecated in v1.16, planned for removal in
	// v1.19. Use admissionregistration.k8s.io/v1
	// ValidatingWebhookConfiguration instead.
	#: "io.k8s.api.admissionregistration.v1beta1.ValidatingWebhookConfiguration": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ValidatingWebhookConfiguration"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Webhooks is a list of webhooks and the affected resources and
		// operations.
		webhooks?: [...#."io.k8s.api.admissionregistration.v1beta1.ValidatingWebhook"]
		...
	}

	// ValidatingWebhookConfigurationList is a list of
	// ValidatingWebhookConfiguration.
	#: "io.k8s.api.admissionregistration.v1beta1.ValidatingWebhookConfigurationList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of ValidatingWebhookConfiguration.
		items!: [...#."io.k8s.api.admissionregistration.v1beta1.ValidatingWebhookConfiguration"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ValidatingWebhookConfigurationList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// WebhookClientConfig contains the information to make a TLS
	// connection with the webhook
	#: "io.k8s.api.admissionregistration.v1beta1.WebhookClientConfig": {
		// `caBundle` is a PEM encoded CA bundle which will be used to
		// validate the webhook's server certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string
		service?:  #."io.k8s.api.admissionregistration.v1beta1.ServiceReference"

		// `url` gives the location of the webhook, in standard URL form
		// (`scheme://host:port/path`). Exactly one of `url` or `service`
		// must be specified.
		//
		// The `host` should not refer to a service running in the
		// cluster; use the `service` field instead. The host might be
		// resolved via external DNS in some apiservers (e.g.,
		// `kube-apiserver` cannot resolve in-cluster DNS as that would
		// be a layering violation). `host` may also be an IP address.
		//
		// Please note that using `localhost` or `127.0.0.1` as a `host`
		// is risky unless you take great care to run this webhook on all
		// hosts which run an apiserver which might need to make calls to
		// this webhook. Such installs are likely to be non-portable,
		// i.e., not easy to turn up in a new cluster.
		//
		// The scheme must be "https"; the URL must begin with "https://".
		//
		// A path is optional, and if present may be any string
		// permissible in a URL. You may use the path to pass an
		// arbitrary string to the webhook, for example, a cluster
		// identifier.
		//
		// Attempting to use a user or basic auth e.g. "user:password@" is
		// not allowed. Fragments ("#...") and query parameters ("?...")
		// are not allowed, either.
		url?: string
		...
	}

	// ControllerRevision implements an immutable snapshot of state
	// data. Clients are responsible for serializing and
	// deserializing the objects that contain their internal state.
	// Once a ControllerRevision has been successfully created, it
	// can not be updated. The API Server will fail validation of all
	// requests that attempt to mutate the Data field.
	// ControllerRevisions may, however, be deleted. Note that, due
	// to its use by both the DaemonSet and StatefulSet controllers
	// for update and rollback, this object is beta. However, it may
	// be subject to name and representation changes in future
	// releases, and clients should not depend on its stability. It
	// is primarily for internal use by controllers.
	#: "io.k8s.api.apps.v1.ControllerRevision": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		data?:       #."io.k8s.apimachinery.pkg.runtime.RawExtension"

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ControllerRevision"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Revision indicates the revision of the state represented by
		// Data.
		revision!: int
		...
	}

	// ControllerRevisionList is a resource containing a list of
	// ControllerRevision objects.
	#: "io.k8s.api.apps.v1.ControllerRevisionList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of ControllerRevisions
		items!: [...#."io.k8s.api.apps.v1.ControllerRevision"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ControllerRevisionList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// DaemonSet represents the configuration of a daemon set.
	#: "io.k8s.api.apps.v1.DaemonSet": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "DaemonSet"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.apps.v1.DaemonSetSpec"
		status?:   #."io.k8s.api.apps.v1.DaemonSetStatus"
		...
	}

	// DaemonSetCondition describes the state of a DaemonSet at a
	// certain point.
	#: "io.k8s.api.apps.v1.DaemonSetCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human readable message indicating details about the
		// transition.
		message?: string

		// The reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of DaemonSet condition.
		type!: string
		...
	}

	// DaemonSetList is a collection of daemon sets.
	#: "io.k8s.api.apps.v1.DaemonSetList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// A list of daemon sets.
		items!: [...#."io.k8s.api.apps.v1.DaemonSet"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "DaemonSetList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// DaemonSetSpec is the specification of a daemon set.
	#: "io.k8s.api.apps.v1.DaemonSetSpec": {
		// The minimum number of seconds for which a newly created
		// DaemonSet pod should be ready without any of its container
		// crashing, for it to be considered available. Defaults to 0
		// (pod will be considered available as soon as it is ready).
		minReadySeconds?: int

		// The number of old history to retain to allow rollback. This is
		// a pointer to distinguish between explicit zero and not
		// specified. Defaults to 10.
		revisionHistoryLimit?: int
		selector!:             #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		template!:             #."io.k8s.api.core.v1.PodTemplateSpec"
		updateStrategy?:       #."io.k8s.api.apps.v1.DaemonSetUpdateStrategy"
		...
	}

	// DaemonSetStatus represents the current status of a daemon set.
	#: "io.k8s.api.apps.v1.DaemonSetStatus": {
		// Count of hash collisions for the DaemonSet. The DaemonSet
		// controller uses this field as a collision avoidance mechanism
		// when it needs to create the name for the newest
		// ControllerRevision.
		collisionCount?: int

		// Represents the latest available observations of a DaemonSet's
		// current state.
		conditions?: [...#."io.k8s.api.apps.v1.DaemonSetCondition"]

		// The number of nodes that are running at least 1 daemon pod and
		// are supposed to run the daemon pod. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
		currentNumberScheduled!: int

		// The total number of nodes that should be running the daemon pod
		// (including nodes correctly running the daemon pod). More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
		desiredNumberScheduled!: int

		// The number of nodes that should be running the daemon pod and
		// have one or more of the daemon pod running and available
		// (ready for at least spec.minReadySeconds)
		numberAvailable?: int

		// The number of nodes that are running the daemon pod, but are
		// not supposed to run the daemon pod. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/
		numberMisscheduled!: int

		// The number of nodes that should be running the daemon pod and
		// have one or more of the daemon pod running and ready.
		numberReady!: int

		// The number of nodes that should be running the daemon pod and
		// have none of the daemon pod running and available (ready for
		// at least spec.minReadySeconds)
		numberUnavailable?: int

		// The most recent generation observed by the daemon set
		// controller.
		observedGeneration?: int

		// The total number of nodes that are running updated daemon pod
		updatedNumberScheduled?: int
		...
	}

	// DaemonSetUpdateStrategy is a struct used to control the update
	// strategy for a DaemonSet.
	#: "io.k8s.api.apps.v1.DaemonSetUpdateStrategy": {
		rollingUpdate?: #."io.k8s.api.apps.v1.RollingUpdateDaemonSet"

		// Type of daemon set update. Can be "RollingUpdate" or
		// "OnDelete". Default is RollingUpdate.
		type?: string
		...
	}

	// Deployment enables declarative updates for Pods and
	// ReplicaSets.
	#: "io.k8s.api.apps.v1.Deployment": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Deployment"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.apps.v1.DeploymentSpec"
		status?:   #."io.k8s.api.apps.v1.DeploymentStatus"
		...
	}

	// DeploymentCondition describes the state of a deployment at a
	// certain point.
	#: "io.k8s.api.apps.v1.DeploymentCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		lastUpdateTime?:     #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human readable message indicating details about the
		// transition.
		message?: string

		// The reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of deployment condition.
		type!: string
		...
	}

	// DeploymentList is a list of Deployments.
	#: "io.k8s.api.apps.v1.DeploymentList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of Deployments.
		items!: [...#."io.k8s.api.apps.v1.Deployment"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "DeploymentList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// DeploymentSpec is the specification of the desired behavior of
	// the Deployment.
	#: "io.k8s.api.apps.v1.DeploymentSpec": {
		// Minimum number of seconds for which a newly created pod should
		// be ready without any of its container crashing, for it to be
		// considered available. Defaults to 0 (pod will be considered
		// available as soon as it is ready)
		minReadySeconds?: int

		// Indicates that the deployment is paused.
		paused?: bool

		// The maximum time in seconds for a deployment to make progress
		// before it is considered to be failed. The deployment
		// controller will continue to process failed deployments and a
		// condition with a ProgressDeadlineExceeded reason will be
		// surfaced in the deployment status. Note that progress will not
		// be estimated during the time a deployment is paused. Defaults
		// to 600s.
		progressDeadlineSeconds?: int

		// Number of desired pods. This is a pointer to distinguish
		// between explicit zero and not specified. Defaults to 1.
		replicas?: int

		// The number of old ReplicaSets to retain to allow rollback. This
		// is a pointer to distinguish between explicit zero and not
		// specified. Defaults to 10.
		revisionHistoryLimit?: int
		selector!:             #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		strategy?:             #."io.k8s.api.apps.v1.DeploymentStrategy"
		template!:             #."io.k8s.api.core.v1.PodTemplateSpec"
		...
	}

	// DeploymentStatus is the most recently observed status of the
	// Deployment.
	#: "io.k8s.api.apps.v1.DeploymentStatus": {
		// Total number of available pods (ready for at least
		// minReadySeconds) targeted by this deployment.
		availableReplicas?: int

		// Count of hash collisions for the Deployment. The Deployment
		// controller uses this field as a collision avoidance mechanism
		// when it needs to create the name for the newest ReplicaSet.
		collisionCount?: int

		// Represents the latest available observations of a deployment's
		// current state.
		conditions?: [...#."io.k8s.api.apps.v1.DeploymentCondition"]

		// The generation observed by the deployment controller.
		observedGeneration?: int

		// Total number of ready pods targeted by this deployment.
		readyReplicas?: int

		// Total number of non-terminated pods targeted by this deployment
		// (their labels match the selector).
		replicas?: int

		// Total number of unavailable pods targeted by this deployment.
		// This is the total number of pods that are still required for
		// the deployment to have 100% available capacity. They may
		// either be pods that are running but not yet available or pods
		// that still have not been created.
		unavailableReplicas?: int

		// Total number of non-terminated pods targeted by this deployment
		// that have the desired template spec.
		updatedReplicas?: int
		...
	}

	// DeploymentStrategy describes how to replace existing pods with
	// new ones.
	#: "io.k8s.api.apps.v1.DeploymentStrategy": {
		rollingUpdate?: #."io.k8s.api.apps.v1.RollingUpdateDeployment"

		// Type of deployment. Can be "Recreate" or "RollingUpdate".
		// Default is RollingUpdate.
		type?: string
		...
	}

	// ReplicaSet ensures that a specified number of pod replicas are
	// running at any given time.
	#: "io.k8s.api.apps.v1.ReplicaSet": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ReplicaSet"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.apps.v1.ReplicaSetSpec"
		status?:   #."io.k8s.api.apps.v1.ReplicaSetStatus"
		...
	}

	// ReplicaSetCondition describes the state of a replica set at a
	// certain point.
	#: "io.k8s.api.apps.v1.ReplicaSetCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human readable message indicating details about the
		// transition.
		message?: string

		// The reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of replica set condition.
		type!: string
		...
	}

	// ReplicaSetList is a collection of ReplicaSets.
	#: "io.k8s.api.apps.v1.ReplicaSetList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of ReplicaSets. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller
		items!: [...#."io.k8s.api.apps.v1.ReplicaSet"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ReplicaSetList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ReplicaSetSpec is the specification of a ReplicaSet.
	#: "io.k8s.api.apps.v1.ReplicaSetSpec": {
		// Minimum number of seconds for which a newly created pod should
		// be ready without any of its container crashing, for it to be
		// considered available. Defaults to 0 (pod will be considered
		// available as soon as it is ready)
		minReadySeconds?: int

		// Replicas is the number of desired replicas. This is a pointer
		// to distinguish between explicit zero and unspecified. Defaults
		// to 1. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller/#what-is-a-replicationcontroller
		replicas?: int
		selector!: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		template?: #."io.k8s.api.core.v1.PodTemplateSpec"
		...
	}

	// ReplicaSetStatus represents the current status of a ReplicaSet.
	#: "io.k8s.api.apps.v1.ReplicaSetStatus": {
		// The number of available replicas (ready for at least
		// minReadySeconds) for this replica set.
		availableReplicas?: int

		// Represents the latest available observations of a replica set's
		// current state.
		conditions?: [...#."io.k8s.api.apps.v1.ReplicaSetCondition"]

		// The number of pods that have labels matching the labels of the
		// pod template of the replicaset.
		fullyLabeledReplicas?: int

		// ObservedGeneration reflects the generation of the most recently
		// observed ReplicaSet.
		observedGeneration?: int

		// The number of ready replicas for this replica set.
		readyReplicas?: int

		// Replicas is the most recently observed number of replicas. More
		// info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller/#what-is-a-replicationcontroller
		replicas!: int
		...
	}

	// Spec to control the desired behavior of daemon set rolling
	// update.
	#: "io.k8s.api.apps.v1.RollingUpdateDaemonSet": {
		maxUnavailable?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// Spec to control the desired behavior of rolling update.
	#: "io.k8s.api.apps.v1.RollingUpdateDeployment": {
		maxSurge?:       #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		maxUnavailable?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// RollingUpdateStatefulSetStrategy is used to communicate
	// parameter for RollingUpdateStatefulSetStrategyType.
	#: "io.k8s.api.apps.v1.RollingUpdateStatefulSetStrategy": {
		// Partition indicates the ordinal at which the StatefulSet should
		// be partitioned. Default value is 0.
		partition?: int
		...
	}

	// StatefulSet represents a set of pods with consistent
	// identities. Identities are defined as:
	// - Network: A single stable DNS and hostname.
	// - Storage: As many VolumeClaims as requested.
	// The StatefulSet guarantees that a given network identity will
	// always map to the same storage identity.
	#: "io.k8s.api.apps.v1.StatefulSet": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StatefulSet"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.apps.v1.StatefulSetSpec"
		status?:   #."io.k8s.api.apps.v1.StatefulSetStatus"
		...
	}

	// StatefulSetCondition describes the state of a statefulset at a
	// certain point.
	#: "io.k8s.api.apps.v1.StatefulSetCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human readable message indicating details about the
		// transition.
		message?: string

		// The reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of statefulset condition.
		type!: string
		...
	}

	// StatefulSetList is a collection of StatefulSets.
	#: "io.k8s.api.apps.v1.StatefulSetList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		items!: [...#."io.k8s.api.apps.v1.StatefulSet"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StatefulSetList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// A StatefulSetSpec is the specification of a StatefulSet.
	#: "io.k8s.api.apps.v1.StatefulSetSpec": {
		// podManagementPolicy controls how pods are created during
		// initial scale up, when replacing pods on nodes, or when
		// scaling down. The default policy is `OrderedReady`, where pods
		// are created in increasing order (pod-0, then pod-1, etc) and
		// the controller will wait until each pod is ready before
		// continuing. When scaling down, the pods are removed in the
		// opposite order. The alternative policy is `Parallel` which
		// will create pods in parallel to match the desired scale
		// without waiting, and on scale down will delete all pods at
		// once.
		podManagementPolicy?: string

		// replicas is the desired number of replicas of the given
		// Template. These are replicas in the sense that they are
		// instantiations of the same Template, but individual replicas
		// also have a consistent identity. If unspecified, defaults to
		// 1.
		replicas?: int

		// revisionHistoryLimit is the maximum number of revisions that
		// will be maintained in the StatefulSet's revision history. The
		// revision history consists of all revisions not represented by
		// a currently applied StatefulSetSpec version. The default value
		// is 10.
		revisionHistoryLimit?: int
		selector!:             #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// serviceName is the name of the service that governs this
		// StatefulSet. This service must exist before the StatefulSet,
		// and is responsible for the network identity of the set. Pods
		// get DNS/hostnames that follow the pattern:
		// pod-specific-string.serviceName.default.svc.cluster.local
		// where "pod-specific-string" is managed by the StatefulSet
		// controller.
		serviceName!:    string
		template!:       #."io.k8s.api.core.v1.PodTemplateSpec"
		updateStrategy?: #."io.k8s.api.apps.v1.StatefulSetUpdateStrategy"

		// volumeClaimTemplates is a list of claims that pods are allowed
		// to reference. The StatefulSet controller is responsible for
		// mapping network identities to claims in a way that maintains
		// the identity of a pod. Every claim in this list must have at
		// least one matching (by name) volumeMount in one container in
		// the template. A claim in this list takes precedence over any
		// volumes in the template, with the same name.
		volumeClaimTemplates?: [...#."io.k8s.api.core.v1.PersistentVolumeClaim"]
		...
	}

	// StatefulSetStatus represents the current state of a
	// StatefulSet.
	#: "io.k8s.api.apps.v1.StatefulSetStatus": {
		// collisionCount is the count of hash collisions for the
		// StatefulSet. The StatefulSet controller uses this field as a
		// collision avoidance mechanism when it needs to create the name
		// for the newest ControllerRevision.
		collisionCount?: int

		// Represents the latest available observations of a statefulset's
		// current state.
		conditions?: [...#."io.k8s.api.apps.v1.StatefulSetCondition"]

		// currentReplicas is the number of Pods created by the
		// StatefulSet controller from the StatefulSet version indicated
		// by currentRevision.
		currentReplicas?: int

		// currentRevision, if not empty, indicates the version of the
		// StatefulSet used to generate Pods in the sequence
		// [0,currentReplicas).
		currentRevision?: string

		// observedGeneration is the most recent generation observed for
		// this StatefulSet. It corresponds to the StatefulSet's
		// generation, which is updated on mutation by the API Server.
		observedGeneration?: int

		// readyReplicas is the number of Pods created by the StatefulSet
		// controller that have a Ready Condition.
		readyReplicas?: int

		// replicas is the number of Pods created by the StatefulSet
		// controller.
		replicas!: int

		// updateRevision, if not empty, indicates the version of the
		// StatefulSet used to generate Pods in the sequence
		// [replicas-updatedReplicas,replicas)
		updateRevision?: string

		// updatedReplicas is the number of Pods created by the
		// StatefulSet controller from the StatefulSet version indicated
		// by updateRevision.
		updatedReplicas?: int
		...
	}

	// StatefulSetUpdateStrategy indicates the strategy that the
	// StatefulSet controller will use to perform updates. It
	// includes any additional parameters necessary to perform the
	// update for the indicated strategy.
	#: "io.k8s.api.apps.v1.StatefulSetUpdateStrategy": {
		rollingUpdate?: #."io.k8s.api.apps.v1.RollingUpdateStatefulSetStrategy"

		// Type indicates the type of the StatefulSetUpdateStrategy.
		// Default is RollingUpdate.
		type?: string
		...
	}

	// AuditSink represents a cluster level audit sink
	#: "io.k8s.api.auditregistration.v1alpha1.AuditSink": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "AuditSink"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.auditregistration.v1alpha1.AuditSinkSpec"
		...
	}

	// AuditSinkList is a list of AuditSink items.
	#: "io.k8s.api.auditregistration.v1alpha1.AuditSinkList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of audit configurations.
		items!: [...#."io.k8s.api.auditregistration.v1alpha1.AuditSink"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "AuditSinkList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// AuditSinkSpec holds the spec for the audit sink
	#: "io.k8s.api.auditregistration.v1alpha1.AuditSinkSpec": {
		policy!:  #."io.k8s.api.auditregistration.v1alpha1.Policy"
		webhook!: #."io.k8s.api.auditregistration.v1alpha1.Webhook"
		...
	}

	// Policy defines the configuration of how audit events are logged
	#: "io.k8s.api.auditregistration.v1alpha1.Policy": {
		// The Level that all requests are recorded at. available options:
		// None, Metadata, Request, RequestResponse required
		level!: string

		// Stages is a list of stages for which events are created.
		stages?: [...string]
		...
	}

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.api.auditregistration.v1alpha1.ServiceReference": {
		// `name` is the name of the service. Required
		name!: string

		// `namespace` is the namespace of the service. Required
		namespace!: string

		// `path` is an optional URL path which will be sent in any
		// request to this service.
		path?: string

		// If specified, the port on the service that hosting webhook.
		// Default to 443 for backward compatibility. `port` should be a
		// valid port number (1-65535, inclusive).
		port?: int
		...
	}

	// Webhook holds the configuration of the webhook
	#: "io.k8s.api.auditregistration.v1alpha1.Webhook": {
		clientConfig!: #."io.k8s.api.auditregistration.v1alpha1.WebhookClientConfig"
		throttle?:     #."io.k8s.api.auditregistration.v1alpha1.WebhookThrottleConfig"
		...
	}

	// WebhookClientConfig contains the information to make a
	// connection with the webhook
	#: "io.k8s.api.auditregistration.v1alpha1.WebhookClientConfig": {
		// `caBundle` is a PEM encoded CA bundle which will be used to
		// validate the webhook's server certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string
		service?:  #."io.k8s.api.auditregistration.v1alpha1.ServiceReference"

		// `url` gives the location of the webhook, in standard URL form
		// (`scheme://host:port/path`). Exactly one of `url` or `service`
		// must be specified.
		//
		// The `host` should not refer to a service running in the
		// cluster; use the `service` field instead. The host might be
		// resolved via external DNS in some apiservers (e.g.,
		// `kube-apiserver` cannot resolve in-cluster DNS as that would
		// be a layering violation). `host` may also be an IP address.
		//
		// Please note that using `localhost` or `127.0.0.1` as a `host`
		// is risky unless you take great care to run this webhook on all
		// hosts which run an apiserver which might need to make calls to
		// this webhook. Such installs are likely to be non-portable,
		// i.e., not easy to turn up in a new cluster.
		//
		// The scheme must be "https"; the URL must begin with "https://".
		//
		// A path is optional, and if present may be any string
		// permissible in a URL. You may use the path to pass an
		// arbitrary string to the webhook, for example, a cluster
		// identifier.
		//
		// Attempting to use a user or basic auth e.g. "user:password@" is
		// not allowed. Fragments ("#...") and query parameters ("?...")
		// are not allowed, either.
		url?: string
		...
	}

	// WebhookThrottleConfig holds the configuration for throttling
	// events
	#: "io.k8s.api.auditregistration.v1alpha1.WebhookThrottleConfig": {
		// ThrottleBurst is the maximum number of events sent at the same
		// moment default 15 QPS
		burst?: int

		// ThrottleQPS maximum number of batches per second default 10 QPS
		qps?: int
		...
	}

	// BoundObjectReference is a reference to an object that a token
	// is bound to.
	#: "io.k8s.api.authentication.v1.BoundObjectReference": {
		// API version of the referent.
		apiVersion?: string

		// Kind of the referent. Valid kinds are 'Pod' and 'Secret'.
		kind?: string

		// Name of the referent.
		name?: string

		// UID of the referent.
		uid?: string
		...
	}

	// TokenRequest requests a token for a given service account.
	#: "io.k8s.api.authentication.v1.TokenRequest": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "TokenRequest"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authentication.v1.TokenRequestSpec"
		status?:   #."io.k8s.api.authentication.v1.TokenRequestStatus"
		...
	}

	// TokenRequestSpec contains client provided parameters of a token
	// request.
	#: "io.k8s.api.authentication.v1.TokenRequestSpec": {
		// Audiences are the intended audiences of the token. A recipient
		// of a token must identitfy themself with an identifier in the
		// list of audiences of the token, and otherwise should reject
		// the token. A token issued for multiple audiences may be used
		// to authenticate against any of the audiences listed but
		// implies a high degree of trust between the target audiences.
		audiences!: [...string]
		boundObjectRef?: #."io.k8s.api.authentication.v1.BoundObjectReference"

		// ExpirationSeconds is the requested duration of validity of the
		// request. The token issuer may return a token with a different
		// validity duration so a client needs to check the 'expiration'
		// field in a response.
		expirationSeconds?: int
		...
	}

	// TokenRequestStatus is the result of a token request.
	#: "io.k8s.api.authentication.v1.TokenRequestStatus": {
		expirationTimestamp!: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Token is the opaque bearer token.
		token!: string
		...
	}

	// TokenReview attempts to authenticate a token to a known user.
	// Note: TokenReview requests may be cached by the webhook token
	// authenticator plugin in the kube-apiserver.
	#: "io.k8s.api.authentication.v1.TokenReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "TokenReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authentication.v1.TokenReviewSpec"
		status?:   #."io.k8s.api.authentication.v1.TokenReviewStatus"
		...
	}

	// TokenReviewSpec is a description of the token authentication
	// request.
	#: "io.k8s.api.authentication.v1.TokenReviewSpec": {
		// Audiences is a list of the identifiers that the resource server
		// presented with the token identifies as. Audience-aware token
		// authenticators will verify that the token was intended for at
		// least one of the audiences in this list. If no audiences are
		// provided, the audience will default to the audience of the
		// Kubernetes apiserver.
		audiences?: [...string]

		// Token is the opaque bearer token.
		token?: string
		...
	}

	// TokenReviewStatus is the result of the token authentication
	// request.
	#: "io.k8s.api.authentication.v1.TokenReviewStatus": {
		// Audiences are audience identifiers chosen by the authenticator
		// that are compatible with both the TokenReview and token. An
		// identifier is any identifier in the intersection of the
		// TokenReviewSpec audiences and the token's audiences. A client
		// of the TokenReview API that sets the spec.audiences field
		// should validate that a compatible audience identifier is
		// returned in the status.audiences field to ensure that the
		// TokenReview server is audience aware. If a TokenReview returns
		// an empty status.audience field where status.authenticated is
		// "true", the token is valid against the audience of the
		// Kubernetes API server.
		audiences?: [...string]

		// Authenticated indicates that the token was associated with a
		// known user.
		authenticated?: bool

		// Error indicates that the token couldn't be checked
		error?: string
		user?:  #."io.k8s.api.authentication.v1.UserInfo"
		...
	}

	// UserInfo holds the information about the user needed to
	// implement the user.Info interface.
	#: "io.k8s.api.authentication.v1.UserInfo": {
		// Any additional information provided by the authenticator.
		extra?: [string]: [...string]

		// The names of groups this user is a part of.
		groups?: [...string]

		// A unique value that identifies this user across time. If this
		// user is deleted and another user by the same name is added,
		// they will have different UIDs.
		uid?: string

		// The name that uniquely identifies this user among all active
		// users.
		username?: string
		...
	}

	// TokenReview attempts to authenticate a token to a known user.
	// Note: TokenReview requests may be cached by the webhook token
	// authenticator plugin in the kube-apiserver.
	#: "io.k8s.api.authentication.v1beta1.TokenReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "TokenReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authentication.v1beta1.TokenReviewSpec"
		status?:   #."io.k8s.api.authentication.v1beta1.TokenReviewStatus"
		...
	}

	// TokenReviewSpec is a description of the token authentication
	// request.
	#: "io.k8s.api.authentication.v1beta1.TokenReviewSpec": {
		// Audiences is a list of the identifiers that the resource server
		// presented with the token identifies as. Audience-aware token
		// authenticators will verify that the token was intended for at
		// least one of the audiences in this list. If no audiences are
		// provided, the audience will default to the audience of the
		// Kubernetes apiserver.
		audiences?: [...string]

		// Token is the opaque bearer token.
		token?: string
		...
	}

	// TokenReviewStatus is the result of the token authentication
	// request.
	#: "io.k8s.api.authentication.v1beta1.TokenReviewStatus": {
		// Audiences are audience identifiers chosen by the authenticator
		// that are compatible with both the TokenReview and token. An
		// identifier is any identifier in the intersection of the
		// TokenReviewSpec audiences and the token's audiences. A client
		// of the TokenReview API that sets the spec.audiences field
		// should validate that a compatible audience identifier is
		// returned in the status.audiences field to ensure that the
		// TokenReview server is audience aware. If a TokenReview returns
		// an empty status.audience field where status.authenticated is
		// "true", the token is valid against the audience of the
		// Kubernetes API server.
		audiences?: [...string]

		// Authenticated indicates that the token was associated with a
		// known user.
		authenticated?: bool

		// Error indicates that the token couldn't be checked
		error?: string
		user?:  #."io.k8s.api.authentication.v1beta1.UserInfo"
		...
	}

	// UserInfo holds the information about the user needed to
	// implement the user.Info interface.
	#: "io.k8s.api.authentication.v1beta1.UserInfo": {
		// Any additional information provided by the authenticator.
		extra?: [string]: [...string]

		// The names of groups this user is a part of.
		groups?: [...string]

		// A unique value that identifies this user across time. If this
		// user is deleted and another user by the same name is added,
		// they will have different UIDs.
		uid?: string

		// The name that uniquely identifies this user among all active
		// users.
		username?: string
		...
	}

	// LocalSubjectAccessReview checks whether or not a user or group
	// can perform an action in a given namespace. Having a namespace
	// scoped resource makes it much easier to grant namespace scoped
	// policy that includes permissions checking.
	#: "io.k8s.api.authorization.v1.LocalSubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LocalSubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1.SubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1.SubjectAccessReviewStatus"
		...
	}

	// NonResourceAttributes includes the authorization attributes
	// available for non-resource requests to the Authorizer
	// interface
	#: "io.k8s.api.authorization.v1.NonResourceAttributes": {
		// Path is the URL path of the request
		path?: string

		// Verb is the standard HTTP verb
		verb?: string
		...
	}

	// NonResourceRule holds information that describes a rule for the
	// non-resource
	#: "io.k8s.api.authorization.v1.NonResourceRule": {
		// NonResourceURLs is a set of partial urls that a user should
		// have access to. *s are allowed, but only as the full, final
		// step in the path. "*" means all.
		nonResourceURLs?: [...string]

		// Verb is a list of kubernetes non-resource API verbs, like: get,
		// post, put, delete, patch, head, options. "*" means all.
		verbs!: [...string]
		...
	}

	// ResourceAttributes includes the authorization attributes
	// available for resource requests to the Authorizer interface
	#: "io.k8s.api.authorization.v1.ResourceAttributes": {
		// Group is the API Group of the Resource. "*" means all.
		group?: string

		// Name is the name of the resource being requested for a "get" or
		// deleted for a "delete". "" (empty) means all.
		name?: string

		// Namespace is the namespace of the action being requested.
		// Currently, there is no distinction between no namespace and
		// all namespaces "" (empty) is defaulted for
		// LocalSubjectAccessReviews "" (empty) is empty for
		// cluster-scoped resources "" (empty) means "all" for namespace
		// scoped resources from a SubjectAccessReview or
		// SelfSubjectAccessReview
		namespace?: string

		// Resource is one of the existing resource types. "*" means all.
		resource?: string

		// Subresource is one of the existing resource types. "" means
		// none.
		subresource?: string

		// Verb is a kubernetes resource API verb, like: get, list, watch,
		// create, update, delete, proxy. "*" means all.
		verb?: string

		// Version is the API Version of the Resource. "*" means all.
		version?: string
		...
	}

	// ResourceRule is the list of actions the subject is allowed to
	// perform on resources. The list ordering isn't significant, may
	// contain duplicates, and possibly be incomplete.
	#: "io.k8s.api.authorization.v1.ResourceRule": {
		// APIGroups is the name of the APIGroup that contains the
		// resources. If multiple API groups are specified, any action
		// requested against one of the enumerated resources in any API
		// group will be allowed. "*" means all.
		apiGroups?: [...string]

		// ResourceNames is an optional white list of names that the rule
		// applies to. An empty set means that everything is allowed. "*"
		// means all.
		resourceNames?: [...string]

		// Resources is a list of resources this rule applies to. "*"
		// means all in the specified apiGroups.
		// "*/foo" represents the subresource 'foo' for all resources in
		// the specified apiGroups.
		resources?: [...string]

		// Verb is a list of kubernetes resource API verbs, like: get,
		// list, watch, create, update, delete, proxy. "*" means all.
		verbs!: [...string]
		...
	}

	// SelfSubjectAccessReview checks whether or the current user can
	// perform an action. Not filling in a spec.namespace means "in
	// all namespaces". Self is a special case, because users should
	// always be able to check whether they can perform an action
	#: "io.k8s.api.authorization.v1.SelfSubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SelfSubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1.SelfSubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1.SubjectAccessReviewStatus"
		...
	}

	// SelfSubjectAccessReviewSpec is a description of the access
	// request. Exactly one of ResourceAuthorizationAttributes and
	// NonResourceAuthorizationAttributes must be set
	#: "io.k8s.api.authorization.v1.SelfSubjectAccessReviewSpec": {
		nonResourceAttributes?: #."io.k8s.api.authorization.v1.NonResourceAttributes"
		resourceAttributes?:    #."io.k8s.api.authorization.v1.ResourceAttributes"
		...
	}

	// SelfSubjectRulesReview enumerates the set of actions the
	// current user can perform within a namespace. The returned list
	// of actions may be incomplete depending on the server's
	// authorization mode, and any errors experienced during the
	// evaluation. SelfSubjectRulesReview should be used by UIs to
	// show/hide actions, or to quickly let an end user reason about
	// their permissions. It should NOT Be used by external systems
	// to drive authorization decisions as this raises confused
	// deputy, cache lifetime/revocation, and correctness concerns.
	// SubjectAccessReview, and LocalAccessReview are the correct way
	// to defer authorization decisions to the API server.
	#: "io.k8s.api.authorization.v1.SelfSubjectRulesReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SelfSubjectRulesReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1.SelfSubjectRulesReviewSpec"
		status?:   #."io.k8s.api.authorization.v1.SubjectRulesReviewStatus"
		...
	}

	#: "io.k8s.api.authorization.v1.SelfSubjectRulesReviewSpec": {
		// Namespace to evaluate rules for. Required.
		namespace?: string
		...
	}

	// SubjectAccessReview checks whether or not a user or group can
	// perform an action.
	#: "io.k8s.api.authorization.v1.SubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1.SubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1.SubjectAccessReviewStatus"
		...
	}

	// SubjectAccessReviewSpec is a description of the access request.
	// Exactly one of ResourceAuthorizationAttributes and
	// NonResourceAuthorizationAttributes must be set
	#: "io.k8s.api.authorization.v1.SubjectAccessReviewSpec": {
		// Extra corresponds to the user.Info.GetExtra() method from the
		// authenticator. Since that is input to the authorizer it needs
		// a reflection here.
		extra?: [string]: [...string]

		// Groups is the groups you're testing for.
		groups?: [...string]
		nonResourceAttributes?: #."io.k8s.api.authorization.v1.NonResourceAttributes"
		resourceAttributes?:    #."io.k8s.api.authorization.v1.ResourceAttributes"

		// UID information about the requesting user.
		uid?: string

		// User is the user you're testing for. If you specify "User" but
		// not "Groups", then is it interpreted as "What if User were not
		// a member of any groups
		user?: string
		...
	}

	// SubjectAccessReviewStatus
	#: "io.k8s.api.authorization.v1.SubjectAccessReviewStatus": {
		// Allowed is required. True if the action would be allowed, false
		// otherwise.
		allowed!: bool

		// Denied is optional. True if the action would be denied,
		// otherwise false. If both allowed is false and denied is false,
		// then the authorizer has no opinion on whether to authorize the
		// action. Denied may not be true if Allowed is true.
		denied?: bool

		// EvaluationError is an indication that some error occurred
		// during the authorization check. It is entirely possible to get
		// an error and be able to continue determine authorization
		// status in spite of it. For instance, RBAC can be missing a
		// role, but enough roles are still present and bound to reason
		// about the request.
		evaluationError?: string

		// Reason is optional. It indicates why a request was allowed or
		// denied.
		reason?: string
		...
	}

	// SubjectRulesReviewStatus contains the result of a rules check.
	// This check can be incomplete depending on the set of
	// authorizers the server is configured with and any errors
	// experienced during evaluation. Because authorization rules are
	// additive, if a rule appears in a list it's safe to assume the
	// subject has that permission, even if that list is incomplete.
	#: "io.k8s.api.authorization.v1.SubjectRulesReviewStatus": {
		// EvaluationError can appear in combination with Rules. It
		// indicates an error occurred during rule evaluation, such as an
		// authorizer that doesn't support rule evaluation, and that
		// ResourceRules and/or NonResourceRules may be incomplete.
		evaluationError?: string

		// Incomplete is true when the rules returned by this call are
		// incomplete. This is most commonly encountered when an
		// authorizer, such as an external authorizer, doesn't support
		// rules evaluation.
		incomplete!: bool

		// NonResourceRules is the list of actions the subject is allowed
		// to perform on non-resources. The list ordering isn't
		// significant, may contain duplicates, and possibly be
		// incomplete.
		nonResourceRules!: [...#."io.k8s.api.authorization.v1.NonResourceRule"]

		// ResourceRules is the list of actions the subject is allowed to
		// perform on resources. The list ordering isn't significant, may
		// contain duplicates, and possibly be incomplete.
		resourceRules!: [...#."io.k8s.api.authorization.v1.ResourceRule"]
		...
	}

	// LocalSubjectAccessReview checks whether or not a user or group
	// can perform an action in a given namespace. Having a namespace
	// scoped resource makes it much easier to grant namespace scoped
	// policy that includes permissions checking.
	#: "io.k8s.api.authorization.v1beta1.LocalSubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LocalSubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1beta1.SubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1beta1.SubjectAccessReviewStatus"
		...
	}

	// NonResourceAttributes includes the authorization attributes
	// available for non-resource requests to the Authorizer
	// interface
	#: "io.k8s.api.authorization.v1beta1.NonResourceAttributes": {
		// Path is the URL path of the request
		path?: string

		// Verb is the standard HTTP verb
		verb?: string
		...
	}

	// NonResourceRule holds information that describes a rule for the
	// non-resource
	#: "io.k8s.api.authorization.v1beta1.NonResourceRule": {
		// NonResourceURLs is a set of partial urls that a user should
		// have access to. *s are allowed, but only as the full, final
		// step in the path. "*" means all.
		nonResourceURLs?: [...string]

		// Verb is a list of kubernetes non-resource API verbs, like: get,
		// post, put, delete, patch, head, options. "*" means all.
		verbs!: [...string]
		...
	}

	// ResourceAttributes includes the authorization attributes
	// available for resource requests to the Authorizer interface
	#: "io.k8s.api.authorization.v1beta1.ResourceAttributes": {
		// Group is the API Group of the Resource. "*" means all.
		group?: string

		// Name is the name of the resource being requested for a "get" or
		// deleted for a "delete". "" (empty) means all.
		name?: string

		// Namespace is the namespace of the action being requested.
		// Currently, there is no distinction between no namespace and
		// all namespaces "" (empty) is defaulted for
		// LocalSubjectAccessReviews "" (empty) is empty for
		// cluster-scoped resources "" (empty) means "all" for namespace
		// scoped resources from a SubjectAccessReview or
		// SelfSubjectAccessReview
		namespace?: string

		// Resource is one of the existing resource types. "*" means all.
		resource?: string

		// Subresource is one of the existing resource types. "" means
		// none.
		subresource?: string

		// Verb is a kubernetes resource API verb, like: get, list, watch,
		// create, update, delete, proxy. "*" means all.
		verb?: string

		// Version is the API Version of the Resource. "*" means all.
		version?: string
		...
	}

	// ResourceRule is the list of actions the subject is allowed to
	// perform on resources. The list ordering isn't significant, may
	// contain duplicates, and possibly be incomplete.
	#: "io.k8s.api.authorization.v1beta1.ResourceRule": {
		// APIGroups is the name of the APIGroup that contains the
		// resources. If multiple API groups are specified, any action
		// requested against one of the enumerated resources in any API
		// group will be allowed. "*" means all.
		apiGroups?: [...string]

		// ResourceNames is an optional white list of names that the rule
		// applies to. An empty set means that everything is allowed. "*"
		// means all.
		resourceNames?: [...string]

		// Resources is a list of resources this rule applies to. "*"
		// means all in the specified apiGroups.
		// "*/foo" represents the subresource 'foo' for all resources in
		// the specified apiGroups.
		resources?: [...string]

		// Verb is a list of kubernetes resource API verbs, like: get,
		// list, watch, create, update, delete, proxy. "*" means all.
		verbs!: [...string]
		...
	}

	// SelfSubjectAccessReview checks whether or the current user can
	// perform an action. Not filling in a spec.namespace means "in
	// all namespaces". Self is a special case, because users should
	// always be able to check whether they can perform an action
	#: "io.k8s.api.authorization.v1beta1.SelfSubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SelfSubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1beta1.SelfSubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1beta1.SubjectAccessReviewStatus"
		...
	}

	// SelfSubjectAccessReviewSpec is a description of the access
	// request. Exactly one of ResourceAuthorizationAttributes and
	// NonResourceAuthorizationAttributes must be set
	#: "io.k8s.api.authorization.v1beta1.SelfSubjectAccessReviewSpec": {
		nonResourceAttributes?: #."io.k8s.api.authorization.v1beta1.NonResourceAttributes"
		resourceAttributes?:    #."io.k8s.api.authorization.v1beta1.ResourceAttributes"
		...
	}

	// SelfSubjectRulesReview enumerates the set of actions the
	// current user can perform within a namespace. The returned list
	// of actions may be incomplete depending on the server's
	// authorization mode, and any errors experienced during the
	// evaluation. SelfSubjectRulesReview should be used by UIs to
	// show/hide actions, or to quickly let an end user reason about
	// their permissions. It should NOT Be used by external systems
	// to drive authorization decisions as this raises confused
	// deputy, cache lifetime/revocation, and correctness concerns.
	// SubjectAccessReview, and LocalAccessReview are the correct way
	// to defer authorization decisions to the API server.
	#: "io.k8s.api.authorization.v1beta1.SelfSubjectRulesReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SelfSubjectRulesReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1beta1.SelfSubjectRulesReviewSpec"
		status?:   #."io.k8s.api.authorization.v1beta1.SubjectRulesReviewStatus"
		...
	}

	#: "io.k8s.api.authorization.v1beta1.SelfSubjectRulesReviewSpec": {
		// Namespace to evaluate rules for. Required.
		namespace?: string
		...
	}

	// SubjectAccessReview checks whether or not a user or group can
	// perform an action.
	#: "io.k8s.api.authorization.v1beta1.SubjectAccessReview": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SubjectAccessReview"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.authorization.v1beta1.SubjectAccessReviewSpec"
		status?:   #."io.k8s.api.authorization.v1beta1.SubjectAccessReviewStatus"
		...
	}

	// SubjectAccessReviewSpec is a description of the access request.
	// Exactly one of ResourceAuthorizationAttributes and
	// NonResourceAuthorizationAttributes must be set
	#: "io.k8s.api.authorization.v1beta1.SubjectAccessReviewSpec": {
		// Extra corresponds to the user.Info.GetExtra() method from the
		// authenticator. Since that is input to the authorizer it needs
		// a reflection here.
		extra?: [string]: [...string]

		// Groups is the groups you're testing for.
		group?: [...string]
		nonResourceAttributes?: #."io.k8s.api.authorization.v1beta1.NonResourceAttributes"
		resourceAttributes?:    #."io.k8s.api.authorization.v1beta1.ResourceAttributes"

		// UID information about the requesting user.
		uid?: string

		// User is the user you're testing for. If you specify "User" but
		// not "Group", then is it interpreted as "What if User were not
		// a member of any groups
		user?: string
		...
	}

	// SubjectAccessReviewStatus
	#: "io.k8s.api.authorization.v1beta1.SubjectAccessReviewStatus": {
		// Allowed is required. True if the action would be allowed, false
		// otherwise.
		allowed!: bool

		// Denied is optional. True if the action would be denied,
		// otherwise false. If both allowed is false and denied is false,
		// then the authorizer has no opinion on whether to authorize the
		// action. Denied may not be true if Allowed is true.
		denied?: bool

		// EvaluationError is an indication that some error occurred
		// during the authorization check. It is entirely possible to get
		// an error and be able to continue determine authorization
		// status in spite of it. For instance, RBAC can be missing a
		// role, but enough roles are still present and bound to reason
		// about the request.
		evaluationError?: string

		// Reason is optional. It indicates why a request was allowed or
		// denied.
		reason?: string
		...
	}

	// SubjectRulesReviewStatus contains the result of a rules check.
	// This check can be incomplete depending on the set of
	// authorizers the server is configured with and any errors
	// experienced during evaluation. Because authorization rules are
	// additive, if a rule appears in a list it's safe to assume the
	// subject has that permission, even if that list is incomplete.
	#: "io.k8s.api.authorization.v1beta1.SubjectRulesReviewStatus": {
		// EvaluationError can appear in combination with Rules. It
		// indicates an error occurred during rule evaluation, such as an
		// authorizer that doesn't support rule evaluation, and that
		// ResourceRules and/or NonResourceRules may be incomplete.
		evaluationError?: string

		// Incomplete is true when the rules returned by this call are
		// incomplete. This is most commonly encountered when an
		// authorizer, such as an external authorizer, doesn't support
		// rules evaluation.
		incomplete!: bool

		// NonResourceRules is the list of actions the subject is allowed
		// to perform on non-resources. The list ordering isn't
		// significant, may contain duplicates, and possibly be
		// incomplete.
		nonResourceRules!: [...#."io.k8s.api.authorization.v1beta1.NonResourceRule"]

		// ResourceRules is the list of actions the subject is allowed to
		// perform on resources. The list ordering isn't significant, may
		// contain duplicates, and possibly be incomplete.
		resourceRules!: [...#."io.k8s.api.authorization.v1beta1.ResourceRule"]
		...
	}

	// CrossVersionObjectReference contains enough information to let
	// you identify the referred resource.
	#: "io.k8s.api.autoscaling.v1.CrossVersionObjectReference": {
		// API version of the referent
		apiVersion?: string

		// Kind of the referent; More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds"
		kind!: string

		// Name of the referent; More info:
		// http://kubernetes.io/docs/user-guide/identifiers#names
		name!: string
		...
	}

	// configuration of a horizontal pod autoscaler.
	#: "io.k8s.api.autoscaling.v1.HorizontalPodAutoscaler": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscaler"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.autoscaling.v1.HorizontalPodAutoscalerSpec"
		status?:   #."io.k8s.api.autoscaling.v1.HorizontalPodAutoscalerStatus"
		...
	}

	// list of horizontal pod autoscaler objects.
	#: "io.k8s.api.autoscaling.v1.HorizontalPodAutoscalerList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// list of horizontal pod autoscaler objects.
		items!: [...#."io.k8s.api.autoscaling.v1.HorizontalPodAutoscaler"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscalerList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// specification of a horizontal pod autoscaler.
	#: "io.k8s.api.autoscaling.v1.HorizontalPodAutoscalerSpec": {
		// upper limit for the number of pods that can be set by the
		// autoscaler; cannot be smaller than MinReplicas.
		maxReplicas!: int

		// minReplicas is the lower limit for the number of replicas to
		// which the autoscaler can scale down. It defaults to 1 pod.
		// minReplicas is allowed to be 0 if the alpha feature gate
		// HPAScaleToZero is enabled and at least one Object or External
		// metric is configured. Scaling is active as long as at least
		// one metric value is available.
		minReplicas?:    int
		scaleTargetRef!: #."io.k8s.api.autoscaling.v1.CrossVersionObjectReference"

		// target average CPU utilization (represented as a percentage of
		// requested CPU) over all the pods; if not specified the default
		// autoscaling policy will be used.
		targetCPUUtilizationPercentage?: int
		...
	}

	// current status of a horizontal pod autoscaler
	#: "io.k8s.api.autoscaling.v1.HorizontalPodAutoscalerStatus": {
		// current average CPU utilization over all pods, represented as a
		// percentage of requested CPU, e.g. 70 means that an average pod
		// is using now 70% of its requested CPU.
		currentCPUUtilizationPercentage?: int

		// current number of replicas of pods managed by this autoscaler.
		currentReplicas!: int

		// desired number of replicas of pods managed by this autoscaler.
		desiredReplicas!: int
		lastScaleTime?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// most recent generation observed by this autoscaler.
		observedGeneration?: int
		...
	}

	// Scale represents a scaling request for a resource.
	#: "io.k8s.api.autoscaling.v1.Scale": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Scale"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.autoscaling.v1.ScaleSpec"
		status?:   #."io.k8s.api.autoscaling.v1.ScaleStatus"
		...
	}

	// ScaleSpec describes the attributes of a scale subresource.
	#: "io.k8s.api.autoscaling.v1.ScaleSpec": {
		// desired number of instances for the scaled object.
		replicas?: int
		...
	}

	// ScaleStatus represents the current status of a scale
	// subresource.
	#: "io.k8s.api.autoscaling.v1.ScaleStatus": {
		// actual number of observed instances of the scaled object.
		replicas!: int

		// label query over pods that should match the replicas count.
		// This is same as the label selector but in the string format to
		// avoid introspection by clients. The string will be in the same
		// format as the query-param syntax. More info about label
		// selectors:
		// http://kubernetes.io/docs/user-guide/labels#label-selectors
		selector?: string
		...
	}

	// CrossVersionObjectReference contains enough information to let
	// you identify the referred resource.
	#: "io.k8s.api.autoscaling.v2beta1.CrossVersionObjectReference": {
		// API version of the referent
		apiVersion?: string

		// Kind of the referent; More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds"
		kind!: string

		// Name of the referent; More info:
		// http://kubernetes.io/docs/user-guide/identifiers#names
		name!: string
		...
	}

	// ExternalMetricSource indicates how to scale on a metric not
	// associated with any Kubernetes object (for example length of
	// queue in cloud messaging service, or QPS from loadbalancer
	// running outside of cluster). Exactly one "target" type should
	// be set.
	#: "io.k8s.api.autoscaling.v2beta1.ExternalMetricSource": {
		// metricName is the name of the metric in question.
		metricName!:         string
		metricSelector?:     #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		targetAverageValue?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		targetValue?:        #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// ExternalMetricStatus indicates the current value of a global
	// metric not associated with any Kubernetes object.
	#: "io.k8s.api.autoscaling.v2beta1.ExternalMetricStatus": {
		currentAverageValue?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		currentValue!:        #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// metricName is the name of a metric used for autoscaling in
		// metric system.
		metricName!:     string
		metricSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		...
	}

	// HorizontalPodAutoscaler is the configuration for a horizontal
	// pod autoscaler, which automatically manages the replica count
	// of any resource implementing the scale subresource based on
	// the metrics specified.
	#: "io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscaler": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscaler"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerSpec"
		status?:   #."io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerStatus"
		...
	}

	// HorizontalPodAutoscalerCondition describes the state of a
	// HorizontalPodAutoscaler at a certain point.
	#: "io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// message is a human-readable explanation containing details
		// about the transition
		message?: string

		// reason is the reason for the condition's last transition.
		reason?: string

		// status is the status of the condition (True, False, Unknown)
		status!: string

		// type describes the current condition
		type!: string
		...
	}

	// HorizontalPodAutoscaler is a list of horizontal pod autoscaler
	// objects.
	#: "io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of horizontal pod autoscaler objects.
		items!: [...#."io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscaler"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscalerList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// HorizontalPodAutoscalerSpec describes the desired functionality
	// of the HorizontalPodAutoscaler.
	#: "io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerSpec": {
		// maxReplicas is the upper limit for the number of replicas to
		// which the autoscaler can scale up. It cannot be less that
		// minReplicas.
		maxReplicas!: int

		// metrics contains the specifications for which to use to
		// calculate the desired replica count (the maximum replica count
		// across all metrics will be used). The desired replica count is
		// calculated multiplying the ratio between the target value and
		// the current value by the current number of pods. Ergo, metrics
		// used must decrease as the pod count is increased, and
		// vice-versa. See the individual metric source types for more
		// information about how each type of metric must respond.
		metrics?: [...#."io.k8s.api.autoscaling.v2beta1.MetricSpec"]

		// minReplicas is the lower limit for the number of replicas to
		// which the autoscaler can scale down. It defaults to 1 pod.
		// minReplicas is allowed to be 0 if the alpha feature gate
		// HPAScaleToZero is enabled and at least one Object or External
		// metric is configured. Scaling is active as long as at least
		// one metric value is available.
		minReplicas?:    int
		scaleTargetRef!: #."io.k8s.api.autoscaling.v2beta1.CrossVersionObjectReference"
		...
	}

	// HorizontalPodAutoscalerStatus describes the current status of a
	// horizontal pod autoscaler.
	#: "io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerStatus": {
		// conditions is the set of conditions required for this
		// autoscaler to scale its target, and indicates whether or not
		// those conditions are met.
		conditions!: [...#."io.k8s.api.autoscaling.v2beta1.HorizontalPodAutoscalerCondition"]

		// currentMetrics is the last read state of the metrics used by
		// this autoscaler.
		currentMetrics?: [...#."io.k8s.api.autoscaling.v2beta1.MetricStatus"]

		// currentReplicas is current number of replicas of pods managed
		// by this autoscaler, as last seen by the autoscaler.
		currentReplicas!: int

		// desiredReplicas is the desired number of replicas of pods
		// managed by this autoscaler, as last calculated by the
		// autoscaler.
		desiredReplicas!: int
		lastScaleTime?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// observedGeneration is the most recent generation observed by
		// this autoscaler.
		observedGeneration?: int
		...
	}

	// MetricSpec specifies how to scale based on a single metric
	// (only `type` and one other matching field should be set at
	// once).
	#: "io.k8s.api.autoscaling.v2beta1.MetricSpec": {
		external?: #."io.k8s.api.autoscaling.v2beta1.ExternalMetricSource"
		object?:   #."io.k8s.api.autoscaling.v2beta1.ObjectMetricSource"
		pods?:     #."io.k8s.api.autoscaling.v2beta1.PodsMetricSource"
		resource?: #."io.k8s.api.autoscaling.v2beta1.ResourceMetricSource"

		// type is the type of metric source. It should be one of
		// "Object", "Pods" or "Resource", each mapping to a matching
		// field in the object.
		type!: string
		...
	}

	// MetricStatus describes the last-read state of a single metric.
	#: "io.k8s.api.autoscaling.v2beta1.MetricStatus": {
		external?: #."io.k8s.api.autoscaling.v2beta1.ExternalMetricStatus"
		object?:   #."io.k8s.api.autoscaling.v2beta1.ObjectMetricStatus"
		pods?:     #."io.k8s.api.autoscaling.v2beta1.PodsMetricStatus"
		resource?: #."io.k8s.api.autoscaling.v2beta1.ResourceMetricStatus"

		// type is the type of metric source. It will be one of "Object",
		// "Pods" or "Resource", each corresponds to a matching field in
		// the object.
		type!: string
		...
	}

	// ObjectMetricSource indicates how to scale on a metric
	// describing a kubernetes object (for example, hits-per-second
	// on an Ingress object).
	#: "io.k8s.api.autoscaling.v2beta1.ObjectMetricSource": {
		averageValue?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// metricName is the name of the metric in question.
		metricName!:  string
		selector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		target!:      #."io.k8s.api.autoscaling.v2beta1.CrossVersionObjectReference"
		targetValue!: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// ObjectMetricStatus indicates the current value of a metric
	// describing a kubernetes object (for example, hits-per-second
	// on an Ingress object).
	#: "io.k8s.api.autoscaling.v2beta1.ObjectMetricStatus": {
		averageValue?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		currentValue!: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// metricName is the name of the metric in question.
		metricName!: string
		selector?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		target!:     #."io.k8s.api.autoscaling.v2beta1.CrossVersionObjectReference"
		...
	}

	// PodsMetricSource indicates how to scale on a metric describing
	// each pod in the current scale target (for example,
	// transactions-processed-per-second). The values will be
	// averaged together before being compared to the target value.
	#: "io.k8s.api.autoscaling.v2beta1.PodsMetricSource": {
		// metricName is the name of the metric in question
		metricName!:         string
		selector?:           #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		targetAverageValue!: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// PodsMetricStatus indicates the current value of a metric
	// describing each pod in the current scale target (for example,
	// transactions-processed-per-second).
	#: "io.k8s.api.autoscaling.v2beta1.PodsMetricStatus": {
		currentAverageValue!: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// metricName is the name of the metric in question
		metricName!: string
		selector?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		...
	}

	// ResourceMetricSource indicates how to scale on a resource
	// metric known to Kubernetes, as specified in requests and
	// limits, describing each pod in the current scale target (e.g.
	// CPU or memory). The values will be averaged together before
	// being compared to the target. Such metrics are built in to
	// Kubernetes, and have special scaling options on top of those
	// available to normal per-pod metrics using the "pods" source.
	// Only one "target" type should be set.
	#: "io.k8s.api.autoscaling.v2beta1.ResourceMetricSource": {
		// name is the name of the resource in question.
		name!: string

		// targetAverageUtilization is the target value of the average of
		// the resource metric across all relevant pods, represented as a
		// percentage of the requested value of the resource for the
		// pods.
		targetAverageUtilization?: int
		targetAverageValue?:       #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// ResourceMetricStatus indicates the current value of a resource
	// metric known to Kubernetes, as specified in requests and
	// limits, describing each pod in the current scale target (e.g.
	// CPU or memory). Such metrics are built in to Kubernetes, and
	// have special scaling options on top of those available to
	// normal per-pod metrics using the "pods" source.
	#: "io.k8s.api.autoscaling.v2beta1.ResourceMetricStatus": {
		// currentAverageUtilization is the current value of the average
		// of the resource metric across all relevant pods, represented
		// as a percentage of the requested value of the resource for the
		// pods. It will only be present if `targetAverageValue` was set
		// in the corresponding metric specification.
		currentAverageUtilization?: int
		currentAverageValue!:       #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// name is the name of the resource in question.
		name!: string
		...
	}

	// CrossVersionObjectReference contains enough information to let
	// you identify the referred resource.
	#: "io.k8s.api.autoscaling.v2beta2.CrossVersionObjectReference": {
		// API version of the referent
		apiVersion?: string

		// Kind of the referent; More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds"
		kind!: string

		// Name of the referent; More info:
		// http://kubernetes.io/docs/user-guide/identifiers#names
		name!: string
		...
	}

	// ExternalMetricSource indicates how to scale on a metric not
	// associated with any Kubernetes object (for example length of
	// queue in cloud messaging service, or QPS from loadbalancer
	// running outside of cluster).
	#: "io.k8s.api.autoscaling.v2beta2.ExternalMetricSource": {
		metric!: #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		target!: #."io.k8s.api.autoscaling.v2beta2.MetricTarget"
		...
	}

	// ExternalMetricStatus indicates the current value of a global
	// metric not associated with any Kubernetes object.
	#: "io.k8s.api.autoscaling.v2beta2.ExternalMetricStatus": {
		current!: #."io.k8s.api.autoscaling.v2beta2.MetricValueStatus"
		metric!:  #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		...
	}

	// HPAScalingPolicy is a single policy which must hold true for a
	// specified past interval.
	#: "io.k8s.api.autoscaling.v2beta2.HPAScalingPolicy": {
		// PeriodSeconds specifies the window of time for which the policy
		// should hold true. PeriodSeconds must be greater than zero and
		// less than or equal to 1800 (30 min).
		periodSeconds!: int

		// Type is used to specify the scaling policy.
		type!: string

		// Value contains the amount of change which is permitted by the
		// policy. It must be greater than zero
		value!: int
		...
	}

	// HPAScalingRules configures the scaling behavior for one
	// direction. These Rules are applied after calculating
	// DesiredReplicas from metrics for the HPA. They can limit the
	// scaling velocity by specifying scaling policies. They can
	// prevent flapping by specifying the stabilization window, so
	// that the number of replicas is not set instantly, instead, the
	// safest value from the stabilization window is chosen.
	#: "io.k8s.api.autoscaling.v2beta2.HPAScalingRules": {
		// policies is a list of potential scaling polices which can be
		// used during scaling. At least one policy must be specified,
		// otherwise the HPAScalingRules will be discarded as invalid
		policies?: [...#."io.k8s.api.autoscaling.v2beta2.HPAScalingPolicy"]

		// selectPolicy is used to specify which policy should be used. If
		// not set, the default value MaxPolicySelect is used.
		selectPolicy?: string

		// StabilizationWindowSeconds is the number of seconds for which
		// past recommendations should be considered while scaling up or
		// scaling down. StabilizationWindowSeconds must be greater than
		// or equal to zero and less than or equal to 3600 (one hour). If
		// not set, use the default values: - For scale up: 0 (i.e. no
		// stabilization is done). - For scale down: 300 (i.e. the
		// stabilization window is 300 seconds long).
		stabilizationWindowSeconds?: int
		...
	}

	// HorizontalPodAutoscaler is the configuration for a horizontal
	// pod autoscaler, which automatically manages the replica count
	// of any resource implementing the scale subresource based on
	// the metrics specified.
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscaler": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscaler"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerSpec"
		status?:   #."io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerStatus"
		...
	}

	// HorizontalPodAutoscalerBehavior configures the scaling behavior
	// of the target in both Up and Down directions (scaleUp and
	// scaleDown fields respectively).
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerBehavior": {
		scaleDown?: #."io.k8s.api.autoscaling.v2beta2.HPAScalingRules"
		scaleUp?:   #."io.k8s.api.autoscaling.v2beta2.HPAScalingRules"
		...
	}

	// HorizontalPodAutoscalerCondition describes the state of a
	// HorizontalPodAutoscaler at a certain point.
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// message is a human-readable explanation containing details
		// about the transition
		message?: string

		// reason is the reason for the condition's last transition.
		reason?: string

		// status is the status of the condition (True, False, Unknown)
		status!: string

		// type describes the current condition
		type!: string
		...
	}

	// HorizontalPodAutoscalerList is a list of horizontal pod
	// autoscaler objects.
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of horizontal pod autoscaler objects.
		items!: [...#."io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscaler"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "HorizontalPodAutoscalerList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// HorizontalPodAutoscalerSpec describes the desired functionality
	// of the HorizontalPodAutoscaler.
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerSpec": {
		behavior?: #."io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerBehavior"

		// maxReplicas is the upper limit for the number of replicas to
		// which the autoscaler can scale up. It cannot be less that
		// minReplicas.
		maxReplicas!: int

		// metrics contains the specifications for which to use to
		// calculate the desired replica count (the maximum replica count
		// across all metrics will be used). The desired replica count is
		// calculated multiplying the ratio between the target value and
		// the current value by the current number of pods. Ergo, metrics
		// used must decrease as the pod count is increased, and
		// vice-versa. See the individual metric source types for more
		// information about how each type of metric must respond. If not
		// set, the default metric will be set to 80% average CPU
		// utilization.
		metrics?: [...#."io.k8s.api.autoscaling.v2beta2.MetricSpec"]

		// minReplicas is the lower limit for the number of replicas to
		// which the autoscaler can scale down. It defaults to 1 pod.
		// minReplicas is allowed to be 0 if the alpha feature gate
		// HPAScaleToZero is enabled and at least one Object or External
		// metric is configured. Scaling is active as long as at least
		// one metric value is available.
		minReplicas?:    int
		scaleTargetRef!: #."io.k8s.api.autoscaling.v2beta2.CrossVersionObjectReference"
		...
	}

	// HorizontalPodAutoscalerStatus describes the current status of a
	// horizontal pod autoscaler.
	#: "io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerStatus": {
		// conditions is the set of conditions required for this
		// autoscaler to scale its target, and indicates whether or not
		// those conditions are met.
		conditions!: [...#."io.k8s.api.autoscaling.v2beta2.HorizontalPodAutoscalerCondition"]

		// currentMetrics is the last read state of the metrics used by
		// this autoscaler.
		currentMetrics?: [...#."io.k8s.api.autoscaling.v2beta2.MetricStatus"]

		// currentReplicas is current number of replicas of pods managed
		// by this autoscaler, as last seen by the autoscaler.
		currentReplicas!: int

		// desiredReplicas is the desired number of replicas of pods
		// managed by this autoscaler, as last calculated by the
		// autoscaler.
		desiredReplicas!: int
		lastScaleTime?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// observedGeneration is the most recent generation observed by
		// this autoscaler.
		observedGeneration?: int
		...
	}

	// MetricIdentifier defines the name and optionally selector for a
	// metric
	#: "io.k8s.api.autoscaling.v2beta2.MetricIdentifier": {
		// name is the name of the given metric
		name!:     string
		selector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		...
	}

	// MetricSpec specifies how to scale based on a single metric
	// (only `type` and one other matching field should be set at
	// once).
	#: "io.k8s.api.autoscaling.v2beta2.MetricSpec": {
		external?: #."io.k8s.api.autoscaling.v2beta2.ExternalMetricSource"
		object?:   #."io.k8s.api.autoscaling.v2beta2.ObjectMetricSource"
		pods?:     #."io.k8s.api.autoscaling.v2beta2.PodsMetricSource"
		resource?: #."io.k8s.api.autoscaling.v2beta2.ResourceMetricSource"

		// type is the type of metric source. It should be one of
		// "Object", "Pods" or "Resource", each mapping to a matching
		// field in the object.
		type!: string
		...
	}

	// MetricStatus describes the last-read state of a single metric.
	#: "io.k8s.api.autoscaling.v2beta2.MetricStatus": {
		external?: #."io.k8s.api.autoscaling.v2beta2.ExternalMetricStatus"
		object?:   #."io.k8s.api.autoscaling.v2beta2.ObjectMetricStatus"
		pods?:     #."io.k8s.api.autoscaling.v2beta2.PodsMetricStatus"
		resource?: #."io.k8s.api.autoscaling.v2beta2.ResourceMetricStatus"

		// type is the type of metric source. It will be one of "Object",
		// "Pods" or "Resource", each corresponds to a matching field in
		// the object.
		type!: string
		...
	}

	// MetricTarget defines the target value, average value, or
	// average utilization of a specific metric
	#: "io.k8s.api.autoscaling.v2beta2.MetricTarget": {
		// averageUtilization is the target value of the average of the
		// resource metric across all relevant pods, represented as a
		// percentage of the requested value of the resource for the
		// pods. Currently only valid for Resource metric source type
		averageUtilization?: int
		averageValue?:       #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// type represents whether the metric type is Utilization, Value,
		// or AverageValue
		type!:  string
		value?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// MetricValueStatus holds the current value for a metric
	#: "io.k8s.api.autoscaling.v2beta2.MetricValueStatus": {
		// currentAverageUtilization is the current value of the average
		// of the resource metric across all relevant pods, represented
		// as a percentage of the requested value of the resource for the
		// pods.
		averageUtilization?: int
		averageValue?:       #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		value?:              #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// ObjectMetricSource indicates how to scale on a metric
	// describing a kubernetes object (for example, hits-per-second
	// on an Ingress object).
	#: "io.k8s.api.autoscaling.v2beta2.ObjectMetricSource": {
		describedObject!: #."io.k8s.api.autoscaling.v2beta2.CrossVersionObjectReference"
		metric!:          #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		target!:          #."io.k8s.api.autoscaling.v2beta2.MetricTarget"
		...
	}

	// ObjectMetricStatus indicates the current value of a metric
	// describing a kubernetes object (for example, hits-per-second
	// on an Ingress object).
	#: "io.k8s.api.autoscaling.v2beta2.ObjectMetricStatus": {
		current!:         #."io.k8s.api.autoscaling.v2beta2.MetricValueStatus"
		describedObject!: #."io.k8s.api.autoscaling.v2beta2.CrossVersionObjectReference"
		metric!:          #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		...
	}

	// PodsMetricSource indicates how to scale on a metric describing
	// each pod in the current scale target (for example,
	// transactions-processed-per-second). The values will be
	// averaged together before being compared to the target value.
	#: "io.k8s.api.autoscaling.v2beta2.PodsMetricSource": {
		metric!: #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		target!: #."io.k8s.api.autoscaling.v2beta2.MetricTarget"
		...
	}

	// PodsMetricStatus indicates the current value of a metric
	// describing each pod in the current scale target (for example,
	// transactions-processed-per-second).
	#: "io.k8s.api.autoscaling.v2beta2.PodsMetricStatus": {
		current!: #."io.k8s.api.autoscaling.v2beta2.MetricValueStatus"
		metric!:  #."io.k8s.api.autoscaling.v2beta2.MetricIdentifier"
		...
	}

	// ResourceMetricSource indicates how to scale on a resource
	// metric known to Kubernetes, as specified in requests and
	// limits, describing each pod in the current scale target (e.g.
	// CPU or memory). The values will be averaged together before
	// being compared to the target. Such metrics are built in to
	// Kubernetes, and have special scaling options on top of those
	// available to normal per-pod metrics using the "pods" source.
	// Only one "target" type should be set.
	#: "io.k8s.api.autoscaling.v2beta2.ResourceMetricSource": {
		// name is the name of the resource in question.
		name!:   string
		target!: #."io.k8s.api.autoscaling.v2beta2.MetricTarget"
		...
	}

	// ResourceMetricStatus indicates the current value of a resource
	// metric known to Kubernetes, as specified in requests and
	// limits, describing each pod in the current scale target (e.g.
	// CPU or memory). Such metrics are built in to Kubernetes, and
	// have special scaling options on top of those available to
	// normal per-pod metrics using the "pods" source.
	#: "io.k8s.api.autoscaling.v2beta2.ResourceMetricStatus": {
		current!: #."io.k8s.api.autoscaling.v2beta2.MetricValueStatus"

		// Name is the name of the resource in question.
		name!: string
		...
	}

	// Job represents the configuration of a single job.
	#: "io.k8s.api.batch.v1.Job": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Job"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.batch.v1.JobSpec"
		status?:   #."io.k8s.api.batch.v1.JobStatus"
		...
	}

	// JobCondition describes current state of a job.
	#: "io.k8s.api.batch.v1.JobCondition": {
		lastProbeTime?:      #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human readable message indicating details about last
		// transition.
		message?: string

		// (brief) reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of job condition, Complete or Failed.
		type!: string
		...
	}

	// JobList is a collection of jobs.
	#: "io.k8s.api.batch.v1.JobList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of Jobs.
		items!: [...#."io.k8s.api.batch.v1.Job"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "JobList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// JobSpec describes how the job execution will look like.
	#: "io.k8s.api.batch.v1.JobSpec": {
		// Specifies the duration in seconds relative to the startTime
		// that the job may be active before the system tries to
		// terminate it; value must be positive integer
		activeDeadlineSeconds?: int

		// Specifies the number of retries before marking this job failed.
		// Defaults to 6
		backoffLimit?: int

		// Specifies the desired number of successfully finished pods the
		// job should be run with. Setting to nil means that the success
		// of any pod signals the success of all pods, and allows
		// parallelism to have any positive value. Setting to 1 means
		// that parallelism is limited to 1 and the success of that pod
		// signals the success of the job. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/jobs-run-to-completion/
		completions?: int

		// manualSelector controls generation of pod labels and pod
		// selectors. Leave `manualSelector` unset unless you are certain
		// what you are doing. When false or unset, the system pick
		// labels unique to this job and appends those labels to the pod
		// template. When true, the user is responsible for picking
		// unique labels and specifying the selector. Failure to pick a
		// unique label may cause this and other jobs to not function
		// correctly. However, You may see `manualSelector=true` in jobs
		// that were created with the old `extensions/v1beta1` API. More
		// info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/jobs-run-to-completion/#specifying-your-own-pod-selector
		manualSelector?: bool

		// Specifies the maximum desired number of pods the job should run
		// at any given time. The actual number of pods running in steady
		// state will be less than this number when ((.spec.completions -
		// .status.successful) < .spec.parallelism), i.e. when the work
		// left to do is less than max parallelism. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/jobs-run-to-completion/
		parallelism?: int
		selector?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		template!:    #."io.k8s.api.core.v1.PodTemplateSpec"

		// ttlSecondsAfterFinished limits the lifetime of a Job that has
		// finished execution (either Complete or Failed). If this field
		// is set, ttlSecondsAfterFinished after the Job finishes, it is
		// eligible to be automatically deleted. When the Job is being
		// deleted, its lifecycle guarantees (e.g. finalizers) will be
		// honored. If this field is unset, the Job won't be
		// automatically deleted. If this field is set to zero, the Job
		// becomes eligible to be deleted immediately after it finishes.
		// This field is alpha-level and is only honored by servers that
		// enable the TTLAfterFinished feature.
		ttlSecondsAfterFinished?: int
		...
	}

	// JobStatus represents the current state of a Job.
	#: "io.k8s.api.batch.v1.JobStatus": {
		// The number of actively running pods.
		active?:         int
		completionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// The latest available observations of an object's current state.
		// More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/jobs-run-to-completion/
		conditions?: [...#."io.k8s.api.batch.v1.JobCondition"]

		// The number of pods which reached phase Failed.
		failed?:    int
		startTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// The number of pods which reached phase Succeeded.
		succeeded?: int
		...
	}

	// CronJob represents the configuration of a single cron job.
	#: "io.k8s.api.batch.v1beta1.CronJob": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CronJob"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.batch.v1beta1.CronJobSpec"
		status?:   #."io.k8s.api.batch.v1beta1.CronJobStatus"
		...
	}

	// CronJobList is a collection of cron jobs.
	#: "io.k8s.api.batch.v1beta1.CronJobList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CronJobs.
		items!: [...#."io.k8s.api.batch.v1beta1.CronJob"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CronJobList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CronJobSpec describes how the job execution will look like and
	// when it will actually run.
	#: "io.k8s.api.batch.v1beta1.CronJobSpec": {
		// Specifies how to treat concurrent executions of a Job. Valid
		// values are: - "Allow" (default): allows CronJobs to run
		// concurrently; - "Forbid": forbids concurrent runs, skipping
		// next run if previous run hasn't finished yet; - "Replace":
		// cancels currently running job and replaces it with a new one
		concurrencyPolicy?: string

		// The number of failed finished jobs to retain. This is a pointer
		// to distinguish between explicit zero and not specified.
		// Defaults to 1.
		failedJobsHistoryLimit?: int
		jobTemplate!:            #."io.k8s.api.batch.v1beta1.JobTemplateSpec"

		// The schedule in Cron format, see
		// https://en.wikipedia.org/wiki/Cron.
		schedule!: string

		// Optional deadline in seconds for starting the job if it misses
		// scheduled time for any reason. Missed jobs executions will be
		// counted as failed ones.
		startingDeadlineSeconds?: int

		// The number of successful finished jobs to retain. This is a
		// pointer to distinguish between explicit zero and not
		// specified. Defaults to 3.
		successfulJobsHistoryLimit?: int

		// This flag tells the controller to suspend subsequent
		// executions, it does not apply to already started executions.
		// Defaults to false.
		suspend?: bool
		...
	}

	// CronJobStatus represents the current state of a cron job.
	#: "io.k8s.api.batch.v1beta1.CronJobStatus": {
		// A list of pointers to currently running jobs.
		active?: [...#."io.k8s.api.core.v1.ObjectReference"]
		lastScheduleTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// JobTemplateSpec describes the data a Job should have when
	// created from a template
	#: "io.k8s.api.batch.v1beta1.JobTemplateSpec": {
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.batch.v1.JobSpec"
		...
	}

	// CronJob represents the configuration of a single cron job.
	#: "io.k8s.api.batch.v2alpha1.CronJob": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CronJob"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.batch.v2alpha1.CronJobSpec"
		status?:   #."io.k8s.api.batch.v2alpha1.CronJobStatus"
		...
	}

	// CronJobList is a collection of cron jobs.
	#: "io.k8s.api.batch.v2alpha1.CronJobList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CronJobs.
		items!: [...#."io.k8s.api.batch.v2alpha1.CronJob"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CronJobList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CronJobSpec describes how the job execution will look like and
	// when it will actually run.
	#: "io.k8s.api.batch.v2alpha1.CronJobSpec": {
		// Specifies how to treat concurrent executions of a Job. Valid
		// values are: - "Allow" (default): allows CronJobs to run
		// concurrently; - "Forbid": forbids concurrent runs, skipping
		// next run if previous run hasn't finished yet; - "Replace":
		// cancels currently running job and replaces it with a new one
		concurrencyPolicy?: string

		// The number of failed finished jobs to retain. This is a pointer
		// to distinguish between explicit zero and not specified.
		failedJobsHistoryLimit?: int
		jobTemplate!:            #."io.k8s.api.batch.v2alpha1.JobTemplateSpec"

		// The schedule in Cron format, see
		// https://en.wikipedia.org/wiki/Cron.
		schedule!: string

		// Optional deadline in seconds for starting the job if it misses
		// scheduled time for any reason. Missed jobs executions will be
		// counted as failed ones.
		startingDeadlineSeconds?: int

		// The number of successful finished jobs to retain. This is a
		// pointer to distinguish between explicit zero and not
		// specified.
		successfulJobsHistoryLimit?: int

		// This flag tells the controller to suspend subsequent
		// executions, it does not apply to already started executions.
		// Defaults to false.
		suspend?: bool
		...
	}

	// CronJobStatus represents the current state of a cron job.
	#: "io.k8s.api.batch.v2alpha1.CronJobStatus": {
		// A list of pointers to currently running jobs.
		active?: [...#."io.k8s.api.core.v1.ObjectReference"]
		lastScheduleTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// JobTemplateSpec describes the data a Job should have when
	// created from a template
	#: "io.k8s.api.batch.v2alpha1.JobTemplateSpec": {
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.batch.v1.JobSpec"
		...
	}

	// Describes a certificate signing request
	#: "io.k8s.api.certificates.v1beta1.CertificateSigningRequest": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CertificateSigningRequest"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.certificates.v1beta1.CertificateSigningRequestSpec"
		status?:   #."io.k8s.api.certificates.v1beta1.CertificateSigningRequestStatus"
		...
	}

	#: "io.k8s.api.certificates.v1beta1.CertificateSigningRequestCondition": {
		lastUpdateTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// human readable message with details about the request state
		message?: string

		// brief reason for the request state
		reason?: string

		// request approval state, currently Approved or Denied.
		type!: string
		...
	}

	#: "io.k8s.api.certificates.v1beta1.CertificateSigningRequestList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		items!: [...#."io.k8s.api.certificates.v1beta1.CertificateSigningRequest"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CertificateSigningRequestList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// This information is immutable after the request is created.
	// Only the Request and Usages fields can be set on creation,
	// other fields are derived by Kubernetes and cannot be modified
	// by users.
	#: "io.k8s.api.certificates.v1beta1.CertificateSigningRequestSpec": {
		// Extra information about the requesting user. See user.Info
		// interface for details.
		extra?: [string]: [...string]

		// Group information about the requesting user. See user.Info
		// interface for details.
		groups?: [...string]

		// Base64-encoded PKCS#10 CSR data
		request!: string

		// Requested signer for the request. It is a qualified name in the
		// form: `scope-hostname.io/name`. If empty, it will be
		// defaulted:
		// 1. If it's a kubelet client certificate, it is assigned
		// "kubernetes.io/kube-apiserver-client-kubelet".
		// 2. If it's a kubelet serving certificate, it is assigned
		// "kubernetes.io/kubelet-serving".
		// 3. Otherwise, it is assigned "kubernetes.io/legacy-unknown".
		// Distribution of trust for signers happens out of band. You can
		// select on this field using `spec.signerName`.
		signerName?: string

		// UID information about the requesting user. See user.Info
		// interface for details.
		uid?: string

		// allowedUsages specifies a set of usage contexts the key will be
		// valid for. See:
		// https://tools.ietf.org/html/rfc5280#section-4.2.1.3
		// https://tools.ietf.org/html/rfc5280#section-4.2.1.12
		usages?: [...string]

		// Information about the requesting user. See user.Info interface
		// for details.
		username?: string
		...
	}

	#: "io.k8s.api.certificates.v1beta1.CertificateSigningRequestStatus": {
		// If request was approved, the controller will place the issued
		// certificate here.
		certificate?: string

		// Conditions applied to the request, such as approval or denial.
		conditions?: [...#."io.k8s.api.certificates.v1beta1.CertificateSigningRequestCondition"]
		...
	}

	// Lease defines a lease concept.
	#: "io.k8s.api.coordination.v1.Lease": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Lease"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.coordination.v1.LeaseSpec"
		...
	}

	// LeaseList is a list of Lease objects.
	#: "io.k8s.api.coordination.v1.LeaseList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.coordination.v1.Lease"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LeaseList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// LeaseSpec is a specification of a Lease.
	#: "io.k8s.api.coordination.v1.LeaseSpec": {
		acquireTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"

		// holderIdentity contains the identity of the holder of a current
		// lease.
		holderIdentity?: string

		// leaseDurationSeconds is a duration that candidates for a lease
		// need to wait to force acquire it. This is measure against time
		// of last observed RenewTime.
		leaseDurationSeconds?: int

		// leaseTransitions is the number of transitions of a lease
		// between holders.
		leaseTransitions?: int
		renewTime?:        #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"
		...
	}

	// Lease defines a lease concept.
	#: "io.k8s.api.coordination.v1beta1.Lease": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Lease"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.coordination.v1beta1.LeaseSpec"
		...
	}

	// LeaseList is a list of Lease objects.
	#: "io.k8s.api.coordination.v1beta1.LeaseList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.coordination.v1beta1.Lease"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LeaseList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// LeaseSpec is a specification of a Lease.
	#: "io.k8s.api.coordination.v1beta1.LeaseSpec": {
		acquireTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"

		// holderIdentity contains the identity of the holder of a current
		// lease.
		holderIdentity?: string

		// leaseDurationSeconds is a duration that candidates for a lease
		// need to wait to force acquire it. This is measure against time
		// of last observed RenewTime.
		leaseDurationSeconds?: int

		// leaseTransitions is the number of transitions of a lease
		// between holders.
		leaseTransitions?: int
		renewTime?:        #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"
		...
	}

	// Represents a Persistent Disk resource in AWS.
	//
	// An AWS EBS disk must exist before mounting to a container. The
	// disk must also be in the same AWS zone as the kubelet. An AWS
	// EBS disk can only be mounted as read/write once. AWS EBS
	// volumes support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.AWSElasticBlockStoreVolumeSource": {
		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
		fsType?: string

		// The partition in the volume that you want to mount. If omitted,
		// the default is to mount by volume name. Examples: For volume
		// /dev/sda1, you specify the partition as "1". Similarly, the
		// volume partition for /dev/sda is "0" (or you can leave the
		// property empty).
		partition?: int

		// Specify "true" to force and set the ReadOnly property in
		// VolumeMounts to "true". If omitted, the default is "false".
		// More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
		readOnly?: bool

		// Unique ID of the persistent disk resource in AWS (Amazon EBS
		// volume). More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#awselasticblockstore
		volumeID!: string
		...
	}

	// Affinity is a group of affinity scheduling rules.
	#: "io.k8s.api.core.v1.Affinity": {
		nodeAffinity?:    #."io.k8s.api.core.v1.NodeAffinity"
		podAffinity?:     #."io.k8s.api.core.v1.PodAffinity"
		podAntiAffinity?: #."io.k8s.api.core.v1.PodAntiAffinity"
		...
	}

	// AttachedVolume describes a volume attached to a node
	#: "io.k8s.api.core.v1.AttachedVolume": {
		// DevicePath represents the device path where the volume should
		// be available
		devicePath!: string

		// Name of the attached volume
		name!: string
		...
	}

	// AzureDisk represents an Azure Data Disk mount on the host and
	// bind mount to the pod.
	#: "io.k8s.api.core.v1.AzureDiskVolumeSource": {
		// Host Caching mode: None, Read Only, Read Write.
		cachingMode?: string

		// The Name of the data disk in the blob storage
		diskName!: string

		// The URI the data disk in the blob storage
		diskURI!: string

		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// Expected values Shared: multiple blob disks per storage account
		// Dedicated: single blob disk per storage account Managed: azure
		// managed data disk (only in managed availability set). defaults
		// to shared
		kind?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?: bool
		...
	}

	// AzureFile represents an Azure File Service mount on the host
	// and bind mount to the pod.
	#: "io.k8s.api.core.v1.AzureFilePersistentVolumeSource": {
		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?: bool

		// the name of secret that contains Azure Storage Account Name and
		// Key
		secretName!: string

		// the namespace of the secret that contains Azure Storage Account
		// Name and Key default is the same as the Pod
		secretNamespace?: string

		// Share Name
		shareName!: string
		...
	}

	// AzureFile represents an Azure File Service mount on the host
	// and bind mount to the pod.
	#: "io.k8s.api.core.v1.AzureFileVolumeSource": {
		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?: bool

		// the name of secret that contains Azure Storage Account Name and
		// Key
		secretName!: string

		// Share Name
		shareName!: string
		...
	}

	// Binding ties one object to another; for example, a pod is bound
	// to a node by a scheduler. Deprecated in 1.7, please use the
	// bindings subresource of pods instead.
	#: "io.k8s.api.core.v1.Binding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Binding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		target!:   #."io.k8s.api.core.v1.ObjectReference"
		...
	}

	// Represents storage that is managed by an external CSI volume
	// driver (Beta feature)
	#: "io.k8s.api.core.v1.CSIPersistentVolumeSource": {
		controllerExpandSecretRef?:  #."io.k8s.api.core.v1.SecretReference"
		controllerPublishSecretRef?: #."io.k8s.api.core.v1.SecretReference"

		// Driver is the name of the driver to use for this volume.
		// Required.
		driver!: string

		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		fsType?:               string
		nodePublishSecretRef?: #."io.k8s.api.core.v1.SecretReference"
		nodeStageSecretRef?:   #."io.k8s.api.core.v1.SecretReference"

		// Optional: The value to pass to ControllerPublishVolumeRequest.
		// Defaults to false (read/write).
		readOnly?: bool

		// Attributes of the volume to publish.
		volumeAttributes?: [string]: string

		// VolumeHandle is the unique volume name returned by the CSI
		// volume plugin's CreateVolume to refer to the volume on all
		// subsequent calls. Required.
		volumeHandle!: string
		...
	}

	// Represents a source location of a volume to mount, managed by
	// an external CSI driver
	#: "io.k8s.api.core.v1.CSIVolumeSource": {
		// Driver is the name of the CSI driver that handles this volume.
		// Consult with your admin for the correct name as registered in
		// the cluster.
		driver!: string

		// Filesystem type to mount. Ex. "ext4", "xfs", "ntfs". If not
		// provided, the empty value is passed to the associated CSI
		// driver which will determine the default filesystem to apply.
		fsType?:               string
		nodePublishSecretRef?: #."io.k8s.api.core.v1.LocalObjectReference"

		// Specifies a read-only configuration for the volume. Defaults to
		// false (read/write).
		readOnly?: bool

		// VolumeAttributes stores driver-specific properties that are
		// passed to the CSI driver. Consult your driver's documentation
		// for supported values.
		volumeAttributes?: [string]: string
		...
	}

	// Adds and removes POSIX capabilities from running containers.
	#: "io.k8s.api.core.v1.Capabilities": {
		// Added capabilities
		add?: [...string]

		// Removed capabilities
		drop?: [...string]
		...
	}

	// Represents a Ceph Filesystem mount that lasts the lifetime of a
	// pod Cephfs volumes do not support ownership management or
	// SELinux relabeling.
	#: "io.k8s.api.core.v1.CephFSPersistentVolumeSource": {
		// Required: Monitors is a collection of Ceph monitors More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		monitors!: [...string]

		// Optional: Used as the mounted root, rather than the full Ceph
		// tree, default is /
		path?: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts. More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		readOnly?: bool

		// Optional: SecretFile is the path to key ring for User, default
		// is /etc/ceph/user.secret More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		secretFile?: string
		secretRef?:  #."io.k8s.api.core.v1.SecretReference"

		// Optional: User is the rados user name, default is admin More
		// info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		user?: string
		...
	}

	// Represents a Ceph Filesystem mount that lasts the lifetime of a
	// pod Cephfs volumes do not support ownership management or
	// SELinux relabeling.
	#: "io.k8s.api.core.v1.CephFSVolumeSource": {
		// Required: Monitors is a collection of Ceph monitors More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		monitors!: [...string]

		// Optional: Used as the mounted root, rather than the full Ceph
		// tree, default is /
		path?: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts. More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		readOnly?: bool

		// Optional: SecretFile is the path to key ring for User, default
		// is /etc/ceph/user.secret More info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		secretFile?: string
		secretRef?:  #."io.k8s.api.core.v1.LocalObjectReference"

		// Optional: User is the rados user name, default is admin More
		// info:
		// https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
		user?: string
		...
	}

	// Represents a cinder volume resource in Openstack. A Cinder
	// volume must exist before mounting to a container. The volume
	// must also be in the same region as the kubelet. Cinder volumes
	// support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.CinderPersistentVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Examples: "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		fsType?: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.SecretReference"

		// volume id used to identify the volume in cinder. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		volumeID!: string
		...
	}

	// Represents a cinder volume resource in Openstack. A Cinder
	// volume must exist before mounting to a container. The volume
	// must also be in the same region as the kubelet. Cinder volumes
	// support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.CinderVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Examples: "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		fsType?: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.LocalObjectReference"

		// volume id used to identify the volume in cinder. More info:
		// https://examples.k8s.io/mysql-cinder-pd/README.md
		volumeID!: string
		...
	}

	// ClientIPConfig represents the configurations of Client IP based
	// session affinity.
	#: "io.k8s.api.core.v1.ClientIPConfig": {
		// timeoutSeconds specifies the seconds of ClientIP type session
		// sticky time. The value must be >0 && <=86400(for 1 day) if
		// ServiceAffinity == "ClientIP". Default value is 10800(for 3
		// hours).
		timeoutSeconds?: int
		...
	}

	// Information about the condition of a component.
	#: "io.k8s.api.core.v1.ComponentCondition": {
		// Condition error code for a component. For example, a health
		// check error code.
		error?: string

		// Message about the condition for a component. For example,
		// information about a health check.
		message?: string

		// Status of the condition for a component. Valid values for
		// "Healthy": "True", "False", or "Unknown".
		status!: string

		// Type of condition for a component. Valid value: "Healthy"
		type!: string
		...
	}

	// ComponentStatus (and ComponentStatusList) holds the cluster
	// validation info.
	#: "io.k8s.api.core.v1.ComponentStatus": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of component conditions observed
		conditions?: [...#."io.k8s.api.core.v1.ComponentCondition"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ComponentStatus"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		...
	}

	// Status of all the conditions for the component as a list of
	// ComponentStatus objects.
	#: "io.k8s.api.core.v1.ComponentStatusList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of ComponentStatus objects.
		items!: [...#."io.k8s.api.core.v1.ComponentStatus"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ComponentStatusList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ConfigMap holds configuration data for pods to consume.
	#: "io.k8s.api.core.v1.ConfigMap": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// BinaryData contains the binary data. Each key must consist of
		// alphanumeric characters, '-', '_' or '.'. BinaryData can
		// contain byte sequences that are not in the UTF-8 range. The
		// keys stored in BinaryData must not overlap with the ones in
		// the Data field, this is enforced during validation process.
		// Using this field will require 1.10+ apiserver and kubelet.
		binaryData?: [string]: string

		// Data contains the configuration data. Each key must consist of
		// alphanumeric characters, '-', '_' or '.'. Values with
		// non-UTF-8 byte sequences must use the BinaryData field. The
		// keys stored in Data must not overlap with the keys in the
		// BinaryData field, this is enforced during validation process.
		data?: [string]: string

		// Immutable, if set to true, ensures that data stored in the
		// ConfigMap cannot be updated (only object metadata can be
		// modified). If not set to true, the field can be modified at
		// any time. Defaulted to nil. This is an alpha field enabled by
		// ImmutableEphemeralVolumes feature gate.
		immutable?: bool

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ConfigMap"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		...
	}

	// ConfigMapEnvSource selects a ConfigMap to populate the
	// environment variables with.
	//
	// The contents of the target ConfigMap's Data field will
	// represent the key-value pairs as environment variables.
	#: "io.k8s.api.core.v1.ConfigMapEnvSource": {
		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the ConfigMap must be defined
		optional?: bool
		...
	}

	// Selects a key from a ConfigMap.
	#: "io.k8s.api.core.v1.ConfigMapKeySelector": {
		// The key to select.
		key!: string

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the ConfigMap or its key must be defined
		optional?: bool
		...
	}

	// ConfigMapList is a resource containing a list of ConfigMap
	// objects.
	#: "io.k8s.api.core.v1.ConfigMapList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of ConfigMaps.
		items!: [...#."io.k8s.api.core.v1.ConfigMap"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ConfigMapList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ConfigMapNodeConfigSource contains the information to reference
	// a ConfigMap as a config source for the Node.
	#: "io.k8s.api.core.v1.ConfigMapNodeConfigSource": {
		// KubeletConfigKey declares which key of the referenced ConfigMap
		// corresponds to the KubeletConfiguration structure This field
		// is required in all cases.
		kubeletConfigKey!: string

		// Name is the metadata.name of the referenced ConfigMap. This
		// field is required in all cases.
		name!: string

		// Namespace is the metadata.namespace of the referenced
		// ConfigMap. This field is required in all cases.
		namespace!: string

		// ResourceVersion is the metadata.ResourceVersion of the
		// referenced ConfigMap. This field is forbidden in Node.Spec,
		// and required in Node.Status.
		resourceVersion?: string

		// UID is the metadata.UID of the referenced ConfigMap. This field
		// is forbidden in Node.Spec, and required in Node.Status.
		uid?: string
		...
	}

	// Adapts a ConfigMap into a projected volume.
	//
	// The contents of the target ConfigMap's Data field will be
	// presented in a projected volume as files using the keys in the
	// Data field as the file names, unless the items element is
	// populated with specific mappings of keys to paths. Note that
	// this is identical to a configmap volume source without the
	// default mode.
	#: "io.k8s.api.core.v1.ConfigMapProjection": {
		// If unspecified, each key-value pair in the Data field of the
		// referenced ConfigMap will be projected into the volume as a
		// file whose name is the key and content is the value. If
		// specified, the listed keys will be projected into the
		// specified paths, and unlisted keys will not be present. If a
		// key is specified which is not present in the ConfigMap, the
		// volume setup will error unless it is marked optional. Paths
		// must be relative and may not contain the '..' path or start
		// with '..'.
		items?: [...#."io.k8s.api.core.v1.KeyToPath"]

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the ConfigMap or its keys must be defined
		optional?: bool
		...
	}

	// Adapts a ConfigMap into a volume.
	//
	// The contents of the target ConfigMap's Data field will be
	// presented in a volume as files using the keys in the Data
	// field as the file names, unless the items element is populated
	// with specific mappings of keys to paths. ConfigMap volumes
	// support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.ConfigMapVolumeSource": {
		// Optional: mode bits used to set permissions on created files by
		// default. Must be an octal value between 0000 and 0777 or a
		// decimal value between 0 and 511. YAML accepts both octal and
		// decimal values, JSON requires decimal values for mode bits.
		// Defaults to 0644. Directories within the path are not affected
		// by this setting. This might be in conflict with other options
		// that affect the file mode, like fsGroup, and the result can be
		// other mode bits set.
		defaultMode?: int

		// If unspecified, each key-value pair in the Data field of the
		// referenced ConfigMap will be projected into the volume as a
		// file whose name is the key and content is the value. If
		// specified, the listed keys will be projected into the
		// specified paths, and unlisted keys will not be present. If a
		// key is specified which is not present in the ConfigMap, the
		// volume setup will error unless it is marked optional. Paths
		// must be relative and may not contain the '..' path or start
		// with '..'.
		items?: [...#."io.k8s.api.core.v1.KeyToPath"]

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the ConfigMap or its keys must be defined
		optional?: bool
		...
	}

	// A single application container that you want to run within a
	// pod.
	#: "io.k8s.api.core.v1.Container": {
		// Arguments to the entrypoint. The docker image's CMD is used if
		// this is not provided. Variable references $(VAR_NAME) are
		// expanded using the container's environment. If a variable
		// cannot be resolved, the reference in the input string will be
		// unchanged. The $(VAR_NAME) syntax can be escaped with a double
		// $$, ie: $$(VAR_NAME). Escaped references will never be
		// expanded, regardless of whether the variable exists or not.
		// Cannot be updated. More info:
		// https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
		args?: [...string]

		// Entrypoint array. Not executed within a shell. The docker
		// image's ENTRYPOINT is used if this is not provided. Variable
		// references $(VAR_NAME) are expanded using the container's
		// environment. If a variable cannot be resolved, the reference
		// in the input string will be unchanged. The $(VAR_NAME) syntax
		// can be escaped with a double $$, ie: $$(VAR_NAME). Escaped
		// references will never be expanded, regardless of whether the
		// variable exists or not. Cannot be updated. More info:
		// https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
		command?: [...string]

		// List of environment variables to set in the container. Cannot
		// be updated.
		env?: [...#."io.k8s.api.core.v1.EnvVar"]

		// List of sources to populate environment variables in the
		// container. The keys defined within a source must be a
		// C_IDENTIFIER. All invalid keys will be reported as an event
		// when the container is starting. When a key exists in multiple
		// sources, the value associated with the last source will take
		// precedence. Values defined by an Env with a duplicate key will
		// take precedence. Cannot be updated.
		envFrom?: [...#."io.k8s.api.core.v1.EnvFromSource"]

		// Docker image name. More info:
		// https://kubernetes.io/docs/concepts/containers/images This
		// field is optional to allow higher level config management to
		// default or override container images in workload controllers
		// like Deployments and StatefulSets.
		image?: string

		// Image pull policy. One of Always, Never, IfNotPresent. Defaults
		// to Always if :latest tag is specified, or IfNotPresent
		// otherwise. Cannot be updated. More info:
		// https://kubernetes.io/docs/concepts/containers/images#updating-images
		imagePullPolicy?: string
		lifecycle?:       #."io.k8s.api.core.v1.Lifecycle"
		livenessProbe?:   #."io.k8s.api.core.v1.Probe"

		// Name of the container specified as a DNS_LABEL. Each container
		// in a pod must have a unique name (DNS_LABEL). Cannot be
		// updated.
		name!: string

		// List of ports to expose from the container. Exposing a port
		// here gives the system additional information about the network
		// connections a container uses, but is primarily informational.
		// Not specifying a port here DOES NOT prevent that port from
		// being exposed. Any port which is listening on the default
		// "0.0.0.0" address inside a container will be accessible from
		// the network. Cannot be updated.
		ports?: [...#."io.k8s.api.core.v1.ContainerPort"]
		readinessProbe?:  #."io.k8s.api.core.v1.Probe"
		resources?:       #."io.k8s.api.core.v1.ResourceRequirements"
		securityContext?: #."io.k8s.api.core.v1.SecurityContext"
		startupProbe?:    #."io.k8s.api.core.v1.Probe"

		// Whether this container should allocate a buffer for stdin in
		// the container runtime. If this is not set, reads from stdin in
		// the container will always result in EOF. Default is false.
		stdin?: bool

		// Whether the container runtime should close the stdin channel
		// after it has been opened by a single attach. When stdin is
		// true the stdin stream will remain open across multiple attach
		// sessions. If stdinOnce is set to true, stdin is opened on
		// container start, is empty until the first client attaches to
		// stdin, and then remains open and accepts data until the client
		// disconnects, at which time stdin is closed and remains closed
		// until the container is restarted. If this flag is false, a
		// container processes that reads from stdin will never receive
		// an EOF. Default is false
		stdinOnce?: bool

		// Optional: Path at which the file to which the container's
		// termination message will be written is mounted into the
		// container's filesystem. Message written is intended to be
		// brief final status, such as an assertion failure message. Will
		// be truncated by the node if greater than 4096 bytes. The total
		// message length across all containers will be limited to 12kb.
		// Defaults to /dev/termination-log. Cannot be updated.
		terminationMessagePath?: string

		// Indicate how the termination message should be populated. File
		// will use the contents of terminationMessagePath to populate
		// the container status message on both success and failure.
		// FallbackToLogsOnError will use the last chunk of container log
		// output if the termination message file is empty and the
		// container exited with an error. The log output is limited to
		// 2048 bytes or 80 lines, whichever is smaller. Defaults to
		// File. Cannot be updated.
		terminationMessagePolicy?: string

		// Whether this container should allocate a TTY for itself, also
		// requires 'stdin' to be true. Default is false.
		tty?: bool

		// volumeDevices is the list of block devices to be used by the
		// container.
		volumeDevices?: [...#."io.k8s.api.core.v1.VolumeDevice"]

		// Pod volumes to mount into the container's filesystem. Cannot be
		// updated.
		volumeMounts?: [...#."io.k8s.api.core.v1.VolumeMount"]

		// Container's working directory. If not specified, the container
		// runtime's default will be used, which might be configured in
		// the container image. Cannot be updated.
		workingDir?: string
		...
	}

	// Describe a container image
	#: "io.k8s.api.core.v1.ContainerImage": {
		// Names by which this image is known. e.g.
		// ["k8s.gcr.io/hyperkube:v1.0.7",
		// "dockerhub.io/google_containers/hyperkube:v1.0.7"]
		names!: [...string]

		// The size of the image in bytes.
		sizeBytes?: int
		...
	}

	// ContainerPort represents a network port in a single container.
	#: "io.k8s.api.core.v1.ContainerPort": {
		// Number of port to expose on the pod's IP address. This must be
		// a valid port number, 0 < x < 65536.
		containerPort!: int

		// What host IP to bind the external port to.
		hostIP?: string

		// Number of port to expose on the host. If specified, this must
		// be a valid port number, 0 < x < 65536. If HostNetwork is
		// specified, this must match ContainerPort. Most containers do
		// not need this.
		hostPort?: int

		// If specified, this must be an IANA_SVC_NAME and unique within
		// the pod. Each named port in a pod must have a unique name.
		// Name for the port that can be referred to by services.
		name?: string

		// Protocol for port. Must be UDP, TCP, or SCTP. Defaults to
		// "TCP".
		protocol?: string
		...
	}

	// ContainerState holds a possible state of container. Only one of
	// its members may be specified. If none of them is specified,
	// the default one is ContainerStateWaiting.
	#: "io.k8s.api.core.v1.ContainerState": {
		running?:    #."io.k8s.api.core.v1.ContainerStateRunning"
		terminated?: #."io.k8s.api.core.v1.ContainerStateTerminated"
		waiting?:    #."io.k8s.api.core.v1.ContainerStateWaiting"
		...
	}

	// ContainerStateRunning is a running state of a container.
	#: "io.k8s.api.core.v1.ContainerStateRunning": {
		startedAt?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// ContainerStateTerminated is a terminated state of a container.
	#: "io.k8s.api.core.v1.ContainerStateTerminated": {
		// Container's ID in the format 'docker://<container_id>'
		containerID?: string

		// Exit status from the last termination of the container
		exitCode!:   int
		finishedAt?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Message regarding the last termination of the container
		message?: string

		// (brief) reason from the last termination of the container
		reason?: string

		// Signal from the last termination of the container
		signal?:    int
		startedAt?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// ContainerStateWaiting is a waiting state of a container.
	#: "io.k8s.api.core.v1.ContainerStateWaiting": {
		// Message regarding why the container is not yet running.
		message?: string

		// (brief) reason the container is not yet running.
		reason?: string
		...
	}

	// ContainerStatus contains details for the current status of this
	// container.
	#: "io.k8s.api.core.v1.ContainerStatus": {
		// Container's ID in the format 'docker://<container_id>'.
		containerID?: string

		// The image the container is running. More info:
		// https://kubernetes.io/docs/concepts/containers/images
		image!: string

		// ImageID of the container's image.
		imageID!:   string
		lastState?: #."io.k8s.api.core.v1.ContainerState"

		// This must be a DNS_LABEL. Each container in a pod must have a
		// unique name. Cannot be updated.
		name!: string

		// Specifies whether the container has passed its readiness probe.
		ready!: bool

		// The number of times the container has been restarted, currently
		// based on the number of dead containers that have not yet been
		// removed. Note that this is calculated from dead containers.
		// But those containers are subject to garbage collection. This
		// value will get capped at 5 by GC.
		restartCount!: int

		// Specifies whether the container has passed its startup probe.
		// Initialized as false, becomes true after startupProbe is
		// considered successful. Resets to false when the container is
		// restarted, or if kubelet loses state temporarily. Is always
		// true when no startupProbe is defined.
		started?: bool
		state?:   #."io.k8s.api.core.v1.ContainerState"
		...
	}

	// DaemonEndpoint contains information about a single Daemon
	// endpoint.
	#: "io.k8s.api.core.v1.DaemonEndpoint": {
		// Port number of the given endpoint.
		Port!: int
		...
	}

	// Represents downward API info for projecting into a projected
	// volume. Note that this is identical to a downwardAPI volume
	// source without the default mode.
	#: "io.k8s.api.core.v1.DownwardAPIProjection": {
		// Items is a list of DownwardAPIVolume file
		items?: [...#."io.k8s.api.core.v1.DownwardAPIVolumeFile"]
		...
	}

	// DownwardAPIVolumeFile represents information to create the file
	// containing the pod field
	#: "io.k8s.api.core.v1.DownwardAPIVolumeFile": {
		fieldRef?: #."io.k8s.api.core.v1.ObjectFieldSelector"

		// Optional: mode bits used to set permissions on this file, must
		// be an octal value between 0000 and 0777 or a decimal value
		// between 0 and 511. YAML accepts both octal and decimal values,
		// JSON requires decimal values for mode bits. If not specified,
		// the volume defaultMode will be used. This might be in conflict
		// with other options that affect the file mode, like fsGroup,
		// and the result can be other mode bits set.
		mode?: int

		// Required: Path is the relative path name of the file to be
		// created. Must not be absolute or contain the '..' path. Must
		// be utf-8 encoded. The first item of the relative path must not
		// start with '..'
		path!:             string
		resourceFieldRef?: #."io.k8s.api.core.v1.ResourceFieldSelector"
		...
	}

	// DownwardAPIVolumeSource represents a volume containing downward
	// API info. Downward API volumes support ownership management
	// and SELinux relabeling.
	#: "io.k8s.api.core.v1.DownwardAPIVolumeSource": {
		// Optional: mode bits to use on created files by default. Must be
		// a Optional: mode bits used to set permissions on created files
		// by default. Must be an octal value between 0000 and 0777 or a
		// decimal value between 0 and 511. YAML accepts both octal and
		// decimal values, JSON requires decimal values for mode bits.
		// Defaults to 0644. Directories within the path are not affected
		// by this setting. This might be in conflict with other options
		// that affect the file mode, like fsGroup, and the result can be
		// other mode bits set.
		defaultMode?: int

		// Items is a list of downward API volume file
		items?: [...#."io.k8s.api.core.v1.DownwardAPIVolumeFile"]
		...
	}

	// Represents an empty directory for a pod. Empty directory
	// volumes support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.EmptyDirVolumeSource": {
		// What type of storage medium should back this directory. The
		// default is "" which means to use the node's default medium.
		// Must be an empty string (default) or Memory. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#emptydir
		medium?:    string
		sizeLimit?: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// EndpointAddress is a tuple that describes single IP address.
	#: "io.k8s.api.core.v1.EndpointAddress": {
		// The Hostname of this endpoint
		hostname?: string

		// The IP of this endpoint. May not be loopback (127.0.0.0/8),
		// link-local (169.254.0.0/16), or link-local multicast
		// (224.0.0.0/24). IPv6 is also accepted but not fully supported
		// on all platforms. Also, certain kubernetes components, like
		// kube-proxy, are not IPv6 ready.
		ip!: string

		// Optional: Node hosting this endpoint. This can be used to
		// determine endpoints local to a node.
		nodeName?:  string
		targetRef?: #."io.k8s.api.core.v1.ObjectReference"
		...
	}

	// EndpointPort is a tuple that describes a single port.
	#: "io.k8s.api.core.v1.EndpointPort": {
		// The application protocol for this port. This field follows
		// standard Kubernetes label syntax. Un-prefixed names are
		// reserved for IANA standard service names (as per RFC-6335 and
		// http://www.iana.org/assignments/service-names). Non-standard
		// protocols should use prefixed names such as
		// mycompany.com/my-custom-protocol. Field can be enabled with
		// ServiceAppProtocol feature gate.
		appProtocol?: string

		// The name of this port. This must match the 'name' field in the
		// corresponding ServicePort. Must be a DNS_LABEL. Optional only
		// if one port is defined.
		name?: string

		// The port number of the endpoint.
		port!: int

		// The IP protocol for this port. Must be UDP, TCP, or SCTP.
		// Default is TCP.
		protocol?: string
		...
	}

	// EndpointSubset is a group of addresses with a common set of
	// ports. The expanded set of endpoints is the Cartesian product
	// of Addresses x Ports. For example, given:
	// {
	// Addresses: [{"ip": "10.10.1.1"}, {"ip": "10.10.2.2"}],
	// Ports: [{"name": "a", "port": 8675}, {"name": "b", "port":
	// 309}]
	// }
	// The resulting set of endpoints can be viewed as:
	// a: [ 10.10.1.1:8675, 10.10.2.2:8675 ],
	// b: [ 10.10.1.1:309, 10.10.2.2:309 ]
	#: "io.k8s.api.core.v1.EndpointSubset": {
		// IP addresses which offer the related ports that are marked as
		// ready. These endpoints should be considered safe for load
		// balancers and clients to utilize.
		addresses?: [...#."io.k8s.api.core.v1.EndpointAddress"]

		// IP addresses which offer the related ports but are not
		// currently marked as ready because they have not yet finished
		// starting, have recently failed a readiness check, or have
		// recently failed a liveness check.
		notReadyAddresses?: [...#."io.k8s.api.core.v1.EndpointAddress"]

		// Port numbers available on the related IP addresses.
		ports?: [...#."io.k8s.api.core.v1.EndpointPort"]
		...
	}

	// Endpoints is a collection of endpoints that implement the
	// actual service. Example:
	// Name: "mysvc",
	// Subsets: [
	// {
	// Addresses: [{"ip": "10.10.1.1"}, {"ip": "10.10.2.2"}],
	// Ports: [{"name": "a", "port": 8675}, {"name": "b", "port":
	// 309}]
	// },
	// {
	// Addresses: [{"ip": "10.10.3.3"}],
	// Ports: [{"name": "a", "port": 93}, {"name": "b", "port": 76}]
	// },
	// ]
	#: "io.k8s.api.core.v1.Endpoints": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Endpoints"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// The set of all endpoints is the union of all subsets. Addresses
		// are placed into subsets according to the IPs they share. A
		// single address with multiple ports, some of which are ready
		// and some of which are not (because they come from different
		// containers) will result in the address being displayed in
		// different subsets for the different ports. No address will
		// appear in both Addresses and NotReadyAddresses in the same
		// subset. Sets of addresses and ports that comprise a service.
		subsets?: [...#."io.k8s.api.core.v1.EndpointSubset"]
		...
	}

	// EndpointsList is a list of endpoints.
	#: "io.k8s.api.core.v1.EndpointsList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of endpoints.
		items!: [...#."io.k8s.api.core.v1.Endpoints"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "EndpointsList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// EnvFromSource represents the source of a set of ConfigMaps
	#: "io.k8s.api.core.v1.EnvFromSource": {
		configMapRef?: #."io.k8s.api.core.v1.ConfigMapEnvSource"

		// An optional identifier to prepend to each key in the ConfigMap.
		// Must be a C_IDENTIFIER.
		prefix?:    string
		secretRef?: #."io.k8s.api.core.v1.SecretEnvSource"
		...
	}

	// EnvVar represents an environment variable present in a
	// Container.
	#: "io.k8s.api.core.v1.EnvVar": {
		// Name of the environment variable. Must be a C_IDENTIFIER.
		name!: string

		// Variable references $(VAR_NAME) are expanded using the previous
		// defined environment variables in the container and any service
		// environment variables. If a variable cannot be resolved, the
		// reference in the input string will be unchanged. The
		// $(VAR_NAME) syntax can be escaped with a double $$, ie:
		// $$(VAR_NAME). Escaped references will never be expanded,
		// regardless of whether the variable exists or not. Defaults to
		// "".
		value?:     string
		valueFrom?: #."io.k8s.api.core.v1.EnvVarSource"
		...
	}

	// EnvVarSource represents a source for the value of an EnvVar.
	#: "io.k8s.api.core.v1.EnvVarSource": {
		configMapKeyRef?:  #."io.k8s.api.core.v1.ConfigMapKeySelector"
		fieldRef?:         #."io.k8s.api.core.v1.ObjectFieldSelector"
		resourceFieldRef?: #."io.k8s.api.core.v1.ResourceFieldSelector"
		secretKeyRef?:     #."io.k8s.api.core.v1.SecretKeySelector"
		...
	}

	// An EphemeralContainer is a container that may be added
	// temporarily to an existing pod for user-initiated activities
	// such as debugging. Ephemeral containers have no resource or
	// scheduling guarantees, and they will not be restarted when
	// they exit or when a pod is removed or restarted. If an
	// ephemeral container causes a pod to exceed its resource
	// allocation, the pod may be evicted. Ephemeral containers may
	// not be added by directly updating the pod spec. They must be
	// added via the pod's ephemeralcontainers subresource, and they
	// will appear in the pod spec once added. This is an alpha
	// feature enabled by the EphemeralContainers feature flag.
	#: "io.k8s.api.core.v1.EphemeralContainer": {
		// Arguments to the entrypoint. The docker image's CMD is used if
		// this is not provided. Variable references $(VAR_NAME) are
		// expanded using the container's environment. If a variable
		// cannot be resolved, the reference in the input string will be
		// unchanged. The $(VAR_NAME) syntax can be escaped with a double
		// $$, ie: $$(VAR_NAME). Escaped references will never be
		// expanded, regardless of whether the variable exists or not.
		// Cannot be updated. More info:
		// https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
		args?: [...string]

		// Entrypoint array. Not executed within a shell. The docker
		// image's ENTRYPOINT is used if this is not provided. Variable
		// references $(VAR_NAME) are expanded using the container's
		// environment. If a variable cannot be resolved, the reference
		// in the input string will be unchanged. The $(VAR_NAME) syntax
		// can be escaped with a double $$, ie: $$(VAR_NAME). Escaped
		// references will never be expanded, regardless of whether the
		// variable exists or not. Cannot be updated. More info:
		// https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
		command?: [...string]

		// List of environment variables to set in the container. Cannot
		// be updated.
		env?: [...#."io.k8s.api.core.v1.EnvVar"]

		// List of sources to populate environment variables in the
		// container. The keys defined within a source must be a
		// C_IDENTIFIER. All invalid keys will be reported as an event
		// when the container is starting. When a key exists in multiple
		// sources, the value associated with the last source will take
		// precedence. Values defined by an Env with a duplicate key will
		// take precedence. Cannot be updated.
		envFrom?: [...#."io.k8s.api.core.v1.EnvFromSource"]

		// Docker image name. More info:
		// https://kubernetes.io/docs/concepts/containers/images
		image?: string

		// Image pull policy. One of Always, Never, IfNotPresent. Defaults
		// to Always if :latest tag is specified, or IfNotPresent
		// otherwise. Cannot be updated. More info:
		// https://kubernetes.io/docs/concepts/containers/images#updating-images
		imagePullPolicy?: string
		lifecycle?:       #."io.k8s.api.core.v1.Lifecycle"
		livenessProbe?:   #."io.k8s.api.core.v1.Probe"

		// Name of the ephemeral container specified as a DNS_LABEL. This
		// name must be unique among all containers, init containers and
		// ephemeral containers.
		name!: string

		// Ports are not allowed for ephemeral containers.
		ports?: [...#."io.k8s.api.core.v1.ContainerPort"]
		readinessProbe?:  #."io.k8s.api.core.v1.Probe"
		resources?:       #."io.k8s.api.core.v1.ResourceRequirements"
		securityContext?: #."io.k8s.api.core.v1.SecurityContext"
		startupProbe?:    #."io.k8s.api.core.v1.Probe"

		// Whether this container should allocate a buffer for stdin in
		// the container runtime. If this is not set, reads from stdin in
		// the container will always result in EOF. Default is false.
		stdin?: bool

		// Whether the container runtime should close the stdin channel
		// after it has been opened by a single attach. When stdin is
		// true the stdin stream will remain open across multiple attach
		// sessions. If stdinOnce is set to true, stdin is opened on
		// container start, is empty until the first client attaches to
		// stdin, and then remains open and accepts data until the client
		// disconnects, at which time stdin is closed and remains closed
		// until the container is restarted. If this flag is false, a
		// container processes that reads from stdin will never receive
		// an EOF. Default is false
		stdinOnce?: bool

		// If set, the name of the container from PodSpec that this
		// ephemeral container targets. The ephemeral container will be
		// run in the namespaces (IPC, PID, etc) of this container. If
		// not set then the ephemeral container is run in whatever
		// namespaces are shared for the pod. Note that the container
		// runtime must support this feature.
		targetContainerName?: string

		// Optional: Path at which the file to which the container's
		// termination message will be written is mounted into the
		// container's filesystem. Message written is intended to be
		// brief final status, such as an assertion failure message. Will
		// be truncated by the node if greater than 4096 bytes. The total
		// message length across all containers will be limited to 12kb.
		// Defaults to /dev/termination-log. Cannot be updated.
		terminationMessagePath?: string

		// Indicate how the termination message should be populated. File
		// will use the contents of terminationMessagePath to populate
		// the container status message on both success and failure.
		// FallbackToLogsOnError will use the last chunk of container log
		// output if the termination message file is empty and the
		// container exited with an error. The log output is limited to
		// 2048 bytes or 80 lines, whichever is smaller. Defaults to
		// File. Cannot be updated.
		terminationMessagePolicy?: string

		// Whether this container should allocate a TTY for itself, also
		// requires 'stdin' to be true. Default is false.
		tty?: bool

		// volumeDevices is the list of block devices to be used by the
		// container.
		volumeDevices?: [...#."io.k8s.api.core.v1.VolumeDevice"]

		// Pod volumes to mount into the container's filesystem. Cannot be
		// updated.
		volumeMounts?: [...#."io.k8s.api.core.v1.VolumeMount"]

		// Container's working directory. If not specified, the container
		// runtime's default will be used, which might be configured in
		// the container image. Cannot be updated.
		workingDir?: string
		...
	}

	// Event is a report of an event somewhere in the cluster.
	#: "io.k8s.api.core.v1.Event": {
		// What action was taken/failed regarding to the Regarding object.
		action?: string

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// The number of times this event has occurred.
		count?:          int
		eventTime?:      #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"
		firstTimestamp?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		involvedObject!: #."io.k8s.api.core.v1.ObjectReference"

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:          "Event"
		lastTimestamp?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human-readable description of the status of this operation.
		message?:  string
		metadata!: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// This should be a short, machine understandable string that
		// gives the reason for the transition into the object's current
		// status.
		reason?:  string
		related?: #."io.k8s.api.core.v1.ObjectReference"

		// Name of the controller that emitted this Event, e.g.
		// `kubernetes.io/kubelet`.
		reportingComponent?: string

		// ID of the controller instance, e.g. `kubelet-xyzf`.
		reportingInstance?: string
		series?:            #."io.k8s.api.core.v1.EventSeries"
		source?:            #."io.k8s.api.core.v1.EventSource"

		// Type of this event (Normal, Warning), new types could be added
		// in the future
		type?: string
		...
	}

	// EventList is a list of events.
	#: "io.k8s.api.core.v1.EventList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of events
		items!: [...#."io.k8s.api.core.v1.Event"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "EventList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// EventSeries contain information on series of events, i.e. thing
	// that was/is happening continuously for some time.
	#: "io.k8s.api.core.v1.EventSeries": {
		// Number of occurrences in this series up to the last heartbeat
		// time
		count?:            int
		lastObservedTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"

		// State of this Series: Ongoing or Finished Deprecated. Planned
		// removal for 1.18
		state?: string
		...
	}

	// EventSource contains information for an event.
	#: "io.k8s.api.core.v1.EventSource": {
		// Component from which the event is generated.
		component?: string

		// Node name on which the event is generated.
		host?: string
		...
	}

	// ExecAction describes a "run in container" action.
	#: "io.k8s.api.core.v1.ExecAction": {
		// Command is the command line to execute inside the container,
		// the working directory for the command is root ('/') in the
		// container's filesystem. The command is simply exec'd, it is
		// not run inside a shell, so traditional shell instructions
		// ('|', etc) won't work. To use a shell, you need to explicitly
		// call out to that shell. Exit status of 0 is treated as
		// live/healthy and non-zero is unhealthy.
		command?: [...string]
		...
	}

	// Represents a Fibre Channel volume. Fibre Channel volumes can
	// only be mounted as read/write once. Fibre Channel volumes
	// support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.FCVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// Optional: FC target lun number
		lun?: int

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts.
		readOnly?: bool

		// Optional: FC target worldwide names (WWNs)
		targetWWNs?: [...string]

		// Optional: FC volume world wide identifiers (wwids) Either wwids
		// or combination of targetWWNs and lun must be set, but not both
		// simultaneously.
		wwids?: [...string]
		...
	}

	// FlexPersistentVolumeSource represents a generic persistent
	// volume resource that is provisioned/attached using an exec
	// based plugin.
	#: "io.k8s.api.core.v1.FlexPersistentVolumeSource": {
		// Driver is the name of the driver to use for this volume.
		driver!: string

		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs". The
		// default filesystem depends on FlexVolume script.
		fsType?: string

		// Optional: Extra command options if any.
		options?: [string]: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.SecretReference"
		...
	}

	// FlexVolume represents a generic volume resource that is
	// provisioned/attached using an exec based plugin.
	#: "io.k8s.api.core.v1.FlexVolumeSource": {
		// Driver is the name of the driver to use for this volume.
		driver!: string

		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs". The
		// default filesystem depends on FlexVolume script.
		fsType?: string

		// Optional: Extra command options if any.
		options?: [string]: string

		// Optional: Defaults to false (read/write). ReadOnly here will
		// force the ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.LocalObjectReference"
		...
	}

	// Represents a Flocker volume mounted by the Flocker agent. One
	// and only one of datasetName and datasetUUID should be set.
	// Flocker volumes do not support ownership management or SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.FlockerVolumeSource": {
		// Name of the dataset stored as metadata -> name on the dataset
		// for Flocker should be considered as deprecated
		datasetName?: string

		// UUID of the dataset. This is unique identifier of a Flocker
		// dataset
		datasetUUID?: string
		...
	}

	// Represents a Persistent Disk resource in Google Compute Engine.
	//
	// A GCE PD must exist before mounting to a container. The disk
	// must also be in the same GCE project and zone as the kubelet.
	// A GCE PD can only be mounted as read/write once or read-only
	// many times. GCE PDs support ownership management and SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.GCEPersistentDiskVolumeSource": {
		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
		fsType?: string

		// The partition in the volume that you want to mount. If omitted,
		// the default is to mount by volume name. Examples: For volume
		// /dev/sda1, you specify the partition as "1". Similarly, the
		// volume partition for /dev/sda is "0" (or you can leave the
		// property empty). More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
		partition?: int

		// Unique name of the PD resource in GCE. Used to identify the
		// disk in GCE. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
		pdName!: string

		// ReadOnly here will force the ReadOnly setting in VolumeMounts.
		// Defaults to false. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#gcepersistentdisk
		readOnly?: bool
		...
	}

	// Represents a volume that is populated with the contents of a
	// git repository. Git repo volumes do not support ownership
	// management. Git repo volumes support SELinux relabeling.
	//
	// DEPRECATED: GitRepo is deprecated. To provision a container
	// with a git repo, mount an EmptyDir into an InitContainer that
	// clones the repo using git, then mount the EmptyDir into the
	// Pod's container.
	#: "io.k8s.api.core.v1.GitRepoVolumeSource": {
		// Target directory name. Must not contain or start with '..'. If
		// '.' is supplied, the volume directory will be the git
		// repository. Otherwise, if specified, the volume will contain
		// the git repository in the subdirectory with the given name.
		directory?: string

		// Repository URL
		repository!: string

		// Commit hash for the specified revision.
		revision?: string
		...
	}

	// Represents a Glusterfs mount that lasts the lifetime of a pod.
	// Glusterfs volumes do not support ownership management or
	// SELinux relabeling.
	#: "io.k8s.api.core.v1.GlusterfsPersistentVolumeSource": {
		// EndpointsName is the endpoint name that details Glusterfs
		// topology. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		endpoints!: string

		// EndpointsNamespace is the namespace that contains Glusterfs
		// endpoint. If this field is empty, the EndpointNamespace
		// defaults to the same namespace as the bound PVC. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		endpointsNamespace?: string

		// Path is the Glusterfs volume path. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		path!: string

		// ReadOnly here will force the Glusterfs volume to be mounted
		// with read-only permissions. Defaults to false. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		readOnly?: bool
		...
	}

	// Represents a Glusterfs mount that lasts the lifetime of a pod.
	// Glusterfs volumes do not support ownership management or
	// SELinux relabeling.
	#: "io.k8s.api.core.v1.GlusterfsVolumeSource": {
		// EndpointsName is the endpoint name that details Glusterfs
		// topology. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		endpoints!: string

		// Path is the Glusterfs volume path. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		path!: string

		// ReadOnly here will force the Glusterfs volume to be mounted
		// with read-only permissions. Defaults to false. More info:
		// https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
		readOnly?: bool
		...
	}

	// HTTPGetAction describes an action based on HTTP Get requests.
	#: "io.k8s.api.core.v1.HTTPGetAction": {
		// Host name to connect to, defaults to the pod IP. You probably
		// want to set "Host" in httpHeaders instead.
		host?: string

		// Custom headers to set in the request. HTTP allows repeated
		// headers.
		httpHeaders?: [...#."io.k8s.api.core.v1.HTTPHeader"]

		// Path to access on the HTTP server.
		path?: string
		port!: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"

		// Scheme to use for connecting to the host. Defaults to HTTP.
		scheme?: string
		...
	}

	// HTTPHeader describes a custom header to be used in HTTP probes
	#: "io.k8s.api.core.v1.HTTPHeader": {
		// The header field name
		name!: string

		// The header field value
		value!: string
		...
	}

	// Handler defines a specific action that should be taken
	#: "io.k8s.api.core.v1.Handler": {
		exec?:      #."io.k8s.api.core.v1.ExecAction"
		httpGet?:   #."io.k8s.api.core.v1.HTTPGetAction"
		tcpSocket?: #."io.k8s.api.core.v1.TCPSocketAction"
		...
	}

	// HostAlias holds the mapping between IP and hostnames that will
	// be injected as an entry in the pod's hosts file.
	#: "io.k8s.api.core.v1.HostAlias": {
		// Hostnames for the above IP address.
		hostnames?: [...string]

		// IP address of the host file entry.
		ip?: string
		...
	}

	// Represents a host path mapped into a pod. Host path volumes do
	// not support ownership management or SELinux relabeling.
	#: "io.k8s.api.core.v1.HostPathVolumeSource": {
		// Path of the directory on the host. If the path is a symlink, it
		// will follow the link to the real path. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#hostpath
		path!: string

		// Type for HostPath Volume Defaults to "" More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#hostpath
		type?: string
		...
	}

	// ISCSIPersistentVolumeSource represents an ISCSI disk. ISCSI
	// volumes can only be mounted as read/write once. ISCSI volumes
	// support ownership management and SELinux relabeling.
	#: "io.k8s.api.core.v1.ISCSIPersistentVolumeSource": {
		// whether support iSCSI Discovery CHAP authentication
		chapAuthDiscovery?: bool

		// whether support iSCSI Session CHAP authentication
		chapAuthSession?: bool

		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#iscsi
		fsType?: string

		// Custom iSCSI Initiator Name. If initiatorName is specified with
		// iscsiInterface simultaneously, new iSCSI interface <target
		// portal>:<volume name> will be created for the connection.
		initiatorName?: string

		// Target iSCSI Qualified Name.
		iqn!: string

		// iSCSI Interface Name that uses an iSCSI transport. Defaults to
		// 'default' (tcp).
		iscsiInterface?: string

		// iSCSI Target Lun number.
		lun!: int

		// iSCSI Target Portal List. The Portal is either an IP or
		// ip_addr:port if the port is other than default (typically TCP
		// ports 860 and 3260).
		portals?: [...string]

		// ReadOnly here will force the ReadOnly setting in VolumeMounts.
		// Defaults to false.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.SecretReference"

		// iSCSI Target Portal. The Portal is either an IP or ip_addr:port
		// if the port is other than default (typically TCP ports 860 and
		// 3260).
		targetPortal!: string
		...
	}

	// Represents an ISCSI disk. ISCSI volumes can only be mounted as
	// read/write once. ISCSI volumes support ownership management
	// and SELinux relabeling.
	#: "io.k8s.api.core.v1.ISCSIVolumeSource": {
		// whether support iSCSI Discovery CHAP authentication
		chapAuthDiscovery?: bool

		// whether support iSCSI Session CHAP authentication
		chapAuthSession?: bool

		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#iscsi
		fsType?: string

		// Custom iSCSI Initiator Name. If initiatorName is specified with
		// iscsiInterface simultaneously, new iSCSI interface <target
		// portal>:<volume name> will be created for the connection.
		initiatorName?: string

		// Target iSCSI Qualified Name.
		iqn!: string

		// iSCSI Interface Name that uses an iSCSI transport. Defaults to
		// 'default' (tcp).
		iscsiInterface?: string

		// iSCSI Target Lun number.
		lun!: int

		// iSCSI Target Portal List. The portal is either an IP or
		// ip_addr:port if the port is other than default (typically TCP
		// ports 860 and 3260).
		portals?: [...string]

		// ReadOnly here will force the ReadOnly setting in VolumeMounts.
		// Defaults to false.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.LocalObjectReference"

		// iSCSI Target Portal. The Portal is either an IP or ip_addr:port
		// if the port is other than default (typically TCP ports 860 and
		// 3260).
		targetPortal!: string
		...
	}

	// Maps a string key to a path within a volume.
	#: "io.k8s.api.core.v1.KeyToPath": {
		// The key to project.
		key!: string

		// Optional: mode bits used to set permissions on this file. Must
		// be an octal value between 0000 and 0777 or a decimal value
		// between 0 and 511. YAML accepts both octal and decimal values,
		// JSON requires decimal values for mode bits. If not specified,
		// the volume defaultMode will be used. This might be in conflict
		// with other options that affect the file mode, like fsGroup,
		// and the result can be other mode bits set.
		mode?: int

		// The relative path of the file to map the key to. May not be an
		// absolute path. May not contain the path element '..'. May not
		// start with the string '..'.
		path!: string
		...
	}

	// Lifecycle describes actions that the management system should
	// take in response to container lifecycle events. For the
	// PostStart and PreStop lifecycle handlers, management of the
	// container blocks until the action is complete, unless the
	// container process fails, in which case the handler is aborted.
	#: "io.k8s.api.core.v1.Lifecycle": {
		postStart?: #."io.k8s.api.core.v1.Handler"
		preStop?:   #."io.k8s.api.core.v1.Handler"
		...
	}

	// LimitRange sets resource usage limits for each kind of resource
	// in a Namespace.
	#: "io.k8s.api.core.v1.LimitRange": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LimitRange"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.LimitRangeSpec"
		...
	}

	// LimitRangeItem defines a min/max usage limit for any resource
	// that matches on kind.
	#: "io.k8s.api.core.v1.LimitRangeItem": {
		// Default resource requirement limit value by resource name if
		// resource limit is omitted.
		default?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// DefaultRequest is the default resource requirement request
		// value by resource name if resource request is omitted.
		defaultRequest?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Max usage constraints on this kind by resource name.
		max?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// MaxLimitRequestRatio if specified, the named resource must have
		// a request and limit that are both non-zero where limit divided
		// by request is less than or equal to the enumerated value; this
		// represents the max burst for the named resource.
		maxLimitRequestRatio?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Min usage constraints on this kind by resource name.
		min?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Type of resource that this limit applies to.
		type!: string
		...
	}

	// LimitRangeList is a list of LimitRange items.
	#: "io.k8s.api.core.v1.LimitRangeList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of LimitRange objects. More info:
		// https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
		items!: [...#."io.k8s.api.core.v1.LimitRange"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "LimitRangeList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// LimitRangeSpec defines a min/max usage limit for resources that
	// match on kind.
	#: "io.k8s.api.core.v1.LimitRangeSpec": {
		// Limits is the list of LimitRangeItem objects that are enforced.
		limits!: [...#."io.k8s.api.core.v1.LimitRangeItem"]
		...
	}

	// LoadBalancerIngress represents the status of a load-balancer
	// ingress point: traffic intended for the service should be sent
	// to an ingress point.
	#: "io.k8s.api.core.v1.LoadBalancerIngress": {
		// Hostname is set for load-balancer ingress points that are DNS
		// based (typically AWS load-balancers)
		hostname?: string

		// IP is set for load-balancer ingress points that are IP based
		// (typically GCE or OpenStack load-balancers)
		ip?: string
		...
	}

	// LoadBalancerStatus represents the status of a load-balancer.
	#: "io.k8s.api.core.v1.LoadBalancerStatus": {
		// Ingress is a list containing ingress points for the
		// load-balancer. Traffic intended for the service should be sent
		// to these ingress points.
		ingress?: [...#."io.k8s.api.core.v1.LoadBalancerIngress"]
		...
	}

	// LocalObjectReference contains enough information to let you
	// locate the referenced object inside the same namespace.
	#: "io.k8s.api.core.v1.LocalObjectReference": {
		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string
		...
	}

	// Local represents directly-attached storage with node affinity
	// (Beta feature)
	#: "io.k8s.api.core.v1.LocalVolumeSource": {
		// Filesystem type to mount. It applies only when the Path is a
		// block device. Must be a filesystem type supported by the host
		// operating system. Ex. "ext4", "xfs", "ntfs". The default value
		// is to auto-select a filesystem if unspecified.
		fsType?: string

		// The full path to the volume on the node. It can be either a
		// directory or block device (disk, partition, ...).
		path!: string
		...
	}

	// Represents an NFS mount that lasts the lifetime of a pod. NFS
	// volumes do not support ownership management or SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.NFSVolumeSource": {
		// Path that is exported by the NFS server. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#nfs
		path!: string

		// ReadOnly here will force the NFS export to be mounted with
		// read-only permissions. Defaults to false. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#nfs
		readOnly?: bool

		// Server is the hostname or IP address of the NFS server. More
		// info: https://kubernetes.io/docs/concepts/storage/volumes#nfs
		server!: string
		...
	}

	// Namespace provides a scope for Names. Use of multiple
	// namespaces is optional.
	#: "io.k8s.api.core.v1.Namespace": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Namespace"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.NamespaceSpec"
		status?:   #."io.k8s.api.core.v1.NamespaceStatus"
		...
	}

	// NamespaceCondition contains details about state of namespace.
	#: "io.k8s.api.core.v1.NamespaceCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		message?:            string
		reason?:             string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of namespace controller condition.
		type!: string
		...
	}

	// NamespaceList is a list of Namespaces.
	#: "io.k8s.api.core.v1.NamespaceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of Namespace objects in the list. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/
		items!: [...#."io.k8s.api.core.v1.Namespace"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "NamespaceList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// NamespaceSpec describes the attributes on a Namespace.
	#: "io.k8s.api.core.v1.NamespaceSpec": {
		// Finalizers is an opaque list of values that must be empty to
		// permanently remove object from storage. More info:
		// https://kubernetes.io/docs/tasks/administer-cluster/namespaces/
		finalizers?: [...string]
		...
	}

	// NamespaceStatus is information about the current status of a
	// Namespace.
	#: "io.k8s.api.core.v1.NamespaceStatus": {
		// Represents the latest available observations of a namespace's
		// current state.
		conditions?: [...#."io.k8s.api.core.v1.NamespaceCondition"]

		// Phase is the current lifecycle phase of the namespace. More
		// info:
		// https://kubernetes.io/docs/tasks/administer-cluster/namespaces/
		phase?: string
		...
	}

	// Node is a worker node in Kubernetes. Each node will have a
	// unique identifier in the cache (i.e. in etcd).
	#: "io.k8s.api.core.v1.Node": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Node"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.NodeSpec"
		status?:   #."io.k8s.api.core.v1.NodeStatus"
		...
	}

	// NodeAddress contains information for the node's address.
	#: "io.k8s.api.core.v1.NodeAddress": {
		// The node address.
		address!: string

		// Node address type, one of Hostname, ExternalIP or InternalIP.
		type!: string
		...
	}

	// Node affinity is a group of node affinity scheduling rules.
	#: "io.k8s.api.core.v1.NodeAffinity": {
		// The scheduler will prefer to schedule pods to nodes that
		// satisfy the affinity expressions specified by this field, but
		// it may choose a node that violates one or more of the
		// expressions. The node that is most preferred is the one with
		// the greatest sum of weights, i.e. for each node that meets all
		// of the scheduling requirements (resource request,
		// requiredDuringScheduling affinity expressions, etc.), compute
		// a sum by iterating through the elements of this field and
		// adding "weight" to the sum if the node matches the
		// corresponding matchExpressions; the node(s) with the highest
		// sum are the most preferred.
		preferredDuringSchedulingIgnoredDuringExecution?: [...#."io.k8s.api.core.v1.PreferredSchedulingTerm"]
		requiredDuringSchedulingIgnoredDuringExecution?: #."io.k8s.api.core.v1.NodeSelector"
		...
	}

	// NodeCondition contains condition information for a node.
	#: "io.k8s.api.core.v1.NodeCondition": {
		lastHeartbeatTime?:  #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human readable message indicating details about last
		// transition.
		message?: string

		// (brief) reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of node condition.
		type!: string
		...
	}

	// NodeConfigSource specifies a source of node configuration.
	// Exactly one subfield (excluding metadata) must be non-nil.
	#: "io.k8s.api.core.v1.NodeConfigSource": {
		configMap?: #."io.k8s.api.core.v1.ConfigMapNodeConfigSource"
		...
	}

	// NodeConfigStatus describes the status of the config assigned by
	// Node.Spec.ConfigSource.
	#: "io.k8s.api.core.v1.NodeConfigStatus": {
		active?:   #."io.k8s.api.core.v1.NodeConfigSource"
		assigned?: #."io.k8s.api.core.v1.NodeConfigSource"

		// Error describes any problems reconciling the Spec.ConfigSource
		// to the Active config. Errors may occur, for example,
		// attempting to checkpoint Spec.ConfigSource to the local
		// Assigned record, attempting to checkpoint the payload
		// associated with Spec.ConfigSource, attempting to load or
		// validate the Assigned config, etc. Errors may occur at
		// different points while syncing config. Earlier errors (e.g.
		// download or checkpointing errors) will not result in a
		// rollback to LastKnownGood, and may resolve across Kubelet
		// retries. Later errors (e.g. loading or validating a
		// checkpointed config) will result in a rollback to
		// LastKnownGood. In the latter case, it is usually possible to
		// resolve the error by fixing the config assigned in
		// Spec.ConfigSource. You can find additional information for
		// debugging by searching the error message in the Kubelet log.
		// Error is a human-readable description of the error state;
		// machines can check whether or not Error is empty, but should
		// not rely on the stability of the Error text across Kubelet
		// versions.
		error?:         string
		lastKnownGood?: #."io.k8s.api.core.v1.NodeConfigSource"
		...
	}

	// NodeDaemonEndpoints lists ports opened by daemons running on
	// the Node.
	#: "io.k8s.api.core.v1.NodeDaemonEndpoints": {
		kubeletEndpoint?: #."io.k8s.api.core.v1.DaemonEndpoint"
		...
	}

	// NodeList is the whole list of all Nodes which have been
	// registered with master.
	#: "io.k8s.api.core.v1.NodeList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of nodes
		items!: [...#."io.k8s.api.core.v1.Node"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "NodeList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// A node selector represents the union of the results of one or
	// more label queries over a set of nodes; that is, it represents
	// the OR of the selectors represented by the node selector
	// terms.
	#: "io.k8s.api.core.v1.NodeSelector": {
		// Required. A list of node selector terms. The terms are ORed.
		nodeSelectorTerms!: [...#."io.k8s.api.core.v1.NodeSelectorTerm"]
		...
	}

	// A node selector requirement is a selector that contains values,
	// a key, and an operator that relates the key and values.
	#: "io.k8s.api.core.v1.NodeSelectorRequirement": {
		// The label key that the selector applies to.
		key!: string

		// Represents a key's relationship to a set of values. Valid
		// operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
		operator!: string

		// An array of string values. If the operator is In or NotIn, the
		// values array must be non-empty. If the operator is Exists or
		// DoesNotExist, the values array must be empty. If the operator
		// is Gt or Lt, the values array must have a single element,
		// which will be interpreted as an integer. This array is
		// replaced during a strategic merge patch.
		values?: [...string]
		...
	}

	// A null or empty node selector term matches no objects. The
	// requirements of them are ANDed. The TopologySelectorTerm type
	// implements a subset of the NodeSelectorTerm.
	#: "io.k8s.api.core.v1.NodeSelectorTerm": {
		// A list of node selector requirements by node's labels.
		matchExpressions?: [...#."io.k8s.api.core.v1.NodeSelectorRequirement"]

		// A list of node selector requirements by node's fields.
		matchFields?: [...#."io.k8s.api.core.v1.NodeSelectorRequirement"]
		...
	}

	// NodeSpec describes the attributes that a node is created with.
	#: "io.k8s.api.core.v1.NodeSpec": {
		configSource?: #."io.k8s.api.core.v1.NodeConfigSource"

		// Deprecated. Not all kubelets will set this field. Remove field
		// after 1.13. see: https://issues.k8s.io/61966
		externalID?: string

		// PodCIDR represents the pod IP range assigned to the node.
		podCIDR?: string

		// podCIDRs represents the IP ranges assigned to the node for
		// usage by Pods on that node. If this field is specified, the
		// 0th entry must match the podCIDR field. It may contain at most
		// 1 value for each of IPv4 and IPv6.
		podCIDRs?: [...string]

		// ID of the node assigned by the cloud provider in the format:
		// <ProviderName>://<ProviderSpecificNodeID>
		providerID?: string

		// If specified, the node's taints.
		taints?: [...#."io.k8s.api.core.v1.Taint"]

		// Unschedulable controls node schedulability of new pods. By
		// default, node is schedulable. More info:
		// https://kubernetes.io/docs/concepts/nodes/node/#manual-node-administration
		unschedulable?: bool
		...
	}

	// NodeStatus is information about the current status of a node.
	#: "io.k8s.api.core.v1.NodeStatus": {
		// List of addresses reachable to the node. Queried from cloud
		// provider, if available. More info:
		// https://kubernetes.io/docs/concepts/nodes/node/#addresses
		// Note: This field is declared as mergeable, but the merge key
		// is not sufficiently unique, which can cause data corruption
		// when it is merged. Callers should instead use a
		// full-replacement patch. See http://pr.k8s.io/79391 for an
		// example.
		addresses?: [...#."io.k8s.api.core.v1.NodeAddress"]

		// Allocatable represents the resources of a node that are
		// available for scheduling. Defaults to Capacity.
		allocatable?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Capacity represents the total resources of a node. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#capacity
		capacity?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Conditions is an array of current observed node conditions.
		// More info:
		// https://kubernetes.io/docs/concepts/nodes/node/#condition
		conditions?: [...#."io.k8s.api.core.v1.NodeCondition"]
		config?:          #."io.k8s.api.core.v1.NodeConfigStatus"
		daemonEndpoints?: #."io.k8s.api.core.v1.NodeDaemonEndpoints"

		// List of container images on this node
		images?: [...#."io.k8s.api.core.v1.ContainerImage"]
		nodeInfo?: #."io.k8s.api.core.v1.NodeSystemInfo"

		// NodePhase is the recently observed lifecycle phase of the node.
		// More info:
		// https://kubernetes.io/docs/concepts/nodes/node/#phase The
		// field is never populated, and now is deprecated.
		phase?: string

		// List of volumes that are attached to the node.
		volumesAttached?: [...#."io.k8s.api.core.v1.AttachedVolume"]

		// List of attachable volumes in use (mounted) by the node.
		volumesInUse?: [...string]
		...
	}

	// NodeSystemInfo is a set of ids/uuids to uniquely identify the
	// node.
	#: "io.k8s.api.core.v1.NodeSystemInfo": {
		// The Architecture reported by the node
		architecture!: string

		// Boot ID reported by the node.
		bootID!: string

		// ContainerRuntime Version reported by the node through runtime
		// remote API (e.g. docker://1.5.0).
		containerRuntimeVersion!: string

		// Kernel Version reported by the node from 'uname -r' (e.g.
		// 3.16.0-0.bpo.4-amd64).
		kernelVersion!: string

		// KubeProxy Version reported by the node.
		kubeProxyVersion!: string

		// Kubelet Version reported by the node.
		kubeletVersion!: string

		// MachineID reported by the node. For unique machine
		// identification in the cluster this field is preferred. Learn
		// more from man(5) machine-id:
		// http://man7.org/linux/man-pages/man5/machine-id.5.html
		machineID!: string

		// The Operating System reported by the node
		operatingSystem!: string

		// OS Image reported by the node from /etc/os-release (e.g. Debian
		// GNU/Linux 7 (wheezy)).
		osImage!: string

		// SystemUUID reported by the node. For unique machine
		// identification MachineID is preferred. This field is specific
		// to Red Hat hosts
		// https://access.redhat.com/documentation/en-us/red_hat_subscription_management/1/html/rhsm/uuid
		systemUUID!: string
		...
	}

	// ObjectFieldSelector selects an APIVersioned field of an object.
	#: "io.k8s.api.core.v1.ObjectFieldSelector": {
		// Version of the schema the FieldPath is written in terms of,
		// defaults to "v1".
		apiVersion?: string

		// Path of the field to select in the specified API version.
		fieldPath!: string
		...
	}

	// ObjectReference contains enough information to let you inspect
	// or modify the referred object.
	#: "io.k8s.api.core.v1.ObjectReference": {
		// API version of the referent.
		apiVersion?: string

		// If referring to a piece of an object instead of an entire
		// object, this string should contain a valid JSON/Go field
		// access statement, such as desiredState.manifest.containers[2].
		// For example, if the object reference is to a container within
		// a pod, this would take on a value like:
		// "spec.containers{name}" (where "name" refers to the name of
		// the container that triggered the event) or if no container
		// name is specified "spec.containers[2]" (container with index 2
		// in this pod). This syntax is chosen only to have some
		// well-defined way of referencing a part of an object.
		fieldPath?: string

		// Kind of the referent. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: string

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Namespace of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/
		namespace?: string

		// Specific resourceVersion to which this reference is made, if
		// any. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
		resourceVersion?: string

		// UID of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids
		uid?: string
		...
	}

	// PersistentVolume (PV) is a storage resource provisioned by an
	// administrator. It is analogous to a node. More info:
	// https://kubernetes.io/docs/concepts/storage/persistent-volumes
	#: "io.k8s.api.core.v1.PersistentVolume": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PersistentVolume"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.PersistentVolumeSpec"
		status?:   #."io.k8s.api.core.v1.PersistentVolumeStatus"
		...
	}

	// PersistentVolumeClaim is a user's request for and claim to a
	// persistent volume
	#: "io.k8s.api.core.v1.PersistentVolumeClaim": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PersistentVolumeClaim"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.PersistentVolumeClaimSpec"
		status?:   #."io.k8s.api.core.v1.PersistentVolumeClaimStatus"
		...
	}

	// PersistentVolumeClaimCondition contains details about state of
	// pvc
	#: "io.k8s.api.core.v1.PersistentVolumeClaimCondition": {
		lastProbeTime?:      #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human-readable message indicating details about last
		// transition.
		message?: string

		// Unique, this should be a short, machine understandable string
		// that gives the reason for condition's last transition. If it
		// reports "ResizeStarted" that means the underlying persistent
		// volume is being resized.
		reason?: string
		status!: string
		type!:   string
		...
	}

	// PersistentVolumeClaimList is a list of PersistentVolumeClaim
	// items.
	#: "io.k8s.api.core.v1.PersistentVolumeClaimList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// A list of persistent volume claims. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
		items!: [...#."io.k8s.api.core.v1.PersistentVolumeClaim"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PersistentVolumeClaimList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PersistentVolumeClaimSpec describes the common attributes of
	// storage devices and allows a Source for provider-specific
	// attributes
	#: "io.k8s.api.core.v1.PersistentVolumeClaimSpec": {
		// AccessModes contains the desired access modes the volume should
		// have. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
		accessModes?: [...string]
		dataSource?: #."io.k8s.api.core.v1.TypedLocalObjectReference"
		resources?:  #."io.k8s.api.core.v1.ResourceRequirements"
		selector?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// Name of the StorageClass required by the claim. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#class-1
		storageClassName?: string

		// volumeMode defines what type of volume is required by the
		// claim. Value of Filesystem is implied when not included in
		// claim spec.
		volumeMode?: string

		// VolumeName is the binding reference to the PersistentVolume
		// backing this claim.
		volumeName?: string
		...
	}

	// PersistentVolumeClaimStatus is the current status of a
	// persistent volume claim.
	#: "io.k8s.api.core.v1.PersistentVolumeClaimStatus": {
		// AccessModes contains the actual access modes the volume backing
		// the PVC has. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
		accessModes?: [...string]

		// Represents the actual resources of the underlying volume.
		capacity?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Current Condition of persistent volume claim. If underlying
		// persistent volume is being resized then the Condition will be
		// set to 'ResizeStarted'.
		conditions?: [...#."io.k8s.api.core.v1.PersistentVolumeClaimCondition"]

		// Phase represents the current phase of PersistentVolumeClaim.
		phase?: string
		...
	}

	// PersistentVolumeClaimVolumeSource references the user's PVC in
	// the same namespace. This volume finds the bound PV and mounts
	// that volume for the pod. A PersistentVolumeClaimVolumeSource
	// is, essentially, a wrapper around another type of volume that
	// is owned by someone else (the system).
	#: "io.k8s.api.core.v1.PersistentVolumeClaimVolumeSource": {
		// ClaimName is the name of a PersistentVolumeClaim in the same
		// namespace as the pod using this volume. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
		claimName!: string

		// Will force the ReadOnly setting in VolumeMounts. Default false.
		readOnly?: bool
		...
	}

	// PersistentVolumeList is a list of PersistentVolume items.
	#: "io.k8s.api.core.v1.PersistentVolumeList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of persistent volumes. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes
		items!: [...#."io.k8s.api.core.v1.PersistentVolume"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PersistentVolumeList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PersistentVolumeSpec is the specification of a persistent
	// volume.
	#: "io.k8s.api.core.v1.PersistentVolumeSpec": {
		// AccessModes contains all ways the volume can be mounted. More
		// info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes
		accessModes?: [...string]
		awsElasticBlockStore?: #."io.k8s.api.core.v1.AWSElasticBlockStoreVolumeSource"
		azureDisk?:            #."io.k8s.api.core.v1.AzureDiskVolumeSource"
		azureFile?:            #."io.k8s.api.core.v1.AzureFilePersistentVolumeSource"

		// A description of the persistent volume's resources and
		// capacity. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#capacity
		capacity?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		cephfs?:            #."io.k8s.api.core.v1.CephFSPersistentVolumeSource"
		cinder?:            #."io.k8s.api.core.v1.CinderPersistentVolumeSource"
		claimRef?:          #."io.k8s.api.core.v1.ObjectReference"
		csi?:               #."io.k8s.api.core.v1.CSIPersistentVolumeSource"
		fc?:                #."io.k8s.api.core.v1.FCVolumeSource"
		flexVolume?:        #."io.k8s.api.core.v1.FlexPersistentVolumeSource"
		flocker?:           #."io.k8s.api.core.v1.FlockerVolumeSource"
		gcePersistentDisk?: #."io.k8s.api.core.v1.GCEPersistentDiskVolumeSource"
		glusterfs?:         #."io.k8s.api.core.v1.GlusterfsPersistentVolumeSource"
		hostPath?:          #."io.k8s.api.core.v1.HostPathVolumeSource"
		iscsi?:             #."io.k8s.api.core.v1.ISCSIPersistentVolumeSource"
		local?:             #."io.k8s.api.core.v1.LocalVolumeSource"

		// A list of mount options, e.g. ["ro", "soft"]. Not validated -
		// mount will simply fail if one is invalid. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes/#mount-options
		mountOptions?: [...string]
		nfs?:          #."io.k8s.api.core.v1.NFSVolumeSource"
		nodeAffinity?: #."io.k8s.api.core.v1.VolumeNodeAffinity"

		// What happens to a persistent volume when released from its
		// claim. Valid options are Retain (default for manually created
		// PersistentVolumes), Delete (default for dynamically
		// provisioned PersistentVolumes), and Recycle (deprecated).
		// Recycle must be supported by the volume plugin underlying this
		// PersistentVolume. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#reclaiming
		persistentVolumeReclaimPolicy?: string
		photonPersistentDisk?:          #."io.k8s.api.core.v1.PhotonPersistentDiskVolumeSource"
		portworxVolume?:                #."io.k8s.api.core.v1.PortworxVolumeSource"
		quobyte?:                       #."io.k8s.api.core.v1.QuobyteVolumeSource"
		rbd?:                           #."io.k8s.api.core.v1.RBDPersistentVolumeSource"
		scaleIO?:                       #."io.k8s.api.core.v1.ScaleIOPersistentVolumeSource"

		// Name of StorageClass to which this persistent volume belongs.
		// Empty value means that this volume does not belong to any
		// StorageClass.
		storageClassName?: string
		storageos?:        #."io.k8s.api.core.v1.StorageOSPersistentVolumeSource"

		// volumeMode defines if a volume is intended to be used with a
		// formatted filesystem or to remain in raw block state. Value of
		// Filesystem is implied when not included in spec.
		volumeMode?:    string
		vsphereVolume?: #."io.k8s.api.core.v1.VsphereVirtualDiskVolumeSource"
		...
	}

	// PersistentVolumeStatus is the current status of a persistent
	// volume.
	#: "io.k8s.api.core.v1.PersistentVolumeStatus": {
		// A human-readable message indicating details about why the
		// volume is in this state.
		message?: string

		// Phase indicates if a volume is available, bound to a claim, or
		// released by a claim. More info:
		// https://kubernetes.io/docs/concepts/storage/persistent-volumes#phase
		phase?: string

		// Reason is a brief CamelCase string that describes any failure
		// and is meant for machine parsing and tidy display in the CLI.
		reason?: string
		...
	}

	// Represents a Photon Controller persistent disk resource.
	#: "io.k8s.api.core.v1.PhotonPersistentDiskVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// ID that identifies Photon Controller persistent disk
		pdID!: string
		...
	}

	// Pod is a collection of containers that can run on a host. This
	// resource is created by clients and scheduled onto hosts.
	#: "io.k8s.api.core.v1.Pod": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Pod"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.PodSpec"
		status?:   #."io.k8s.api.core.v1.PodStatus"
		...
	}

	// Pod affinity is a group of inter pod affinity scheduling rules.
	#: "io.k8s.api.core.v1.PodAffinity": {
		// The scheduler will prefer to schedule pods to nodes that
		// satisfy the affinity expressions specified by this field, but
		// it may choose a node that violates one or more of the
		// expressions. The node that is most preferred is the one with
		// the greatest sum of weights, i.e. for each node that meets all
		// of the scheduling requirements (resource request,
		// requiredDuringScheduling affinity expressions, etc.), compute
		// a sum by iterating through the elements of this field and
		// adding "weight" to the sum if the node has pods which matches
		// the corresponding podAffinityTerm; the node(s) with the
		// highest sum are the most preferred.
		preferredDuringSchedulingIgnoredDuringExecution?: [...#."io.k8s.api.core.v1.WeightedPodAffinityTerm"]

		// If the affinity requirements specified by this field are not
		// met at scheduling time, the pod will not be scheduled onto the
		// node. If the affinity requirements specified by this field
		// cease to be met at some point during pod execution (e.g. due
		// to a pod label update), the system may or may not try to
		// eventually evict the pod from its node. When there are
		// multiple elements, the lists of nodes corresponding to each
		// podAffinityTerm are intersected, i.e. all terms must be
		// satisfied.
		requiredDuringSchedulingIgnoredDuringExecution?: [...#."io.k8s.api.core.v1.PodAffinityTerm"]
		...
	}

	// Defines a set of pods (namely those matching the labelSelector
	// relative to the given namespace(s)) that this pod should be
	// co-located (affinity) or not co-located (anti-affinity) with,
	// where co-located is defined as running on a node whose value
	// of the label with key <topologyKey> matches that of any node
	// on which a pod of the set of pods is running
	#: "io.k8s.api.core.v1.PodAffinityTerm": {
		labelSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// namespaces specifies which namespaces the labelSelector applies
		// to (matches against); null or empty list means "this pod's
		// namespace"
		namespaces?: [...string]

		// This pod should be co-located (affinity) or not co-located
		// (anti-affinity) with the pods matching the labelSelector in
		// the specified namespaces, where co-located is defined as
		// running on a node whose value of the label with key
		// topologyKey matches that of any node on which any of the
		// selected pods is running. Empty topologyKey is not allowed.
		topologyKey!: string
		...
	}

	// Pod anti affinity is a group of inter pod anti affinity
	// scheduling rules.
	#: "io.k8s.api.core.v1.PodAntiAffinity": {
		// The scheduler will prefer to schedule pods to nodes that
		// satisfy the anti-affinity expressions specified by this field,
		// but it may choose a node that violates one or more of the
		// expressions. The node that is most preferred is the one with
		// the greatest sum of weights, i.e. for each node that meets all
		// of the scheduling requirements (resource request,
		// requiredDuringScheduling anti-affinity expressions, etc.),
		// compute a sum by iterating through the elements of this field
		// and adding "weight" to the sum if the node has pods which
		// matches the corresponding podAffinityTerm; the node(s) with
		// the highest sum are the most preferred.
		preferredDuringSchedulingIgnoredDuringExecution?: [...#."io.k8s.api.core.v1.WeightedPodAffinityTerm"]

		// If the anti-affinity requirements specified by this field are
		// not met at scheduling time, the pod will not be scheduled onto
		// the node. If the anti-affinity requirements specified by this
		// field cease to be met at some point during pod execution (e.g.
		// due to a pod label update), the system may or may not try to
		// eventually evict the pod from its node. When there are
		// multiple elements, the lists of nodes corresponding to each
		// podAffinityTerm are intersected, i.e. all terms must be
		// satisfied.
		requiredDuringSchedulingIgnoredDuringExecution?: [...#."io.k8s.api.core.v1.PodAffinityTerm"]
		...
	}

	// PodCondition contains details for the current condition of this
	// pod.
	#: "io.k8s.api.core.v1.PodCondition": {
		lastProbeTime?:      #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human-readable message indicating details about last
		// transition.
		message?: string

		// Unique, one-word, CamelCase reason for the condition's last
		// transition.
		reason?: string

		// Status is the status of the condition. Can be True, False,
		// Unknown. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-conditions
		status!: string

		// Type is the type of the condition. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-conditions
		type!: string
		...
	}

	// PodDNSConfig defines the DNS parameters of a pod in addition to
	// those generated from DNSPolicy.
	#: "io.k8s.api.core.v1.PodDNSConfig": {
		// A list of DNS name server IP addresses. This will be appended
		// to the base nameservers generated from DNSPolicy. Duplicated
		// nameservers will be removed.
		nameservers?: [...string]

		// A list of DNS resolver options. This will be merged with the
		// base options generated from DNSPolicy. Duplicated entries will
		// be removed. Resolution options given in Options will override
		// those that appear in the base DNSPolicy.
		options?: [...#."io.k8s.api.core.v1.PodDNSConfigOption"]

		// A list of DNS search domains for host-name lookup. This will be
		// appended to the base search paths generated from DNSPolicy.
		// Duplicated search paths will be removed.
		searches?: [...string]
		...
	}

	// PodDNSConfigOption defines DNS resolver options of a pod.
	#: "io.k8s.api.core.v1.PodDNSConfigOption": {
		// Required.
		name?:  string
		value?: string
		...
	}

	// IP address information for entries in the (plural) PodIPs
	// field. Each entry includes:
	// IP: An IP address allocated to the pod. Routable at least
	// within the cluster.
	#: "io.k8s.api.core.v1.PodIP": {
		// ip is an IP address (IPv4 or IPv6) assigned to the pod
		ip?: string
		...
	}

	// PodList is a list of Pods.
	#: "io.k8s.api.core.v1.PodList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of pods. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md
		items!: [...#."io.k8s.api.core.v1.Pod"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodReadinessGate contains the reference to a pod condition
	#: "io.k8s.api.core.v1.PodReadinessGate": {
		// ConditionType refers to a condition in the pod's condition list
		// with matching type.
		conditionType!: string
		...
	}

	// PodSecurityContext holds pod-level security attributes and
	// common container settings. Some fields are also present in
	// container.securityContext. Field values of
	// container.securityContext take precedence over field values of
	// PodSecurityContext.
	#: "io.k8s.api.core.v1.PodSecurityContext": {
		// A special supplemental group that applies to all containers in
		// a pod. Some volume types allow the Kubelet to change the
		// ownership of that volume to be owned by the pod:
		//
		// 1. The owning GID will be the FSGroup 2. The setgid bit is set
		// (new files created in the volume will be owned by FSGroup) 3.
		// The permission bits are OR'd with rw-rw----
		//
		// If unset, the Kubelet will not modify the ownership and
		// permissions of any volume.
		fsGroup?: int

		// fsGroupChangePolicy defines behavior of changing ownership and
		// permission of the volume before being exposed inside Pod. This
		// field will only apply to volume types which support fsGroup
		// based ownership(and permissions). It will have no effect on
		// ephemeral volume types such as: secret, configmaps and
		// emptydir. Valid values are "OnRootMismatch" and "Always". If
		// not specified defaults to "Always".
		fsGroupChangePolicy?: string

		// The GID to run the entrypoint of the container process. Uses
		// runtime default if unset. May also be set in SecurityContext.
		// If set in both SecurityContext and PodSecurityContext, the
		// value specified in SecurityContext takes precedence for that
		// container.
		runAsGroup?: int

		// Indicates that the container must run as a non-root user. If
		// true, the Kubelet will validate the image at runtime to ensure
		// that it does not run as UID 0 (root) and fail to start the
		// container if it does. If unset or false, no such validation
		// will be performed. May also be set in SecurityContext. If set
		// in both SecurityContext and PodSecurityContext, the value
		// specified in SecurityContext takes precedence.
		runAsNonRoot?: bool

		// The UID to run the entrypoint of the container process.
		// Defaults to user specified in image metadata if unspecified.
		// May also be set in SecurityContext. If set in both
		// SecurityContext and PodSecurityContext, the value specified in
		// SecurityContext takes precedence for that container.
		runAsUser?:      int
		seLinuxOptions?: #."io.k8s.api.core.v1.SELinuxOptions"

		// A list of groups applied to the first process run in each
		// container, in addition to the container's primary GID. If
		// unspecified, no groups will be added to any container.
		supplementalGroups?: [...int]

		// Sysctls hold a list of namespaced sysctls used for the pod.
		// Pods with unsupported sysctls (by the container runtime) might
		// fail to launch.
		sysctls?: [...#."io.k8s.api.core.v1.Sysctl"]
		windowsOptions?: #."io.k8s.api.core.v1.WindowsSecurityContextOptions"
		...
	}

	// PodSpec is a description of a pod.
	#: "io.k8s.api.core.v1.PodSpec": {
		// Optional duration in seconds the pod may be active on the node
		// relative to StartTime before the system will actively try to
		// mark it failed and kill associated containers. Value must be a
		// positive integer.
		activeDeadlineSeconds?: int
		affinity?:              #."io.k8s.api.core.v1.Affinity"

		// AutomountServiceAccountToken indicates whether a service
		// account token should be automatically mounted.
		automountServiceAccountToken?: bool

		// List of containers belonging to the pod. Containers cannot
		// currently be added or removed. There must be at least one
		// container in a Pod. Cannot be updated.
		containers!: [...#."io.k8s.api.core.v1.Container"]
		dnsConfig?: #."io.k8s.api.core.v1.PodDNSConfig"

		// Set DNS policy for the pod. Defaults to "ClusterFirst". Valid
		// values are 'ClusterFirstWithHostNet', 'ClusterFirst',
		// 'Default' or 'None'. DNS parameters given in DNSConfig will be
		// merged with the policy selected with DNSPolicy. To have DNS
		// options set along with hostNetwork, you have to specify DNS
		// policy explicitly to 'ClusterFirstWithHostNet'.
		dnsPolicy?: string

		// EnableServiceLinks indicates whether information about services
		// should be injected into pod's environment variables, matching
		// the syntax of Docker links. Optional: Defaults to true.
		enableServiceLinks?: bool

		// List of ephemeral containers run in this pod. Ephemeral
		// containers may be run in an existing pod to perform
		// user-initiated actions such as debugging. This list cannot be
		// specified when creating a pod, and it cannot be modified by
		// updating the pod spec. In order to add an ephemeral container
		// to an existing pod, use the pod's ephemeralcontainers
		// subresource. This field is alpha-level and is only honored by
		// servers that enable the EphemeralContainers feature.
		ephemeralContainers?: [...#."io.k8s.api.core.v1.EphemeralContainer"]

		// HostAliases is an optional list of hosts and IPs that will be
		// injected into the pod's hosts file if specified. This is only
		// valid for non-hostNetwork pods.
		hostAliases?: [...#."io.k8s.api.core.v1.HostAlias"]

		// Use the host's ipc namespace. Optional: Default to false.
		hostIPC?: bool

		// Host networking requested for this pod. Use the host's network
		// namespace. If this option is set, the ports that will be used
		// must be specified. Default to false.
		hostNetwork?: bool

		// Use the host's pid namespace. Optional: Default to false.
		hostPID?: bool

		// Specifies the hostname of the Pod If not specified, the pod's
		// hostname will be set to a system-defined value.
		hostname?: string

		// ImagePullSecrets is an optional list of references to secrets
		// in the same namespace to use for pulling any of the images
		// used by this PodSpec. If specified, these secrets will be
		// passed to individual puller implementations for them to use.
		// For example, in the case of docker, only DockerConfig type
		// secrets are honored. More info:
		// https://kubernetes.io/docs/concepts/containers/images#specifying-imagepullsecrets-on-a-pod
		imagePullSecrets?: [...#."io.k8s.api.core.v1.LocalObjectReference"]

		// List of initialization containers belonging to the pod. Init
		// containers are executed in order prior to containers being
		// started. If any init container fails, the pod is considered to
		// have failed and is handled according to its restartPolicy. The
		// name for an init container or normal container must be unique
		// among all containers. Init containers may not have Lifecycle
		// actions, Readiness probes, Liveness probes, or Startup probes.
		// The resourceRequirements of an init container are taken into
		// account during scheduling by finding the highest request/limit
		// for each resource type, and then using the max of of that
		// value or the sum of the normal containers. Limits are applied
		// to init containers in a similar fashion. Init containers
		// cannot currently be added or removed. Cannot be updated. More
		// info:
		// https://kubernetes.io/docs/concepts/workloads/pods/init-containers/
		initContainers?: [...#."io.k8s.api.core.v1.Container"]

		// NodeName is a request to schedule this pod onto a specific
		// node. If it is non-empty, the scheduler simply schedules this
		// pod onto that node, assuming that it fits resource
		// requirements.
		nodeName?: string

		// NodeSelector is a selector which must be true for the pod to
		// fit on a node. Selector which must match a node's labels for
		// the pod to be scheduled on that node. More info:
		// https://kubernetes.io/docs/concepts/configuration/assign-pod-node/
		nodeSelector?: [string]: string

		// Overhead represents the resource overhead associated with
		// running a pod for a given RuntimeClass. This field will be
		// autopopulated at admission time by the RuntimeClass admission
		// controller. If the RuntimeClass admission controller is
		// enabled, overhead must not be set in Pod create requests. The
		// RuntimeClass admission controller will reject Pod create
		// requests which have the overhead already set. If RuntimeClass
		// is configured and selected in the PodSpec, Overhead will be
		// set to the value defined in the corresponding RuntimeClass,
		// otherwise it will remain unset and treated as zero. More info:
		// https://git.k8s.io/enhancements/keps/sig-node/20190226-pod-overhead.md
		// This field is alpha-level as of Kubernetes v1.16, and is only
		// honored by servers that enable the PodOverhead feature.
		overhead?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// PreemptionPolicy is the Policy for preempting pods with lower
		// priority. One of Never, PreemptLowerPriority. Defaults to
		// PreemptLowerPriority if unset. This field is alpha-level and
		// is only honored by servers that enable the
		// NonPreemptingPriority feature.
		preemptionPolicy?: string

		// The priority value. Various system components use this field to
		// find the priority of the pod. When Priority Admission
		// Controller is enabled, it prevents users from setting this
		// field. The admission controller populates this field from
		// PriorityClassName. The higher the value, the higher the
		// priority.
		priority?: int

		// If specified, indicates the pod's priority.
		// "system-node-critical" and "system-cluster-critical" are two
		// special keywords which indicate the highest priorities with
		// the former being the highest priority. Any other name must be
		// defined by creating a PriorityClass object with that name. If
		// not specified, the pod priority will be default or zero if
		// there is no default.
		priorityClassName?: string

		// If specified, all readiness gates will be evaluated for pod
		// readiness. A pod is ready when all its containers are ready
		// AND all conditions specified in the readiness gates have
		// status equal to "True" More info:
		// https://git.k8s.io/enhancements/keps/sig-network/0007-pod-ready%2B%2B.md
		readinessGates?: [...#."io.k8s.api.core.v1.PodReadinessGate"]

		// Restart policy for all containers within the pod. One of
		// Always, OnFailure, Never. Default to Always. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#restart-policy
		restartPolicy?: string

		// RuntimeClassName refers to a RuntimeClass object in the
		// node.k8s.io group, which should be used to run this pod. If no
		// RuntimeClass resource matches the named class, the pod will
		// not be run. If unset or empty, the "legacy" RuntimeClass will
		// be used, which is an implicit class with an empty definition
		// that uses the default runtime handler. More info:
		// https://git.k8s.io/enhancements/keps/sig-node/runtime-class.md
		// This is a beta feature as of Kubernetes v1.14.
		runtimeClassName?: string

		// If specified, the pod will be dispatched by specified
		// scheduler. If not specified, the pod will be dispatched by
		// default scheduler.
		schedulerName?:   string
		securityContext?: #."io.k8s.api.core.v1.PodSecurityContext"

		// DeprecatedServiceAccount is a depreciated alias for
		// ServiceAccountName. Deprecated: Use serviceAccountName
		// instead.
		serviceAccount?: string

		// ServiceAccountName is the name of the ServiceAccount to use to
		// run this pod. More info:
		// https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/
		serviceAccountName?: string

		// Share a single process namespace between all of the containers
		// in a pod. When this is set containers will be able to view and
		// signal processes from other containers in the same pod, and
		// the first process in each container will not be assigned PID
		// 1. HostPID and ShareProcessNamespace cannot both be set.
		// Optional: Default to false.
		shareProcessNamespace?: bool

		// If specified, the fully qualified Pod hostname will be
		// "<hostname>.<subdomain>.<pod namespace>.svc.<cluster domain>".
		// If not specified, the pod will not have a domainname at all.
		subdomain?: string

		// Optional duration in seconds the pod needs to terminate
		// gracefully. May be decreased in delete request. Value must be
		// non-negative integer. The value zero indicates delete
		// immediately. If this value is nil, the default grace period
		// will be used instead. The grace period is the duration in
		// seconds after the processes running in the pod are sent a
		// termination signal and the time when the processes are
		// forcibly halted with a kill signal. Set this value longer than
		// the expected cleanup time for your process. Defaults to 30
		// seconds.
		terminationGracePeriodSeconds?: int

		// If specified, the pod's tolerations.
		tolerations?: [...#."io.k8s.api.core.v1.Toleration"]

		// TopologySpreadConstraints describes how a group of pods ought
		// to spread across topology domains. Scheduler will schedule
		// pods in a way which abides by the constraints. This field is
		// only honored by clusters that enable the EvenPodsSpread
		// feature. All topologySpreadConstraints are ANDed.
		topologySpreadConstraints?: [...#."io.k8s.api.core.v1.TopologySpreadConstraint"]

		// List of volumes that can be mounted by containers belonging to
		// the pod. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes
		volumes?: [...#."io.k8s.api.core.v1.Volume"]
		...
	}

	// PodStatus represents information about the status of a pod.
	// Status may trail the actual state of a system, especially if
	// the node that hosts the pod cannot contact the control plane.
	#: "io.k8s.api.core.v1.PodStatus": {
		// Current service state of pod. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-conditions
		conditions?: [...#."io.k8s.api.core.v1.PodCondition"]

		// The list has one entry per container in the manifest. Each
		// entry is currently the output of `docker inspect`. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-and-container-status
		containerStatuses?: [...#."io.k8s.api.core.v1.ContainerStatus"]

		// Status for any ephemeral containers that have run in this pod.
		// This field is alpha-level and is only populated by servers
		// that enable the EphemeralContainers feature.
		ephemeralContainerStatuses?: [...#."io.k8s.api.core.v1.ContainerStatus"]

		// IP address of the host to which the pod is assigned. Empty if
		// not yet scheduled.
		hostIP?: string

		// The list has one entry per init container in the manifest. The
		// most recent successful init container will have ready = true,
		// the most recently started container will have startTime set.
		// More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-and-container-status
		initContainerStatuses?: [...#."io.k8s.api.core.v1.ContainerStatus"]

		// A human readable message indicating details about why the pod
		// is in this condition.
		message?: string

		// nominatedNodeName is set only when this pod preempts other pods
		// on the node, but it cannot be scheduled right away as
		// preemption victims receive their graceful termination periods.
		// This field does not guarantee that the pod will be scheduled
		// on this node. Scheduler may decide to place the pod elsewhere
		// if other nodes become available sooner. Scheduler may also
		// decide to give the resources on this node to a higher priority
		// pod that is created after preemption. As a result, this field
		// may be different than PodSpec.nodeName when the pod is
		// scheduled.
		nominatedNodeName?: string

		// The phase of a Pod is a simple, high-level summary of where the
		// Pod is in its lifecycle. The conditions array, the reason and
		// message fields, and the individual container status arrays
		// contain more detail about the pod's status. There are five
		// possible phase values:
		//
		// Pending: The pod has been accepted by the Kubernetes system,
		// but one or more of the container images has not been created.
		// This includes time before being scheduled as well as time
		// spent downloading images over the network, which could take a
		// while. Running: The pod has been bound to a node, and all of
		// the containers have been created. At least one container is
		// still running, or is in the process of starting or restarting.
		// Succeeded: All containers in the pod have terminated in
		// success, and will not be restarted. Failed: All containers in
		// the pod have terminated, and at least one container has
		// terminated in failure. The container either exited with
		// non-zero status or was terminated by the system. Unknown: For
		// some reason the state of the pod could not be obtained,
		// typically due to an error in communicating with the host of
		// the pod.
		//
		// More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-phase
		phase?: string

		// IP address allocated to the pod. Routable at least within the
		// cluster. Empty if not yet allocated.
		podIP?: string

		// podIPs holds the IP addresses allocated to the pod. If this
		// field is specified, the 0th entry must match the podIP field.
		// Pods may be allocated at most 1 value for each of IPv4 and
		// IPv6. This list is empty if no IPs have been allocated yet.
		podIPs?: [...#."io.k8s.api.core.v1.PodIP"]

		// The Quality of Service (QOS) classification assigned to the pod
		// based on resource requirements See PodQOSClass type for
		// available QOS classes More info:
		// https://git.k8s.io/community/contributors/design-proposals/node/resource-qos.md
		qosClass?: string

		// A brief CamelCase message indicating details about why the pod
		// is in this state. e.g. 'Evicted'
		reason?:    string
		startTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// PodTemplate describes a template for creating copies of a
	// predefined pod.
	#: "io.k8s.api.core.v1.PodTemplate": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodTemplate"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		template?: #."io.k8s.api.core.v1.PodTemplateSpec"
		...
	}

	// PodTemplateList is a list of PodTemplates.
	#: "io.k8s.api.core.v1.PodTemplateList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of pod templates
		items!: [...#."io.k8s.api.core.v1.PodTemplate"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodTemplateList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodTemplateSpec describes the data a pod should have when
	// created from a template
	#: "io.k8s.api.core.v1.PodTemplateSpec": {
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.PodSpec"
		...
	}

	// PortworxVolumeSource represents a Portworx volume resource.
	#: "io.k8s.api.core.v1.PortworxVolumeSource": {
		// FSType represents the filesystem type to mount Must be a
		// filesystem type supported by the host operating system. Ex.
		// "ext4", "xfs". Implicitly inferred to be "ext4" if
		// unspecified.
		fsType?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?: bool

		// VolumeID uniquely identifies a Portworx volume
		volumeID!: string
		...
	}

	// An empty preferred scheduling term matches all objects with
	// implicit weight 0 (i.e. it's a no-op). A null preferred
	// scheduling term matches no objects (i.e. is also a no-op).
	#: "io.k8s.api.core.v1.PreferredSchedulingTerm": {
		preference!: #."io.k8s.api.core.v1.NodeSelectorTerm"

		// Weight associated with matching the corresponding
		// nodeSelectorTerm, in the range 1-100.
		weight!: int
		...
	}

	// Probe describes a health check to be performed against a
	// container to determine whether it is alive or ready to receive
	// traffic.
	#: "io.k8s.api.core.v1.Probe": {
		exec?: #."io.k8s.api.core.v1.ExecAction"

		// Minimum consecutive failures for the probe to be considered
		// failed after having succeeded. Defaults to 3. Minimum value is
		// 1.
		failureThreshold?: int
		httpGet?:          #."io.k8s.api.core.v1.HTTPGetAction"

		// Number of seconds after the container has started before
		// liveness probes are initiated. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
		initialDelaySeconds?: int

		// How often (in seconds) to perform the probe. Default to 10
		// seconds. Minimum value is 1.
		periodSeconds?: int

		// Minimum consecutive successes for the probe to be considered
		// successful after having failed. Defaults to 1. Must be 1 for
		// liveness and startup. Minimum value is 1.
		successThreshold?: int
		tcpSocket?:        #."io.k8s.api.core.v1.TCPSocketAction"

		// Number of seconds after which the probe times out. Defaults to
		// 1 second. Minimum value is 1. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
		timeoutSeconds?: int
		...
	}

	// Represents a projected volume source
	#: "io.k8s.api.core.v1.ProjectedVolumeSource": {
		// Mode bits used to set permissions on created files by default.
		// Must be an octal value between 0000 and 0777 or a decimal
		// value between 0 and 511. YAML accepts both octal and decimal
		// values, JSON requires decimal values for mode bits.
		// Directories within the path are not affected by this setting.
		// This might be in conflict with other options that affect the
		// file mode, like fsGroup, and the result can be other mode bits
		// set.
		defaultMode?: int

		// list of volume projections
		sources!: [...#."io.k8s.api.core.v1.VolumeProjection"]
		...
	}

	// Represents a Quobyte mount that lasts the lifetime of a pod.
	// Quobyte volumes do not support ownership management or SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.QuobyteVolumeSource": {
		// Group to map volume access to Default is no group
		group?: string

		// ReadOnly here will force the Quobyte volume to be mounted with
		// read-only permissions. Defaults to false.
		readOnly?: bool

		// Registry represents a single or multiple Quobyte Registry
		// services specified as a string as host:port pair (multiple
		// entries are separated with commas) which acts as the central
		// registry for volumes
		registry!: string

		// Tenant owning the given Quobyte volume in the Backend Used with
		// dynamically provisioned Quobyte volumes, value is set by the
		// plugin
		tenant?: string

		// User to map volume access to Defaults to serivceaccount user
		user?: string

		// Volume is a string that references an already created Quobyte
		// volume by name.
		volume!: string
		...
	}

	// Represents a Rados Block Device mount that lasts the lifetime
	// of a pod. RBD volumes support ownership management and SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.RBDPersistentVolumeSource": {
		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#rbd
		fsType?: string

		// The rados image name. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		image!: string

		// Keyring is the path to key ring for RBDUser. Default is
		// /etc/ceph/keyring. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		keyring?: string

		// A collection of Ceph monitors. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		monitors!: [...string]

		// The rados pool name. Default is rbd. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		pool?: string

		// ReadOnly here will force the ReadOnly setting in VolumeMounts.
		// Defaults to false. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.SecretReference"

		// The rados user name. Default is admin. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		user?: string
		...
	}

	// Represents a Rados Block Device mount that lasts the lifetime
	// of a pod. RBD volumes support ownership management and SELinux
	// relabeling.
	#: "io.k8s.api.core.v1.RBDVolumeSource": {
		// Filesystem type of the volume that you want to mount. Tip:
		// Ensure that the filesystem type is supported by the host
		// operating system. Examples: "ext4", "xfs", "ntfs". Implicitly
		// inferred to be "ext4" if unspecified. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#rbd
		fsType?: string

		// The rados image name. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		image!: string

		// Keyring is the path to key ring for RBDUser. Default is
		// /etc/ceph/keyring. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		keyring?: string

		// A collection of Ceph monitors. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		monitors!: [...string]

		// The rados pool name. Default is rbd. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		pool?: string

		// ReadOnly here will force the ReadOnly setting in VolumeMounts.
		// Defaults to false. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.LocalObjectReference"

		// The rados user name. Default is admin. More info:
		// https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
		user?: string
		...
	}

	// ReplicationController represents the configuration of a
	// replication controller.
	#: "io.k8s.api.core.v1.ReplicationController": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ReplicationController"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.ReplicationControllerSpec"
		status?:   #."io.k8s.api.core.v1.ReplicationControllerStatus"
		...
	}

	// ReplicationControllerCondition describes the state of a
	// replication controller at a certain point.
	#: "io.k8s.api.core.v1.ReplicationControllerCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// A human readable message indicating details about the
		// transition.
		message?: string

		// The reason for the condition's last transition.
		reason?: string

		// Status of the condition, one of True, False, Unknown.
		status!: string

		// Type of replication controller condition.
		type!: string
		...
	}

	// ReplicationControllerList is a collection of replication
	// controllers.
	#: "io.k8s.api.core.v1.ReplicationControllerList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of replication controllers. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller
		items!: [...#."io.k8s.api.core.v1.ReplicationController"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ReplicationControllerList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ReplicationControllerSpec is the specification of a replication
	// controller.
	#: "io.k8s.api.core.v1.ReplicationControllerSpec": {
		// Minimum number of seconds for which a newly created pod should
		// be ready without any of its container crashing, for it to be
		// considered available. Defaults to 0 (pod will be considered
		// available as soon as it is ready)
		minReadySeconds?: int

		// Replicas is the number of desired replicas. This is a pointer
		// to distinguish between explicit zero and unspecified. Defaults
		// to 1. More info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller#what-is-a-replicationcontroller
		replicas?: int

		// Selector is a label query over pods that should match the
		// Replicas count. If Selector is empty, it is defaulted to the
		// labels present on the Pod template. Label keys and values that
		// must match in order to be controlled by this replication
		// controller, if empty defaulted to labels on Pod template. More
		// info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
		selector?: [string]: string
		template?: #."io.k8s.api.core.v1.PodTemplateSpec"
		...
	}

	// ReplicationControllerStatus represents the current status of a
	// replication controller.
	#: "io.k8s.api.core.v1.ReplicationControllerStatus": {
		// The number of available replicas (ready for at least
		// minReadySeconds) for this replication controller.
		availableReplicas?: int

		// Represents the latest available observations of a replication
		// controller's current state.
		conditions?: [...#."io.k8s.api.core.v1.ReplicationControllerCondition"]

		// The number of pods that have labels matching the labels of the
		// pod template of the replication controller.
		fullyLabeledReplicas?: int

		// ObservedGeneration reflects the generation of the most recently
		// observed replication controller.
		observedGeneration?: int

		// The number of ready replicas for this replication controller.
		readyReplicas?: int

		// Replicas is the most recently observed number of replicas. More
		// info:
		// https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller#what-is-a-replicationcontroller
		replicas!: int
		...
	}

	// ResourceFieldSelector represents container resources (cpu,
	// memory) and their output format
	#: "io.k8s.api.core.v1.ResourceFieldSelector": {
		// Container name: required for volumes, optional for env vars
		containerName?: string
		divisor?:       #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Required: resource to select
		resource!: string
		...
	}

	// ResourceQuota sets aggregate quota restrictions enforced per
	// namespace
	#: "io.k8s.api.core.v1.ResourceQuota": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ResourceQuota"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.ResourceQuotaSpec"
		status?:   #."io.k8s.api.core.v1.ResourceQuotaStatus"
		...
	}

	// ResourceQuotaList is a list of ResourceQuota items.
	#: "io.k8s.api.core.v1.ResourceQuotaList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ResourceQuota objects. More info:
		// https://kubernetes.io/docs/concepts/policy/resource-quotas/
		items!: [...#."io.k8s.api.core.v1.ResourceQuota"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ResourceQuotaList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ResourceQuotaSpec defines the desired hard limits to enforce
	// for Quota.
	#: "io.k8s.api.core.v1.ResourceQuotaSpec": {
		// hard is the set of desired hard limits for each named resource.
		// More info:
		// https://kubernetes.io/docs/concepts/policy/resource-quotas/
		hard?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		scopeSelector?: #."io.k8s.api.core.v1.ScopeSelector"

		// A collection of filters that must match each object tracked by
		// a quota. If not specified, the quota matches all objects.
		scopes?: [...string]
		...
	}

	// ResourceQuotaStatus defines the enforced hard limits and
	// observed use.
	#: "io.k8s.api.core.v1.ResourceQuotaStatus": {
		// Hard is the set of enforced hard limits for each named
		// resource. More info:
		// https://kubernetes.io/docs/concepts/policy/resource-quotas/
		hard?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Used is the current observed total usage of the resource in the
		// namespace.
		used?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// ResourceRequirements describes the compute resource
	// requirements.
	#: "io.k8s.api.core.v1.ResourceRequirements": {
		// Limits describes the maximum amount of compute resources
		// allowed. More info:
		// https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
		limits?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"

		// Requests describes the minimum amount of compute resources
		// required. If Requests is omitted for a container, it defaults
		// to Limits if that is explicitly specified, otherwise to an
		// implementation-defined value. More info:
		// https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
		requests?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// SELinuxOptions are the labels to be applied to the container
	#: "io.k8s.api.core.v1.SELinuxOptions": {
		// Level is SELinux level label that applies to the container.
		level?: string

		// Role is a SELinux role label that applies to the container.
		role?: string

		// Type is a SELinux type label that applies to the container.
		type?: string

		// User is a SELinux user label that applies to the container.
		user?: string
		...
	}

	// ScaleIOPersistentVolumeSource represents a persistent ScaleIO
	// volume
	#: "io.k8s.api.core.v1.ScaleIOPersistentVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Default is "xfs"
		fsType?: string

		// The host address of the ScaleIO API Gateway.
		gateway!: string

		// The name of the ScaleIO Protection Domain for the configured
		// storage.
		protectionDomain?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef!: #."io.k8s.api.core.v1.SecretReference"

		// Flag to enable/disable SSL communication with Gateway, default
		// false
		sslEnabled?: bool

		// Indicates whether the storage for a volume should be
		// ThickProvisioned or ThinProvisioned. Default is
		// ThinProvisioned.
		storageMode?: string

		// The ScaleIO Storage Pool associated with the protection domain.
		storagePool?: string

		// The name of the storage system as configured in ScaleIO.
		system!: string

		// The name of a volume already created in the ScaleIO system that
		// is associated with this volume source.
		volumeName?: string
		...
	}

	// ScaleIOVolumeSource represents a persistent ScaleIO volume
	#: "io.k8s.api.core.v1.ScaleIOVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Default is "xfs".
		fsType?: string

		// The host address of the ScaleIO API Gateway.
		gateway!: string

		// The name of the ScaleIO Protection Domain for the configured
		// storage.
		protectionDomain?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef!: #."io.k8s.api.core.v1.LocalObjectReference"

		// Flag to enable/disable SSL communication with Gateway, default
		// false
		sslEnabled?: bool

		// Indicates whether the storage for a volume should be
		// ThickProvisioned or ThinProvisioned. Default is
		// ThinProvisioned.
		storageMode?: string

		// The ScaleIO Storage Pool associated with the protection domain.
		storagePool?: string

		// The name of the storage system as configured in ScaleIO.
		system!: string

		// The name of a volume already created in the ScaleIO system that
		// is associated with this volume source.
		volumeName?: string
		...
	}

	// A scope selector represents the AND of the selectors
	// represented by the scoped-resource selector requirements.
	#: "io.k8s.api.core.v1.ScopeSelector": {
		// A list of scope selector requirements by scope of the
		// resources.
		matchExpressions?: [...#."io.k8s.api.core.v1.ScopedResourceSelectorRequirement"]
		...
	}

	// A scoped-resource selector requirement is a selector that
	// contains values, a scope name, and an operator that relates
	// the scope name and values.
	#: "io.k8s.api.core.v1.ScopedResourceSelectorRequirement": {
		// Represents a scope's relationship to a set of values. Valid
		// operators are In, NotIn, Exists, DoesNotExist.
		operator!: string

		// The name of the scope that the selector applies to.
		scopeName!: string

		// An array of string values. If the operator is In or NotIn, the
		// values array must be non-empty. If the operator is Exists or
		// DoesNotExist, the values array must be empty. This array is
		// replaced during a strategic merge patch.
		values?: [...string]
		...
	}

	// Secret holds secret data of a certain type. The total bytes of
	// the values in the Data field must be less than MaxSecretSize
	// bytes.
	#: "io.k8s.api.core.v1.Secret": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Data contains the secret data. Each key must consist of
		// alphanumeric characters, '-', '_' or '.'. The serialized form
		// of the secret data is a base64 encoded string, representing
		// the arbitrary (possibly non-string) data value here. Described
		// in https://tools.ietf.org/html/rfc4648#section-4
		data?: [string]: string

		// Immutable, if set to true, ensures that data stored in the
		// Secret cannot be updated (only object metadata can be
		// modified). If not set to true, the field can be modified at
		// any time. Defaulted to nil. This is an alpha field enabled by
		// ImmutableEphemeralVolumes feature gate.
		immutable?: bool

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Secret"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// stringData allows specifying non-binary secret data in string
		// form. It is provided as a write-only convenience method. All
		// keys and values are merged into the data field on write,
		// overwriting any existing values. It is never output when
		// reading from the API.
		stringData?: [string]: string

		// Used to facilitate programmatic handling of secret data.
		type?: string
		...
	}

	// SecretEnvSource selects a Secret to populate the environment
	// variables with.
	//
	// The contents of the target Secret's Data field will represent
	// the key-value pairs as environment variables.
	#: "io.k8s.api.core.v1.SecretEnvSource": {
		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the Secret must be defined
		optional?: bool
		...
	}

	// SecretKeySelector selects a key of a Secret.
	#: "io.k8s.api.core.v1.SecretKeySelector": {
		// The key of the secret to select from. Must be a valid secret
		// key.
		key!: string

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the Secret or its key must be defined
		optional?: bool
		...
	}

	// SecretList is a list of Secret.
	#: "io.k8s.api.core.v1.SecretList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of secret objects. More info:
		// https://kubernetes.io/docs/concepts/configuration/secret
		items!: [...#."io.k8s.api.core.v1.Secret"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "SecretList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// Adapts a secret into a projected volume.
	//
	// The contents of the target Secret's Data field will be
	// presented in a projected volume as files using the keys in the
	// Data field as the file names. Note that this is identical to a
	// secret volume source without the default mode.
	#: "io.k8s.api.core.v1.SecretProjection": {
		// If unspecified, each key-value pair in the Data field of the
		// referenced Secret will be projected into the volume as a file
		// whose name is the key and content is the value. If specified,
		// the listed keys will be projected into the specified paths,
		// and unlisted keys will not be present. If a key is specified
		// which is not present in the Secret, the volume setup will
		// error unless it is marked optional. Paths must be relative and
		// may not contain the '..' path or start with '..'.
		items?: [...#."io.k8s.api.core.v1.KeyToPath"]

		// Name of the referent. More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name?: string

		// Specify whether the Secret or its key must be defined
		optional?: bool
		...
	}

	// SecretReference represents a Secret Reference. It has enough
	// information to retrieve secret in any namespace
	#: "io.k8s.api.core.v1.SecretReference": {
		// Name is unique within a namespace to reference a secret
		// resource.
		name?: string

		// Namespace defines the space within which the secret name must
		// be unique.
		namespace?: string
		...
	}

	// Adapts a Secret into a volume.
	//
	// The contents of the target Secret's Data field will be
	// presented in a volume as files using the keys in the Data
	// field as the file names. Secret volumes support ownership
	// management and SELinux relabeling.
	#: "io.k8s.api.core.v1.SecretVolumeSource": {
		// Optional: mode bits used to set permissions on created files by
		// default. Must be an octal value between 0000 and 0777 or a
		// decimal value between 0 and 511. YAML accepts both octal and
		// decimal values, JSON requires decimal values for mode bits.
		// Defaults to 0644. Directories within the path are not affected
		// by this setting. This might be in conflict with other options
		// that affect the file mode, like fsGroup, and the result can be
		// other mode bits set.
		defaultMode?: int

		// If unspecified, each key-value pair in the Data field of the
		// referenced Secret will be projected into the volume as a file
		// whose name is the key and content is the value. If specified,
		// the listed keys will be projected into the specified paths,
		// and unlisted keys will not be present. If a key is specified
		// which is not present in the Secret, the volume setup will
		// error unless it is marked optional. Paths must be relative and
		// may not contain the '..' path or start with '..'.
		items?: [...#."io.k8s.api.core.v1.KeyToPath"]

		// Specify whether the Secret or its keys must be defined
		optional?: bool

		// Name of the secret in the pod's namespace to use. More info:
		// https://kubernetes.io/docs/concepts/storage/volumes#secret
		secretName?: string
		...
	}

	// SecurityContext holds security configuration that will be
	// applied to a container. Some fields are present in both
	// SecurityContext and PodSecurityContext. When both are set, the
	// values in SecurityContext take precedence.
	#: "io.k8s.api.core.v1.SecurityContext": {
		// AllowPrivilegeEscalation controls whether a process can gain
		// more privileges than its parent process. This bool directly
		// controls if the no_new_privs flag will be set on the container
		// process. AllowPrivilegeEscalation is true always when the
		// container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
		allowPrivilegeEscalation?: bool
		capabilities?:             #."io.k8s.api.core.v1.Capabilities"

		// Run container in privileged mode. Processes in privileged
		// containers are essentially equivalent to root on the host.
		// Defaults to false.
		privileged?: bool

		// procMount denotes the type of proc mount to use for the
		// containers. The default is DefaultProcMount which uses the
		// container runtime defaults for readonly paths and masked
		// paths. This requires the ProcMountType feature flag to be
		// enabled.
		procMount?: string

		// Whether this container has a read-only root filesystem. Default
		// is false.
		readOnlyRootFilesystem?: bool

		// The GID to run the entrypoint of the container process. Uses
		// runtime default if unset. May also be set in
		// PodSecurityContext. If set in both SecurityContext and
		// PodSecurityContext, the value specified in SecurityContext
		// takes precedence.
		runAsGroup?: int

		// Indicates that the container must run as a non-root user. If
		// true, the Kubelet will validate the image at runtime to ensure
		// that it does not run as UID 0 (root) and fail to start the
		// container if it does. If unset or false, no such validation
		// will be performed. May also be set in PodSecurityContext. If
		// set in both SecurityContext and PodSecurityContext, the value
		// specified in SecurityContext takes precedence.
		runAsNonRoot?: bool

		// The UID to run the entrypoint of the container process.
		// Defaults to user specified in image metadata if unspecified.
		// May also be set in PodSecurityContext. If set in both
		// SecurityContext and PodSecurityContext, the value specified in
		// SecurityContext takes precedence.
		runAsUser?:      int
		seLinuxOptions?: #."io.k8s.api.core.v1.SELinuxOptions"
		windowsOptions?: #."io.k8s.api.core.v1.WindowsSecurityContextOptions"
		...
	}

	// Service is a named abstraction of software service (for
	// example, mysql) consisting of local port (for example 3306)
	// that the proxy listens on, and the selector that determines
	// which pods will answer requests sent through the proxy.
	#: "io.k8s.api.core.v1.Service": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Service"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.core.v1.ServiceSpec"
		status?:   #."io.k8s.api.core.v1.ServiceStatus"
		...
	}

	// ServiceAccount binds together: * a name, understood by users,
	// and perhaps by peripheral systems, for an identity * a
	// principal that can be authenticated and authorized * a set of
	// secrets
	#: "io.k8s.api.core.v1.ServiceAccount": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// AutomountServiceAccountToken indicates whether pods running as
		// this service account should have an API token automatically
		// mounted. Can be overridden at the pod level.
		automountServiceAccountToken?: bool

		// ImagePullSecrets is a list of references to secrets in the same
		// namespace to use for pulling any images in pods that reference
		// this ServiceAccount. ImagePullSecrets are distinct from
		// Secrets because Secrets can be mounted in the pod, but
		// ImagePullSecrets are only accessed by the kubelet. More info:
		// https://kubernetes.io/docs/concepts/containers/images/#specifying-imagepullsecrets-on-a-pod
		imagePullSecrets?: [...#."io.k8s.api.core.v1.LocalObjectReference"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ServiceAccount"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Secrets is the list of secrets allowed to be used by pods
		// running using this ServiceAccount. More info:
		// https://kubernetes.io/docs/concepts/configuration/secret
		secrets?: [...#."io.k8s.api.core.v1.ObjectReference"]
		...
	}

	// ServiceAccountList is a list of ServiceAccount objects
	#: "io.k8s.api.core.v1.ServiceAccountList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of ServiceAccounts. More info:
		// https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/
		items!: [...#."io.k8s.api.core.v1.ServiceAccount"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ServiceAccountList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ServiceAccountTokenProjection represents a projected service
	// account token volume. This projection can be used to insert a
	// service account token into the pods runtime filesystem for use
	// against APIs (Kubernetes API Server or otherwise).
	#: "io.k8s.api.core.v1.ServiceAccountTokenProjection": {
		// Audience is the intended audience of the token. A recipient of
		// a token must identify itself with an identifier specified in
		// the audience of the token, and otherwise should reject the
		// token. The audience defaults to the identifier of the
		// apiserver.
		audience?: string

		// ExpirationSeconds is the requested duration of validity of the
		// service account token. As the token approaches expiration, the
		// kubelet volume plugin will proactively rotate the service
		// account token. The kubelet will start trying to rotate the
		// token if the token is older than 80 percent of its time to
		// live or if the token is older than 24 hours.Defaults to 1 hour
		// and must be at least 10 minutes.
		expirationSeconds?: int

		// Path is the path relative to the mount point of the file to
		// project the token into.
		path!: string
		...
	}

	// ServiceList holds a list of services.
	#: "io.k8s.api.core.v1.ServiceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of services
		items!: [...#."io.k8s.api.core.v1.Service"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ServiceList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ServicePort contains information on service's port.
	#: "io.k8s.api.core.v1.ServicePort": {
		// The application protocol for this port. This field follows
		// standard Kubernetes label syntax. Un-prefixed names are
		// reserved for IANA standard service names (as per RFC-6335 and
		// http://www.iana.org/assignments/service-names). Non-standard
		// protocols should use prefixed names such as
		// mycompany.com/my-custom-protocol. Field can be enabled with
		// ServiceAppProtocol feature gate.
		appProtocol?: string

		// The name of this port within the service. This must be a
		// DNS_LABEL. All ports within a ServiceSpec must have unique
		// names. When considering the endpoints for a Service, this must
		// match the 'name' field in the EndpointPort. Optional if only
		// one ServicePort is defined on this service.
		name?: string

		// The port on each node on which this service is exposed when
		// type=NodePort or LoadBalancer. Usually assigned by the system.
		// If specified, it will be allocated to the service if unused or
		// else creation of the service will fail. Default is to
		// auto-allocate a port if the ServiceType of this Service
		// requires one. More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/#type-nodeport
		nodePort?: int

		// The port that will be exposed by this service.
		port!: int

		// The IP protocol for this port. Supports "TCP", "UDP", and
		// "SCTP". Default is TCP.
		protocol?:   string
		targetPort?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// ServiceSpec describes the attributes that a user creates on a
	// service.
	#: "io.k8s.api.core.v1.ServiceSpec": {
		// clusterIP is the IP address of the service and is usually
		// assigned randomly by the master. If an address is specified
		// manually and is not in use by others, it will be allocated to
		// the service; otherwise, creation of the service will fail.
		// This field can not be changed through updates. Valid values
		// are "None", empty string (""), or a valid IP address. "None"
		// can be specified for headless services when proxying is not
		// required. Only applies to types ClusterIP, NodePort, and
		// LoadBalancer. Ignored if type is ExternalName. More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/#virtual-ips-and-service-proxies
		clusterIP?: string

		// externalIPs is a list of IP addresses for which nodes in the
		// cluster will also accept traffic for this service. These IPs
		// are not managed by Kubernetes. The user is responsible for
		// ensuring that traffic arrives at a node with this IP. A common
		// example is external load-balancers that are not part of the
		// Kubernetes system.
		externalIPs?: [...string]

		// externalName is the external reference that kubedns or
		// equivalent will return as a CNAME record for this service. No
		// proxying will be involved. Must be a valid RFC-1123 hostname
		// (https://tools.ietf.org/html/rfc1123) and requires Type to be
		// ExternalName.
		externalName?: string

		// externalTrafficPolicy denotes if this Service desires to route
		// external traffic to node-local or cluster-wide endpoints.
		// "Local" preserves the client source IP and avoids a second hop
		// for LoadBalancer and Nodeport type services, but risks
		// potentially imbalanced traffic spreading. "Cluster" obscures
		// the client source IP and may cause a second hop to another
		// node, but should have good overall load-spreading.
		externalTrafficPolicy?: string

		// healthCheckNodePort specifies the healthcheck nodePort for the
		// service. If not specified, HealthCheckNodePort is created by
		// the service api backend with the allocated nodePort. Will use
		// user-specified nodePort value if specified by the client. Only
		// effects when Type is set to LoadBalancer and
		// ExternalTrafficPolicy is set to Local.
		healthCheckNodePort?: int

		// ipFamily specifies whether this Service has a preference for a
		// particular IP family (e.g. IPv4 vs. IPv6). If a specific IP
		// family is requested, the clusterIP field will be allocated
		// from that family, if it is available in the cluster. If no IP
		// family is requested, the cluster's primary IP family will be
		// used. Other IP fields (loadBalancerIP,
		// loadBalancerSourceRanges, externalIPs) and controllers which
		// allocate external load-balancers should use the same IP
		// family. Endpoints for this Service will be of this family.
		// This field is immutable after creation. Assigning a
		// ServiceIPFamily not available in the cluster (e.g. IPv6 in
		// IPv4 only cluster) is an error condition and will fail during
		// clusterIP assignment.
		ipFamily?: string

		// Only applies to Service Type: LoadBalancer LoadBalancer will
		// get created with the IP specified in this field. This feature
		// depends on whether the underlying cloud-provider supports
		// specifying the loadBalancerIP when a load balancer is created.
		// This field will be ignored if the cloud-provider does not
		// support the feature.
		loadBalancerIP?: string

		// If specified and supported by the platform, this will restrict
		// traffic through the cloud-provider load-balancer will be
		// restricted to the specified client IPs. This field will be
		// ignored if the cloud-provider does not support the feature."
		// More info:
		// https://kubernetes.io/docs/tasks/access-application-cluster/configure-cloud-provider-firewall/
		loadBalancerSourceRanges?: [...string]

		// The list of ports that are exposed by this service. More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/#virtual-ips-and-service-proxies
		ports?: [...#."io.k8s.api.core.v1.ServicePort"]

		// publishNotReadyAddresses, when set to true, indicates that DNS
		// implementations must publish the notReadyAddresses of subsets
		// for the Endpoints associated with the Service. The default
		// value is false. The primary use case for setting this field is
		// to use a StatefulSet's Headless Service to propagate SRV
		// records for its Pods without respect to their readiness for
		// purpose of peer discovery.
		publishNotReadyAddresses?: bool

		// Route service traffic to pods with label keys and values
		// matching this selector. If empty or not present, the service
		// is assumed to have an external process managing its endpoints,
		// which Kubernetes will not modify. Only applies to types
		// ClusterIP, NodePort, and LoadBalancer. Ignored if type is
		// ExternalName. More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/
		selector?: [string]: string

		// Supports "ClientIP" and "None". Used to maintain session
		// affinity. Enable client IP based session affinity. Must be
		// ClientIP or None. Defaults to None. More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/#virtual-ips-and-service-proxies
		sessionAffinity?:       string
		sessionAffinityConfig?: #."io.k8s.api.core.v1.SessionAffinityConfig"

		// topologyKeys is a preference-order list of topology keys which
		// implementations of services should use to preferentially sort
		// endpoints when accessing this Service, it can not be used at
		// the same time as externalTrafficPolicy=Local. Topology keys
		// must be valid label keys and at most 16 keys may be specified.
		// Endpoints are chosen based on the first topology key with
		// available backends. If this field is specified and all entries
		// have no backends that match the topology of the client, the
		// service has no backends for that client and connections should
		// fail. The special value "*" may be used to mean "any
		// topology". This catch-all value, if used, only makes sense as
		// the last value in the list. If this is not specified or empty,
		// no topology constraints will be applied.
		topologyKeys?: [...string]

		// type determines how the Service is exposed. Defaults to
		// ClusterIP. Valid options are ExternalName, ClusterIP,
		// NodePort, and LoadBalancer. "ExternalName" maps to the
		// specified externalName. "ClusterIP" allocates a
		// cluster-internal IP address for load-balancing to endpoints.
		// Endpoints are determined by the selector or if that is not
		// specified, by manual construction of an Endpoints object. If
		// clusterIP is "None", no virtual IP is allocated and the
		// endpoints are published as a set of endpoints rather than a
		// stable IP. "NodePort" builds on ClusterIP and allocates a port
		// on every node which routes to the clusterIP. "LoadBalancer"
		// builds on NodePort and creates an external load-balancer (if
		// supported in the current cloud) which routes to the clusterIP.
		// More info:
		// https://kubernetes.io/docs/concepts/services-networking/service/#publishing-services-service-types
		type?: string
		...
	}

	// ServiceStatus represents the current status of a service.
	#: "io.k8s.api.core.v1.ServiceStatus": {
		loadBalancer?: #."io.k8s.api.core.v1.LoadBalancerStatus"
		...
	}

	// SessionAffinityConfig represents the configurations of session
	// affinity.
	#: "io.k8s.api.core.v1.SessionAffinityConfig": {
		clientIP?: #."io.k8s.api.core.v1.ClientIPConfig"
		...
	}

	// Represents a StorageOS persistent volume resource.
	#: "io.k8s.api.core.v1.StorageOSPersistentVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.ObjectReference"

		// VolumeName is the human-readable name of the StorageOS volume.
		// Volume names are only unique within a namespace.
		volumeName?: string

		// VolumeNamespace specifies the scope of the volume within
		// StorageOS. If no namespace is specified then the Pod's
		// namespace will be used. This allows the Kubernetes name
		// scoping to be mirrored within StorageOS for tighter
		// integration. Set VolumeName to any name to override the
		// default behaviour. Set to "default" if you are not using
		// namespaces within StorageOS. Namespaces that do not pre-exist
		// within StorageOS will be created.
		volumeNamespace?: string
		...
	}

	// Represents a StorageOS persistent volume resource.
	#: "io.k8s.api.core.v1.StorageOSVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// Defaults to false (read/write). ReadOnly here will force the
		// ReadOnly setting in VolumeMounts.
		readOnly?:  bool
		secretRef?: #."io.k8s.api.core.v1.LocalObjectReference"

		// VolumeName is the human-readable name of the StorageOS volume.
		// Volume names are only unique within a namespace.
		volumeName?: string

		// VolumeNamespace specifies the scope of the volume within
		// StorageOS. If no namespace is specified then the Pod's
		// namespace will be used. This allows the Kubernetes name
		// scoping to be mirrored within StorageOS for tighter
		// integration. Set VolumeName to any name to override the
		// default behaviour. Set to "default" if you are not using
		// namespaces within StorageOS. Namespaces that do not pre-exist
		// within StorageOS will be created.
		volumeNamespace?: string
		...
	}

	// Sysctl defines a kernel parameter to be set
	#: "io.k8s.api.core.v1.Sysctl": {
		// Name of a property to set
		name!: string

		// Value of a property to set
		value!: string
		...
	}

	// TCPSocketAction describes an action based on opening a socket
	#: "io.k8s.api.core.v1.TCPSocketAction": {
		// Optional: Host name to connect to, defaults to the pod IP.
		host?: string
		port!: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// The node this Taint is attached to has the "effect" on any pod
	// that does not tolerate the Taint.
	#: "io.k8s.api.core.v1.Taint": {
		// Required. The effect of the taint on pods that do not tolerate
		// the taint. Valid effects are NoSchedule, PreferNoSchedule and
		// NoExecute.
		effect!: string

		// Required. The taint key to be applied to a node.
		key!:       string
		timeAdded?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// The taint value corresponding to the taint key.
		value?: string
		...
	}

	// The pod this Toleration is attached to tolerates any taint that
	// matches the triple <key,value,effect> using the matching
	// operator <operator>.
	#: "io.k8s.api.core.v1.Toleration": {
		// Effect indicates the taint effect to match. Empty means match
		// all taint effects. When specified, allowed values are
		// NoSchedule, PreferNoSchedule and NoExecute.
		effect?: string

		// Key is the taint key that the toleration applies to. Empty
		// means match all taint keys. If the key is empty, operator must
		// be Exists; this combination means to match all values and all
		// keys.
		key?: string

		// Operator represents a key's relationship to the value. Valid
		// operators are Exists and Equal. Defaults to Equal. Exists is
		// equivalent to wildcard for value, so that a pod can tolerate
		// all taints of a particular category.
		operator?: string

		// TolerationSeconds represents the period of time the toleration
		// (which must be of effect NoExecute, otherwise this field is
		// ignored) tolerates the taint. By default, it is not set, which
		// means tolerate the taint forever (do not evict). Zero and
		// negative values will be treated as 0 (evict immediately) by
		// the system.
		tolerationSeconds?: int

		// Value is the taint value the toleration matches to. If the
		// operator is Exists, the value should be empty, otherwise just
		// a regular string.
		value?: string
		...
	}

	// A topology selector requirement is a selector that matches
	// given label. This is an alpha feature and may change in the
	// future.
	#: "io.k8s.api.core.v1.TopologySelectorLabelRequirement": {
		// The label key that the selector applies to.
		key!: string

		// An array of string values. One value must match the label to be
		// selected. Each entry in Values is ORed.
		values!: [...string]
		...
	}

	// A topology selector term represents the result of label
	// queries. A null or empty topology selector term matches no
	// objects. The requirements of them are ANDed. It provides a
	// subset of functionality as NodeSelectorTerm. This is an alpha
	// feature and may change in the future.
	#: "io.k8s.api.core.v1.TopologySelectorTerm": {
		// A list of topology selector requirements by labels.
		matchLabelExpressions?: [...#."io.k8s.api.core.v1.TopologySelectorLabelRequirement"]
		...
	}

	// TopologySpreadConstraint specifies how to spread matching pods
	// among the given topology.
	#: "io.k8s.api.core.v1.TopologySpreadConstraint": {
		labelSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// MaxSkew describes the degree to which pods may be unevenly
		// distributed. It's the maximum permitted difference between the
		// number of matching pods in any two topology domains of a given
		// topology type. For example, in a 3-zone cluster, MaxSkew is
		// set to 1, and pods with the same labelSelector spread as
		// 1/1/0: | zone1 | zone2 | zone3 | | P | P | | - if MaxSkew is
		// 1, incoming pod can only be scheduled to zone3 to become
		// 1/1/1; scheduling it onto zone1(zone2) would make the
		// ActualSkew(2-0) on zone1(zone2) violate MaxSkew(1). - if
		// MaxSkew is 2, incoming pod can be scheduled onto any zone.
		// It's a required field. Default value is 1 and 0 is not
		// allowed.
		maxSkew!: int

		// TopologyKey is the key of node labels. Nodes that have a label
		// with this key and identical values are considered to be in the
		// same topology. We consider each <key, value> as a "bucket",
		// and try to put balanced number of pods into each bucket. It's
		// a required field.
		topologyKey!: string

		// WhenUnsatisfiable indicates how to deal with a pod if it
		// doesn't satisfy the spread constraint. - DoNotSchedule
		// (default) tells the scheduler not to schedule it -
		// ScheduleAnyway tells the scheduler to still schedule it It's
		// considered as "Unsatisfiable" if and only if placing incoming
		// pod on any topology violates "MaxSkew". For example, in a
		// 3-zone cluster, MaxSkew is set to 1, and pods with the same
		// labelSelector spread as 3/1/1: | zone1 | zone2 | zone3 | | P P
		// P | P | P | If WhenUnsatisfiable is set to DoNotSchedule,
		// incoming pod can only be scheduled to zone2(zone3) to become
		// 3/2/1(3/1/2) as ActualSkew(2-1) on zone2(zone3) satisfies
		// MaxSkew(1). In other words, the cluster can still be
		// imbalanced, but scheduler won't make it *more* imbalanced.
		// It's a required field.
		whenUnsatisfiable!: string
		...
	}

	// TypedLocalObjectReference contains enough information to let
	// you locate the typed referenced object inside the same
	// namespace.
	#: "io.k8s.api.core.v1.TypedLocalObjectReference": {
		// APIGroup is the group for the resource being referenced. If
		// APIGroup is not specified, the specified Kind must be in the
		// core API group. For any other third-party types, APIGroup is
		// required.
		apiGroup?: string

		// Kind is the type of resource being referenced
		kind!: string

		// Name is the name of resource being referenced
		name!: string
		...
	}

	// Volume represents a named volume in a pod that may be accessed
	// by any container in the pod.
	#: "io.k8s.api.core.v1.Volume": {
		awsElasticBlockStore?: #."io.k8s.api.core.v1.AWSElasticBlockStoreVolumeSource"
		azureDisk?:            #."io.k8s.api.core.v1.AzureDiskVolumeSource"
		azureFile?:            #."io.k8s.api.core.v1.AzureFileVolumeSource"
		cephfs?:               #."io.k8s.api.core.v1.CephFSVolumeSource"
		cinder?:               #."io.k8s.api.core.v1.CinderVolumeSource"
		configMap?:            #."io.k8s.api.core.v1.ConfigMapVolumeSource"
		csi?:                  #."io.k8s.api.core.v1.CSIVolumeSource"
		downwardAPI?:          #."io.k8s.api.core.v1.DownwardAPIVolumeSource"
		emptyDir?:             #."io.k8s.api.core.v1.EmptyDirVolumeSource"
		fc?:                   #."io.k8s.api.core.v1.FCVolumeSource"
		flexVolume?:           #."io.k8s.api.core.v1.FlexVolumeSource"
		flocker?:              #."io.k8s.api.core.v1.FlockerVolumeSource"
		gcePersistentDisk?:    #."io.k8s.api.core.v1.GCEPersistentDiskVolumeSource"
		gitRepo?:              #."io.k8s.api.core.v1.GitRepoVolumeSource"
		glusterfs?:            #."io.k8s.api.core.v1.GlusterfsVolumeSource"
		hostPath?:             #."io.k8s.api.core.v1.HostPathVolumeSource"
		iscsi?:                #."io.k8s.api.core.v1.ISCSIVolumeSource"

		// Volume's name. Must be a DNS_LABEL and unique within the pod.
		// More info:
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
		name!:                  string
		nfs?:                   #."io.k8s.api.core.v1.NFSVolumeSource"
		persistentVolumeClaim?: #."io.k8s.api.core.v1.PersistentVolumeClaimVolumeSource"
		photonPersistentDisk?:  #."io.k8s.api.core.v1.PhotonPersistentDiskVolumeSource"
		portworxVolume?:        #."io.k8s.api.core.v1.PortworxVolumeSource"
		projected?:             #."io.k8s.api.core.v1.ProjectedVolumeSource"
		quobyte?:               #."io.k8s.api.core.v1.QuobyteVolumeSource"
		rbd?:                   #."io.k8s.api.core.v1.RBDVolumeSource"
		scaleIO?:               #."io.k8s.api.core.v1.ScaleIOVolumeSource"
		secret?:                #."io.k8s.api.core.v1.SecretVolumeSource"
		storageos?:             #."io.k8s.api.core.v1.StorageOSVolumeSource"
		vsphereVolume?:         #."io.k8s.api.core.v1.VsphereVirtualDiskVolumeSource"
		...
	}

	// volumeDevice describes a mapping of a raw block device within a
	// container.
	#: "io.k8s.api.core.v1.VolumeDevice": {
		// devicePath is the path inside of the container that the device
		// will be mapped to.
		devicePath!: string

		// name must match the name of a persistentVolumeClaim in the pod
		name!: string
		...
	}

	// VolumeMount describes a mounting of a Volume within a
	// container.
	#: "io.k8s.api.core.v1.VolumeMount": {
		// Path within the container at which the volume should be
		// mounted. Must not contain ':'.
		mountPath!: string

		// mountPropagation determines how mounts are propagated from the
		// host to container and the other way around. When not set,
		// MountPropagationNone is used. This field is beta in 1.10.
		mountPropagation?: string

		// This must match the Name of a Volume.
		name!: string

		// Mounted read-only if true, read-write otherwise (false or
		// unspecified). Defaults to false.
		readOnly?: bool

		// Path within the volume from which the container's volume should
		// be mounted. Defaults to "" (volume's root).
		subPath?: string

		// Expanded path within the volume from which the container's
		// volume should be mounted. Behaves similarly to SubPath but
		// environment variable references $(VAR_NAME) are expanded using
		// the container's environment. Defaults to "" (volume's root).
		// SubPathExpr and SubPath are mutually exclusive.
		subPathExpr?: string
		...
	}

	// VolumeNodeAffinity defines constraints that limit what nodes
	// this volume can be accessed from.
	#: "io.k8s.api.core.v1.VolumeNodeAffinity": {
		required?: #."io.k8s.api.core.v1.NodeSelector"
		...
	}

	// Projection that may be projected along with other supported
	// volume types
	#: "io.k8s.api.core.v1.VolumeProjection": {
		configMap?:           #."io.k8s.api.core.v1.ConfigMapProjection"
		downwardAPI?:         #."io.k8s.api.core.v1.DownwardAPIProjection"
		secret?:              #."io.k8s.api.core.v1.SecretProjection"
		serviceAccountToken?: #."io.k8s.api.core.v1.ServiceAccountTokenProjection"
		...
	}

	// Represents a vSphere volume resource.
	#: "io.k8s.api.core.v1.VsphereVirtualDiskVolumeSource": {
		// Filesystem type to mount. Must be a filesystem type supported
		// by the host operating system. Ex. "ext4", "xfs", "ntfs".
		// Implicitly inferred to be "ext4" if unspecified.
		fsType?: string

		// Storage Policy Based Management (SPBM) profile ID associated
		// with the StoragePolicyName.
		storagePolicyID?: string

		// Storage Policy Based Management (SPBM) profile name.
		storagePolicyName?: string

		// Path that identifies vSphere volume vmdk
		volumePath!: string
		...
	}

	// The weights of all of the matched WeightedPodAffinityTerm
	// fields are added per-node to find the most preferred node(s)
	#: "io.k8s.api.core.v1.WeightedPodAffinityTerm": {
		podAffinityTerm!: #."io.k8s.api.core.v1.PodAffinityTerm"

		// weight associated with matching the corresponding
		// podAffinityTerm, in the range 1-100.
		weight!: int
		...
	}

	// WindowsSecurityContextOptions contain Windows-specific options
	// and credentials.
	#: "io.k8s.api.core.v1.WindowsSecurityContextOptions": {
		// GMSACredentialSpec is where the GMSA admission webhook
		// (https://github.com/kubernetes-sigs/windows-gmsa) inlines the
		// contents of the GMSA credential spec named by the
		// GMSACredentialSpecName field.
		gmsaCredentialSpec?: string

		// GMSACredentialSpecName is the name of the GMSA credential spec
		// to use.
		gmsaCredentialSpecName?: string

		// The UserName in Windows to run the entrypoint of the container
		// process. Defaults to the user specified in image metadata if
		// unspecified. May also be set in PodSecurityContext. If set in
		// both SecurityContext and PodSecurityContext, the value
		// specified in SecurityContext takes precedence.
		runAsUserName?: string
		...
	}

	// Endpoint represents a single logical "backend" implementing a
	// service.
	#: "io.k8s.api.discovery.v1beta1.Endpoint": {
		// addresses of this endpoint. The contents of this field are
		// interpreted according to the corresponding EndpointSlice
		// addressType field. Consumers must handle different types of
		// addresses in the context of their own capabilities. This must
		// contain at least one address but no more than 100.
		addresses!: [...string]
		conditions?: #."io.k8s.api.discovery.v1beta1.EndpointConditions"

		// hostname of this endpoint. This field may be used by consumers
		// of endpoints to distinguish endpoints from each other (e.g. in
		// DNS names). Multiple endpoints which use the same hostname
		// should be considered fungible (e.g. multiple A values in DNS).
		// Must pass DNS Label (RFC 1123) validation.
		hostname?:  string
		targetRef?: #."io.k8s.api.core.v1.ObjectReference"

		// topology contains arbitrary topology information associated
		// with the endpoint. These key/value pairs must conform with the
		// label format.
		// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
		// Topology may include a maximum of 16 key/value pairs. This
		// includes, but is not limited to the following well known keys:
		// * kubernetes.io/hostname: the value indicates the hostname of
		// the node
		// where the endpoint is located. This should match the
		// corresponding
		// node label.
		// * topology.kubernetes.io/zone: the value indicates the zone
		// where the
		// endpoint is located. This should match the corresponding node
		// label.
		// * topology.kubernetes.io/region: the value indicates the region
		// where the
		// endpoint is located. This should match the corresponding node
		// label.
		topology?: [string]: string
		...
	}

	// EndpointConditions represents the current condition of an
	// endpoint.
	#: "io.k8s.api.discovery.v1beta1.EndpointConditions": {
		// ready indicates that this endpoint is prepared to receive
		// traffic, according to whatever system is managing the
		// endpoint. A nil value indicates an unknown state. In most
		// cases consumers should interpret this unknown state as ready.
		ready?: bool
		...
	}

	// EndpointPort represents a Port used by an EndpointSlice
	#: "io.k8s.api.discovery.v1beta1.EndpointPort": {
		// The application protocol for this port. This field follows
		// standard Kubernetes label syntax. Un-prefixed names are
		// reserved for IANA standard service names (as per RFC-6335 and
		// http://www.iana.org/assignments/service-names). Non-standard
		// protocols should use prefixed names such as
		// mycompany.com/my-custom-protocol.
		appProtocol?: string

		// The name of this port. All ports in an EndpointSlice must have
		// a unique name. If the EndpointSlice is derived from a
		// Kubernetes service, this corresponds to the
		// Service.ports[].name. Name must either be an empty string or
		// pass DNS_LABEL validation: * must be no more than 63
		// characters long. * must consist of lower case alphanumeric
		// characters or '-'. * must start and end with an alphanumeric
		// character. Default is empty string.
		name?: string

		// The port number of the endpoint. If this is not specified,
		// ports are not restricted and must be interpreted in the
		// context of the specific consumer.
		port?: int

		// The IP protocol for this port. Must be UDP, TCP, or SCTP.
		// Default is TCP.
		protocol?: string
		...
	}

	// EndpointSlice represents a subset of the endpoints that
	// implement a service. For a given service there may be multiple
	// EndpointSlice objects, selected by labels, which must be
	// joined to produce the full set of endpoints.
	#: "io.k8s.api.discovery.v1beta1.EndpointSlice": {
		// addressType specifies the type of address carried by this
		// EndpointSlice. All addresses in this slice must be the same
		// type. This field is immutable after creation. The following
		// address types are currently supported: * IPv4: Represents an
		// IPv4 Address. * IPv6: Represents an IPv6 Address. * FQDN:
		// Represents a Fully Qualified Domain Name.
		addressType!: string

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// endpoints is a list of unique endpoints in this slice. Each
		// slice may include a maximum of 1000 endpoints.
		endpoints!: [...#."io.k8s.api.discovery.v1beta1.Endpoint"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "EndpointSlice"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// ports specifies the list of network ports exposed by each
		// endpoint in this slice. Each port must have a unique name.
		// When ports is empty, it indicates that there are no defined
		// ports. When a port is defined with a nil port value, it
		// indicates "all ports". Each slice may include a maximum of 100
		// ports.
		ports?: [...#."io.k8s.api.discovery.v1beta1.EndpointPort"]
		...
	}

	// EndpointSliceList represents a list of endpoint slices
	#: "io.k8s.api.discovery.v1beta1.EndpointSliceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// List of endpoint slices
		items!: [...#."io.k8s.api.discovery.v1beta1.EndpointSlice"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "EndpointSliceList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// Event is a report of an event somewhere in the cluster. It
	// generally denotes some state change in the system.
	#: "io.k8s.api.events.v1beta1.Event": {
		// What action was taken/failed regarding to the regarding object.
		action?: string

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Deprecated field assuring backward compatibility with core.v1
		// Event type
		deprecatedCount?:          int
		deprecatedFirstTimestamp?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		deprecatedLastTimestamp?:  #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		deprecatedSource?:         #."io.k8s.api.core.v1.EventSource"
		eventTime!:                #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Event"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Optional. A human-readable description of the status of this
		// operation. Maximal length of the note is 1kB, but libraries
		// should be prepared to handle values up to 64kB.
		note?: string

		// Why the action was taken.
		reason?:    string
		regarding?: #."io.k8s.api.core.v1.ObjectReference"
		related?:   #."io.k8s.api.core.v1.ObjectReference"

		// Name of the controller that emitted this Event, e.g.
		// `kubernetes.io/kubelet`.
		reportingController?: string

		// ID of the controller instance, e.g. `kubelet-xyzf`.
		reportingInstance?: string
		series?:            #."io.k8s.api.events.v1beta1.EventSeries"

		// Type of this event (Normal, Warning), new types could be added
		// in the future.
		type?: string
		...
	}

	// EventList is a list of Event objects.
	#: "io.k8s.api.events.v1beta1.EventList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.events.v1beta1.Event"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "EventList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// EventSeries contain information on series of events, i.e. thing
	// that was/is happening continuously for some time.
	#: "io.k8s.api.events.v1beta1.EventSeries": {
		// Number of occurrences in this series up to the last heartbeat
		// time
		count!:            int
		lastObservedTime!: #."io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime"

		// Information whether this series is ongoing or finished.
		// Deprecated. Planned removal for 1.18
		state!: string
		...
	}

	// HTTPIngressPath associates a path with a backend. Incoming urls
	// matching the path are forwarded to the backend.
	#: "io.k8s.api.extensions.v1beta1.HTTPIngressPath": {
		backend!: #."io.k8s.api.extensions.v1beta1.IngressBackend"

		// Path is matched against the path of an incoming request.
		// Currently it can contain characters disallowed from the
		// conventional "path" part of a URL as defined by RFC 3986.
		// Paths must begin with a '/'. When unspecified, all paths from
		// incoming requests are matched.
		path?: string

		// PathType determines the interpretation of the Path matching.
		// PathType can be one of the following values: * Exact: Matches
		// the URL path exactly. * Prefix: Matches based on a URL path
		// prefix split by '/'. Matching is
		// done on a path element by element basis. A path element refers
		// is the
		// list of labels in the path split by the '/' separator. A
		// request is a
		// match for path p if every p is an element-wise prefix of p of
		// the
		// request path. Note that if the last element of the path is a
		// substring
		// of the last element in request path, it is not a match (e.g.
		// /foo/bar
		// matches /foo/bar/baz, but does not match /foo/barbaz).
		// * ImplementationSpecific: Interpretation of the Path matching
		// is up to
		// the IngressClass. Implementations can treat this as a separate
		// PathType
		// or treat it identically to Prefix or Exact path types.
		// Implementations are required to support all path types.
		// Defaults to ImplementationSpecific.
		pathType?: string
		...
	}

	// HTTPIngressRuleValue is a list of http selectors pointing to
	// backends. In the example: http://<host>/<path>?<searchpart> ->
	// backend where where parts of the url correspond to RFC 3986,
	// this resource will be used to match against everything after
	// the last '/' and before the first '?' or '#'.
	#: "io.k8s.api.extensions.v1beta1.HTTPIngressRuleValue": {
		// A collection of paths that map requests to backends.
		paths!: [...#."io.k8s.api.extensions.v1beta1.HTTPIngressPath"]
		...
	}

	// Ingress is a collection of rules that allow inbound connections
	// to reach the endpoints defined by a backend. An Ingress can be
	// configured to give services externally-reachable urls, load
	// balance traffic, terminate SSL, offer name based virtual
	// hosting etc. DEPRECATED - This group version of Ingress is
	// deprecated by networking.k8s.io/v1beta1 Ingress. See the
	// release notes for more information.
	#: "io.k8s.api.extensions.v1beta1.Ingress": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Ingress"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.extensions.v1beta1.IngressSpec"
		status?:   #."io.k8s.api.extensions.v1beta1.IngressStatus"
		...
	}

	// IngressBackend describes all endpoints for a given service and
	// port.
	#: "io.k8s.api.extensions.v1beta1.IngressBackend": {
		resource?: #."io.k8s.api.core.v1.TypedLocalObjectReference"

		// Specifies the name of the referenced service.
		serviceName?: string
		servicePort?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// IngressList is a collection of Ingress.
	#: "io.k8s.api.extensions.v1beta1.IngressList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of Ingress.
		items!: [...#."io.k8s.api.extensions.v1beta1.Ingress"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "IngressList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// IngressRule represents the rules mapping the paths under a
	// specified host to the related backend services. Incoming
	// requests are first evaluated for a host match, then routed to
	// the backend associated with the matching IngressRuleValue.
	#: "io.k8s.api.extensions.v1beta1.IngressRule": {
		// Host is the fully qualified domain name of a network host, as
		// defined by RFC 3986. Note the following deviations from the
		// "host" part of the URI as defined in RFC 3986: 1. IPs are not
		// allowed. Currently an IngressRuleValue can only apply to
		// the IP in the Spec of the parent Ingress.
		// 2. The `:` delimiter is not respected because ports are not
		// allowed.
		// Currently the port of an Ingress is implicitly :80 for http and
		// :443 for https.
		// Both these may change in the future. Incoming requests are
		// matched against the host before the IngressRuleValue. If the
		// host is unspecified, the Ingress routes all traffic based on
		// the specified IngressRuleValue.
		//
		// Host can be "precise" which is a domain name without the
		// terminating dot of a network host (e.g. "foo.bar.com") or
		// "wildcard", which is a domain name prefixed with a single
		// wildcard label (e.g. "*.foo.com"). The wildcard character '*'
		// must appear by itself as the first DNS label and matches only
		// a single label. You cannot have a wildcard label by itself
		// (e.g. Host == "*"). Requests will be matched against the Host
		// field in the following way: 1. If Host is precise, the request
		// matches this rule if the http host header is equal to Host. 2.
		// If Host is a wildcard, then the request matches this rule if
		// the http host header is to equal to the suffix (removing the
		// first label) of the wildcard rule.
		host?: string
		http?: #."io.k8s.api.extensions.v1beta1.HTTPIngressRuleValue"
		...
	}

	// IngressSpec describes the Ingress the user wishes to exist.
	#: "io.k8s.api.extensions.v1beta1.IngressSpec": {
		backend?: #."io.k8s.api.extensions.v1beta1.IngressBackend"

		// IngressClassName is the name of the IngressClass cluster
		// resource. The associated IngressClass defines which controller
		// will implement the resource. This replaces the deprecated
		// `kubernetes.io/ingress.class` annotation. For backwards
		// compatibility, when that annotation is set, it must be given
		// precedence over this field. The controller may emit a warning
		// if the field and annotation have different values.
		// Implementations of this API should ignore Ingresses without a
		// class specified. An IngressClass resource may be marked as
		// default, which can be used to set a default value for this
		// field. For more information, refer to the IngressClass
		// documentation.
		ingressClassName?: string

		// A list of host rules used to configure the Ingress. If
		// unspecified, or no rule matches, all traffic is sent to the
		// default backend.
		rules?: [...#."io.k8s.api.extensions.v1beta1.IngressRule"]

		// TLS configuration. Currently the Ingress only supports a single
		// TLS port, 443. If multiple members of this list specify
		// different hosts, they will be multiplexed on the same port
		// according to the hostname specified through the SNI TLS
		// extension, if the ingress controller fulfilling the ingress
		// supports SNI.
		tls?: [...#."io.k8s.api.extensions.v1beta1.IngressTLS"]
		...
	}

	// IngressStatus describe the current state of the Ingress.
	#: "io.k8s.api.extensions.v1beta1.IngressStatus": {
		loadBalancer?: #."io.k8s.api.core.v1.LoadBalancerStatus"
		...
	}

	// IngressTLS describes the transport layer security associated
	// with an Ingress.
	#: "io.k8s.api.extensions.v1beta1.IngressTLS": {
		// Hosts are a list of hosts included in the TLS certificate. The
		// values in this list must match the name/s used in the
		// tlsSecret. Defaults to the wildcard host setting for the
		// loadbalancer controller fulfilling this Ingress, if left
		// unspecified.
		hosts?: [...string]

		// SecretName is the name of the secret used to terminate SSL
		// traffic on 443. Field is left optional to allow SSL routing
		// based on SNI hostname alone. If the SNI host in a listener
		// conflicts with the "Host" header field used by an IngressRule,
		// the SNI host is used for termination and value of the Host
		// header is used for routing.
		secretName?: string
		...
	}

	// FlowDistinguisherMethod specifies the method of a flow
	// distinguisher.
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowDistinguisherMethod": {
		// `type` is the type of flow distinguisher method The supported
		// types are "ByUser" and "ByNamespace". Required.
		type!: string
		...
	}

	// FlowSchema defines the schema of a group of flows. Note that a
	// flow is made up of a set of inbound API requests with similar
	// attributes and is identified by a pair of strings: the name of
	// the FlowSchema and a "flow distinguisher".
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowSchema": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "FlowSchema"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.flowcontrol.v1alpha1.FlowSchemaSpec"
		status?:   #."io.k8s.api.flowcontrol.v1alpha1.FlowSchemaStatus"
		...
	}

	// FlowSchemaCondition describes conditions for a FlowSchema.
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowSchemaCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// `message` is a human-readable message indicating details about
		// last transition.
		message?: string

		// `reason` is a unique, one-word, CamelCase reason for the
		// condition's last transition.
		reason?: string

		// `status` is the status of the condition. Can be True, False,
		// Unknown. Required.
		status?: string

		// `type` is the type of the condition. Required.
		type?: string
		...
	}

	// FlowSchemaList is a list of FlowSchema objects.
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowSchemaList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// `items` is a list of FlowSchemas.
		items!: [...#."io.k8s.api.flowcontrol.v1alpha1.FlowSchema"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "FlowSchemaList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// FlowSchemaSpec describes how the FlowSchema's specification
	// looks like.
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowSchemaSpec": {
		distinguisherMethod?: #."io.k8s.api.flowcontrol.v1alpha1.FlowDistinguisherMethod"

		// `matchingPrecedence` is used to choose among the FlowSchemas
		// that match a given request. The chosen FlowSchema is among
		// those with the numerically lowest (which we take to be
		// logically highest) MatchingPrecedence. Each MatchingPrecedence
		// value must be ranged in [1,10000]. Note that if the precedence
		// is not specified, it will be set to 1000 as default.
		matchingPrecedence?:         int
		priorityLevelConfiguration!: #."io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationReference"

		// `rules` describes which requests will match this flow schema.
		// This FlowSchema matches a request if and only if at least one
		// member of rules matches the request. if it is an empty slice,
		// there will be no requests matching the FlowSchema.
		rules?: [...#."io.k8s.api.flowcontrol.v1alpha1.PolicyRulesWithSubjects"]
		...
	}

	// FlowSchemaStatus represents the current state of a FlowSchema.
	#: "io.k8s.api.flowcontrol.v1alpha1.FlowSchemaStatus": {
		// `conditions` is a list of the current states of FlowSchema.
		conditions?: [...#."io.k8s.api.flowcontrol.v1alpha1.FlowSchemaCondition"]
		...
	}

	// GroupSubject holds detailed information for group-kind subject.
	#: "io.k8s.api.flowcontrol.v1alpha1.GroupSubject": {
		// name is the user group that matches, or "*" to match all user
		// groups. See
		// https://github.com/kubernetes/apiserver/blob/master/pkg/authentication/user/user.go
		// for some well-known group names. Required.
		name!: string
		...
	}

	// LimitResponse defines how to handle requests that can not be
	// executed right now.
	#: "io.k8s.api.flowcontrol.v1alpha1.LimitResponse": {
		queuing?: #."io.k8s.api.flowcontrol.v1alpha1.QueuingConfiguration"

		// `type` is "Queue" or "Reject". "Queue" means that requests that
		// can not be executed upon arrival are held in a queue until
		// they can be executed or a queuing limit is reached. "Reject"
		// means that requests that can not be executed upon arrival are
		// rejected. Required.
		type!: string
		...
	}

	// LimitedPriorityLevelConfiguration specifies how to handle
	// requests that are subject to limits. It addresses two issues:
	// * How are requests for this priority level limited?
	// * What should be done with requests that exceed the limit?
	#: "io.k8s.api.flowcontrol.v1alpha1.LimitedPriorityLevelConfiguration": {
		// `assuredConcurrencyShares` (ACS) configures the execution
		// limit, which is a limit on the number of requests of this
		// priority level that may be executing at a given time. ACS must
		// be a positive number. The server's concurrency limit (SCL) is
		// divided among the concurrency-controlled priority levels in
		// proportion to their assured concurrency shares. This produces
		// the assured concurrency value (ACV) --- the number of requests
		// that may be executing at a time --- for each such priority
		// level:
		//
		// ACV(l) = ceil( SCL * ACS(l) / ( sum[priority levels k] ACS(k) )
		// )
		//
		// bigger numbers of ACS mean more reserved concurrent requests
		// (at the expense of every other PL). This field has a default
		// value of 30.
		assuredConcurrencyShares?: int
		limitResponse?:            #."io.k8s.api.flowcontrol.v1alpha1.LimitResponse"
		...
	}

	// NonResourcePolicyRule is a predicate that matches non-resource
	// requests according to their verb and the target non-resource
	// URL. A NonResourcePolicyRule matches a request if and only if
	// both (a) at least one member of verbs matches the request and
	// (b) at least one member of nonResourceURLs matches the
	// request.
	#: "io.k8s.api.flowcontrol.v1alpha1.NonResourcePolicyRule": {
		// `nonResourceURLs` is a set of url prefixes that a user should
		// have access to and may not be empty. For example:
		// - "/healthz" is legal
		// - "/hea*" is illegal
		// - "/hea" is legal but matches nothing
		// - "/hea/*" also matches nothing
		// - "/healthz/*" matches all per-component health checks.
		// "*" matches all non-resource urls. if it is present, it must be
		// the only entry. Required.
		nonResourceURLs!: [...string]

		// `verbs` is a list of matching verbs and may not be empty. "*"
		// matches all verbs. If it is present, it must be the only
		// entry. Required.
		verbs!: [...string]
		...
	}

	// PolicyRulesWithSubjects prescribes a test that applies to a
	// request to an apiserver. The test considers the subject making
	// the request, the verb being requested, and the resource to be
	// acted upon. This PolicyRulesWithSubjects matches a request if
	// and only if both (a) at least one member of subjects matches
	// the request and (b) at least one member of resourceRules or
	// nonResourceRules matches the request.
	#: "io.k8s.api.flowcontrol.v1alpha1.PolicyRulesWithSubjects": {
		// `nonResourceRules` is a list of NonResourcePolicyRules that
		// identify matching requests according to their verb and the
		// target non-resource URL.
		nonResourceRules?: [...#."io.k8s.api.flowcontrol.v1alpha1.NonResourcePolicyRule"]

		// `resourceRules` is a slice of ResourcePolicyRules that identify
		// matching requests according to their verb and the target
		// resource. At least one of `resourceRules` and
		// `nonResourceRules` has to be non-empty.
		resourceRules?: [...#."io.k8s.api.flowcontrol.v1alpha1.ResourcePolicyRule"]

		// subjects is the list of normal user, serviceaccount, or group
		// that this rule cares about. There must be at least one member
		// in this slice. A slice that includes both the
		// system:authenticated and system:unauthenticated user groups
		// matches every request. Required.
		subjects!: [...#."io.k8s.api.flowcontrol.v1alpha1.Subject"]
		...
	}

	// PriorityLevelConfiguration represents the configuration of a
	// priority level.
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfiguration": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityLevelConfiguration"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationSpec"
		status?:   #."io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationStatus"
		...
	}

	// PriorityLevelConfigurationCondition defines the condition of
	// priority level.
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// `message` is a human-readable message indicating details about
		// last transition.
		message?: string

		// `reason` is a unique, one-word, CamelCase reason for the
		// condition's last transition.
		reason?: string

		// `status` is the status of the condition. Can be True, False,
		// Unknown. Required.
		status?: string

		// `type` is the type of the condition. Required.
		type?: string
		...
	}

	// PriorityLevelConfigurationList is a list of
	// PriorityLevelConfiguration objects.
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// `items` is a list of request-priorities.
		items!: [...#."io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfiguration"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityLevelConfigurationList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PriorityLevelConfigurationReference contains information that
	// points to the "request-priority" being used.
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationReference": {
		// `name` is the name of the priority level configuration being
		// referenced Required.
		name!: string
		...
	}

	// PriorityLevelConfigurationSpec specifies the configuration of a
	// priority level.
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationSpec": {
		limited?: #."io.k8s.api.flowcontrol.v1alpha1.LimitedPriorityLevelConfiguration"

		// `type` indicates whether this priority level is subject to
		// limitation on request execution. A value of `"Exempt"` means
		// that requests of this priority level are not subject to a
		// limit (and thus are never queued) and do not detract from the
		// capacity made available to other priority levels. A value of
		// `"Limited"` means that (a) requests of this priority level
		// _are_ subject to limits and (b) some of the server's limited
		// capacity is made available exclusively to this priority level.
		// Required.
		type!: string
		...
	}

	// PriorityLevelConfigurationStatus represents the current state
	// of a "request-priority".
	#: "io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationStatus": {
		// `conditions` is the current state of "request-priority".
		conditions?: [...#."io.k8s.api.flowcontrol.v1alpha1.PriorityLevelConfigurationCondition"]
		...
	}

	// QueuingConfiguration holds the configuration parameters for
	// queuing
	#: "io.k8s.api.flowcontrol.v1alpha1.QueuingConfiguration": {
		// `handSize` is a small positive number that configures the
		// shuffle sharding of requests into queues. When enqueuing a
		// request at this priority level the request's flow identifier
		// (a string pair) is hashed and the hash value is used to
		// shuffle the list of queues and deal a hand of the size
		// specified here. The request is put into one of the shortest
		// queues in that hand. `handSize` must be no larger than
		// `queues`, and should be significantly smaller (so that a few
		// heavy flows do not saturate most of the queues). See the
		// user-facing documentation for more extensive guidance on
		// setting this field. This field has a default value of 8.
		handSize?: int

		// `queueLengthLimit` is the maximum number of requests allowed to
		// be waiting in a given queue of this priority level at a time;
		// excess requests are rejected. This value must be positive. If
		// not specified, it will be defaulted to 50.
		queueLengthLimit?: int

		// `queues` is the number of queues for this priority level. The
		// queues exist independently at each apiserver. The value must
		// be positive. Setting it to 1 effectively precludes
		// shufflesharding and thus makes the distinguisher method of
		// associated flow schemas irrelevant. This field has a default
		// value of 64.
		queues?: int
		...
	}

	// ResourcePolicyRule is a predicate that matches some resource
	// requests, testing the request's verb and the target resource.
	// A ResourcePolicyRule matches a resource request if and only
	// if: (a) at least one member of verbs matches the request, (b)
	// at least one member of apiGroups matches the request, (c) at
	// least one member of resources matches the request, and (d)
	// least one member of namespaces matches the request.
	#: "io.k8s.api.flowcontrol.v1alpha1.ResourcePolicyRule": {
		// `apiGroups` is a list of matching API groups and may not be
		// empty. "*" matches all API groups and, if present, must be the
		// only entry. Required.
		apiGroups!: [...string]

		// `clusterScope` indicates whether to match requests that do not
		// specify a namespace (which happens either because the resource
		// is not namespaced or the request targets all namespaces). If
		// this field is omitted or false then the `namespaces` field
		// must contain a non-empty list.
		clusterScope?: bool

		// `namespaces` is a list of target namespaces that restricts
		// matches. A request that specifies a target namespace matches
		// only if either (a) this list contains that target namespace or
		// (b) this list contains "*". Note that "*" matches any
		// specified namespace but does not match a request that _does
		// not specify_ a namespace (see the `clusterScope` field for
		// that). This list may be empty, but only if `clusterScope` is
		// true.
		namespaces?: [...string]

		// `resources` is a list of matching resources (i.e., lowercase
		// and plural) with, if desired, subresource. For example, [
		// "services", "nodes/status" ]. This list may not be empty. "*"
		// matches all resources and, if present, must be the only entry.
		// Required.
		resources!: [...string]

		// `verbs` is a list of matching verbs and may not be empty. "*"
		// matches all verbs and, if present, must be the only entry.
		// Required.
		verbs!: [...string]
		...
	}

	// ServiceAccountSubject holds detailed information for
	// service-account-kind subject.
	#: "io.k8s.api.flowcontrol.v1alpha1.ServiceAccountSubject": {
		// `name` is the name of matching ServiceAccount objects, or "*"
		// to match regardless of name. Required.
		name!: string

		// `namespace` is the namespace of matching ServiceAccount
		// objects. Required.
		namespace!: string
		...
	}

	// Subject matches the originator of a request, as identified by
	// the request authentication system. There are three ways of
	// matching an originator; by user, group, or service account.
	#: "io.k8s.api.flowcontrol.v1alpha1.Subject": {
		group?: #."io.k8s.api.flowcontrol.v1alpha1.GroupSubject"

		// Required
		kind!:           string
		serviceAccount?: #."io.k8s.api.flowcontrol.v1alpha1.ServiceAccountSubject"
		user?:           #."io.k8s.api.flowcontrol.v1alpha1.UserSubject"
		...
	}

	// UserSubject holds detailed information for user-kind subject.
	#: "io.k8s.api.flowcontrol.v1alpha1.UserSubject": {
		// `name` is the username that matches, or "*" to match all
		// usernames. Required.
		name!: string
		...
	}

	// IPBlock describes a particular CIDR (Ex.
	// "192.168.1.1/24","2001:db9::/64") that is allowed to the pods
	// matched by a NetworkPolicySpec's podSelector. The except entry
	// describes CIDRs that should not be included within this rule.
	#: "io.k8s.api.networking.v1.IPBlock": {
		// CIDR is a string representing the IP Block Valid examples are
		// "192.168.1.1/24" or "2001:db9::/64"
		cidr!: string

		// Except is a slice of CIDRs that should not be included within
		// an IP Block Valid examples are "192.168.1.1/24" or
		// "2001:db9::/64" Except values will be rejected if they are
		// outside the CIDR range
		except?: [...string]
		...
	}

	// NetworkPolicy describes what network traffic is allowed for a
	// set of Pods
	#: "io.k8s.api.networking.v1.NetworkPolicy": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "NetworkPolicy"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.networking.v1.NetworkPolicySpec"
		...
	}

	// NetworkPolicyEgressRule describes a particular set of traffic
	// that is allowed out of pods matched by a NetworkPolicySpec's
	// podSelector. The traffic must match both ports and to. This
	// type is beta-level in 1.8
	#: "io.k8s.api.networking.v1.NetworkPolicyEgressRule": {
		// List of destination ports for outgoing traffic. Each item in
		// this list is combined using a logical OR. If this field is
		// empty or missing, this rule matches all ports (traffic not
		// restricted by port). If this field is present and contains at
		// least one item, then this rule allows traffic only if the
		// traffic matches at least one port in the list.
		ports?: [...#."io.k8s.api.networking.v1.NetworkPolicyPort"]

		// List of destinations for outgoing traffic of pods selected for
		// this rule. Items in this list are combined using a logical OR
		// operation. If this field is empty or missing, this rule
		// matches all destinations (traffic not restricted by
		// destination). If this field is present and contains at least
		// one item, this rule allows traffic only if the traffic matches
		// at least one item in the to list.
		to?: [...#."io.k8s.api.networking.v1.NetworkPolicyPeer"]
		...
	}

	// NetworkPolicyIngressRule describes a particular set of traffic
	// that is allowed to the pods matched by a NetworkPolicySpec's
	// podSelector. The traffic must match both ports and from.
	#: "io.k8s.api.networking.v1.NetworkPolicyIngressRule": {
		// List of sources which should be able to access the pods
		// selected for this rule. Items in this list are combined using
		// a logical OR operation. If this field is empty or missing,
		// this rule matches all sources (traffic not restricted by
		// source). If this field is present and contains at least one
		// item, this rule allows traffic only if the traffic matches at
		// least one item in the from list.
		from?: [...#."io.k8s.api.networking.v1.NetworkPolicyPeer"]

		// List of ports which should be made accessible on the pods
		// selected for this rule. Each item in this list is combined
		// using a logical OR. If this field is empty or missing, this
		// rule matches all ports (traffic not restricted by port). If
		// this field is present and contains at least one item, then
		// this rule allows traffic only if the traffic matches at least
		// one port in the list.
		ports?: [...#."io.k8s.api.networking.v1.NetworkPolicyPort"]
		...
	}

	// NetworkPolicyList is a list of NetworkPolicy objects.
	#: "io.k8s.api.networking.v1.NetworkPolicyList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.networking.v1.NetworkPolicy"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "NetworkPolicyList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// NetworkPolicyPeer describes a peer to allow traffic to/from.
	// Only certain combinations of fields are allowed
	#: "io.k8s.api.networking.v1.NetworkPolicyPeer": {
		ipBlock?:           #."io.k8s.api.networking.v1.IPBlock"
		namespaceSelector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		podSelector?:       #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		...
	}

	// NetworkPolicyPort describes a port to allow traffic on
	#: "io.k8s.api.networking.v1.NetworkPolicyPort": {
		port?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"

		// The protocol (TCP, UDP, or SCTP) which traffic must match. If
		// not specified, this field defaults to TCP.
		protocol?: string
		...
	}

	// NetworkPolicySpec provides the specification of a NetworkPolicy
	#: "io.k8s.api.networking.v1.NetworkPolicySpec": {
		// List of egress rules to be applied to the selected pods.
		// Outgoing traffic is allowed if there are no NetworkPolicies
		// selecting the pod (and cluster policy otherwise allows the
		// traffic), OR if the traffic matches at least one egress rule
		// across all of the NetworkPolicy objects whose podSelector
		// matches the pod. If this field is empty then this
		// NetworkPolicy limits all outgoing traffic (and serves solely
		// to ensure that the pods it selects are isolated by default).
		// This field is beta-level in 1.8
		egress?: [...#."io.k8s.api.networking.v1.NetworkPolicyEgressRule"]

		// List of ingress rules to be applied to the selected pods.
		// Traffic is allowed to a pod if there are no NetworkPolicies
		// selecting the pod (and cluster policy otherwise allows the
		// traffic), OR if the traffic source is the pod's local node, OR
		// if the traffic matches at least one ingress rule across all of
		// the NetworkPolicy objects whose podSelector matches the pod.
		// If this field is empty then this NetworkPolicy does not allow
		// any traffic (and serves solely to ensure that the pods it
		// selects are isolated by default)
		ingress?: [...#."io.k8s.api.networking.v1.NetworkPolicyIngressRule"]
		podSelector!: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// List of rule types that the NetworkPolicy relates to. Valid
		// options are "Ingress", "Egress", or "Ingress,Egress". If this
		// field is not specified, it will default based on the existence
		// of Ingress or Egress rules; policies that contain an Egress
		// section are assumed to affect Egress, and all policies
		// (whether or not they contain an Ingress section) are assumed
		// to affect Ingress. If you want to write an egress-only policy,
		// you must explicitly specify policyTypes [ "Egress" ].
		// Likewise, if you want to write a policy that specifies that no
		// egress is allowed, you must specify a policyTypes value that
		// include "Egress" (since such a policy would not include an
		// Egress section and would otherwise default to just [ "Ingress"
		// ]). This field is beta-level in 1.8
		policyTypes?: [...string]
		...
	}

	// HTTPIngressPath associates a path with a backend. Incoming urls
	// matching the path are forwarded to the backend.
	#: "io.k8s.api.networking.v1beta1.HTTPIngressPath": {
		backend!: #."io.k8s.api.networking.v1beta1.IngressBackend"

		// Path is matched against the path of an incoming request.
		// Currently it can contain characters disallowed from the
		// conventional "path" part of a URL as defined by RFC 3986.
		// Paths must begin with a '/'. When unspecified, all paths from
		// incoming requests are matched.
		path?: string

		// PathType determines the interpretation of the Path matching.
		// PathType can be one of the following values: * Exact: Matches
		// the URL path exactly. * Prefix: Matches based on a URL path
		// prefix split by '/'. Matching is
		// done on a path element by element basis. A path element refers
		// is the
		// list of labels in the path split by the '/' separator. A
		// request is a
		// match for path p if every p is an element-wise prefix of p of
		// the
		// request path. Note that if the last element of the path is a
		// substring
		// of the last element in request path, it is not a match (e.g.
		// /foo/bar
		// matches /foo/bar/baz, but does not match /foo/barbaz).
		// * ImplementationSpecific: Interpretation of the Path matching
		// is up to
		// the IngressClass. Implementations can treat this as a separate
		// PathType
		// or treat it identically to Prefix or Exact path types.
		// Implementations are required to support all path types.
		// Defaults to ImplementationSpecific.
		pathType?: string
		...
	}

	// HTTPIngressRuleValue is a list of http selectors pointing to
	// backends. In the example: http://<host>/<path>?<searchpart> ->
	// backend where where parts of the url correspond to RFC 3986,
	// this resource will be used to match against everything after
	// the last '/' and before the first '?' or '#'.
	#: "io.k8s.api.networking.v1beta1.HTTPIngressRuleValue": {
		// A collection of paths that map requests to backends.
		paths!: [...#."io.k8s.api.networking.v1beta1.HTTPIngressPath"]
		...
	}

	// Ingress is a collection of rules that allow inbound connections
	// to reach the endpoints defined by a backend. An Ingress can be
	// configured to give services externally-reachable urls, load
	// balance traffic, terminate SSL, offer name based virtual
	// hosting etc.
	#: "io.k8s.api.networking.v1beta1.Ingress": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Ingress"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.networking.v1beta1.IngressSpec"
		status?:   #."io.k8s.api.networking.v1beta1.IngressStatus"
		...
	}

	// IngressBackend describes all endpoints for a given service and
	// port.
	#: "io.k8s.api.networking.v1beta1.IngressBackend": {
		resource?: #."io.k8s.api.core.v1.TypedLocalObjectReference"

		// Specifies the name of the referenced service.
		serviceName?: string
		servicePort?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		...
	}

	// IngressClass represents the class of the Ingress, referenced by
	// the Ingress Spec. The
	// `ingressclass.kubernetes.io/is-default-class` annotation can
	// be used to indicate that an IngressClass should be considered
	// default. When a single IngressClass resource has this
	// annotation set to true, new Ingress resources without a class
	// specified will be assigned this default class.
	#: "io.k8s.api.networking.v1beta1.IngressClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "IngressClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.networking.v1beta1.IngressClassSpec"
		...
	}

	// IngressClassList is a collection of IngressClasses.
	#: "io.k8s.api.networking.v1beta1.IngressClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of IngressClasses.
		items!: [...#."io.k8s.api.networking.v1beta1.IngressClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "IngressClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// IngressClassSpec provides information about the class of an
	// Ingress.
	#: "io.k8s.api.networking.v1beta1.IngressClassSpec": {
		// Controller refers to the name of the controller that should
		// handle this class. This allows for different "flavors" that
		// are controlled by the same controller. For example, you may
		// have different Parameters for the same implementing
		// controller. This should be specified as a domain-prefixed path
		// no more than 250 characters in length, e.g.
		// "acme.io/ingress-controller". This field is immutable.
		controller?: string
		parameters?: #."io.k8s.api.core.v1.TypedLocalObjectReference"
		...
	}

	// IngressList is a collection of Ingress.
	#: "io.k8s.api.networking.v1beta1.IngressList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of Ingress.
		items!: [...#."io.k8s.api.networking.v1beta1.Ingress"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "IngressList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// IngressRule represents the rules mapping the paths under a
	// specified host to the related backend services. Incoming
	// requests are first evaluated for a host match, then routed to
	// the backend associated with the matching IngressRuleValue.
	#: "io.k8s.api.networking.v1beta1.IngressRule": {
		// Host is the fully qualified domain name of a network host, as
		// defined by RFC 3986. Note the following deviations from the
		// "host" part of the URI as defined in RFC 3986: 1. IPs are not
		// allowed. Currently an IngressRuleValue can only apply to
		// the IP in the Spec of the parent Ingress.
		// 2. The `:` delimiter is not respected because ports are not
		// allowed.
		// Currently the port of an Ingress is implicitly :80 for http and
		// :443 for https.
		// Both these may change in the future. Incoming requests are
		// matched against the host before the IngressRuleValue. If the
		// host is unspecified, the Ingress routes all traffic based on
		// the specified IngressRuleValue.
		//
		// Host can be "precise" which is a domain name without the
		// terminating dot of a network host (e.g. "foo.bar.com") or
		// "wildcard", which is a domain name prefixed with a single
		// wildcard label (e.g. "*.foo.com"). The wildcard character '*'
		// must appear by itself as the first DNS label and matches only
		// a single label. You cannot have a wildcard label by itself
		// (e.g. Host == "*"). Requests will be matched against the Host
		// field in the following way: 1. If Host is precise, the request
		// matches this rule if the http host header is equal to Host. 2.
		// If Host is a wildcard, then the request matches this rule if
		// the http host header is to equal to the suffix (removing the
		// first label) of the wildcard rule.
		host?: string
		http?: #."io.k8s.api.networking.v1beta1.HTTPIngressRuleValue"
		...
	}

	// IngressSpec describes the Ingress the user wishes to exist.
	#: "io.k8s.api.networking.v1beta1.IngressSpec": {
		backend?: #."io.k8s.api.networking.v1beta1.IngressBackend"

		// IngressClassName is the name of the IngressClass cluster
		// resource. The associated IngressClass defines which controller
		// will implement the resource. This replaces the deprecated
		// `kubernetes.io/ingress.class` annotation. For backwards
		// compatibility, when that annotation is set, it must be given
		// precedence over this field. The controller may emit a warning
		// if the field and annotation have different values.
		// Implementations of this API should ignore Ingresses without a
		// class specified. An IngressClass resource may be marked as
		// default, which can be used to set a default value for this
		// field. For more information, refer to the IngressClass
		// documentation.
		ingressClassName?: string

		// A list of host rules used to configure the Ingress. If
		// unspecified, or no rule matches, all traffic is sent to the
		// default backend.
		rules?: [...#."io.k8s.api.networking.v1beta1.IngressRule"]

		// TLS configuration. Currently the Ingress only supports a single
		// TLS port, 443. If multiple members of this list specify
		// different hosts, they will be multiplexed on the same port
		// according to the hostname specified through the SNI TLS
		// extension, if the ingress controller fulfilling the ingress
		// supports SNI.
		tls?: [...#."io.k8s.api.networking.v1beta1.IngressTLS"]
		...
	}

	// IngressStatus describe the current state of the Ingress.
	#: "io.k8s.api.networking.v1beta1.IngressStatus": {
		loadBalancer?: #."io.k8s.api.core.v1.LoadBalancerStatus"
		...
	}

	// IngressTLS describes the transport layer security associated
	// with an Ingress.
	#: "io.k8s.api.networking.v1beta1.IngressTLS": {
		// Hosts are a list of hosts included in the TLS certificate. The
		// values in this list must match the name/s used in the
		// tlsSecret. Defaults to the wildcard host setting for the
		// loadbalancer controller fulfilling this Ingress, if left
		// unspecified.
		hosts?: [...string]

		// SecretName is the name of the secret used to terminate TLS
		// traffic on port 443. Field is left optional to allow TLS
		// routing based on SNI hostname alone. If the SNI host in a
		// listener conflicts with the "Host" header field used by an
		// IngressRule, the SNI host is used for termination and value of
		// the Host header is used for routing.
		secretName?: string
		...
	}

	// Overhead structure represents the resource overhead associated
	// with running a pod.
	#: "io.k8s.api.node.v1alpha1.Overhead": {
		// PodFixed represents the fixed resource overhead associated with
		// running a pod.
		podFixed?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// RuntimeClass defines a class of container runtime supported in
	// the cluster. The RuntimeClass is used to determine which
	// container runtime is used to run all containers in a pod.
	// RuntimeClasses are (currently) manually defined by a user or
	// cluster provisioner, and referenced in the PodSpec. The
	// Kubelet is responsible for resolving the RuntimeClassName
	// reference before running the pod. For more details, see
	// https://git.k8s.io/enhancements/keps/sig-node/runtime-class.md
	#: "io.k8s.api.node.v1alpha1.RuntimeClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RuntimeClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.node.v1alpha1.RuntimeClassSpec"
		...
	}

	// RuntimeClassList is a list of RuntimeClass objects.
	#: "io.k8s.api.node.v1alpha1.RuntimeClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.node.v1alpha1.RuntimeClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RuntimeClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RuntimeClassSpec is a specification of a RuntimeClass. It
	// contains parameters that are required to describe the
	// RuntimeClass to the Container Runtime Interface (CRI)
	// implementation, as well as any other components that need to
	// understand how the pod will be run. The RuntimeClassSpec is
	// immutable.
	#: "io.k8s.api.node.v1alpha1.RuntimeClassSpec": {
		overhead?: #."io.k8s.api.node.v1alpha1.Overhead"

		// RuntimeHandler specifies the underlying runtime and
		// configuration that the CRI implementation will use to handle
		// pods of this class. The possible values are specific to the
		// node & CRI configuration. It is assumed that all handlers are
		// available on every node, and handlers of the same name are
		// equivalent on every node. For example, a handler called "runc"
		// might specify that the runc OCI runtime (using native Linux
		// containers) will be used to run the containers in a pod. The
		// RuntimeHandler must conform to the DNS Label (RFC 1123)
		// requirements and is immutable.
		runtimeHandler!: string
		scheduling?:     #."io.k8s.api.node.v1alpha1.Scheduling"
		...
	}

	// Scheduling specifies the scheduling constraints for nodes
	// supporting a RuntimeClass.
	#: "io.k8s.api.node.v1alpha1.Scheduling": {
		// nodeSelector lists labels that must be present on nodes that
		// support this RuntimeClass. Pods using this RuntimeClass can
		// only be scheduled to a node matched by this selector. The
		// RuntimeClass nodeSelector is merged with a pod's existing
		// nodeSelector. Any conflicts will cause the pod to be rejected
		// in admission.
		nodeSelector?: [string]: string

		// tolerations are appended (excluding duplicates) to pods running
		// with this RuntimeClass during admission, effectively unioning
		// the set of nodes tolerated by the pod and the RuntimeClass.
		tolerations?: [...#."io.k8s.api.core.v1.Toleration"]
		...
	}

	// Overhead structure represents the resource overhead associated
	// with running a pod.
	#: "io.k8s.api.node.v1beta1.Overhead": {
		// PodFixed represents the fixed resource overhead associated with
		// running a pod.
		podFixed?: [string]: #."io.k8s.apimachinery.pkg.api.resource.Quantity"
		...
	}

	// RuntimeClass defines a class of container runtime supported in
	// the cluster. The RuntimeClass is used to determine which
	// container runtime is used to run all containers in a pod.
	// RuntimeClasses are (currently) manually defined by a user or
	// cluster provisioner, and referenced in the PodSpec. The
	// Kubelet is responsible for resolving the RuntimeClassName
	// reference before running the pod. For more details, see
	// https://git.k8s.io/enhancements/keps/sig-node/runtime-class.md
	#: "io.k8s.api.node.v1beta1.RuntimeClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Handler specifies the underlying runtime and configuration that
		// the CRI implementation will use to handle pods of this class.
		// The possible values are specific to the node & CRI
		// configuration. It is assumed that all handlers are available
		// on every node, and handlers of the same name are equivalent on
		// every node. For example, a handler called "runc" might specify
		// that the runc OCI runtime (using native Linux containers) will
		// be used to run the containers in a pod. The Handler must
		// conform to the DNS Label (RFC 1123) requirements, and is
		// immutable.
		handler!: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:       "RuntimeClass"
		metadata?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		overhead?:   #."io.k8s.api.node.v1beta1.Overhead"
		scheduling?: #."io.k8s.api.node.v1beta1.Scheduling"
		...
	}

	// RuntimeClassList is a list of RuntimeClass objects.
	#: "io.k8s.api.node.v1beta1.RuntimeClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.node.v1beta1.RuntimeClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RuntimeClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// Scheduling specifies the scheduling constraints for nodes
	// supporting a RuntimeClass.
	#: "io.k8s.api.node.v1beta1.Scheduling": {
		// nodeSelector lists labels that must be present on nodes that
		// support this RuntimeClass. Pods using this RuntimeClass can
		// only be scheduled to a node matched by this selector. The
		// RuntimeClass nodeSelector is merged with a pod's existing
		// nodeSelector. Any conflicts will cause the pod to be rejected
		// in admission.
		nodeSelector?: [string]: string

		// tolerations are appended (excluding duplicates) to pods running
		// with this RuntimeClass during admission, effectively unioning
		// the set of nodes tolerated by the pod and the RuntimeClass.
		tolerations?: [...#."io.k8s.api.core.v1.Toleration"]
		...
	}

	// AllowedCSIDriver represents a single inline CSI Driver that is
	// allowed to be used.
	#: "io.k8s.api.policy.v1beta1.AllowedCSIDriver": {
		// Name is the registered name of the CSI driver
		name!: string
		...
	}

	// AllowedFlexVolume represents a single Flexvolume that is
	// allowed to be used.
	#: "io.k8s.api.policy.v1beta1.AllowedFlexVolume": {
		// driver is the name of the Flexvolume driver.
		driver!: string
		...
	}

	// AllowedHostPath defines the host volume conditions that will be
	// enabled by a policy for pods to use. It requires the path
	// prefix to be defined.
	#: "io.k8s.api.policy.v1beta1.AllowedHostPath": {
		// pathPrefix is the path prefix that the host volume must match.
		// It does not support `*`. Trailing slashes are trimmed when
		// validating the path prefix with a host path.
		//
		// Examples: `/foo` would allow `/foo`, `/foo/` and `/foo/bar`
		// `/foo` would not allow `/food` or `/etc/foo`
		pathPrefix?: string

		// when set to true, will allow host volumes matching the
		// pathPrefix only if all volume mounts are readOnly.
		readOnly?: bool
		...
	}

	// Eviction evicts a pod from its node subject to certain policies
	// and safety constraints. This is a subresource of Pod. A
	// request to cause such an eviction is created by POSTing to
	// .../pods/<pod name>/evictions.
	#: "io.k8s.api.policy.v1beta1.Eviction": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?:    string
		deleteOptions?: #."io.k8s.apimachinery.pkg.apis.meta.v1.DeleteOptions"

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Eviction"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		...
	}

	// FSGroupStrategyOptions defines the strategy type and options
	// used to create the strategy.
	#: "io.k8s.api.policy.v1beta1.FSGroupStrategyOptions": {
		// ranges are the allowed ranges of fs groups. If you would like
		// to force a single fs group then supply a single range with the
		// same start and end. Required for MustRunAs.
		ranges?: [...#."io.k8s.api.policy.v1beta1.IDRange"]

		// rule is the strategy that will dictate what FSGroup is used in
		// the SecurityContext.
		rule?: string
		...
	}

	// HostPortRange defines a range of host ports that will be
	// enabled by a policy for pods to use. It requires both the
	// start and end to be defined.
	#: "io.k8s.api.policy.v1beta1.HostPortRange": {
		// max is the end of the range, inclusive.
		max!: int

		// min is the start of the range, inclusive.
		min!: int
		...
	}

	// IDRange provides a min/max of an allowed range of IDs.
	#: "io.k8s.api.policy.v1beta1.IDRange": {
		// max is the end of the range, inclusive.
		max!: int

		// min is the start of the range, inclusive.
		min!: int
		...
	}

	// PodDisruptionBudget is an object to define the max disruption
	// that can be caused to a collection of pods
	#: "io.k8s.api.policy.v1beta1.PodDisruptionBudget": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodDisruptionBudget"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.policy.v1beta1.PodDisruptionBudgetSpec"
		status?:   #."io.k8s.api.policy.v1beta1.PodDisruptionBudgetStatus"
		...
	}

	// PodDisruptionBudgetList is a collection of
	// PodDisruptionBudgets.
	#: "io.k8s.api.policy.v1beta1.PodDisruptionBudgetList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		items!: [...#."io.k8s.api.policy.v1beta1.PodDisruptionBudget"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodDisruptionBudgetList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodDisruptionBudgetSpec is a description of a
	// PodDisruptionBudget.
	#: "io.k8s.api.policy.v1beta1.PodDisruptionBudgetSpec": {
		maxUnavailable?: #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		minAvailable?:   #."io.k8s.apimachinery.pkg.util.intstr.IntOrString"
		selector?:       #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"
		...
	}

	// PodDisruptionBudgetStatus represents information about the
	// status of a PodDisruptionBudget. Status may trail the actual
	// state of a system.
	#: "io.k8s.api.policy.v1beta1.PodDisruptionBudgetStatus": {
		// current number of healthy pods
		currentHealthy!: int

		// minimum desired number of healthy pods
		desiredHealthy!: int

		// DisruptedPods contains information about pods whose eviction
		// was processed by the API server eviction subresource handler
		// but has not yet been observed by the PodDisruptionBudget
		// controller. A pod will be in this map from the time when the
		// API server processed the eviction request to the time when the
		// pod is seen by PDB controller as having been marked for
		// deletion (or after a timeout). The key in the map is the name
		// of the pod and the value is the time when the API server
		// processed the eviction request. If the deletion didn't occur
		// and a pod is still there it will be removed from the list
		// automatically by PodDisruptionBudget controller after some
		// time. If everything goes smooth this map should be empty for
		// the most of the time. Large number of entries in the map may
		// indicate problems with pod deletions.
		disruptedPods?: [string]: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Number of pod disruptions that are currently allowed.
		disruptionsAllowed!: int

		// total number of pods counted by this disruption budget
		expectedPods!: int

		// Most recent generation observed when updating this PDB status.
		// DisruptionsAllowed and other status information is valid only
		// if observedGeneration equals to PDB's object generation.
		observedGeneration?: int
		...
	}

	// PodSecurityPolicy governs the ability to make requests that
	// affect the Security Context that will be applied to a pod and
	// container.
	#: "io.k8s.api.policy.v1beta1.PodSecurityPolicy": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodSecurityPolicy"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.policy.v1beta1.PodSecurityPolicySpec"
		...
	}

	// PodSecurityPolicyList is a list of PodSecurityPolicy objects.
	#: "io.k8s.api.policy.v1beta1.PodSecurityPolicyList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is a list of schema objects.
		items!: [...#."io.k8s.api.policy.v1beta1.PodSecurityPolicy"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodSecurityPolicyList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodSecurityPolicySpec defines the policy enforced.
	#: "io.k8s.api.policy.v1beta1.PodSecurityPolicySpec": {
		// allowPrivilegeEscalation determines if a pod can request to
		// allow privilege escalation. If unspecified, defaults to true.
		allowPrivilegeEscalation?: bool

		// AllowedCSIDrivers is a whitelist of inline CSI drivers that
		// must be explicitly set to be embedded within a pod spec. An
		// empty value indicates that any CSI driver can be used for
		// inline ephemeral volumes. This is an alpha field, and is only
		// honored if the API server enables the CSIInlineVolume feature
		// gate.
		allowedCSIDrivers?: [...#."io.k8s.api.policy.v1beta1.AllowedCSIDriver"]

		// allowedCapabilities is a list of capabilities that can be
		// requested to add to the container. Capabilities in this field
		// may be added at the pod author's discretion. You must not list
		// a capability in both allowedCapabilities and
		// requiredDropCapabilities.
		allowedCapabilities?: [...string]

		// allowedFlexVolumes is a whitelist of allowed Flexvolumes. Empty
		// or nil indicates that all Flexvolumes may be used. This
		// parameter is effective only when the usage of the Flexvolumes
		// is allowed in the "volumes" field.
		allowedFlexVolumes?: [...#."io.k8s.api.policy.v1beta1.AllowedFlexVolume"]

		// allowedHostPaths is a white list of allowed host paths. Empty
		// indicates that all host paths may be used.
		allowedHostPaths?: [...#."io.k8s.api.policy.v1beta1.AllowedHostPath"]

		// AllowedProcMountTypes is a whitelist of allowed ProcMountTypes.
		// Empty or nil indicates that only the DefaultProcMountType may
		// be used. This requires the ProcMountType feature flag to be
		// enabled.
		allowedProcMountTypes?: [...string]

		// allowedUnsafeSysctls is a list of explicitly allowed unsafe
		// sysctls, defaults to none. Each entry is either a plain sysctl
		// name or ends in "*" in which case it is considered as a prefix
		// of allowed sysctls. Single * means all unsafe sysctls are
		// allowed. Kubelet has to whitelist all allowed unsafe sysctls
		// explicitly to avoid rejection.
		//
		// Examples: e.g. "foo/*" allows "foo/bar", "foo/baz", etc. e.g.
		// "foo.*" allows "foo.bar", "foo.baz", etc.
		allowedUnsafeSysctls?: [...string]

		// defaultAddCapabilities is the default set of capabilities that
		// will be added to the container unless the pod spec
		// specifically drops the capability. You may not list a
		// capability in both defaultAddCapabilities and
		// requiredDropCapabilities. Capabilities added here are
		// implicitly allowed, and need not be included in the
		// allowedCapabilities list.
		defaultAddCapabilities?: [...string]

		// defaultAllowPrivilegeEscalation controls the default setting
		// for whether a process can gain more privileges than its parent
		// process.
		defaultAllowPrivilegeEscalation?: bool

		// forbiddenSysctls is a list of explicitly forbidden sysctls,
		// defaults to none. Each entry is either a plain sysctl name or
		// ends in "*" in which case it is considered as a prefix of
		// forbidden sysctls. Single * means all sysctls are forbidden.
		//
		// Examples: e.g. "foo/*" forbids "foo/bar", "foo/baz", etc. e.g.
		// "foo.*" forbids "foo.bar", "foo.baz", etc.
		forbiddenSysctls?: [...string]
		fsGroup!: #."io.k8s.api.policy.v1beta1.FSGroupStrategyOptions"

		// hostIPC determines if the policy allows the use of HostIPC in
		// the pod spec.
		hostIPC?: bool

		// hostNetwork determines if the policy allows the use of
		// HostNetwork in the pod spec.
		hostNetwork?: bool

		// hostPID determines if the policy allows the use of HostPID in
		// the pod spec.
		hostPID?: bool

		// hostPorts determines which host port ranges are allowed to be
		// exposed.
		hostPorts?: [...#."io.k8s.api.policy.v1beta1.HostPortRange"]

		// privileged determines if a pod can request to be run as
		// privileged.
		privileged?: bool

		// readOnlyRootFilesystem when set to true will force containers
		// to run with a read only root file system. If the container
		// specifically requests to run with a non-read only root file
		// system the PSP should deny the pod. If set to false the
		// container may run with a read only root file system if it
		// wishes but it will not be forced to.
		readOnlyRootFilesystem?: bool

		// requiredDropCapabilities are the capabilities that will be
		// dropped from the container. These are required to be dropped
		// and cannot be added.
		requiredDropCapabilities?: [...string]
		runAsGroup?:         #."io.k8s.api.policy.v1beta1.RunAsGroupStrategyOptions"
		runAsUser!:          #."io.k8s.api.policy.v1beta1.RunAsUserStrategyOptions"
		runtimeClass?:       #."io.k8s.api.policy.v1beta1.RuntimeClassStrategyOptions"
		seLinux!:            #."io.k8s.api.policy.v1beta1.SELinuxStrategyOptions"
		supplementalGroups!: #."io.k8s.api.policy.v1beta1.SupplementalGroupsStrategyOptions"

		// volumes is a white list of allowed volume plugins. Empty
		// indicates that no volumes may be used. To allow all volumes
		// you may use '*'.
		volumes?: [...string]
		...
	}

	// RunAsGroupStrategyOptions defines the strategy type and any
	// options used to create the strategy.
	#: "io.k8s.api.policy.v1beta1.RunAsGroupStrategyOptions": {
		// ranges are the allowed ranges of gids that may be used. If you
		// would like to force a single gid then supply a single range
		// with the same start and end. Required for MustRunAs.
		ranges?: [...#."io.k8s.api.policy.v1beta1.IDRange"]

		// rule is the strategy that will dictate the allowable RunAsGroup
		// values that may be set.
		rule!: string
		...
	}

	// RunAsUserStrategyOptions defines the strategy type and any
	// options used to create the strategy.
	#: "io.k8s.api.policy.v1beta1.RunAsUserStrategyOptions": {
		// ranges are the allowed ranges of uids that may be used. If you
		// would like to force a single uid then supply a single range
		// with the same start and end. Required for MustRunAs.
		ranges?: [...#."io.k8s.api.policy.v1beta1.IDRange"]

		// rule is the strategy that will dictate the allowable RunAsUser
		// values that may be set.
		rule!: string
		...
	}

	// RuntimeClassStrategyOptions define the strategy that will
	// dictate the allowable RuntimeClasses for a pod.
	#: "io.k8s.api.policy.v1beta1.RuntimeClassStrategyOptions": {
		// allowedRuntimeClassNames is a whitelist of RuntimeClass names
		// that may be specified on a pod. A value of "*" means that any
		// RuntimeClass name is allowed, and must be the only item in the
		// list. An empty list requires the RuntimeClassName field to be
		// unset.
		allowedRuntimeClassNames!: [...string]

		// defaultRuntimeClassName is the default RuntimeClassName to set
		// on the pod. The default MUST be allowed by the
		// allowedRuntimeClassNames list. A value of nil does not mutate
		// the Pod.
		defaultRuntimeClassName?: string
		...
	}

	// SELinuxStrategyOptions defines the strategy type and any
	// options used to create the strategy.
	#: "io.k8s.api.policy.v1beta1.SELinuxStrategyOptions": {
		// rule is the strategy that will dictate the allowable labels
		// that may be set.
		rule!:           string
		seLinuxOptions?: #."io.k8s.api.core.v1.SELinuxOptions"
		...
	}

	// SupplementalGroupsStrategyOptions defines the strategy type and
	// options used to create the strategy.
	#: "io.k8s.api.policy.v1beta1.SupplementalGroupsStrategyOptions": {
		// ranges are the allowed ranges of supplemental groups. If you
		// would like to force a single supplemental group then supply a
		// single range with the same start and end. Required for
		// MustRunAs.
		ranges?: [...#."io.k8s.api.policy.v1beta1.IDRange"]

		// rule is the strategy that will dictate what supplemental groups
		// is used in the SecurityContext.
		rule?: string
		...
	}

	// AggregationRule describes how to locate ClusterRoles to
	// aggregate into the ClusterRole
	#: "io.k8s.api.rbac.v1.AggregationRule": {
		// ClusterRoleSelectors holds a list of selectors which will be
		// used to find ClusterRoles and create the rules. If any of the
		// selectors match, then the ClusterRole's permissions will be
		// added
		clusterRoleSelectors?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"]
		...
	}

	// ClusterRole is a cluster level, logical grouping of PolicyRules
	// that can be referenced as a unit by a RoleBinding or
	// ClusterRoleBinding.
	#: "io.k8s.api.rbac.v1.ClusterRole": {
		aggregationRule?: #."io.k8s.api.rbac.v1.AggregationRule"

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRole"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this ClusterRole
		rules?: [...#."io.k8s.api.rbac.v1.PolicyRule"]
		...
	}

	// ClusterRoleBinding references a ClusterRole, but not contain
	// it. It can reference a ClusterRole in the global namespace,
	// and adds who information via Subject.
	#: "io.k8s.api.rbac.v1.ClusterRoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1.Subject"]
		...
	}

	// ClusterRoleBindingList is a collection of ClusterRoleBindings
	#: "io.k8s.api.rbac.v1.ClusterRoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoleBindings
		items!: [...#."io.k8s.api.rbac.v1.ClusterRoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ClusterRoleList is a collection of ClusterRoles
	#: "io.k8s.api.rbac.v1.ClusterRoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoles
		items!: [...#."io.k8s.api.rbac.v1.ClusterRole"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PolicyRule holds information that describes a policy rule, but
	// does not contain information about who the rule applies to or
	// which namespace the rule applies to.
	#: "io.k8s.api.rbac.v1.PolicyRule": {
		// APIGroups is the name of the APIGroup that contains the
		// resources. If multiple API groups are specified, any action
		// requested against one of the enumerated resources in any API
		// group will be allowed.
		apiGroups?: [...string]

		// NonResourceURLs is a set of partial urls that a user should
		// have access to. *s are allowed, but only as the full, final
		// step in the path Since non-resource URLs are not namespaced,
		// this field is only applicable for ClusterRoles referenced from
		// a ClusterRoleBinding. Rules can either apply to API resources
		// (such as "pods" or "secrets") or non-resource URL paths (such
		// as "/api"), but not both.
		nonResourceURLs?: [...string]

		// ResourceNames is an optional white list of names that the rule
		// applies to. An empty set means that everything is allowed.
		resourceNames?: [...string]

		// Resources is a list of resources this rule applies to.
		// ResourceAll represents all resources.
		resources?: [...string]

		// Verbs is a list of Verbs that apply to ALL the ResourceKinds
		// and AttributeRestrictions contained in this rule. VerbAll
		// represents all kinds.
		verbs!: [...string]
		...
	}

	// Role is a namespaced, logical grouping of PolicyRules that can
	// be referenced as a unit by a RoleBinding.
	#: "io.k8s.api.rbac.v1.Role": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Role"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this Role
		rules?: [...#."io.k8s.api.rbac.v1.PolicyRule"]
		...
	}

	// RoleBinding references a role, but does not contain it. It can
	// reference a Role in the same namespace or a ClusterRole in the
	// global namespace. It adds who information via Subjects and
	// namespace information by which namespace it exists in.
	// RoleBindings in a given namespace only have effect in that
	// namespace.
	#: "io.k8s.api.rbac.v1.RoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1.Subject"]
		...
	}

	// RoleBindingList is a collection of RoleBindings
	#: "io.k8s.api.rbac.v1.RoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of RoleBindings
		items!: [...#."io.k8s.api.rbac.v1.RoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleList is a collection of Roles
	#: "io.k8s.api.rbac.v1.RoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of Roles
		items!: [...#."io.k8s.api.rbac.v1.Role"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleRef contains information that points to the role being used
	#: "io.k8s.api.rbac.v1.RoleRef": {
		// APIGroup is the group for the resource being referenced
		apiGroup!: string

		// Kind is the type of resource being referenced
		kind!: string

		// Name is the name of resource being referenced
		name!: string
		...
	}

	// Subject contains a reference to the object or user identities a
	// role binding applies to. This can either hold a direct API
	// object reference, or a value for non-objects such as user and
	// group names.
	#: "io.k8s.api.rbac.v1.Subject": {
		// APIGroup holds the API group of the referenced subject.
		// Defaults to "" for ServiceAccount subjects. Defaults to
		// "rbac.authorization.k8s.io" for User and Group subjects.
		apiGroup?: string

		// Kind of object being referenced. Values defined by this API
		// group are "User", "Group", and "ServiceAccount". If the
		// Authorizer does not recognized the kind value, the Authorizer
		// should report an error.
		kind!: string

		// Name of the object being referenced.
		name!: string

		// Namespace of the referenced object. If the object kind is
		// non-namespace, such as "User" or "Group", and this value is
		// not empty the Authorizer should report an error.
		namespace?: string
		...
	}

	// AggregationRule describes how to locate ClusterRoles to
	// aggregate into the ClusterRole
	#: "io.k8s.api.rbac.v1alpha1.AggregationRule": {
		// ClusterRoleSelectors holds a list of selectors which will be
		// used to find ClusterRoles and create the rules. If any of the
		// selectors match, then the ClusterRole's permissions will be
		// added
		clusterRoleSelectors?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"]
		...
	}

	// ClusterRole is a cluster level, logical grouping of PolicyRules
	// that can be referenced as a unit by a RoleBinding or
	// ClusterRoleBinding. Deprecated in v1.17 in favor of
	// rbac.authorization.k8s.io/v1 ClusterRole, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.ClusterRole": {
		aggregationRule?: #."io.k8s.api.rbac.v1alpha1.AggregationRule"

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRole"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this ClusterRole
		rules?: [...#."io.k8s.api.rbac.v1alpha1.PolicyRule"]
		...
	}

	// ClusterRoleBinding references a ClusterRole, but not contain
	// it. It can reference a ClusterRole in the global namespace,
	// and adds who information via Subject. Deprecated in v1.17 in
	// favor of rbac.authorization.k8s.io/v1 ClusterRoleBinding, and
	// will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.ClusterRoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1alpha1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1alpha1.Subject"]
		...
	}

	// ClusterRoleBindingList is a collection of ClusterRoleBindings.
	// Deprecated in v1.17 in favor of rbac.authorization.k8s.io/v1
	// ClusterRoleBindings, and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.ClusterRoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoleBindings
		items!: [...#."io.k8s.api.rbac.v1alpha1.ClusterRoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ClusterRoleList is a collection of ClusterRoles. Deprecated in
	// v1.17 in favor of rbac.authorization.k8s.io/v1 ClusterRoles,
	// and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.ClusterRoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoles
		items!: [...#."io.k8s.api.rbac.v1alpha1.ClusterRole"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PolicyRule holds information that describes a policy rule, but
	// does not contain information about who the rule applies to or
	// which namespace the rule applies to.
	#: "io.k8s.api.rbac.v1alpha1.PolicyRule": {
		// APIGroups is the name of the APIGroup that contains the
		// resources. If multiple API groups are specified, any action
		// requested against one of the enumerated resources in any API
		// group will be allowed.
		apiGroups?: [...string]

		// NonResourceURLs is a set of partial urls that a user should
		// have access to. *s are allowed, but only as the full, final
		// step in the path Since non-resource URLs are not namespaced,
		// this field is only applicable for ClusterRoles referenced from
		// a ClusterRoleBinding. Rules can either apply to API resources
		// (such as "pods" or "secrets") or non-resource URL paths (such
		// as "/api"), but not both.
		nonResourceURLs?: [...string]

		// ResourceNames is an optional white list of names that the rule
		// applies to. An empty set means that everything is allowed.
		resourceNames?: [...string]

		// Resources is a list of resources this rule applies to.
		// ResourceAll represents all resources.
		resources?: [...string]

		// Verbs is a list of Verbs that apply to ALL the ResourceKinds
		// and AttributeRestrictions contained in this rule. VerbAll
		// represents all kinds.
		verbs!: [...string]
		...
	}

	// Role is a namespaced, logical grouping of PolicyRules that can
	// be referenced as a unit by a RoleBinding. Deprecated in v1.17
	// in favor of rbac.authorization.k8s.io/v1 Role, and will no
	// longer be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.Role": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Role"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this Role
		rules?: [...#."io.k8s.api.rbac.v1alpha1.PolicyRule"]
		...
	}

	// RoleBinding references a role, but does not contain it. It can
	// reference a Role in the same namespace or a ClusterRole in the
	// global namespace. It adds who information via Subjects and
	// namespace information by which namespace it exists in.
	// RoleBindings in a given namespace only have effect in that
	// namespace. Deprecated in v1.17 in favor of
	// rbac.authorization.k8s.io/v1 RoleBinding, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.RoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1alpha1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1alpha1.Subject"]
		...
	}

	// RoleBindingList is a collection of RoleBindings Deprecated in
	// v1.17 in favor of rbac.authorization.k8s.io/v1
	// RoleBindingList, and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.RoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of RoleBindings
		items!: [...#."io.k8s.api.rbac.v1alpha1.RoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleList is a collection of Roles. Deprecated in v1.17 in favor
	// of rbac.authorization.k8s.io/v1 RoleList, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1alpha1.RoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of Roles
		items!: [...#."io.k8s.api.rbac.v1alpha1.Role"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleRef contains information that points to the role being used
	#: "io.k8s.api.rbac.v1alpha1.RoleRef": {
		// APIGroup is the group for the resource being referenced
		apiGroup!: string

		// Kind is the type of resource being referenced
		kind!: string

		// Name is the name of resource being referenced
		name!: string
		...
	}

	// Subject contains a reference to the object or user identities a
	// role binding applies to. This can either hold a direct API
	// object reference, or a value for non-objects such as user and
	// group names.
	#: "io.k8s.api.rbac.v1alpha1.Subject": {
		// APIVersion holds the API group and version of the referenced
		// subject. Defaults to "v1" for ServiceAccount subjects.
		// Defaults to "rbac.authorization.k8s.io/v1alpha1" for User and
		// Group subjects.
		apiVersion?: string

		// Kind of object being referenced. Values defined by this API
		// group are "User", "Group", and "ServiceAccount". If the
		// Authorizer does not recognized the kind value, the Authorizer
		// should report an error.
		kind!: string

		// Name of the object being referenced.
		name!: string

		// Namespace of the referenced object. If the object kind is
		// non-namespace, such as "User" or "Group", and this value is
		// not empty the Authorizer should report an error.
		namespace?: string
		...
	}

	// AggregationRule describes how to locate ClusterRoles to
	// aggregate into the ClusterRole
	#: "io.k8s.api.rbac.v1beta1.AggregationRule": {
		// ClusterRoleSelectors holds a list of selectors which will be
		// used to find ClusterRoles and create the rules. If any of the
		// selectors match, then the ClusterRole's permissions will be
		// added
		clusterRoleSelectors?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"]
		...
	}

	// ClusterRole is a cluster level, logical grouping of PolicyRules
	// that can be referenced as a unit by a RoleBinding or
	// ClusterRoleBinding. Deprecated in v1.17 in favor of
	// rbac.authorization.k8s.io/v1 ClusterRole, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.ClusterRole": {
		aggregationRule?: #."io.k8s.api.rbac.v1beta1.AggregationRule"

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRole"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this ClusterRole
		rules?: [...#."io.k8s.api.rbac.v1beta1.PolicyRule"]
		...
	}

	// ClusterRoleBinding references a ClusterRole, but not contain
	// it. It can reference a ClusterRole in the global namespace,
	// and adds who information via Subject. Deprecated in v1.17 in
	// favor of rbac.authorization.k8s.io/v1 ClusterRoleBinding, and
	// will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.ClusterRoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1beta1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1beta1.Subject"]
		...
	}

	// ClusterRoleBindingList is a collection of ClusterRoleBindings.
	// Deprecated in v1.17 in favor of rbac.authorization.k8s.io/v1
	// ClusterRoleBindingList, and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.ClusterRoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoleBindings
		items!: [...#."io.k8s.api.rbac.v1beta1.ClusterRoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// ClusterRoleList is a collection of ClusterRoles. Deprecated in
	// v1.17 in favor of rbac.authorization.k8s.io/v1 ClusterRoles,
	// and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.ClusterRoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of ClusterRoles
		items!: [...#."io.k8s.api.rbac.v1beta1.ClusterRole"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "ClusterRoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PolicyRule holds information that describes a policy rule, but
	// does not contain information about who the rule applies to or
	// which namespace the rule applies to.
	#: "io.k8s.api.rbac.v1beta1.PolicyRule": {
		// APIGroups is the name of the APIGroup that contains the
		// resources. If multiple API groups are specified, any action
		// requested against one of the enumerated resources in any API
		// group will be allowed.
		apiGroups?: [...string]

		// NonResourceURLs is a set of partial urls that a user should
		// have access to. *s are allowed, but only as the full, final
		// step in the path Since non-resource URLs are not namespaced,
		// this field is only applicable for ClusterRoles referenced from
		// a ClusterRoleBinding. Rules can either apply to API resources
		// (such as "pods" or "secrets") or non-resource URL paths (such
		// as "/api"), but not both.
		nonResourceURLs?: [...string]

		// ResourceNames is an optional white list of names that the rule
		// applies to. An empty set means that everything is allowed.
		resourceNames?: [...string]

		// Resources is a list of resources this rule applies to. '*'
		// represents all resources in the specified apiGroups. '*/foo'
		// represents the subresource 'foo' for all resources in the
		// specified apiGroups.
		resources?: [...string]

		// Verbs is a list of Verbs that apply to ALL the ResourceKinds
		// and AttributeRestrictions contained in this rule. VerbAll
		// represents all kinds.
		verbs!: [...string]
		...
	}

	// Role is a namespaced, logical grouping of PolicyRules that can
	// be referenced as a unit by a RoleBinding. Deprecated in v1.17
	// in favor of rbac.authorization.k8s.io/v1 Role, and will no
	// longer be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.Role": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "Role"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Rules holds all the PolicyRules for this Role
		rules?: [...#."io.k8s.api.rbac.v1beta1.PolicyRule"]
		...
	}

	// RoleBinding references a role, but does not contain it. It can
	// reference a Role in the same namespace or a ClusterRole in the
	// global namespace. It adds who information via Subjects and
	// namespace information by which namespace it exists in.
	// RoleBindings in a given namespace only have effect in that
	// namespace. Deprecated in v1.17 in favor of
	// rbac.authorization.k8s.io/v1 RoleBinding, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.RoleBinding": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBinding"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		roleRef!:  #."io.k8s.api.rbac.v1beta1.RoleRef"

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#."io.k8s.api.rbac.v1beta1.Subject"]
		...
	}

	// RoleBindingList is a collection of RoleBindings Deprecated in
	// v1.17 in favor of rbac.authorization.k8s.io/v1
	// RoleBindingList, and will no longer be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.RoleBindingList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of RoleBindings
		items!: [...#."io.k8s.api.rbac.v1beta1.RoleBinding"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleBindingList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleList is a collection of Roles Deprecated in v1.17 in favor
	// of rbac.authorization.k8s.io/v1 RoleList, and will no longer
	// be served in v1.20.
	#: "io.k8s.api.rbac.v1beta1.RoleList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of Roles
		items!: [...#."io.k8s.api.rbac.v1beta1.Role"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "RoleList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// RoleRef contains information that points to the role being used
	#: "io.k8s.api.rbac.v1beta1.RoleRef": {
		// APIGroup is the group for the resource being referenced
		apiGroup!: string

		// Kind is the type of resource being referenced
		kind!: string

		// Name is the name of resource being referenced
		name!: string
		...
	}

	// Subject contains a reference to the object or user identities a
	// role binding applies to. This can either hold a direct API
	// object reference, or a value for non-objects such as user and
	// group names.
	#: "io.k8s.api.rbac.v1beta1.Subject": {
		// APIGroup holds the API group of the referenced subject.
		// Defaults to "" for ServiceAccount subjects. Defaults to
		// "rbac.authorization.k8s.io" for User and Group subjects.
		apiGroup?: string

		// Kind of object being referenced. Values defined by this API
		// group are "User", "Group", and "ServiceAccount". If the
		// Authorizer does not recognized the kind value, the Authorizer
		// should report an error.
		kind!: string

		// Name of the object being referenced.
		name!: string

		// Namespace of the referenced object. If the object kind is
		// non-namespace, such as "User" or "Group", and this value is
		// not empty the Authorizer should report an error.
		namespace?: string
		...
	}

	// PriorityClass defines mapping from a priority class name to the
	// priority integer value. The value can be any valid integer.
	#: "io.k8s.api.scheduling.v1.PriorityClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// description is an arbitrary string that usually provides
		// guidelines on when this priority class should be used.
		description?: string

		// globalDefault specifies whether this PriorityClass should be
		// considered as the default priority for pods that do not have
		// any priority class. Only one PriorityClass can be marked as
		// `globalDefault`. However, if more than one PriorityClasses
		// exists with their `globalDefault` field set to true, the
		// smallest value of such global default PriorityClasses will be
		// used as the default priority.
		globalDefault?: bool

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// PreemptionPolicy is the Policy for preempting pods with lower
		// priority. One of Never, PreemptLowerPriority. Defaults to
		// PreemptLowerPriority if unset. This field is alpha-level and
		// is only honored by servers that enable the
		// NonPreemptingPriority feature.
		preemptionPolicy?: string

		// The value of this priority class. This is the actual priority
		// that pods receive when they have the name of this class in
		// their pod spec.
		value!: int
		...
	}

	// PriorityClassList is a collection of priority classes.
	#: "io.k8s.api.scheduling.v1.PriorityClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of PriorityClasses
		items!: [...#."io.k8s.api.scheduling.v1.PriorityClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// DEPRECATED - This group version of PriorityClass is deprecated
	// by scheduling.k8s.io/v1/PriorityClass. PriorityClass defines
	// mapping from a priority class name to the priority integer
	// value. The value can be any valid integer.
	#: "io.k8s.api.scheduling.v1alpha1.PriorityClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// description is an arbitrary string that usually provides
		// guidelines on when this priority class should be used.
		description?: string

		// globalDefault specifies whether this PriorityClass should be
		// considered as the default priority for pods that do not have
		// any priority class. Only one PriorityClass can be marked as
		// `globalDefault`. However, if more than one PriorityClasses
		// exists with their `globalDefault` field set to true, the
		// smallest value of such global default PriorityClasses will be
		// used as the default priority.
		globalDefault?: bool

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// PreemptionPolicy is the Policy for preempting pods with lower
		// priority. One of Never, PreemptLowerPriority. Defaults to
		// PreemptLowerPriority if unset. This field is alpha-level and
		// is only honored by servers that enable the
		// NonPreemptingPriority feature.
		preemptionPolicy?: string

		// The value of this priority class. This is the actual priority
		// that pods receive when they have the name of this class in
		// their pod spec.
		value!: int
		...
	}

	// PriorityClassList is a collection of priority classes.
	#: "io.k8s.api.scheduling.v1alpha1.PriorityClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of PriorityClasses
		items!: [...#."io.k8s.api.scheduling.v1alpha1.PriorityClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// DEPRECATED - This group version of PriorityClass is deprecated
	// by scheduling.k8s.io/v1/PriorityClass. PriorityClass defines
	// mapping from a priority class name to the priority integer
	// value. The value can be any valid integer.
	#: "io.k8s.api.scheduling.v1beta1.PriorityClass": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// description is an arbitrary string that usually provides
		// guidelines on when this priority class should be used.
		description?: string

		// globalDefault specifies whether this PriorityClass should be
		// considered as the default priority for pods that do not have
		// any priority class. Only one PriorityClass can be marked as
		// `globalDefault`. However, if more than one PriorityClasses
		// exists with their `globalDefault` field set to true, the
		// smallest value of such global default PriorityClasses will be
		// used as the default priority.
		globalDefault?: bool

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// PreemptionPolicy is the Policy for preempting pods with lower
		// priority. One of Never, PreemptLowerPriority. Defaults to
		// PreemptLowerPriority if unset. This field is alpha-level and
		// is only honored by servers that enable the
		// NonPreemptingPriority feature.
		preemptionPolicy?: string

		// The value of this priority class. This is the actual priority
		// that pods receive when they have the name of this class in
		// their pod spec.
		value!: int
		...
	}

	// PriorityClassList is a collection of priority classes.
	#: "io.k8s.api.scheduling.v1beta1.PriorityClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of PriorityClasses
		items!: [...#."io.k8s.api.scheduling.v1beta1.PriorityClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PriorityClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodPreset is a policy resource that defines additional runtime
	// requirements for a Pod.
	#: "io.k8s.api.settings.v1alpha1.PodPreset": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodPreset"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.api.settings.v1alpha1.PodPresetSpec"
		...
	}

	// PodPresetList is a list of PodPreset objects.
	#: "io.k8s.api.settings.v1alpha1.PodPresetList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is a list of schema objects.
		items!: [...#."io.k8s.api.settings.v1alpha1.PodPreset"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "PodPresetList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// PodPresetSpec is a description of a pod preset.
	#: "io.k8s.api.settings.v1alpha1.PodPresetSpec": {
		// Env defines the collection of EnvVar to inject into containers.
		env?: [...#."io.k8s.api.core.v1.EnvVar"]

		// EnvFrom defines the collection of EnvFromSource to inject into
		// containers.
		envFrom?: [...#."io.k8s.api.core.v1.EnvFromSource"]
		selector?: #."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector"

		// VolumeMounts defines the collection of VolumeMount to inject
		// into containers.
		volumeMounts?: [...#."io.k8s.api.core.v1.VolumeMount"]

		// Volumes defines the collection of Volume to inject into the
		// pod.
		volumes?: [...#."io.k8s.api.core.v1.Volume"]
		...
	}

	// CSIDriver captures information about a Container Storage
	// Interface (CSI) volume driver deployed on the cluster.
	// Kubernetes attach detach controller uses this object to
	// determine whether attach is required. Kubelet uses this object
	// to determine whether pod information needs to be passed on
	// mount. CSIDriver objects are non-namespaced.
	#: "io.k8s.api.storage.v1.CSIDriver": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSIDriver"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1.CSIDriverSpec"
		...
	}

	// CSIDriverList is a collection of CSIDriver objects.
	#: "io.k8s.api.storage.v1.CSIDriverList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CSIDriver
		items!: [...#."io.k8s.api.storage.v1.CSIDriver"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSIDriverList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CSIDriverSpec is the specification of a CSIDriver.
	#: "io.k8s.api.storage.v1.CSIDriverSpec": {
		// attachRequired indicates this CSI volume driver requires an
		// attach operation (because it implements the CSI
		// ControllerPublishVolume() method), and that the Kubernetes
		// attach detach controller should call the attach volume
		// interface which checks the volumeattachment status and waits
		// until the volume is attached before proceeding to mounting.
		// The CSI external-attacher coordinates with CSI volume driver
		// and updates the volumeattachment status when the attach
		// operation is complete. If the CSIDriverRegistry feature gate
		// is enabled and the value is specified to false, the attach
		// operation will be skipped. Otherwise the attach operation will
		// be called.
		attachRequired?: bool

		// If set to true, podInfoOnMount indicates this CSI volume driver
		// requires additional pod information (like podName, podUID,
		// etc.) during mount operations. If set to false, pod
		// information will not be passed on mount. Default is false. The
		// CSI driver specifies podInfoOnMount as part of driver
		// deployment. If true, Kubelet will pass pod information as
		// VolumeContext in the CSI NodePublishVolume() calls. The CSI
		// driver is responsible for parsing and validating the
		// information passed in as VolumeContext. The following
		// VolumeConext will be passed if podInfoOnMount is set to true.
		// This list might grow, but the prefix will be used.
		// "csi.storage.k8s.io/pod.name": pod.Name
		// "csi.storage.k8s.io/pod.namespace": pod.Namespace
		// "csi.storage.k8s.io/pod.uid": string(pod.UID)
		// "csi.storage.k8s.io/ephemeral": "true" iff the volume is an
		// ephemeral inline volume
		// defined by a CSIVolumeSource, otherwise "false"
		//
		// "csi.storage.k8s.io/ephemeral" is a new feature in Kubernetes
		// 1.16. It is only required for drivers which support both the
		// "Persistent" and "Ephemeral" VolumeLifecycleMode. Other
		// drivers can leave pod info disabled and/or ignore this field.
		// As Kubernetes 1.15 doesn't support this field, drivers can
		// only support one mode when deployed on such a cluster and the
		// deployment determines which mode that is, for example via a
		// command line parameter of the driver.
		podInfoOnMount?: bool

		// volumeLifecycleModes defines what kind of volumes this CSI
		// volume driver supports. The default if the list is empty is
		// "Persistent", which is the usage defined by the CSI
		// specification and implemented in Kubernetes via the usual
		// PV/PVC mechanism. The other mode is "Ephemeral". In this mode,
		// volumes are defined inline inside the pod spec with
		// CSIVolumeSource and their lifecycle is tied to the lifecycle
		// of that pod. A driver has to be aware of this because it is
		// only going to get a NodePublishVolume call for such a volume.
		// For more information about implementing this mode, see
		// https://kubernetes-csi.github.io/docs/ephemeral-local-volumes.html
		// A driver can support one or more of these modes and more modes
		// may be added in the future. This field is beta.
		volumeLifecycleModes?: [...string]
		...
	}

	// CSINode holds information about all CSI drivers installed on a
	// node. CSI drivers do not need to create the CSINode object
	// directly. As long as they use the node-driver-registrar
	// sidecar container, the kubelet will automatically populate the
	// CSINode object for the CSI driver as part of kubelet plugin
	// registration. CSINode has the same name as a node. If the
	// object is missing, it means either there are no CSI Drivers
	// available on the node, or the Kubelet version is low enough
	// that it doesn't create this object. CSINode has an
	// OwnerReference that points to the corresponding node object.
	#: "io.k8s.api.storage.v1.CSINode": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSINode"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1.CSINodeSpec"
		...
	}

	// CSINodeDriver holds information about the specification of one
	// CSI driver installed on a node
	#: "io.k8s.api.storage.v1.CSINodeDriver": {
		allocatable?: #."io.k8s.api.storage.v1.VolumeNodeResources"

		// This is the name of the CSI driver that this object refers to.
		// This MUST be the same name returned by the CSI GetPluginName()
		// call for that driver.
		name!: string

		// nodeID of the node from the driver point of view. This field
		// enables Kubernetes to communicate with storage systems that do
		// not share the same nomenclature for nodes. For example,
		// Kubernetes may refer to a given node as "node1", but the
		// storage system may refer to the same node as "nodeA". When
		// Kubernetes issues a command to the storage system to attach a
		// volume to a specific node, it can use this field to refer to
		// the node name using the ID that the storage system will
		// understand, e.g. "nodeA" instead of "node1". This field is
		// required.
		nodeID!: string

		// topologyKeys is the list of keys supported by the driver. When
		// a driver is initialized on a cluster, it provides a set of
		// topology keys that it understands (e.g. "company.com/zone",
		// "company.com/region"). When a driver is initialized on a node,
		// it provides the same topology keys along with values. Kubelet
		// will expose these topology keys as labels on its own node
		// object. When Kubernetes does topology aware provisioning, it
		// can use this list to determine which labels it should retrieve
		// from the node object and pass back to the driver. It is
		// possible for different nodes to use different topology keys.
		// This can be empty if driver does not support topology.
		topologyKeys?: [...string]
		...
	}

	// CSINodeList is a collection of CSINode objects.
	#: "io.k8s.api.storage.v1.CSINodeList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CSINode
		items!: [...#."io.k8s.api.storage.v1.CSINode"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSINodeList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CSINodeSpec holds information about the specification of all
	// CSI drivers installed on a node
	#: "io.k8s.api.storage.v1.CSINodeSpec": {
		// drivers is a list of information of all CSI Drivers existing on
		// a node. If all drivers in the list are uninstalled, this can
		// become empty.
		drivers!: [...#."io.k8s.api.storage.v1.CSINodeDriver"]
		...
	}

	// StorageClass describes the parameters for a class of storage
	// for which PersistentVolumes can be dynamically provisioned.
	//
	// StorageClasses are non-namespaced; the name of the storage
	// class according to etcd is in ObjectMeta.Name.
	#: "io.k8s.api.storage.v1.StorageClass": {
		// AllowVolumeExpansion shows whether the storage class allow
		// volume expand
		allowVolumeExpansion?: bool

		// Restrict the node topologies where volumes can be dynamically
		// provisioned. Each volume plugin defines its own supported
		// topology specifications. An empty TopologySelectorTerm list
		// means there is no topology restriction. This field is only
		// honored by servers that enable the VolumeScheduling feature.
		allowedTopologies?: [...#."io.k8s.api.core.v1.TopologySelectorTerm"]

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StorageClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Dynamically provisioned PersistentVolumes of this storage class
		// are created with these mountOptions, e.g. ["ro", "soft"]. Not
		// validated - mount of the PVs will simply fail if one is
		// invalid.
		mountOptions?: [...string]

		// Parameters holds the parameters for the provisioner that should
		// create volumes of this storage class.
		parameters?: [string]: string

		// Provisioner indicates the type of the provisioner.
		provisioner!: string

		// Dynamically provisioned PersistentVolumes of this storage class
		// are created with this reclaimPolicy. Defaults to Delete.
		reclaimPolicy?: string

		// VolumeBindingMode indicates how PersistentVolumeClaims should
		// be provisioned and bound. When unset, VolumeBindingImmediate
		// is used. This field is only honored by servers that enable the
		// VolumeScheduling feature.
		volumeBindingMode?: string
		...
	}

	// StorageClassList is a collection of storage classes.
	#: "io.k8s.api.storage.v1.StorageClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of StorageClasses
		items!: [...#."io.k8s.api.storage.v1.StorageClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StorageClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// VolumeAttachment captures the intent to attach or detach the
	// specified volume to/from the specified node.
	//
	// VolumeAttachment objects are non-namespaced.
	#: "io.k8s.api.storage.v1.VolumeAttachment": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachment"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1.VolumeAttachmentSpec"
		status?:   #."io.k8s.api.storage.v1.VolumeAttachmentStatus"
		...
	}

	// VolumeAttachmentList is a collection of VolumeAttachment
	// objects.
	#: "io.k8s.api.storage.v1.VolumeAttachmentList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of VolumeAttachments
		items!: [...#."io.k8s.api.storage.v1.VolumeAttachment"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachmentList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// VolumeAttachmentSource represents a volume that should be
	// attached. Right now only PersistenVolumes can be attached via
	// external attacher, in future we may allow also inline volumes
	// in pods. Exactly one member can be set.
	#: "io.k8s.api.storage.v1.VolumeAttachmentSource": {
		inlineVolumeSpec?: #."io.k8s.api.core.v1.PersistentVolumeSpec"

		// Name of the persistent volume to attach.
		persistentVolumeName?: string
		...
	}

	// VolumeAttachmentSpec is the specification of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1.VolumeAttachmentSpec": {
		// Attacher indicates the name of the volume driver that MUST
		// handle this request. This is the name returned by
		// GetPluginName().
		attacher!: string

		// The node that the volume should be attached to.
		nodeName!: string
		source!:   #."io.k8s.api.storage.v1.VolumeAttachmentSource"
		...
	}

	// VolumeAttachmentStatus is the status of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1.VolumeAttachmentStatus": {
		attachError?: #."io.k8s.api.storage.v1.VolumeError"

		// Indicates the volume is successfully attached. This field must
		// only be set by the entity completing the attach operation,
		// i.e. the external-attacher.
		attached!: bool

		// Upon successful attach, this field is populated with any
		// information returned by the attach operation that must be
		// passed into subsequent WaitForAttach or Mount calls. This
		// field must only be set by the entity completing the attach
		// operation, i.e. the external-attacher.
		attachmentMetadata?: [string]: string
		detachError?: #."io.k8s.api.storage.v1.VolumeError"
		...
	}

	// VolumeError captures an error encountered during a volume
	// operation.
	#: "io.k8s.api.storage.v1.VolumeError": {
		// String detailing the error encountered during Attach or Detach
		// operation. This string may be logged, so it should not contain
		// sensitive information.
		message?: string
		time?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// VolumeNodeResources is a set of resource limits for scheduling
	// of volumes.
	#: "io.k8s.api.storage.v1.VolumeNodeResources": {
		// Maximum number of unique volumes managed by the CSI driver that
		// can be used on a node. A volume that is both attached and
		// mounted on a node is considered to be used once, not twice.
		// The same rule applies for a unique volume that is shared among
		// multiple pods on the same node. If this field is not
		// specified, then the supported number of volumes on this node
		// is unbounded.
		count?: int
		...
	}

	// VolumeAttachment captures the intent to attach or detach the
	// specified volume to/from the specified node.
	//
	// VolumeAttachment objects are non-namespaced.
	#: "io.k8s.api.storage.v1alpha1.VolumeAttachment": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachment"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1alpha1.VolumeAttachmentSpec"
		status?:   #."io.k8s.api.storage.v1alpha1.VolumeAttachmentStatus"
		...
	}

	// VolumeAttachmentList is a collection of VolumeAttachment
	// objects.
	#: "io.k8s.api.storage.v1alpha1.VolumeAttachmentList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of VolumeAttachments
		items!: [...#."io.k8s.api.storage.v1alpha1.VolumeAttachment"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachmentList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// VolumeAttachmentSource represents a volume that should be
	// attached. Right now only PersistenVolumes can be attached via
	// external attacher, in future we may allow also inline volumes
	// in pods. Exactly one member can be set.
	#: "io.k8s.api.storage.v1alpha1.VolumeAttachmentSource": {
		inlineVolumeSpec?: #."io.k8s.api.core.v1.PersistentVolumeSpec"

		// Name of the persistent volume to attach.
		persistentVolumeName?: string
		...
	}

	// VolumeAttachmentSpec is the specification of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1alpha1.VolumeAttachmentSpec": {
		// Attacher indicates the name of the volume driver that MUST
		// handle this request. This is the name returned by
		// GetPluginName().
		attacher!: string

		// The node that the volume should be attached to.
		nodeName!: string
		source!:   #."io.k8s.api.storage.v1alpha1.VolumeAttachmentSource"
		...
	}

	// VolumeAttachmentStatus is the status of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1alpha1.VolumeAttachmentStatus": {
		attachError?: #."io.k8s.api.storage.v1alpha1.VolumeError"

		// Indicates the volume is successfully attached. This field must
		// only be set by the entity completing the attach operation,
		// i.e. the external-attacher.
		attached!: bool

		// Upon successful attach, this field is populated with any
		// information returned by the attach operation that must be
		// passed into subsequent WaitForAttach or Mount calls. This
		// field must only be set by the entity completing the attach
		// operation, i.e. the external-attacher.
		attachmentMetadata?: [string]: string
		detachError?: #."io.k8s.api.storage.v1alpha1.VolumeError"
		...
	}

	// VolumeError captures an error encountered during a volume
	// operation.
	#: "io.k8s.api.storage.v1alpha1.VolumeError": {
		// String detailing the error encountered during Attach or Detach
		// operation. This string maybe logged, so it should not contain
		// sensitive information.
		message?: string
		time?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// CSIDriver captures information about a Container Storage
	// Interface (CSI) volume driver deployed on the cluster. CSI
	// drivers do not need to create the CSIDriver object directly.
	// Instead they may use the cluster-driver-registrar sidecar
	// container. When deployed with a CSI driver it automatically
	// creates a CSIDriver object representing the driver. Kubernetes
	// attach detach controller uses this object to determine whether
	// attach is required. Kubelet uses this object to determine
	// whether pod information needs to be passed on mount. CSIDriver
	// objects are non-namespaced.
	#: "io.k8s.api.storage.v1beta1.CSIDriver": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSIDriver"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1beta1.CSIDriverSpec"
		...
	}

	// CSIDriverList is a collection of CSIDriver objects.
	#: "io.k8s.api.storage.v1beta1.CSIDriverList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CSIDriver
		items!: [...#."io.k8s.api.storage.v1beta1.CSIDriver"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSIDriverList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CSIDriverSpec is the specification of a CSIDriver.
	#: "io.k8s.api.storage.v1beta1.CSIDriverSpec": {
		// attachRequired indicates this CSI volume driver requires an
		// attach operation (because it implements the CSI
		// ControllerPublishVolume() method), and that the Kubernetes
		// attach detach controller should call the attach volume
		// interface which checks the volumeattachment status and waits
		// until the volume is attached before proceeding to mounting.
		// The CSI external-attacher coordinates with CSI volume driver
		// and updates the volumeattachment status when the attach
		// operation is complete. If the CSIDriverRegistry feature gate
		// is enabled and the value is specified to false, the attach
		// operation will be skipped. Otherwise the attach operation will
		// be called.
		attachRequired?: bool

		// If set to true, podInfoOnMount indicates this CSI volume driver
		// requires additional pod information (like podName, podUID,
		// etc.) during mount operations. If set to false, pod
		// information will not be passed on mount. Default is false. The
		// CSI driver specifies podInfoOnMount as part of driver
		// deployment. If true, Kubelet will pass pod information as
		// VolumeContext in the CSI NodePublishVolume() calls. The CSI
		// driver is responsible for parsing and validating the
		// information passed in as VolumeContext. The following
		// VolumeConext will be passed if podInfoOnMount is set to true.
		// This list might grow, but the prefix will be used.
		// "csi.storage.k8s.io/pod.name": pod.Name
		// "csi.storage.k8s.io/pod.namespace": pod.Namespace
		// "csi.storage.k8s.io/pod.uid": string(pod.UID)
		// "csi.storage.k8s.io/ephemeral": "true" iff the volume is an
		// ephemeral inline volume
		// defined by a CSIVolumeSource, otherwise "false"
		//
		// "csi.storage.k8s.io/ephemeral" is a new feature in Kubernetes
		// 1.16. It is only required for drivers which support both the
		// "Persistent" and "Ephemeral" VolumeLifecycleMode. Other
		// drivers can leave pod info disabled and/or ignore this field.
		// As Kubernetes 1.15 doesn't support this field, drivers can
		// only support one mode when deployed on such a cluster and the
		// deployment determines which mode that is, for example via a
		// command line parameter of the driver.
		podInfoOnMount?: bool

		// VolumeLifecycleModes defines what kind of volumes this CSI
		// volume driver supports. The default if the list is empty is
		// "Persistent", which is the usage defined by the CSI
		// specification and implemented in Kubernetes via the usual
		// PV/PVC mechanism. The other mode is "Ephemeral". In this mode,
		// volumes are defined inline inside the pod spec with
		// CSIVolumeSource and their lifecycle is tied to the lifecycle
		// of that pod. A driver has to be aware of this because it is
		// only going to get a NodePublishVolume call for such a volume.
		// For more information about implementing this mode, see
		// https://kubernetes-csi.github.io/docs/ephemeral-local-volumes.html
		// A driver can support one or more of these modes and more modes
		// may be added in the future.
		volumeLifecycleModes?: [...string]
		...
	}

	// DEPRECATED - This group version of CSINode is deprecated by
	// storage/v1/CSINode. See the release notes for more
	// information. CSINode holds information about all CSI drivers
	// installed on a node. CSI drivers do not need to create the
	// CSINode object directly. As long as they use the
	// node-driver-registrar sidecar container, the kubelet will
	// automatically populate the CSINode object for the CSI driver
	// as part of kubelet plugin registration. CSINode has the same
	// name as a node. If the object is missing, it means either
	// there are no CSI Drivers available on the node, or the Kubelet
	// version is low enough that it doesn't create this object.
	// CSINode has an OwnerReference that points to the corresponding
	// node object.
	#: "io.k8s.api.storage.v1beta1.CSINode": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSINode"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1beta1.CSINodeSpec"
		...
	}

	// CSINodeDriver holds information about the specification of one
	// CSI driver installed on a node
	#: "io.k8s.api.storage.v1beta1.CSINodeDriver": {
		allocatable?: #."io.k8s.api.storage.v1beta1.VolumeNodeResources"

		// This is the name of the CSI driver that this object refers to.
		// This MUST be the same name returned by the CSI GetPluginName()
		// call for that driver.
		name!: string

		// nodeID of the node from the driver point of view. This field
		// enables Kubernetes to communicate with storage systems that do
		// not share the same nomenclature for nodes. For example,
		// Kubernetes may refer to a given node as "node1", but the
		// storage system may refer to the same node as "nodeA". When
		// Kubernetes issues a command to the storage system to attach a
		// volume to a specific node, it can use this field to refer to
		// the node name using the ID that the storage system will
		// understand, e.g. "nodeA" instead of "node1". This field is
		// required.
		nodeID!: string

		// topologyKeys is the list of keys supported by the driver. When
		// a driver is initialized on a cluster, it provides a set of
		// topology keys that it understands (e.g. "company.com/zone",
		// "company.com/region"). When a driver is initialized on a node,
		// it provides the same topology keys along with values. Kubelet
		// will expose these topology keys as labels on its own node
		// object. When Kubernetes does topology aware provisioning, it
		// can use this list to determine which labels it should retrieve
		// from the node object and pass back to the driver. It is
		// possible for different nodes to use different topology keys.
		// This can be empty if driver does not support topology.
		topologyKeys?: [...string]
		...
	}

	// CSINodeList is a collection of CSINode objects.
	#: "io.k8s.api.storage.v1beta1.CSINodeList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items is the list of CSINode
		items!: [...#."io.k8s.api.storage.v1beta1.CSINode"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CSINodeList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CSINodeSpec holds information about the specification of all
	// CSI drivers installed on a node
	#: "io.k8s.api.storage.v1beta1.CSINodeSpec": {
		// drivers is a list of information of all CSI Drivers existing on
		// a node. If all drivers in the list are uninstalled, this can
		// become empty.
		drivers!: [...#."io.k8s.api.storage.v1beta1.CSINodeDriver"]
		...
	}

	// StorageClass describes the parameters for a class of storage
	// for which PersistentVolumes can be dynamically provisioned.
	//
	// StorageClasses are non-namespaced; the name of the storage
	// class according to etcd is in ObjectMeta.Name.
	#: "io.k8s.api.storage.v1beta1.StorageClass": {
		// AllowVolumeExpansion shows whether the storage class allow
		// volume expand
		allowVolumeExpansion?: bool

		// Restrict the node topologies where volumes can be dynamically
		// provisioned. Each volume plugin defines its own supported
		// topology specifications. An empty TopologySelectorTerm list
		// means there is no topology restriction. This field is only
		// honored by servers that enable the VolumeScheduling feature.
		allowedTopologies?: [...#."io.k8s.api.core.v1.TopologySelectorTerm"]

		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StorageClass"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"

		// Dynamically provisioned PersistentVolumes of this storage class
		// are created with these mountOptions, e.g. ["ro", "soft"]. Not
		// validated - mount of the PVs will simply fail if one is
		// invalid.
		mountOptions?: [...string]

		// Parameters holds the parameters for the provisioner that should
		// create volumes of this storage class.
		parameters?: [string]: string

		// Provisioner indicates the type of the provisioner.
		provisioner!: string

		// Dynamically provisioned PersistentVolumes of this storage class
		// are created with this reclaimPolicy. Defaults to Delete.
		reclaimPolicy?: string

		// VolumeBindingMode indicates how PersistentVolumeClaims should
		// be provisioned and bound. When unset, VolumeBindingImmediate
		// is used. This field is only honored by servers that enable the
		// VolumeScheduling feature.
		volumeBindingMode?: string
		...
	}

	// StorageClassList is a collection of storage classes.
	#: "io.k8s.api.storage.v1beta1.StorageClassList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of StorageClasses
		items!: [...#."io.k8s.api.storage.v1beta1.StorageClass"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "StorageClassList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// VolumeAttachment captures the intent to attach or detach the
	// specified volume to/from the specified node.
	//
	// VolumeAttachment objects are non-namespaced.
	#: "io.k8s.api.storage.v1beta1.VolumeAttachment": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachment"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.api.storage.v1beta1.VolumeAttachmentSpec"
		status?:   #."io.k8s.api.storage.v1beta1.VolumeAttachmentStatus"
		...
	}

	// VolumeAttachmentList is a collection of VolumeAttachment
	// objects.
	#: "io.k8s.api.storage.v1beta1.VolumeAttachmentList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Items is the list of VolumeAttachments
		items!: [...#."io.k8s.api.storage.v1beta1.VolumeAttachment"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "VolumeAttachmentList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// VolumeAttachmentSource represents a volume that should be
	// attached. Right now only PersistenVolumes can be attached via
	// external attacher, in future we may allow also inline volumes
	// in pods. Exactly one member can be set.
	#: "io.k8s.api.storage.v1beta1.VolumeAttachmentSource": {
		inlineVolumeSpec?: #."io.k8s.api.core.v1.PersistentVolumeSpec"

		// Name of the persistent volume to attach.
		persistentVolumeName?: string
		...
	}

	// VolumeAttachmentSpec is the specification of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1beta1.VolumeAttachmentSpec": {
		// Attacher indicates the name of the volume driver that MUST
		// handle this request. This is the name returned by
		// GetPluginName().
		attacher!: string

		// The node that the volume should be attached to.
		nodeName!: string
		source!:   #."io.k8s.api.storage.v1beta1.VolumeAttachmentSource"
		...
	}

	// VolumeAttachmentStatus is the status of a VolumeAttachment
	// request.
	#: "io.k8s.api.storage.v1beta1.VolumeAttachmentStatus": {
		attachError?: #."io.k8s.api.storage.v1beta1.VolumeError"

		// Indicates the volume is successfully attached. This field must
		// only be set by the entity completing the attach operation,
		// i.e. the external-attacher.
		attached!: bool

		// Upon successful attach, this field is populated with any
		// information returned by the attach operation that must be
		// passed into subsequent WaitForAttach or Mount calls. This
		// field must only be set by the entity completing the attach
		// operation, i.e. the external-attacher.
		attachmentMetadata?: [string]: string
		detachError?: #."io.k8s.api.storage.v1beta1.VolumeError"
		...
	}

	// VolumeError captures an error encountered during a volume
	// operation.
	#: "io.k8s.api.storage.v1beta1.VolumeError": {
		// String detailing the error encountered during Attach or Detach
		// operation. This string may be logged, so it should not contain
		// sensitive information.
		message?: string
		time?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// VolumeNodeResources is a set of resource limits for scheduling
	// of volumes.
	#: "io.k8s.api.storage.v1beta1.VolumeNodeResources": {
		// Maximum number of unique volumes managed by the CSI driver that
		// can be used on a node. A volume that is both attached and
		// mounted on a node is considered to be used once, not twice.
		// The same rule applies for a unique volume that is shared among
		// multiple pods on the same node. If this field is nil, then the
		// supported number of volumes on this node is unbounded.
		count?: int
		...
	}

	// CustomResourceColumnDefinition specifies a column for server
	// side printing.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceColumnDefinition": {
		// description is a human readable description of this column.
		description?: string

		// format is an optional OpenAPI type definition for this column.
		// The 'name' format is applied to the primary identifier column
		// to assist in clients identifying column is the resource name.
		// See
		// https://github.com/OAI/OpenAPI-Specification/blob/master/versions/2.0.md#data-types
		// for details.
		format?: string

		// jsonPath is a simple JSON path (i.e. with array notation) which
		// is evaluated against each custom resource to produce the value
		// for this column.
		jsonPath!: string

		// name is a human readable name for the column.
		name!: string

		// priority is an integer defining the relative importance of this
		// column compared to others. Lower numbers are considered higher
		// priority. Columns that may be omitted in limited space
		// scenarios should be given a priority greater than 0.
		priority?: int

		// type is an OpenAPI type definition for this column. See
		// https://github.com/OAI/OpenAPI-Specification/blob/master/versions/2.0.md#data-types
		// for details.
		type!: string
		...
	}

	// CustomResourceConversion describes how to convert different
	// versions of a CR.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceConversion": {
		// strategy specifies how custom resources are converted between
		// versions. Allowed values are: - `None`: The converter only
		// change the apiVersion and would not touch any other field in
		// the custom resource. - `Webhook`: API Server will call to an
		// external webhook to do the conversion. Additional information
		// is needed for this option. This requires
		// spec.preserveUnknownFields to be false, and
		// spec.conversion.webhook to be set.
		strategy!: string
		webhook?:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.WebhookConversion"
		...
	}

	// CustomResourceDefinition represents a resource that should be
	// exposed on the API server. Its name MUST be in the format
	// <.spec.name>.<.spec.group>.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinition": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CustomResourceDefinition"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionSpec"
		status?:   #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionStatus"
		...
	}

	// CustomResourceDefinitionCondition contains details for the
	// current condition of this pod.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// message is a human-readable message indicating details about
		// last transition.
		message?: string

		// reason is a unique, one-word, CamelCase reason for the
		// condition's last transition.
		reason?: string

		// status is the status of the condition. Can be True, False,
		// Unknown.
		status!: string

		// type is the type of the condition. Types include Established,
		// NamesAccepted and Terminating.
		type!: string
		...
	}

	// CustomResourceDefinitionList is a list of
	// CustomResourceDefinition objects.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items list individual CustomResourceDefinition objects
		items!: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinition"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CustomResourceDefinitionList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CustomResourceDefinitionNames indicates the names to serve this
	// CustomResourceDefinition
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionNames": {
		// categories is a list of grouped resources this custom resource
		// belongs to (e.g. 'all'). This is published in API discovery
		// documents, and used by clients to support invocations like
		// `kubectl get all`.
		categories?: [...string]

		// kind is the serialized kind of the resource. It is normally
		// CamelCase and singular. Custom resource instances will use
		// this value as the `kind` attribute in API calls.
		kind!: string

		// listKind is the serialized kind of the list for this resource.
		// Defaults to "`kind`List".
		listKind?: string

		// plural is the plural name of the resource to serve. The custom
		// resources are served under
		// `/apis/<group>/<version>/.../<plural>`. Must match the name of
		// the CustomResourceDefinition (in the form
		// `<names.plural>.<group>`). Must be all lowercase.
		plural!: string

		// shortNames are short names for the resource, exposed in API
		// discovery documents, and used by clients to support
		// invocations like `kubectl get <shortname>`. It must be all
		// lowercase.
		shortNames?: [...string]

		// singular is the singular name of the resource. It must be all
		// lowercase. Defaults to lowercased `kind`.
		singular?: string
		...
	}

	// CustomResourceDefinitionSpec describes how a user wants their
	// resource to appear
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionSpec": {
		conversion?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceConversion"

		// group is the API group of the defined custom resource. The
		// custom resources are served under `/apis/<group>/...`. Must
		// match the name of the CustomResourceDefinition (in the form
		// `<names.plural>.<group>`).
		group!: string
		names!: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionNames"

		// preserveUnknownFields indicates that object fields which are
		// not specified in the OpenAPI schema should be preserved when
		// persisting to storage. apiVersion, kind, metadata and known
		// fields inside metadata are always preserved. This field is
		// deprecated in favor of setting `x-preserve-unknown-fields` to
		// true in `spec.versions[*].schema.openAPIV3Schema`. See
		// https://kubernetes.io/docs/tasks/access-kubernetes-api/custom-resources/custom-resource-definitions/#pruning-versus-preserving-unknown-fields
		// for details.
		preserveUnknownFields?: bool

		// scope indicates whether the defined custom resource is cluster-
		// or namespace-scoped. Allowed values are `Cluster` and
		// `Namespaced`.
		scope!: string

		// versions is the list of all API versions of the defined custom
		// resource. Version names are used to compute the order in which
		// served versions are listed in API discovery. If the version
		// string is "kube-like", it will sort above non "kube-like"
		// version strings, which are ordered lexicographically.
		// "Kube-like" versions start with a "v", then are followed by a
		// number (the major version), then optionally the string "alpha"
		// or "beta" and another number (the minor version). These are
		// sorted first by GA > beta > alpha (where GA is a version with
		// no suffix such as beta or alpha), and then by comparing major
		// version, then minor version. An example sorted list of
		// versions: v10, v2, v1, v11beta2, v10beta3, v3beta1, v12alpha1,
		// v11alpha2, foo1, foo10.
		versions!: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionVersion"]
		...
	}

	// CustomResourceDefinitionStatus indicates the state of the
	// CustomResourceDefinition
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionStatus": {
		acceptedNames?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionNames"

		// conditions indicate state for particular aspects of a
		// CustomResourceDefinition
		conditions?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionCondition"]

		// storedVersions lists all versions of CustomResources that were
		// ever persisted. Tracking these versions allows a migration
		// path for stored versions in etcd. The field is mutable so a
		// migration controller can finish a migration to another version
		// (ensuring no old objects are left in storage), and then remove
		// the rest of the versions from this list. Versions may not be
		// removed from `spec.versions` while they exist in this list.
		storedVersions?: [...string]
		...
	}

	// CustomResourceDefinitionVersion describes a version for CRD.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceDefinitionVersion": {
		// additionalPrinterColumns specifies additional columns returned
		// in Table output. See
		// https://kubernetes.io/docs/reference/using-api/api-concepts/#receiving-resources-as-tables
		// for details. If no columns are specified, a single column
		// displaying the age of the custom resource is used.
		additionalPrinterColumns?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceColumnDefinition"]

		// name is the version name, e.g. "v1", "v2beta1", etc. The custom
		// resources are served under this version at
		// `/apis/<group>/<version>/...` if `served` is true.
		name!:   string
		schema?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceValidation"

		// served is a flag enabling/disabling this version from being
		// served via REST APIs
		served!: bool

		// storage indicates this version should be used when persisting
		// custom resources to storage. There must be exactly one version
		// with storage=true.
		storage!:      bool
		subresources?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresources"
		...
	}

	// CustomResourceSubresourceScale defines how to serve the scale
	// subresource for CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresourceScale": {
		// labelSelectorPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `status.selector`. Only
		// JSON paths without the array notation are allowed. Must be a
		// JSON Path under `.status` or `.spec`. Must be set to work with
		// HorizontalPodAutoscaler. The field pointed by this JSON path
		// must be a string field (not a complex selector struct) which
		// contains a serialized label selector in string form. More
		// info:
		// https://kubernetes.io/docs/tasks/access-kubernetes-api/custom-resources/custom-resource-definitions#scale-subresource
		// If there is no value under the given path in the custom
		// resource, the `status.selector` value in the `/scale`
		// subresource will default to the empty string.
		labelSelectorPath?: string

		// specReplicasPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `spec.replicas`. Only JSON
		// paths without the array notation are allowed. Must be a JSON
		// Path under `.spec`. If there is no value under the given path
		// in the custom resource, the `/scale` subresource will return
		// an error on GET.
		specReplicasPath!: string

		// statusReplicasPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `status.replicas`. Only
		// JSON paths without the array notation are allowed. Must be a
		// JSON Path under `.status`. If there is no value under the
		// given path in the custom resource, the `status.replicas` value
		// in the `/scale` subresource will default to 0.
		statusReplicasPath!: string
		...
	}

	// CustomResourceSubresourceStatus defines how to serve the status
	// subresource for CustomResources. Status is represented by the
	// `.status` JSON path inside of a CustomResource. When set, *
	// exposes a /status subresource for the custom resource * PUT
	// requests to the /status subresource take a custom resource
	// object, and ignore changes to anything except the status
	// stanza * PUT/POST/PATCH requests to the custom resource ignore
	// changes to the status stanza
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresourceStatus": {
		...
	}

	// CustomResourceSubresources defines the status and scale
	// subresources for CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresources": {
		scale?:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresourceScale"
		status?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceSubresourceStatus"
		...
	}

	// CustomResourceValidation is a list of validation methods for
	// CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.CustomResourceValidation": {
		openAPIV3Schema?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"
		...
	}

	// ExternalDocumentation allows referencing an external resource
	// for extended documentation.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.ExternalDocumentation": {
		description?: string
		url?:         string
		...
	}

	// JSON represents any valid JSON value. These types are
	// supported: bool, int64, float64, string, []interface{},
	// map[string]interface{} and nil.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSON": _

	// JSONSchemaProps is a JSON-Schema following Specification Draft
	// 4 (http://json-schema.org/).
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps": {
		$schema?:              string
		$ref?:                 string
		additionalItems?:      #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrBool"
		additionalProperties?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrBool"
		allOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"]
		anyOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"]
		default?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSON"
		definitions?: [string]:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"
		dependencies?: [string]: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrStringArray"
		description?: string
		enum?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSON"]
		example?:          #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSON"
		exclusiveMaximum?: bool
		exclusiveMinimum?: bool
		externalDocs?:     #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.ExternalDocumentation"

		// format is an OpenAPI v3 format string. Unknown formats are
		// ignored. The following formats are validated:
		//
		// - bsonobjectid: a bson object ID, i.e. a 24 characters hex
		// string - uri: an URI as parsed by Golang
		// net/url.ParseRequestURI - email: an email address as parsed by
		// Golang net/mail.ParseAddress - hostname: a valid
		// representation for an Internet host name, as defined by RFC
		// 1034, section 3.1 [RFC1034]. - ipv4: an IPv4 IP as parsed by
		// Golang net.ParseIP - ipv6: an IPv6 IP as parsed by Golang
		// net.ParseIP - cidr: a CIDR as parsed by Golang net.ParseCIDR -
		// mac: a MAC address as parsed by Golang net.ParseMAC - uuid: an
		// UUID that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?[0-9a-f]{4}-?[0-9a-f]{4}-?[0-9a-f]{12}$
		// - uuid3: an UUID3 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?3[0-9a-f]{3}-?[0-9a-f]{4}-?[0-9a-f]{12}$
		// - uuid4: an UUID4 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?4[0-9a-f]{3}-?[89ab][0-9a-f]{3}-?[0-9a-f]{12}$
		// - uuid5: an UUID5 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?5[0-9a-f]{3}-?[89ab][0-9a-f]{3}-?[0-9a-f]{12}$
		// - isbn: an ISBN10 or ISBN13 number string like "0321751043" or
		// "978-0321751041" - isbn10: an ISBN10 number string like
		// "0321751043" - isbn13: an ISBN13 number string like
		// "978-0321751041" - creditcard: a credit card number defined by
		// the regex
		// ^(?:4[0-9]{12}(?:[0-9]{3})?|5[1-5][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\d{3})\d{11})$
		// with any non digit characters mixed in - ssn: a U.S. social
		// security number following the regex ^\d{3}[- ]?\d{2}[-
		// ]?\d{4}$ - hexcolor: an hexadecimal color code like "#FFFFFF:
		// following the regex ^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$ -
		// rgbcolor: an RGB color code like rgb like "rgb(255,255,2559" -
		// byte: base64 encoded binary data - password: any kind of
		// string - date: a date string like "2006-01-02" as defined by
		// full-date in RFC3339 - duration: a duration string like "22
		// ns" as parsed by Golang time.ParseDuration or compatible with
		// Scala duration format - datetime: a date time string like
		// "2014-12-15T19:30:20.000Z" as defined by date-time in RFC3339.
		format?:        string
		id?:            string
		items?:         #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrArray"
		maxItems?:      int
		maxLength?:     int
		maxProperties?: int
		maximum?:       number
		minItems?:      int
		minLength?:     int
		minProperties?: int
		minimum?:       number
		multipleOf?:    number
		not?:           #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"
		nullable?:      bool
		oneOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"]
		pattern?: string
		patternProperties?: [string]: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"
		properties?: [string]:        #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaProps"
		required?: [...string]
		title?:       string
		type?:        string
		uniqueItems?: bool

		// x-kubernetes-embedded-resource defines that the value is an
		// embedded Kubernetes runtime.Object, with TypeMeta and
		// ObjectMeta. The type must be object. It is allowed to further
		// restrict the embedded object. kind, apiVersion and metadata
		// are validated automatically.
		// x-kubernetes-preserve-unknown-fields is allowed to be true,
		// but does not have to be if the object is fully specified (up
		// to kind, apiVersion, metadata).
		"x-kubernetes-embedded-resource"?: bool

		// x-kubernetes-int-or-string specifies that this value is either
		// an integer or a string. If this is true, an empty type is
		// allowed and type as child of anyOf is permitted if following
		// one of the following patterns:
		//
		// 1) anyOf:
		// - type: integer
		// - type: string
		// 2) allOf:
		// - anyOf:
		// - type: integer
		// - type: string
		// - ... zero or more
		"x-kubernetes-int-or-string"?: bool

		// x-kubernetes-list-map-keys annotates an array with the
		// x-kubernetes-list-type `map` by specifying the keys used as
		// the index of the map.
		//
		// This tag MUST only be used on lists that have the
		// "x-kubernetes-list-type" extension set to "map". Also, the
		// values specified for this attribute must be a scalar typed
		// field of the child structure (no nesting is supported).
		//
		// The properties specified must either be required or have a
		// default value, to ensure those properties are present for all
		// list items.
		"x-kubernetes-list-map-keys"?: [...string]

		// x-kubernetes-list-type annotates an array to further describe
		// its topology. This extension must only be used on lists and
		// may have 3 possible values:
		//
		// 1) `atomic`: the list is treated as a single entity, like a
		// scalar.
		// Atomic lists will be entirely replaced when updated. This
		// extension
		// may be used on any type of list (struct, scalar, ...).
		// 2) `set`:
		// Sets are lists that must not have multiple items with the same
		// value. Each
		// value must be a scalar, an object with x-kubernetes-map-type
		// `atomic` or an
		// array with x-kubernetes-list-type `atomic`.
		// 3) `map`:
		// These lists are like maps in that their elements have a
		// non-index key
		// used to identify them. Order is preserved upon merge. The map
		// tag
		// must only be used on a list with elements of type object.
		// Defaults to atomic for arrays.
		"x-kubernetes-list-type"?: string

		// x-kubernetes-map-type annotates an object to further describe
		// its topology. This extension must only be used when type is
		// object and may have 2 possible values:
		//
		// 1) `granular`:
		// These maps are actual maps (key-value pairs) and each fields
		// are independent
		// from each other (they can each be manipulated by separate
		// actors). This is
		// the default behaviour for all maps.
		// 2) `atomic`: the list is treated as a single entity, like a
		// scalar.
		// Atomic maps will be entirely replaced when updated.
		"x-kubernetes-map-type"?: string

		// x-kubernetes-preserve-unknown-fields stops the API server
		// decoding step from pruning fields which are not specified in
		// the validation schema. This affects fields recursively, but
		// switches back to normal pruning behaviour if nested properties
		// or additionalProperties are specified in the schema. This can
		// either be true or undefined. False is forbidden.
		"x-kubernetes-preserve-unknown-fields"?: bool
		...
	}

	// JSONSchemaPropsOrArray represents a value that can either be a
	// JSONSchemaProps or an array of JSONSchemaProps. Mainly here
	// for serialization purposes.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrArray": _

	// JSONSchemaPropsOrBool represents JSONSchemaProps or a boolean
	// value. Defaults to true for the boolean property.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrBool": _

	// JSONSchemaPropsOrStringArray represents a JSONSchemaProps or a
	// string array.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.JSONSchemaPropsOrStringArray": _

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.ServiceReference": {
		// name is the name of the service. Required
		name!: string

		// namespace is the namespace of the service. Required
		namespace!: string

		// path is an optional URL path at which the webhook will be
		// contacted.
		path?: string

		// port is an optional service port at which the webhook will be
		// contacted. `port` should be a valid port number (1-65535,
		// inclusive). Defaults to 443 for backward compatibility.
		port?: int
		...
	}

	// WebhookClientConfig contains the information to make a TLS
	// connection with the webhook.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.WebhookClientConfig": {
		// caBundle is a PEM encoded CA bundle which will be used to
		// validate the webhook's server certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string
		service?:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.ServiceReference"

		// url gives the location of the webhook, in standard URL form
		// (`scheme://host:port/path`). Exactly one of `url` or `service`
		// must be specified.
		//
		// The `host` should not refer to a service running in the
		// cluster; use the `service` field instead. The host might be
		// resolved via external DNS in some apiservers (e.g.,
		// `kube-apiserver` cannot resolve in-cluster DNS as that would
		// be a layering violation). `host` may also be an IP address.
		//
		// Please note that using `localhost` or `127.0.0.1` as a `host`
		// is risky unless you take great care to run this webhook on all
		// hosts which run an apiserver which might need to make calls to
		// this webhook. Such installs are likely to be non-portable,
		// i.e., not easy to turn up in a new cluster.
		//
		// The scheme must be "https"; the URL must begin with "https://".
		//
		// A path is optional, and if present may be any string
		// permissible in a URL. You may use the path to pass an
		// arbitrary string to the webhook, for example, a cluster
		// identifier.
		//
		// Attempting to use a user or basic auth e.g. "user:password@" is
		// not allowed. Fragments ("#...") and query parameters ("?...")
		// are not allowed, either.
		url?: string
		...
	}

	// WebhookConversion describes how to call a conversion webhook
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.WebhookConversion": {
		clientConfig?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1.WebhookClientConfig"

		// conversionReviewVersions is an ordered list of preferred
		// `ConversionReview` versions the Webhook expects. The API
		// server will use the first version in the list which it
		// supports. If none of the versions specified in this list are
		// supported by API server, conversion will fail for the custom
		// resource. If a persisted Webhook configuration specifies
		// allowed versions and does not include any versions known to
		// the API Server, calls to the webhook will fail.
		conversionReviewVersions!: [...string]
		...
	}

	// CustomResourceColumnDefinition specifies a column for server
	// side printing.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceColumnDefinition": {
		// JSONPath is a simple JSON path (i.e. with array notation) which
		// is evaluated against each custom resource to produce the value
		// for this column.
		JSONPath!: string

		// description is a human readable description of this column.
		description?: string

		// format is an optional OpenAPI type definition for this column.
		// The 'name' format is applied to the primary identifier column
		// to assist in clients identifying column is the resource name.
		// See
		// https://github.com/OAI/OpenAPI-Specification/blob/master/versions/2.0.md#data-types
		// for details.
		format?: string

		// name is a human readable name for the column.
		name!: string

		// priority is an integer defining the relative importance of this
		// column compared to others. Lower numbers are considered higher
		// priority. Columns that may be omitted in limited space
		// scenarios should be given a priority greater than 0.
		priority?: int

		// type is an OpenAPI type definition for this column. See
		// https://github.com/OAI/OpenAPI-Specification/blob/master/versions/2.0.md#data-types
		// for details.
		type!: string
		...
	}

	// CustomResourceConversion describes how to convert different
	// versions of a CR.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceConversion": {
		// conversionReviewVersions is an ordered list of preferred
		// `ConversionReview` versions the Webhook expects. The API
		// server will use the first version in the list which it
		// supports. If none of the versions specified in this list are
		// supported by API server, conversion will fail for the custom
		// resource. If a persisted Webhook configuration specifies
		// allowed versions and does not include any versions known to
		// the API Server, calls to the webhook will fail. Defaults to
		// `["v1beta1"]`.
		conversionReviewVersions?: [...string]

		// strategy specifies how custom resources are converted between
		// versions. Allowed values are: - `None`: The converter only
		// change the apiVersion and would not touch any other field in
		// the custom resource. - `Webhook`: API Server will call to an
		// external webhook to do the conversion. Additional information
		// is needed for this option. This requires
		// spec.preserveUnknownFields to be false, and
		// spec.conversion.webhookClientConfig to be set.
		strategy!:            string
		webhookClientConfig?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.WebhookClientConfig"
		...
	}

	// CustomResourceDefinition represents a resource that should be
	// exposed on the API server. Its name MUST be in the format
	// <.spec.name>.<.spec.group>. Deprecated in v1.16, planned for
	// removal in v1.19. Use apiextensions.k8s.io/v1
	// CustomResourceDefinition instead.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinition": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CustomResourceDefinition"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec!:     #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionSpec"
		status?:   #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionStatus"
		...
	}

	// CustomResourceDefinitionCondition contains details for the
	// current condition of this pod.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// message is a human-readable message indicating details about
		// last transition.
		message?: string

		// reason is a unique, one-word, CamelCase reason for the
		// condition's last transition.
		reason?: string

		// status is the status of the condition. Can be True, False,
		// Unknown.
		status!: string

		// type is the type of the condition. Types include Established,
		// NamesAccepted and Terminating.
		type!: string
		...
	}

	// CustomResourceDefinitionList is a list of
	// CustomResourceDefinition objects.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// items list individual CustomResourceDefinition objects
		items!: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinition"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "CustomResourceDefinitionList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// CustomResourceDefinitionNames indicates the names to serve this
	// CustomResourceDefinition
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionNames": {
		// categories is a list of grouped resources this custom resource
		// belongs to (e.g. 'all'). This is published in API discovery
		// documents, and used by clients to support invocations like
		// `kubectl get all`.
		categories?: [...string]

		// kind is the serialized kind of the resource. It is normally
		// CamelCase and singular. Custom resource instances will use
		// this value as the `kind` attribute in API calls.
		kind!: string

		// listKind is the serialized kind of the list for this resource.
		// Defaults to "`kind`List".
		listKind?: string

		// plural is the plural name of the resource to serve. The custom
		// resources are served under
		// `/apis/<group>/<version>/.../<plural>`. Must match the name of
		// the CustomResourceDefinition (in the form
		// `<names.plural>.<group>`). Must be all lowercase.
		plural!: string

		// shortNames are short names for the resource, exposed in API
		// discovery documents, and used by clients to support
		// invocations like `kubectl get <shortname>`. It must be all
		// lowercase.
		shortNames?: [...string]

		// singular is the singular name of the resource. It must be all
		// lowercase. Defaults to lowercased `kind`.
		singular?: string
		...
	}

	// CustomResourceDefinitionSpec describes how a user wants their
	// resource to appear
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionSpec": {
		// additionalPrinterColumns specifies additional columns returned
		// in Table output. See
		// https://kubernetes.io/docs/reference/using-api/api-concepts/#receiving-resources-as-tables
		// for details. If present, this field configures columns for all
		// versions. Top-level and per-version columns are mutually
		// exclusive. If no top-level or per-version columns are
		// specified, a single column displaying the age of the custom
		// resource is used.
		additionalPrinterColumns?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceColumnDefinition"]
		conversion?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceConversion"

		// group is the API group of the defined custom resource. The
		// custom resources are served under `/apis/<group>/...`. Must
		// match the name of the CustomResourceDefinition (in the form
		// `<names.plural>.<group>`).
		group!: string
		names!: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionNames"

		// preserveUnknownFields indicates that object fields which are
		// not specified in the OpenAPI schema should be preserved when
		// persisting to storage. apiVersion, kind, metadata and known
		// fields inside metadata are always preserved. If false, schemas
		// must be defined for all versions. Defaults to true in v1beta
		// for backwards compatibility. Deprecated: will be required to
		// be false in v1. Preservation of unknown fields can be
		// specified in the validation schema using the
		// `x-kubernetes-preserve-unknown-fields: true` extension. See
		// https://kubernetes.io/docs/tasks/access-kubernetes-api/custom-resources/custom-resource-definitions/#pruning-versus-preserving-unknown-fields
		// for details.
		preserveUnknownFields?: bool

		// scope indicates whether the defined custom resource is cluster-
		// or namespace-scoped. Allowed values are `Cluster` and
		// `Namespaced`. Default is `Namespaced`.
		scope!:        string
		subresources?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresources"
		validation?:   #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceValidation"

		// version is the API version of the defined custom resource. The
		// custom resources are served under
		// `/apis/<group>/<version>/...`. Must match the name of the
		// first item in the `versions` list if `version` and `versions`
		// are both specified. Optional if `versions` is specified.
		// Deprecated: use `versions` instead.
		version?: string

		// versions is the list of all API versions of the defined custom
		// resource. Optional if `version` is specified. The name of the
		// first item in the `versions` list must match the `version`
		// field if `version` and `versions` are both specified. Version
		// names are used to compute the order in which served versions
		// are listed in API discovery. If the version string is
		// "kube-like", it will sort above non "kube-like" version
		// strings, which are ordered lexicographically. "Kube-like"
		// versions start with a "v", then are followed by a number (the
		// major version), then optionally the string "alpha" or "beta"
		// and another number (the minor version). These are sorted first
		// by GA > beta > alpha (where GA is a version with no suffix
		// such as beta or alpha), and then by comparing major version,
		// then minor version. An example sorted list of versions: v10,
		// v2, v1, v11beta2, v10beta3, v3beta1, v12alpha1, v11alpha2,
		// foo1, foo10.
		versions?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionVersion"]
		...
	}

	// CustomResourceDefinitionStatus indicates the state of the
	// CustomResourceDefinition
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionStatus": {
		acceptedNames?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionNames"

		// conditions indicate state for particular aspects of a
		// CustomResourceDefinition
		conditions?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionCondition"]

		// storedVersions lists all versions of CustomResources that were
		// ever persisted. Tracking these versions allows a migration
		// path for stored versions in etcd. The field is mutable so a
		// migration controller can finish a migration to another version
		// (ensuring no old objects are left in storage), and then remove
		// the rest of the versions from this list. Versions may not be
		// removed from `spec.versions` while they exist in this list.
		storedVersions?: [...string]
		...
	}

	// CustomResourceDefinitionVersion describes a version for CRD.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceDefinitionVersion": {
		// additionalPrinterColumns specifies additional columns returned
		// in Table output. See
		// https://kubernetes.io/docs/reference/using-api/api-concepts/#receiving-resources-as-tables
		// for details. Top-level and per-version columns are mutually
		// exclusive. Per-version columns must not all be set to
		// identical values (top-level columns should be used instead).
		// If no top-level or per-version columns are specified, a single
		// column displaying the age of the custom resource is used.
		additionalPrinterColumns?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceColumnDefinition"]

		// name is the version name, e.g. "v1", "v2beta1", etc. The custom
		// resources are served under this version at
		// `/apis/<group>/<version>/...` if `served` is true.
		name!:   string
		schema?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceValidation"

		// served is a flag enabling/disabling this version from being
		// served via REST APIs
		served!: bool

		// storage indicates this version should be used when persisting
		// custom resources to storage. There must be exactly one version
		// with storage=true.
		storage!:      bool
		subresources?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresources"
		...
	}

	// CustomResourceSubresourceScale defines how to serve the scale
	// subresource for CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresourceScale": {
		// labelSelectorPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `status.selector`. Only
		// JSON paths without the array notation are allowed. Must be a
		// JSON Path under `.status` or `.spec`. Must be set to work with
		// HorizontalPodAutoscaler. The field pointed by this JSON path
		// must be a string field (not a complex selector struct) which
		// contains a serialized label selector in string form. More
		// info:
		// https://kubernetes.io/docs/tasks/access-kubernetes-api/custom-resources/custom-resource-definitions#scale-subresource
		// If there is no value under the given path in the custom
		// resource, the `status.selector` value in the `/scale`
		// subresource will default to the empty string.
		labelSelectorPath?: string

		// specReplicasPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `spec.replicas`. Only JSON
		// paths without the array notation are allowed. Must be a JSON
		// Path under `.spec`. If there is no value under the given path
		// in the custom resource, the `/scale` subresource will return
		// an error on GET.
		specReplicasPath!: string

		// statusReplicasPath defines the JSON path inside of a custom
		// resource that corresponds to Scale `status.replicas`. Only
		// JSON paths without the array notation are allowed. Must be a
		// JSON Path under `.status`. If there is no value under the
		// given path in the custom resource, the `status.replicas` value
		// in the `/scale` subresource will default to 0.
		statusReplicasPath!: string
		...
	}

	// CustomResourceSubresourceStatus defines how to serve the status
	// subresource for CustomResources. Status is represented by the
	// `.status` JSON path inside of a CustomResource. When set, *
	// exposes a /status subresource for the custom resource * PUT
	// requests to the /status subresource take a custom resource
	// object, and ignore changes to anything except the status
	// stanza * PUT/POST/PATCH requests to the custom resource ignore
	// changes to the status stanza
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresourceStatus": {
		...
	}

	// CustomResourceSubresources defines the status and scale
	// subresources for CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresources": {
		scale?:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresourceScale"
		status?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceSubresourceStatus"
		...
	}

	// CustomResourceValidation is a list of validation methods for
	// CustomResources.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.CustomResourceValidation": {
		openAPIV3Schema?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"
		...
	}

	// ExternalDocumentation allows referencing an external resource
	// for extended documentation.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.ExternalDocumentation": {
		description?: string
		url?:         string
		...
	}

	// JSON represents any valid JSON value. These types are
	// supported: bool, int64, float64, string, []interface{},
	// map[string]interface{} and nil.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSON": _

	// JSONSchemaProps is a JSON-Schema following Specification Draft
	// 4 (http://json-schema.org/).
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps": {
		$schema?:              string
		$ref?:                 string
		additionalItems?:      #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrBool"
		additionalProperties?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrBool"
		allOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"]
		anyOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"]
		default?: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSON"
		definitions?: [string]:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"
		dependencies?: [string]: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrStringArray"
		description?: string
		enum?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSON"]
		example?:          #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSON"
		exclusiveMaximum?: bool
		exclusiveMinimum?: bool
		externalDocs?:     #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.ExternalDocumentation"

		// format is an OpenAPI v3 format string. Unknown formats are
		// ignored. The following formats are validated:
		//
		// - bsonobjectid: a bson object ID, i.e. a 24 characters hex
		// string - uri: an URI as parsed by Golang
		// net/url.ParseRequestURI - email: an email address as parsed by
		// Golang net/mail.ParseAddress - hostname: a valid
		// representation for an Internet host name, as defined by RFC
		// 1034, section 3.1 [RFC1034]. - ipv4: an IPv4 IP as parsed by
		// Golang net.ParseIP - ipv6: an IPv6 IP as parsed by Golang
		// net.ParseIP - cidr: a CIDR as parsed by Golang net.ParseCIDR -
		// mac: a MAC address as parsed by Golang net.ParseMAC - uuid: an
		// UUID that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?[0-9a-f]{4}-?[0-9a-f]{4}-?[0-9a-f]{12}$
		// - uuid3: an UUID3 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?3[0-9a-f]{3}-?[0-9a-f]{4}-?[0-9a-f]{12}$
		// - uuid4: an UUID4 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?4[0-9a-f]{3}-?[89ab][0-9a-f]{3}-?[0-9a-f]{12}$
		// - uuid5: an UUID5 that allows uppercase defined by the regex
		// (?i)^[0-9a-f]{8}-?[0-9a-f]{4}-?5[0-9a-f]{3}-?[89ab][0-9a-f]{3}-?[0-9a-f]{12}$
		// - isbn: an ISBN10 or ISBN13 number string like "0321751043" or
		// "978-0321751041" - isbn10: an ISBN10 number string like
		// "0321751043" - isbn13: an ISBN13 number string like
		// "978-0321751041" - creditcard: a credit card number defined by
		// the regex
		// ^(?:4[0-9]{12}(?:[0-9]{3})?|5[1-5][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\d{3})\d{11})$
		// with any non digit characters mixed in - ssn: a U.S. social
		// security number following the regex ^\d{3}[- ]?\d{2}[-
		// ]?\d{4}$ - hexcolor: an hexadecimal color code like "#FFFFFF:
		// following the regex ^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$ -
		// rgbcolor: an RGB color code like rgb like "rgb(255,255,2559" -
		// byte: base64 encoded binary data - password: any kind of
		// string - date: a date string like "2006-01-02" as defined by
		// full-date in RFC3339 - duration: a duration string like "22
		// ns" as parsed by Golang time.ParseDuration or compatible with
		// Scala duration format - datetime: a date time string like
		// "2014-12-15T19:30:20.000Z" as defined by date-time in RFC3339.
		format?:        string
		id?:            string
		items?:         #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrArray"
		maxItems?:      int
		maxLength?:     int
		maxProperties?: int
		maximum?:       number
		minItems?:      int
		minLength?:     int
		minProperties?: int
		minimum?:       number
		multipleOf?:    number
		not?:           #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"
		nullable?:      bool
		oneOf?: [...#."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"]
		pattern?: string
		patternProperties?: [string]: #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"
		properties?: [string]:        #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaProps"
		required?: [...string]
		title?:       string
		type?:        string
		uniqueItems?: bool

		// x-kubernetes-embedded-resource defines that the value is an
		// embedded Kubernetes runtime.Object, with TypeMeta and
		// ObjectMeta. The type must be object. It is allowed to further
		// restrict the embedded object. kind, apiVersion and metadata
		// are validated automatically.
		// x-kubernetes-preserve-unknown-fields is allowed to be true,
		// but does not have to be if the object is fully specified (up
		// to kind, apiVersion, metadata).
		"x-kubernetes-embedded-resource"?: bool

		// x-kubernetes-int-or-string specifies that this value is either
		// an integer or a string. If this is true, an empty type is
		// allowed and type as child of anyOf is permitted if following
		// one of the following patterns:
		//
		// 1) anyOf:
		// - type: integer
		// - type: string
		// 2) allOf:
		// - anyOf:
		// - type: integer
		// - type: string
		// - ... zero or more
		"x-kubernetes-int-or-string"?: bool

		// x-kubernetes-list-map-keys annotates an array with the
		// x-kubernetes-list-type `map` by specifying the keys used as
		// the index of the map.
		//
		// This tag MUST only be used on lists that have the
		// "x-kubernetes-list-type" extension set to "map". Also, the
		// values specified for this attribute must be a scalar typed
		// field of the child structure (no nesting is supported).
		//
		// The properties specified must either be required or have a
		// default value, to ensure those properties are present for all
		// list items.
		"x-kubernetes-list-map-keys"?: [...string]

		// x-kubernetes-list-type annotates an array to further describe
		// its topology. This extension must only be used on lists and
		// may have 3 possible values:
		//
		// 1) `atomic`: the list is treated as a single entity, like a
		// scalar.
		// Atomic lists will be entirely replaced when updated. This
		// extension
		// may be used on any type of list (struct, scalar, ...).
		// 2) `set`:
		// Sets are lists that must not have multiple items with the same
		// value. Each
		// value must be a scalar, an object with x-kubernetes-map-type
		// `atomic` or an
		// array with x-kubernetes-list-type `atomic`.
		// 3) `map`:
		// These lists are like maps in that their elements have a
		// non-index key
		// used to identify them. Order is preserved upon merge. The map
		// tag
		// must only be used on a list with elements of type object.
		// Defaults to atomic for arrays.
		"x-kubernetes-list-type"?: string

		// x-kubernetes-map-type annotates an object to further describe
		// its topology. This extension must only be used when type is
		// object and may have 2 possible values:
		//
		// 1) `granular`:
		// These maps are actual maps (key-value pairs) and each fields
		// are independent
		// from each other (they can each be manipulated by separate
		// actors). This is
		// the default behaviour for all maps.
		// 2) `atomic`: the list is treated as a single entity, like a
		// scalar.
		// Atomic maps will be entirely replaced when updated.
		"x-kubernetes-map-type"?: string

		// x-kubernetes-preserve-unknown-fields stops the API server
		// decoding step from pruning fields which are not specified in
		// the validation schema. This affects fields recursively, but
		// switches back to normal pruning behaviour if nested properties
		// or additionalProperties are specified in the schema. This can
		// either be true or undefined. False is forbidden.
		"x-kubernetes-preserve-unknown-fields"?: bool
		...
	}

	// JSONSchemaPropsOrArray represents a value that can either be a
	// JSONSchemaProps or an array of JSONSchemaProps. Mainly here
	// for serialization purposes.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrArray": _

	// JSONSchemaPropsOrBool represents JSONSchemaProps or a boolean
	// value. Defaults to true for the boolean property.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrBool": _

	// JSONSchemaPropsOrStringArray represents a JSONSchemaProps or a
	// string array.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.JSONSchemaPropsOrStringArray": _

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.ServiceReference": {
		// name is the name of the service. Required
		name!: string

		// namespace is the namespace of the service. Required
		namespace!: string

		// path is an optional URL path at which the webhook will be
		// contacted.
		path?: string

		// port is an optional service port at which the webhook will be
		// contacted. `port` should be a valid port number (1-65535,
		// inclusive). Defaults to 443 for backward compatibility.
		port?: int
		...
	}

	// WebhookClientConfig contains the information to make a TLS
	// connection with the webhook.
	#: "io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.WebhookClientConfig": {
		// caBundle is a PEM encoded CA bundle which will be used to
		// validate the webhook's server certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string
		service?:  #."io.k8s.apiextensions-apiserver.pkg.apis.apiextensions.v1beta1.ServiceReference"

		// url gives the location of the webhook, in standard URL form
		// (`scheme://host:port/path`). Exactly one of `url` or `service`
		// must be specified.
		//
		// The `host` should not refer to a service running in the
		// cluster; use the `service` field instead. The host might be
		// resolved via external DNS in some apiservers (e.g.,
		// `kube-apiserver` cannot resolve in-cluster DNS as that would
		// be a layering violation). `host` may also be an IP address.
		//
		// Please note that using `localhost` or `127.0.0.1` as a `host`
		// is risky unless you take great care to run this webhook on all
		// hosts which run an apiserver which might need to make calls to
		// this webhook. Such installs are likely to be non-portable,
		// i.e., not easy to turn up in a new cluster.
		//
		// The scheme must be "https"; the URL must begin with "https://".
		//
		// A path is optional, and if present may be any string
		// permissible in a URL. You may use the path to pass an
		// arbitrary string to the webhook, for example, a cluster
		// identifier.
		//
		// Attempting to use a user or basic auth e.g. "user:password@" is
		// not allowed. Fragments ("#...") and query parameters ("?...")
		// are not allowed, either.
		url?: string
		...
	}

	#: "io.k8s.apimachinery.pkg.api.resource.Quantity": number | string

	// APIGroup contains the name, the supported versions, and the
	// preferred version of a group.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.APIGroup": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "APIGroup"

		// name is the name of the group.
		name!:             string
		preferredVersion?: #."io.k8s.apimachinery.pkg.apis.meta.v1.GroupVersionForDiscovery"

		// a map of client CIDR to server address that is serving this
		// group. This is to help clients reach servers in the most
		// network-efficient way possible. Clients can use the
		// appropriate server address as per the CIDR that they match. In
		// case of multiple matches, clients should use the longest
		// matching CIDR. The server returns only those CIDRs that it
		// thinks that the client can match. For example: the master will
		// return an internal IP CIDR only, if the client reaches the
		// server using an internal IP. Server looks at X-Forwarded-For
		// header or X-Real-Ip header or request.RemoteAddr (in that
		// order) to get the client IP.
		serverAddressByClientCIDRs?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.ServerAddressByClientCIDR"]

		// versions are the versions supported in this group.
		versions!: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.GroupVersionForDiscovery"]
		...
	}

	// APIGroupList is a list of APIGroup, to allow clients to
	// discover the API at /apis.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.APIGroupList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// groups is a list of APIGroup.
		groups!: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.APIGroup"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "APIGroupList"
		...
	}

	// APIResource specifies the name of a resource and whether it is
	// namespaced.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.APIResource": {
		// categories is a list of the grouped resources this resource
		// belongs to (e.g. 'all')
		categories?: [...string]

		// group is the preferred group of the resource. Empty implies the
		// group of the containing resource list. For subresources, this
		// may have a different value, for example: Scale".
		group?: string

		// kind is the kind for the resource (e.g. 'Foo' is the kind for a
		// resource 'foo')
		kind!: string

		// name is the plural name of the resource.
		name!: string

		// namespaced indicates if a resource is namespaced or not.
		namespaced!: bool

		// shortNames is a list of suggested short names of the resource.
		shortNames?: [...string]

		// singularName is the singular name of the resource. This allows
		// clients to handle plural and singular opaquely. The
		// singularName is more correct for reporting status on a single
		// item and both singular and plural are allowed from the kubectl
		// CLI interface.
		singularName!: string

		// The hash value of the storage version, the version this
		// resource is converted to when written to the data store. Value
		// must be treated as opaque by clients. Only equality comparison
		// on the value is valid. This is an alpha feature and may change
		// or be removed in the future. The field is populated by the
		// apiserver only if the StorageVersionHash feature gate is
		// enabled. This field will remain optional even if it graduates.
		storageVersionHash?: string

		// verbs is a list of supported kube verbs (this includes get,
		// list, watch, create, update, patch, delete, deletecollection,
		// and proxy)
		verbs!: [...string]

		// version is the preferred version of the resource. Empty implies
		// the version of the containing resource list For subresources,
		// this may have a different value, for example: v1 (while inside
		// a v1beta1 version of the core resource's group)".
		version?: string
		...
	}

	// APIResourceList is a list of APIResource, it is used to expose
	// the name of the resources supported in a specific group and
	// version, and if the resource is namespaced.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.APIResourceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// groupVersion is the group and version this APIResourceList is
		// for.
		groupVersion!: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "APIResourceList"

		// resources contains the name of the resources and if they are
		// namespaced.
		resources!: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.APIResource"]
		...
	}

	// APIVersions lists the versions that are available, to allow
	// clients to discover the API at /api, which is the root path of
	// the legacy v1 API.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.APIVersions": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "APIVersions"

		// a map of client CIDR to server address that is serving this
		// group. This is to help clients reach servers in the most
		// network-efficient way possible. Clients can use the
		// appropriate server address as per the CIDR that they match. In
		// case of multiple matches, clients should use the longest
		// matching CIDR. The server returns only those CIDRs that it
		// thinks that the client can match. For example: the master will
		// return an internal IP CIDR only, if the client reaches the
		// server using an internal IP. Server looks at X-Forwarded-For
		// header or X-Real-Ip header or request.RemoteAddr (in that
		// order) to get the client IP.
		serverAddressByClientCIDRs!: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.ServerAddressByClientCIDR"]

		// versions are the api versions that are available.
		versions!: [...string]
		...
	}

	// DeleteOptions may be provided when deleting an API object.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.DeleteOptions": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// When present, indicates that modifications should not be
		// persisted. An invalid or unrecognized dryRun directive will
		// result in an error response and no further processing of the
		// request. Valid values are: - All: all dry run stages will be
		// processed
		dryRun?: [...string]

		// The duration in seconds before the object should be deleted.
		// Value must be non-negative integer. The value zero indicates
		// delete immediately. If this value is nil, the default grace
		// period for the specified type will be used. Defaults to a per
		// object value if not specified. zero means delete immediately.
		gracePeriodSeconds?: int

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "DeleteOptions"

		// Deprecated: please use the PropagationPolicy, this field will
		// be deprecated in 1.7. Should the dependent objects be
		// orphaned. If true/false, the "orphan" finalizer will be added
		// to/removed from the object's finalizers list. Either this
		// field or PropagationPolicy may be set, but not both.
		orphanDependents?: bool
		preconditions?:    #."io.k8s.apimachinery.pkg.apis.meta.v1.Preconditions"

		// Whether and how garbage collection will be performed. Either
		// this field or OrphanDependents may be set, but not both. The
		// default policy is decided by the existing finalizer set in the
		// metadata.finalizers and the resource-specific default policy.
		// Acceptable values are: 'Orphan' - orphan the dependents;
		// 'Background' - allow the garbage collector to delete the
		// dependents in the background; 'Foreground' - a cascading
		// policy that deletes all dependents in the foreground.
		propagationPolicy?: string
		...
	}

	// FieldsV1 stores a set of fields in a data structure like a
	// Trie, in JSON format.
	//
	// Each key is either a '.' representing the field itself, and
	// will always map to an empty set, or a string representing a
	// sub-field or item. The string will follow one of these four
	// formats: 'f:<name>', where <name> is the name of a field in a
	// struct, or key in a map 'v:<value>', where <value> is the
	// exact json formatted value of a list item 'i:<index>', where
	// <index> is position of a item in a list 'k:<keys>', where
	// <keys> is a map of a list item's key fields to their unique
	// values If a key maps to an empty Fields value, the field that
	// key represents is part of the set.
	//
	// The exact format is defined in
	// sigs.k8s.io/structured-merge-diff
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.FieldsV1": {
		...
	}

	// GroupVersion contains the "group/version" and "version" string
	// of a version. It is made a struct to keep extensibility.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.GroupVersionForDiscovery": {
		// groupVersion specifies the API group and version in the form
		// "group/version"
		groupVersion!: string

		// version specifies the version in the form of "version". This is
		// to save the clients the trouble of splitting the GroupVersion.
		version!: string
		...
	}

	// A label selector is a label query over a set of resources. The
	// result of matchLabels and matchExpressions are ANDed. An empty
	// label selector matches all objects. A null label selector
	// matches no objects.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelector": {
		// matchExpressions is a list of label selector requirements. The
		// requirements are ANDed.
		matchExpressions?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelectorRequirement"]

		// matchLabels is a map of {key,value} pairs. A single {key,value}
		// in the matchLabels map is equivalent to an element of
		// matchExpressions, whose key field is "key", the operator is
		// "In", and the values array contains only "value". The
		// requirements are ANDed.
		matchLabels?: [string]: string
		...
	}

	// A label selector requirement is a selector that contains
	// values, a key, and an operator that relates the key and
	// values.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.LabelSelectorRequirement": {
		// key is the label key that the selector applies to.
		key!: string

		// operator represents a key's relationship to a set of values.
		// Valid operators are In, NotIn, Exists and DoesNotExist.
		operator!: string

		// values is an array of string values. If the operator is In or
		// NotIn, the values array must be non-empty. If the operator is
		// Exists or DoesNotExist, the values array must be empty. This
		// array is replaced during a strategic merge patch.
		values?: [...string]
		...
	}

	// ListMeta describes metadata that synthetic resources must have,
	// including lists and various status objects. A resource may
	// have only one of {ObjectMeta, ListMeta}.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta": {
		// continue may be set if the user set a limit on the number of
		// items returned, and indicates that the server has more data
		// available. The value is opaque and may be used to issue
		// another request to the endpoint that served this list to
		// retrieve the next set of available objects. Continuing a
		// consistent list may not be possible if the server
		// configuration has changed or more than a few minutes have
		// passed. The resourceVersion field returned when using this
		// continue value will be identical to the value in the first
		// response, unless you have received this token from an error
		// message.
		continue?: string

		// remainingItemCount is the number of subsequent items in the
		// list which are not included in this list response. If the list
		// request contained label or field selectors, then the number of
		// remaining items is unknown and the field will be left unset
		// and omitted during serialization. If the list is complete
		// (either because it is not chunking or because this is the last
		// chunk), then there are no more remaining items and this field
		// will be left unset and omitted during serialization. Servers
		// older than v1.15 do not set this field. The intended use of
		// the remainingItemCount is *estimating* the size of a
		// collection. Clients should not rely on the remainingItemCount
		// to be set or to be exact.
		remainingItemCount?: int

		// String that identifies the server's internal version of this
		// object that can be used by clients to determine when objects
		// have changed. Value must be treated as opaque by clients and
		// passed unmodified back to the server. Populated by the system.
		// Read-only. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
		resourceVersion?: string

		// selfLink is a URL representing this object. Populated by the
		// system. Read-only.
		//
		// DEPRECATED Kubernetes will stop propagating this field in 1.20
		// release and the field is planned to be removed in 1.21
		// release.
		selfLink?: string
		...
	}

	// ManagedFieldsEntry is a workflow-id, a FieldSet and the group
	// version of the resource that the fieldset applies to.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.ManagedFieldsEntry": {
		// APIVersion defines the version of this resource that this field
		// set applies to. The format is "group/version" just like the
		// top-level APIVersion field. It is necessary to track the
		// version of a field set because it cannot be automatically
		// converted.
		apiVersion?: string

		// FieldsType is the discriminator for the different fields format
		// and version. There is currently only one possible value:
		// "FieldsV1"
		fieldsType?: string
		fieldsV1?:   #."io.k8s.apimachinery.pkg.apis.meta.v1.FieldsV1"

		// Manager is an identifier of the workflow managing these fields.
		manager?: string

		// Operation is the type of operation which lead to this
		// ManagedFieldsEntry being created. The only valid values for
		// this field are 'Apply' and 'Update'.
		operation?: string
		time?:      #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"
		...
	}

	// MicroTime is version of Time with microsecond level precision.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.MicroTime": time.Time

	// ObjectMeta is metadata that all persisted resources must have,
	// which includes all objects users must create.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta": {
		// Annotations is an unstructured key value map stored with a
		// resource that may be set by external tools to store and
		// retrieve arbitrary metadata. They are not queryable and should
		// be preserved when modifying objects. More info:
		// http://kubernetes.io/docs/user-guide/annotations
		annotations?: [string]: string

		// The name of the cluster which the object belongs to. This is
		// used to distinguish resources with same name and namespace in
		// different clusters. This field is not set anywhere right now
		// and apiserver is going to ignore it if set in create or update
		// request.
		clusterName?:       string
		creationTimestamp?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Number of seconds allowed for this object to gracefully
		// terminate before it will be removed from the system. Only set
		// when deletionTimestamp is also set. May only be shortened.
		// Read-only.
		deletionGracePeriodSeconds?: int
		deletionTimestamp?:          #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Must be empty before the object is deleted from the registry.
		// Each entry is an identifier for the responsible component that
		// will remove the entry from the list. If the deletionTimestamp
		// of the object is non-nil, entries in this list can only be
		// removed. Finalizers may be processed and removed in any order.
		// Order is NOT enforced because it introduces significant risk
		// of stuck finalizers. finalizers is a shared field, any actor
		// with permission can reorder it. If the finalizer list is
		// processed in order, then this can lead to a situation in which
		// the component responsible for the first finalizer in the list
		// is waiting for a signal (field value, external system, or
		// other) produced by a component responsible for a finalizer
		// later in the list, resulting in a deadlock. Without enforced
		// ordering finalizers are free to order amongst themselves and
		// are not vulnerable to ordering changes in the list.
		finalizers?: [...string]

		// GenerateName is an optional prefix, used by the server, to
		// generate a unique name ONLY IF the Name field has not been
		// provided. If this field is used, the name returned to the
		// client will be different than the name passed. This value will
		// also be combined with a unique suffix. The provided value has
		// the same validation rules as the Name field, and may be
		// truncated by the length of the suffix required to make the
		// value unique on the server.
		//
		// If this field is specified and the generated name exists, the
		// server will NOT return a 409 - instead, it will either return
		// 201 Created or 500 with Reason ServerTimeout indicating a
		// unique name could not be found in the time allotted, and the
		// client should retry (optionally after the time indicated in
		// the Retry-After header).
		//
		// Applied only if Name is not specified. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#idempotency
		generateName?: string

		// A sequence number representing a specific generation of the
		// desired state. Populated by the system. Read-only.
		generation?: int

		// Map of string keys and values that can be used to organize and
		// categorize (scope and select) objects. May match selectors of
		// replication controllers and services. More info:
		// http://kubernetes.io/docs/user-guide/labels
		labels?: [string]: string

		// ManagedFields maps workflow-id and version to the set of fields
		// that are managed by that workflow. This is mostly for internal
		// housekeeping, and users typically shouldn't need to set or
		// understand this field. A workflow can be the user's name, a
		// controller's name, or the name of a specific apply path like
		// "ci-cd". The set of fields is always in the version that the
		// workflow used when modifying the object.
		managedFields?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.ManagedFieldsEntry"]

		// Name must be unique within a namespace. Is required when
		// creating resources, although some resources may allow a client
		// to request the generation of an appropriate name
		// automatically. Name is primarily intended for creation
		// idempotence and configuration definition. Cannot be updated.
		// More info:
		// http://kubernetes.io/docs/user-guide/identifiers#names
		name?: string

		// Namespace defines the space within each name must be unique. An
		// empty namespace is equivalent to the "default" namespace, but
		// "default" is the canonical representation. Not all objects are
		// required to be scoped to a namespace - the value of this field
		// for those objects will be empty.
		//
		// Must be a DNS_LABEL. Cannot be updated. More info:
		// http://kubernetes.io/docs/user-guide/namespaces
		namespace?: string

		// List of objects depended by this object. If ALL objects in the
		// list have been deleted, this object will be garbage collected.
		// If this object is managed by a controller, then an entry in
		// this list will point to this controller, with the controller
		// field set to true. There cannot be more than one managing
		// controller.
		ownerReferences?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.OwnerReference"]

		// An opaque value that represents the internal version of this
		// object that can be used by clients to determine when objects
		// have changed. May be used for optimistic concurrency, change
		// detection, and the watch operation on a resource or set of
		// resources. Clients must treat these values as opaque and
		// passed unmodified back to the server. They may only be valid
		// for a particular resource or set of resources.
		//
		// Populated by the system. Read-only. Value must be treated as
		// opaque by clients and . More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
		resourceVersion?: string

		// SelfLink is a URL representing this object. Populated by the
		// system. Read-only.
		//
		// DEPRECATED Kubernetes will stop propagating this field in 1.20
		// release and the field is planned to be removed in 1.21
		// release.
		selfLink?: string

		// UID is the unique in time and space value for this object. It
		// is typically generated by the server on successful creation of
		// a resource and is not allowed to change on PUT operations.
		//
		// Populated by the system. Read-only. More info:
		// http://kubernetes.io/docs/user-guide/identifiers#uids
		uid?: string
		...
	}

	// OwnerReference contains enough information to let you identify
	// an owning object. An owning object must be in the same
	// namespace as the dependent, or be cluster-scoped, so there is
	// no namespace field.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.OwnerReference": {
		// API version of the referent.
		apiVersion!: string

		// If true, AND if the owner has the "foregroundDeletion"
		// finalizer, then the owner cannot be deleted from the key-value
		// store until this reference is removed. Defaults to false. To
		// set this field, a user needs "delete" permission of the owner,
		// otherwise 422 (Unprocessable Entity) will be returned.
		blockOwnerDeletion?: bool

		// If true, this reference points to the managing controller.
		controller?: bool

		// Kind of the referent. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind!: string

		// Name of the referent. More info:
		// http://kubernetes.io/docs/user-guide/identifiers#names
		name!: string

		// UID of the referent. More info:
		// http://kubernetes.io/docs/user-guide/identifiers#uids
		uid!: string
		...
	}

	// Patch is provided to give a concrete name and type to the
	// Kubernetes PATCH request body.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.Patch": {
		...
	}

	// Preconditions must be fulfilled before an operation (update,
	// delete, etc.) is carried out.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.Preconditions": {
		// Specifies the target ResourceVersion
		resourceVersion?: string

		// Specifies the target UID.
		uid?: string
		...
	}

	// ServerAddressByClientCIDR helps the client to determine the
	// server address that they should use, depending on the
	// clientCIDR that they match.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.ServerAddressByClientCIDR": {
		// The CIDR with which clients can match their IP to figure out
		// the server address that they should use.
		clientCIDR!: string

		// Address of this server, suitable for a client that matches the
		// above CIDR. This can be a hostname, hostname:port, IP or
		// IP:port.
		serverAddress!: string
		...
	}

	// Status is a return value for calls that don't return other
	// objects.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.Status": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Suggested HTTP return code for this status, 0 if not set.
		code?:    int
		details?: #."io.k8s.apimachinery.pkg.apis.meta.v1.StatusDetails"

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: "Status"

		// A human-readable description of the status of this operation.
		message?:  string
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"

		// A machine-readable description of why this operation is in the
		// "Failure" status. If this value is empty there is no
		// information available. A Reason clarifies an HTTP status code
		// but does not override it.
		reason?: string

		// Status of the operation. One of: "Success" or "Failure". More
		// info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
		status?: string
		...
	}

	// StatusCause provides more information about an api.Status
	// failure, including cases when multiple errors are encountered.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.StatusCause": {
		// The field of the resource that has caused this error, as named
		// by its JSON serialization. May include dot and postfix
		// notation for nested attributes. Arrays are zero-indexed.
		// Fields may appear more than once in an array of causes due to
		// fields having multiple errors. Optional.
		//
		// Examples:
		// "name" - the field "name" on the current resource
		// "items[0].name" - the field "name" on the first array entry in
		// "items"
		field?: string

		// A human-readable description of the cause of the error. This
		// field may be presented as-is to a reader.
		message?: string

		// A machine-readable description of the cause of the error. If
		// this value is empty there is no information available.
		reason?: string
		...
	}

	// StatusDetails is a set of additional properties that MAY be set
	// by the server to provide additional information about a
	// response. The Reason field of a Status object defines what
	// attributes will be set. Clients must ignore fields that do not
	// match the defined type of each attribute, and should assume
	// that any attribute may be empty, invalid, or under defined.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.StatusDetails": {
		// The Causes array includes more details associated with the
		// StatusReason failure. Not all StatusReasons may provide
		// detailed causes.
		causes?: [...#."io.k8s.apimachinery.pkg.apis.meta.v1.StatusCause"]

		// The group attribute of the resource associated with the status
		// StatusReason.
		group?: string

		// The kind attribute of the resource associated with the status
		// StatusReason. On some operations may differ from the requested
		// resource Kind. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?: string

		// The name attribute of the resource associated with the status
		// StatusReason (when there is a single name which can be
		// described).
		name?: string

		// If specified, the time in seconds before the operation should
		// be retried. Some errors may indicate the client must take an
		// alternate action - for those errors this field may indicate
		// how long to wait before taking the alternate action.
		retryAfterSeconds?: int

		// UID of the resource. (when there is a single resource which can
		// be described). More info:
		// http://kubernetes.io/docs/user-guide/identifiers#uids
		uid?: string
		...
	}

	// Time is a wrapper around time.Time which supports correct
	// marshaling to YAML and JSON. Wrappers are provided for many of
	// the factory methods that the time package offers.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.Time": time.Time

	// Event represents a single event to a watched resource.
	#: "io.k8s.apimachinery.pkg.apis.meta.v1.WatchEvent": {
		object!: #."io.k8s.apimachinery.pkg.runtime.RawExtension"
		type!:   string
		...
	}

	// RawExtension is used to hold extensions in external versions.
	//
	// To use this, make a field which has RawExtension as its type in
	// your external, versioned struct, and Object in your internal
	// struct. You also need to register your various plugin types.
	//
	// // Internal package: type MyAPIObject struct {
	// runtime.TypeMeta `json:",inline"`
	// MyPlugin runtime.Object `json:"myPlugin"`
	// } type PluginA struct {
	// AOption string `json:"aOption"`
	// }
	//
	// // External package: type MyAPIObject struct {
	// runtime.TypeMeta `json:",inline"`
	// MyPlugin runtime.RawExtension `json:"myPlugin"`
	// } type PluginA struct {
	// AOption string `json:"aOption"`
	// }
	//
	// // On the wire, the JSON will look something like this: {
	// "kind":"MyAPIObject",
	// "apiVersion":"v1",
	// "myPlugin": {
	// "kind":"PluginA",
	// "aOption":"foo",
	// },
	// }
	//
	// So what happens? Decode first uses json or yaml to unmarshal
	// the serialized data into your external MyAPIObject. That
	// causes the raw JSON to be stored, but not unpacked. The next
	// step is to copy (using pkg/conversion) into the internal
	// struct. The runtime package's DefaultScheme has conversion
	// functions installed which will unpack the JSON stored in
	// RawExtension, turning it into the correct object type, and
	// storing it in the Object. (TODO: In the case where the object
	// is of an unknown type, a runtime.Unknown object will be
	// created and stored.)
	#: "io.k8s.apimachinery.pkg.runtime.RawExtension": {
		...
	}

	#: "io.k8s.apimachinery.pkg.util.intstr.IntOrString": matchN(1, [string, int])

	// Info contains versioning information. how we'll want to
	// distribute that information.
	#: "io.k8s.apimachinery.pkg.version.Info": {
		buildDate!:    string
		compiler!:     string
		gitCommit!:    string
		gitTreeState!: string
		gitVersion!:   string
		goVersion!:    string
		major!:        string
		minor!:        string
		platform!:     string
		...
	}

	// APIService represents a server for a particular GroupVersion.
	// Name must be "version.group".
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIService": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "APIService"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceSpec"
		status?:   #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceStatus"
		...
	}

	// APIServiceCondition describes the state of an APIService at a
	// particular point
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human-readable message indicating details about last
		// transition.
		message?: string

		// Unique, one-word, CamelCase reason for the condition's last
		// transition.
		reason?: string

		// Status is the status of the condition. Can be True, False,
		// Unknown.
		status!: string

		// Type is the type of the condition.
		type!: string
		...
	}

	// APIServiceList is a list of APIService objects.
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		items!: [...#."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIService"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "APIServiceList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// APIServiceSpec contains information for locating and
	// communicating with a server. Only https is supported, though
	// you are able to disable certificate verification.
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceSpec": {
		// CABundle is a PEM encoded CA bundle which will be used to
		// validate an API server's serving certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string

		// Group is the API group name this server hosts
		group?: string

		// GroupPriorityMininum is the priority this group should have at
		// least. Higher priority means that the group is preferred by
		// clients over lower priority ones. Note that other versions of
		// this group might specify even higher GroupPriorityMininum
		// values such that the whole group gets a higher priority. The
		// primary sort is based on GroupPriorityMinimum, ordered highest
		// number to lowest (20 before 10). The secondary sort is based
		// on the alphabetical comparison of the name of the object.
		// (v1.bar before v1.foo) We'd recommend something like: *.k8s.io
		// (except extensions) at 18000 and PaaSes (OpenShift, Deis) are
		// recommended to be in the 2000s
		groupPriorityMinimum!: int

		// InsecureSkipTLSVerify disables TLS certificate verification
		// when communicating with this server. This is strongly
		// discouraged. You should use the CABundle instead.
		insecureSkipTLSVerify?: bool
		service?:               #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.ServiceReference"

		// Version is the API version this server hosts. For example, "v1"
		version?: string

		// VersionPriority controls the ordering of this API version
		// inside of its group. Must be greater than zero. The primary
		// sort is based on VersionPriority, ordered highest to lowest
		// (20 before 10). Since it's inside of a group, the number can
		// be small, probably in the 10s. In case of equal version
		// priorities, the version string will be used to compute the
		// order inside a group. If the version string is "kube-like", it
		// will sort above non "kube-like" version strings, which are
		// ordered lexicographically. "Kube-like" versions start with a
		// "v", then are followed by a number (the major version), then
		// optionally the string "alpha" or "beta" and another number
		// (the minor version). These are sorted first by GA > beta >
		// alpha (where GA is a version with no suffix such as beta or
		// alpha), and then by comparing major version, then minor
		// version. An example sorted list of versions: v10, v2, v1,
		// v11beta2, v10beta3, v3beta1, v12alpha1, v11alpha2, foo1,
		// foo10.
		versionPriority!: int
		...
	}

	// APIServiceStatus contains derived information about an API
	// server
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceStatus": {
		// Current service state of apiService.
		conditions?: [...#."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.APIServiceCondition"]
		...
	}

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1.ServiceReference": {
		// Name is the name of the service
		name?: string

		// Namespace is the namespace of the service
		namespace?: string

		// If specified, the port on the service that hosting webhook.
		// Default to 443 for backward compatibility. `port` should be a
		// valid port number (1-65535, inclusive).
		port?: int
		...
	}

	// APIService represents a server for a particular GroupVersion.
	// Name must be "version.group".
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIService": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "APIService"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta"
		spec?:     #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceSpec"
		status?:   #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceStatus"
		...
	}

	// APIServiceCondition describes the state of an APIService at a
	// particular point
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceCondition": {
		lastTransitionTime?: #."io.k8s.apimachinery.pkg.apis.meta.v1.Time"

		// Human-readable message indicating details about last
		// transition.
		message?: string

		// Unique, one-word, CamelCase reason for the condition's last
		// transition.
		reason?: string

		// Status is the status of the condition. Can be True, False,
		// Unknown.
		status!: string

		// Type is the type of the condition.
		type!: string
		...
	}

	// APIServiceList is a list of APIService objects.
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceList": {
		// APIVersion defines the versioned schema of this representation
		// of an object. Servers should convert recognized schemas to the
		// latest internal value, and may reject unrecognized values.
		// More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
		apiVersion?: string
		items!: [...#."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIService"]

		// Kind is a string value representing the REST resource this
		// object represents. Servers may infer this from the endpoint
		// the client submits requests to. Cannot be updated. In
		// CamelCase. More info:
		// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
		kind?:     "APIServiceList"
		metadata?: #."io.k8s.apimachinery.pkg.apis.meta.v1.ListMeta"
		...
	}

	// APIServiceSpec contains information for locating and
	// communicating with a server. Only https is supported, though
	// you are able to disable certificate verification.
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceSpec": {
		// CABundle is a PEM encoded CA bundle which will be used to
		// validate an API server's serving certificate. If unspecified,
		// system trust roots on the apiserver are used.
		caBundle?: string

		// Group is the API group name this server hosts
		group?: string

		// GroupPriorityMininum is the priority this group should have at
		// least. Higher priority means that the group is preferred by
		// clients over lower priority ones. Note that other versions of
		// this group might specify even higher GroupPriorityMininum
		// values such that the whole group gets a higher priority. The
		// primary sort is based on GroupPriorityMinimum, ordered highest
		// number to lowest (20 before 10). The secondary sort is based
		// on the alphabetical comparison of the name of the object.
		// (v1.bar before v1.foo) We'd recommend something like: *.k8s.io
		// (except extensions) at 18000 and PaaSes (OpenShift, Deis) are
		// recommended to be in the 2000s
		groupPriorityMinimum!: int

		// InsecureSkipTLSVerify disables TLS certificate verification
		// when communicating with this server. This is strongly
		// discouraged. You should use the CABundle instead.
		insecureSkipTLSVerify?: bool
		service?:               #."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.ServiceReference"

		// Version is the API version this server hosts. For example, "v1"
		version?: string

		// VersionPriority controls the ordering of this API version
		// inside of its group. Must be greater than zero. The primary
		// sort is based on VersionPriority, ordered highest to lowest
		// (20 before 10). Since it's inside of a group, the number can
		// be small, probably in the 10s. In case of equal version
		// priorities, the version string will be used to compute the
		// order inside a group. If the version string is "kube-like", it
		// will sort above non "kube-like" version strings, which are
		// ordered lexicographically. "Kube-like" versions start with a
		// "v", then are followed by a number (the major version), then
		// optionally the string "alpha" or "beta" and another number
		// (the minor version). These are sorted first by GA > beta >
		// alpha (where GA is a version with no suffix such as beta or
		// alpha), and then by comparing major version, then minor
		// version. An example sorted list of versions: v10, v2, v1,
		// v11beta2, v10beta3, v3beta1, v12alpha1, v11alpha2, foo1,
		// foo10.
		versionPriority!: int
		...
	}

	// APIServiceStatus contains derived information about an API
	// server
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceStatus": {
		// Current service state of apiService.
		conditions?: [...#."io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.APIServiceCondition"]
		...
	}

	// ServiceReference holds a reference to Service.legacy.k8s.io
	#: "io.k8s.kube-aggregator.pkg.apis.apiregistration.v1beta1.ServiceReference": {
		// Name is the name of the service
		name?: string

		// Namespace is the namespace of the service
		namespace?: string

		// If specified, the port on the service that hosting webhook.
		// Default to 443 for backward compatibility. `port` should be a
		// valid port number (1-65535, inclusive).
		port?: int
		...
	}
}
