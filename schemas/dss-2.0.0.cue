package mypackage

import (
	"struct"
	"net"
)

#Dss_2_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/dss-2.0.0.json")
	signReq?:     #."dss2-SignRequestType"
	signResp?:    #."dss2-SignResponseType"
	verifyReq?:   #."dss2-VerifyRequestType"
	verifyResp?:  #."dss2-VerifyResponseType"
	pendingReq?:  #."dss2-PendingRequestType"
	genericResp?: #."dsb-ResponseBaseType"

	#: "dsb-AnyType": {
		ID?:       string
		val?:      string
		attRef?:   #."dsb-AttachmentReferenceType"
		mimeType?: string
		idRef?:    string
		...
	}

	#: "dsb-AttachmentReferenceType": {
		di?: [...#."dsb-DigestInfoType"]
		attURI!: string
		...
	}

	#: "dsb-Base64DataType": struct.MinFields(0) & {
		ID?:       string
		val?:      string
		attRef?:   #."dsb-AttachmentReferenceType"
		mimeType?: string
		idRef?:    string
		...
	}

	#: "dsb-DigestInfoType": {
		alg!: string
		val!: string
		...
	}

	#: "dsb-InternationalStringType": {
		value?: string
		lang!:  string
		...
	}

	#: "dsb-NsPrefixMappingType": {
		uri!: string
		pre!: string
		...
	}

	#: "dsb-ResponseBaseType": {
		result!: #."dsb-ResultType"
		profile?: [...string]
		reqID?:  string
		respID?: string
		...
	}

	#: "dsb-ResultType": {
		maj!:  "urn:oasis:names:tc:dss:1.0:resultmajor:Success" | "urn:oasis:names:tc:dss:1.0:resultmajor:RequesterError" | "urn:oasis:names:tc:dss:1.0:resultmajor:ResponderError" | "urn:oasis:names:tc:dss:1.0:resultmajor:InsufficientInformation" | "urn:oasis:names:tc:dss:1.0:profiles:asynchronousprocessing:resultmajor:Pending"
		min?:  string
		msg?:  #."dsb-InternationalStringType"
		pRef?: string
		...
	}

	#: "dsigrw-TransformType": {
		xpath?: [...string]
		val?:        string
		b64Content?: string
		xPath?: [...string]
		nsDecl?: [...#."dsb-NsPrefixMappingType"]
		alg!: string
		...
	}

	#: "dsigrw-TransformsType": {
		transform!: [...#."dsigrw-TransformType"]
		...
	}

	#: "dss2-AdditionalKeyInfoType": struct.MinFields(1) & struct.MaxFields(1) & {
		ocspresponse?: #."dsb-Base64DataType"
		x509Digest?:   #."dss2-X509DigestType"
		sub?:          string
		ski?:          string
		cert?:         #."dsb-Base64DataType"
		name?:         string
		crl?:          #."dsb-Base64DataType"
		ocsp?:         #."dsb-Base64DataType"
		poe?:          #."dsb-Base64DataType"
		...
	}

	#: "dss2-AdditionalTimeInfoType": {
		value?: int
		type!:  net.AbsURL
		ref?:   string
		...
	}

	#: "dss2-AugmentSignatureInstructionType": {
		type?: net.AbsURL
		...
	}

	#: "dss2-AugmentedSignatureType": {
		sigObj!: #."dss2-SignatureObjectType"
		type?:   net.AbsURL
		...
	}

	#: "dss2-ClaimedIdentityType": {
		name!:     #."saml2rw-NameIDType"
		suppInfo?: #."dsb-AnyType"
		...
	}

	#: "dss2-DetailType": {
		code?:       string
		msg?:        #."dsb-InternationalStringType"
		b64Content?: string
		type!:       net.AbsURL
		...
	}

	#: "dss2-DocumentBaseType": {
		ID?:      string
		refURI?:  string
		refType?: string
		schemaRefs?: [...#."dss2-DocumentType"]
		...
	}

	#: "dss2-DocumentHashType": {
		ID?:      string
		refURI?:  string
		refType?: string
		schemaRefs?: [...#."dss2-DocumentType"]
		transforms?: #."dsigrw-TransformsType"
		dis!: [...#."dsb-DigestInfoType"]
		whichRef?: int
		...
	}

	#: "dss2-DocumentType": {
		ID?:      string
		refURI?:  string
		refType?: string
		schemaRefs?: [...#."dss2-DocumentType"]
		b64Data!: #."dsb-Base64DataType"
		...
	}

	#: "dss2-DocumentWithSignatureType": {
		doc!: #."dss2-DocumentType"
		...
	}

	#: "dss2-IncludeObjectType": {
		whichDoc?:                      #."dss2-DocumentBaseType"
		hasObjectTagsAndAttributesSet?: bool
		objId?:                         string
		createRef?:                     bool
		...
	}

	#: "dss2-InputDocumentsType": {
		doc?: [...#."dss2-DocumentType"]
		transformed?: [...#."dss2-TransformedDataType"]
		docHash?: [...#."dss2-DocumentHashType"]
		...
	}

	#: "dss2-IntendedAudienceType": {
		recipient!: [...#."saml2rw-NameIDType"]
		...
	}

	#: "dss2-KeySelectorType": struct.MinFields(1) & struct.MaxFields(1) & {
		x509Digest?: #."dss2-X509DigestType"
		sub?:        string
		ski?:        string
		cert?:       string
		name?:       string
		...
	}

	#: "dss2-ManifestResultType": {
		xPath!:  string
		status!: "urn:oasis:names:tc:dss:1.0:manifeststatus:Valid" | "urn:oasis:names:tc:dss:1.0:manifeststatus:Invalid"
		nsDecl?: [...#."dsb-NsPrefixMappingType"]
		...
	}

	#: "dss2-OptionalInputsSignType": {
		policy?: [...string]
		lang?: string
		other?: [...#."dsb-AnyType"]
		claimedIdentity?: #."dss2-ClaimedIdentityType"
		schemas?:         #."dss2-SchemasType"
		addTimestamp?:    #."dss2-AugmentSignatureInstructionType"
		sigType?:         string
		aud?:             #."dss2-IntendedAudienceType"
		keySel?: [...#."dss2-KeySelectorType"]
		props?: #."dss2-PropertiesHolderType"
		incObj?: [...#."dss2-IncludeObjectType"]
		incContent?:   bool
		sigPlacement?: #."dss2-SignaturePlacementType"
		signedRefs?:   #."dss2-SignedReferencesType"
		nonce?:        int
		sigAlgo?:      string
		quality?:      string
		...
	}

	#: "dss2-OptionalInputsVerifyType": {
		policy?: [...string]
		lang?: string
		other?: [...#."dsb-AnyType"]
		claimedIdentity?:        #."dss2-ClaimedIdentityType"
		schemas?:                #."dss2-SchemasType"
		addTimestamp?:           #."dss2-AugmentSignatureInstructionType"
		useVerificationTime?:    #."dss2-UseVerificationTimeType"
		returnVerificationTime?: bool
		addKeyInfo?: [...#."dss2-AdditionalKeyInfoType"]
		returnProcDetails?: bool
		returnSigningTime?: bool
		returnSigner?:      bool
		returnAugmented?: [...#."dss2-AugmentSignatureInstructionType"]
		returnTransformed?: [...#."dss2-ReturnTransformedDocumentType"]
		returnTimestamped?: #."dss2-AugmentSignatureInstructionType"
		verifyManifests?:   bool
		...
	}

	#: "dss2-OptionalOutputsSignType": {
		policy?: [...string]
		other?: [...#."dsb-AnyType"]
		transformed?:      #."dss2-TransformedDocumentType"
		schemas?:          #."dss2-SchemasType"
		docWithSignature?: #."dss2-DocumentWithSignatureType"
		...
	}

	#: "dss2-OptionalOutputsVerifyType": {
		policy?: [...string]
		other?: [...#."dsb-AnyType"]
		transformed?:          #."dss2-TransformedDocumentType"
		schemas?:              #."dss2-SchemasType"
		docWithSignature?:     #."dss2-DocumentWithSignatureType"
		result?:               #."dss2-VerifyManifestResultsType"
		signingTimeInfo?:      #."dss2-SigningTimeInfoType"
		verificationTimeInfo?: #."dss2-VerificationTimeInfoType"
		procDetails?:          #."dss2-ProcessingDetailsType"
		signerIdentity?:       #."saml2rw-NameIDType"
		augSig?:               #."dss2-AugmentedSignatureType"
		timestampedSig?:       #."dss2-AugmentedSignatureType"
		...
	}

	#: "dss2-PendingRequestType": {
		profile?: [...string]
		reqID?:           string
		claimedIdentity?: #."dss2-ClaimedIdentityType"
		...
	}

	#: "dss2-ProcessingDetailsType": {
		valid?: [...#."dss2-DetailType"]
		indeterminate?: [...#."dss2-DetailType"]
		invalid?: [...#."dss2-DetailType"]
		...
	}

	#: "dss2-PropertiesHolderType": {
		signedProps?:   #."dss2-PropertiesType"
		unsignedProps?: #."dss2-PropertiesType"
		...
	}

	#: "dss2-PropertiesType": {
		prop!: [...#."dss2-PropertyType"]
		...
	}

	#: "dss2-PropertyType": {
		id!:  string
		val?: #."dsb-AnyType"
		...
	}

	#: "dss2-ReturnTransformedDocumentType": {
		whichRef!: int
		...
	}

	#: "dss2-SchemasType": {
		schema!: [...#."dss2-DocumentType"]
		...
	}

	#: "dss2-SignRequestType": {
		profile?: [...string]
		reqID?:  string
		inDocs?: #."dss2-InputDocumentsType"
		optInp?: #."dss2-OptionalInputsSignType"
		...
	}

	#: "dss2-SignResponseType": {
		result?: #."dsb-ResultType"
		profile?: [...string]
		reqID?:   string
		respID?:  string
		optOutp?: #."dss2-OptionalOutputsSignType"
		sigObj?:  #."dss2-SignatureObjectType"
		...
	}

	#: "dss2-SignatureObjectType": struct.MinFields(1) & {
		b64Sig?: #."dsb-Base64DataType"
		sigPtr?: #."dss2-SignaturePtrType"
		schemaRefs?: [...#."dss2-DocumentBaseType"]
		...
	}

	#: "dss2-SignaturePlacementType": {
		xpathAfter?:        string
		xpathFirstChildOf?: string
		xPathAfter?:        string
		xPathFirstChildOf?: string
		nsDecl?: [...#."dsb-NsPrefixMappingType"]
		whichDoc?:                 #."dss2-DocumentBaseType"
		createEnvelopedSignature?: bool
		...
	}

	#: "dss2-SignaturePtrType": {
		xpath?: string
		nsDecl?: [...#."dsb-NsPrefixMappingType"]
		whichDoc!: #."dss2-DocumentBaseType"
		xPath?:    string
		...
	}

	#: "dss2-SignedReferenceType": {
		transforms?: #."dsigrw-TransformsType"
		whichDoc!:   #."dss2-DocumentBaseType"
		refURI?:     string
		refId?:      string
		...
	}

	#: "dss2-SignedReferencesType": {
		signedRef!: [...#."dss2-SignedReferenceType"]
		...
	}

	#: "dss2-SigningTimeInfoType": {
		signingTime!:       int
		signingTimeBounds?: #."dss2-SigningTimeInfoType:SigningTimeBoundaries"
		...
	}

	#: "dss2-SigningTimeInfoType:SigningTimeBoundaries": {
		lowerBound?: int
		upperBound?: int
		...
	}

	#: "dss2-TransformedDataType": {
		ID?:      string
		refURI?:  string
		refType?: string
		schemaRefs?: [...#."dss2-DocumentType"]
		transforms?: #."dsigrw-TransformsType"
		b64Data!:    #."dsb-Base64DataType"
		whichRef?:   int
		...
	}

	#: "dss2-TransformedDocumentType": {
		doc!:      #."dss2-DocumentType"
		whichRef!: int
		...
	}

	#: "dss2-UseVerificationTimeType": struct.MinFields(1) & struct.MaxFields(1) & {
		currTime?:   bool
		specTime?:   int
		b64Content?: string
		...
	}

	#: "dss2-VerificationTimeInfoType": {
		verificationTime!: int
		additionalTimeInfo?: [...#."dss2-AdditionalTimeInfoType"]
		...
	}

	#: "dss2-VerifyManifestResultsType": {
		result!: [...#."dss2-ManifestResultType"]
		...
	}

	#: "dss2-VerifyRequestType": {
		profile?: [...string]
		reqID?:  string
		inDocs?: #."dss2-InputDocumentsType"
		optInp?: #."dss2-OptionalInputsVerifyType"
		sigObj?: #."dss2-SignatureObjectType"
		...
	}

	#: "dss2-VerifyResponseType": {
		result?: #."dsb-ResultType"
		profile?: [...string]
		reqID?:   string
		respID?:  string
		optOutp?: #."dss2-OptionalOutputsVerifyType"
		...
	}

	#: "dss2-X509DigestType": {
		value?: string
		alg!:   string
		...
	}

	#: "saml2rw-NameIDType": {
		spprovidedID?:    string
		spnameQualifier?: string
		value?:           string
		format?:          string
		provId?:          string
		nameQual?:        string
		spNameQual?:      string
		...
	}
	...
}
