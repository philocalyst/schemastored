package mypackage

#Detekt_1_14_1: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/detekt-1.14.1.json")
	build?: {
		maxIssues?:          number
		excludeCorrectable?: bool
		weights?: null | {
			[string]: number
		}
		...
	}
	config?: {
		validation?:       bool
		warningsAsErrors?: bool
		excludes?:         string
		...
	}
	processors?: {
		active?: bool
		exclude?: [...string]
		...
	}
	"console-reports"?: {
		active?: bool
		exclude?: [...string]
		...
	}
	"output-reports"?: {
		active?: bool
		exclude?: null | [...string]
		...
	}
	comments?: {
		active?: bool
		excludes?: [...string]
		AbsentOrWrongFileLicense?: {
			active?:              bool
			licenseTemplateFile?: string
			...
		}
		CommentOverPrivateFunction?: {
			active?: bool
			...
		}
		CommentOverPrivateProperty?: {
			active?: bool
			...
		}
		EndOfSentenceFormat?: {
			active?:              bool
			endOfSentenceFormat?: string
			...
		}
		UndocumentedPublicClass?: {
			active?:                 bool
			searchInNestedClass?:    bool
			searchInInnerClass?:     bool
			searchInInnerObject?:    bool
			searchInInnerInterface?: bool
			...
		}
		UndocumentedPublicFunction?: {
			active?: bool
			...
		}
		UndocumentedPublicProperty?: {
			active?: bool
			...
		}
		...
	}
	complexity?: {
		active?: bool
		ComplexCondition?: {
			active?:    bool
			threshold?: number
			...
		}
		ComplexInterface?: {
			active?:                     bool
			threshold?:                  number
			includeStaticDeclarations?:  bool
			includePrivateDeclarations?: bool
			...
		}
		ComplexMethod?: {
			active?:                     bool
			threshold?:                  number
			ignoreSingleWhenExpression?: bool
			ignoreSimpleWhenEntries?:    bool
			ignoreNestingFunctions?:     bool
			nestingFunctions?: [...string]
			...
		}
		LabeledExpression?: {
			active?: bool
			ignoredLabels?: [...string]
			...
		}
		LargeClass?: {
			active?:    bool
			threshold?: number
			...
		}
		LongMethod?: {
			active?:    bool
			threshold?: number
			...
		}
		LongParameterList?: {
			active?:                  bool
			functionThreshold?:       number
			constructorThreshold?:    number
			ignoreDefaultParameters?: bool
			ignoreDataClasses?:       bool
			ignoreAnnotated?: [...string]
			...
		}
		MethodOverloading?: {
			active?:    bool
			threshold?: number
			...
		}
		NestedBlockDepth?: {
			active?:    bool
			threshold?: number
			...
		}
		ReplaceSafeCallChainWithRun?: {
			active?: bool
			...
		}
		StringLiteralDuplication?: {
			active?: bool
			excludes?: [...string]
			threshold?:                             number
			ignoreAnnotation?:                      bool
			excludeStringsWithLessThan5Characters?: bool
			ignoreStringsRegex?:                    string
			...
		}
		TooManyFunctions?: {
			active?: bool
			excludes?: [...string]
			thresholdInFiles?:      number
			thresholdInClasses?:    number
			thresholdInInterfaces?: number
			thresholdInObjects?:    number
			thresholdInEnums?:      number
			ignoreDeprecated?:      bool
			ignorePrivate?:         bool
			ignoreOverridden?:      bool
			...
		}
		...
	}
	coroutines?: {
		active?: bool
		GlobalCoroutineUsage?: {
			active?: bool
			...
		}
		RedundantSuspendModifier?: {
			active?: bool
			...
		}
		SuspendFunWithFlowReturnType?: {
			active?: bool
			...
		}
		...
	}
	"empty-blocks"?: {
		active?: bool
		EmptyCatchBlock?: {
			active?:                    bool
			allowedExceptionNameRegex?: string
			...
		}
		EmptyClassBlock?: {
			active?: bool
			...
		}
		EmptyDefaultConstructor?: {
			active?: bool
			...
		}
		EmptyDoWhileBlock?: {
			active?: bool
			...
		}
		EmptyElseBlock?: {
			active?: bool
			...
		}
		EmptyFinallyBlock?: {
			active?: bool
			...
		}
		EmptyForBlock?: {
			active?: bool
			...
		}
		EmptyFunctionBlock?: {
			active?:           bool
			ignoreOverridden?: bool
			...
		}
		EmptyIfBlock?: {
			active?: bool
			...
		}
		EmptyInitBlock?: {
			active?: bool
			...
		}
		EmptyKtFile?: {
			active?: bool
			...
		}
		EmptySecondaryConstructor?: {
			active?: bool
			...
		}
		EmptyTryBlock?: {
			active?: bool
			...
		}
		EmptyWhenBlock?: {
			active?: bool
			...
		}
		EmptyWhileBlock?: {
			active?: bool
			...
		}
		...
	}
	exceptions?: {
		active?: bool
		ExceptionRaisedInUnexpectedLocation?: {
			active?: bool
			methodNames?: [...string]
			...
		}
		InstanceOfCheckForException?: {
			active?: bool
			excludes?: [...string]
			...
		}
		NotImplementedDeclaration?: {
			active?: bool
			...
		}
		PrintStackTrace?: {
			active?: bool
			...
		}
		RethrowCaughtException?: {
			active?: bool
			...
		}
		ReturnFromFinally?: {
			active?:        bool
			ignoreLabeled?: bool
			...
		}
		SwallowedException?: {
			active?: bool
			ignoredExceptionTypes?: [...string]
			allowedExceptionNameRegex?: string
			...
		}
		ThrowingExceptionFromFinally?: {
			active?: bool
			...
		}
		ThrowingExceptionInMain?: {
			active?: bool
			...
		}
		ThrowingExceptionsWithoutMessageOrCause?: {
			active?: bool
			excludes?: [...string]
			exceptions?: [...string]
			...
		}
		ThrowingNewInstanceOfSameException?: {
			active?: bool
			...
		}
		TooGenericExceptionCaught?: {
			active?: bool
			excludes?: [...string]
			exceptionNames?: [...string]
			allowedExceptionNameRegex?: string
			...
		}
		TooGenericExceptionThrown?: {
			active?: bool
			exceptionNames?: [...string]
			...
		}
		...
	}
	formatting?: {
		active?:      bool
		android?:     bool
		autoCorrect?: bool
		AnnotationOnSeparateLine?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		AnnotationSpacing?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		ArgumentListWrapping?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		ChainWrapping?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		CommentSpacing?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		EnumEntryNameCase?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		Filename?: {
			active?: bool
			...
		}
		FinalNewline?: {
			active?:             bool
			autoCorrect?:        bool
			insertFinalNewLine?: bool
			...
		}
		ImportOrdering?: {
			active?:      bool
			autoCorrect?: bool
			layout?:      string
			...
		}
		Indentation?: {
			active?:                 bool
			autoCorrect?:            bool
			indentSize?:             number
			continuationIndentSize?: number
			...
		}
		MaximumLineLength?: {
			active?:        bool
			maxLineLength?: number
			...
		}
		ModifierOrdering?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		MultiLineIfElse?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoBlankLineBeforeRbrace?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoConsecutiveBlankLines?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoEmptyClassBody?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoEmptyFirstLineInMethodBlock?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoLineBreakAfterElse?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoLineBreakBeforeAssignment?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoMultipleSpaces?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoSemicolons?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoTrailingSpaces?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoUnitReturn?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoUnusedImports?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		NoWildcardImports?: {
			active?: bool
			...
		}
		PackageName?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		ParameterListWrapping?: {
			active?:      bool
			autoCorrect?: bool
			indentSize?:  number
			...
		}
		SpacingAroundColon?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundComma?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundCurly?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundDot?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundDoubleColon?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundKeyword?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundOperators?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundParens?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingAroundRangeOperator?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingBetweenDeclarationsWithAnnotations?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		SpacingBetweenDeclarationsWithComments?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		StringTemplate?: {
			active?:      bool
			autoCorrect?: bool
			...
		}
		...
	}
	naming?: {
		active?: bool
		ClassNaming?: {
			active?: bool
			excludes?: [...string]
			classPattern?: string
			...
		}
		ConstructorParameterNaming?: {
			active?: bool
			excludes?: [...string]
			parameterPattern?:        string
			privateParameterPattern?: string
			excludeClassPattern?:     string
			ignoreOverridden?:        bool
			...
		}
		EnumNaming?: {
			active?: bool
			excludes?: [...string]
			enumEntryPattern?: string
			...
		}
		ForbiddenClassName?: {
			active?: bool
			excludes?: [...string]
			forbiddenName?: [...string]
			...
		}
		FunctionMaxLength?: {
			active?: bool
			excludes?: [...string]
			maximumFunctionNameLength?: number
			...
		}
		FunctionMinLength?: {
			active?: bool
			excludes?: [...string]
			minimumFunctionNameLength?: number
			...
		}
		FunctionNaming?: {
			active?: bool
			excludes?: [...string]
			functionPattern?:     string
			excludeClassPattern?: string
			ignoreOverridden?:    bool
			ignoreAnnotated?: [...string]
			...
		}
		FunctionParameterNaming?: {
			active?: bool
			excludes?: [...string]
			parameterPattern?:    string
			excludeClassPattern?: string
			ignoreOverridden?:    bool
			...
		}
		InvalidPackageDeclaration?: {
			active?:      bool
			rootPackage?: string
			...
		}
		MatchingDeclarationName?: {
			active?:      bool
			mustBeFirst?: bool
			...
		}
		MemberNameEqualsClassName?: {
			active?:           bool
			ignoreOverridden?: bool
			...
		}
		NonBooleanPropertyPrefixedWithIs?: {
			active?: bool
			excludes?: [...string]
			...
		}
		ObjectPropertyNaming?: {
			active?: bool
			excludes?: [...string]
			constantPattern?:        string
			propertyPattern?:        string
			privatePropertyPattern?: string
			...
		}
		PackageNaming?: {
			active?: bool
			excludes?: [...string]
			packagePattern?: string
			...
		}
		TopLevelPropertyNaming?: {
			active?: bool
			excludes?: [...string]
			constantPattern?:        string
			propertyPattern?:        string
			privatePropertyPattern?: string
			...
		}
		VariableMaxLength?: {
			active?: bool
			excludes?: [...string]
			maximumVariableNameLength?: number
			...
		}
		VariableMinLength?: {
			active?: bool
			excludes?: [...string]
			minimumVariableNameLength?: number
			...
		}
		VariableNaming?: {
			active?: bool
			excludes?: [...string]
			variablePattern?:        string
			privateVariablePattern?: string
			excludeClassPattern?:    string
			ignoreOverridden?:       bool
			...
		}
		...
	}
	performance?: {
		active?: bool
		ArrayPrimitive?: {
			active?: bool
			...
		}
		ForEachOnRange?: {
			active?: bool
			excludes?: [...string]
			...
		}
		SpreadOperator?: {
			active?: bool
			excludes?: [...string]
			...
		}
		UnnecessaryTemporaryInstantiation?: {
			active?: bool
			...
		}
		...
	}
	"potential-bugs"?: {
		active?: bool
		Deprecation?: {
			active?: bool
			...
		}
		DuplicateCaseInWhenExpression?: {
			active?: bool
			...
		}
		EqualsAlwaysReturnsTrueOrFalse?: {
			active?: bool
			...
		}
		EqualsWithHashCodeExist?: {
			active?: bool
			...
		}
		ExplicitGarbageCollectionCall?: {
			active?: bool
			...
		}
		HasPlatformType?: {
			active?: bool
			...
		}
		IgnoredReturnValue?: {
			active?:                     bool
			restrictToAnnotatedMethods?: bool
			returnValueAnnotations?: [...string]
			...
		}
		ImplicitDefaultLocale?: {
			active?: bool
			...
		}
		ImplicitUnitReturnType?: {
			active?:                  bool
			allowExplicitReturnType?: bool
			...
		}
		InvalidRange?: {
			active?: bool
			...
		}
		IteratorHasNextCallsNextMethod?: {
			active?: bool
			...
		}
		IteratorNotThrowingNoSuchElementException?: {
			active?: bool
			...
		}
		LateinitUsage?: {
			active?: bool
			excludes?: [...string]
			excludeAnnotatedProperties?: [...string]
			ignoreOnClassesPattern?: string
			...
		}
		MapGetWithNotNullAssertionOperator?: {
			active?: bool
			...
		}
		MissingWhenCase?: {
			active?: bool
			...
		}
		NullableToStringCall?: {
			active?: bool
			...
		}
		RedundantElseInWhen?: {
			active?: bool
			...
		}
		UnconditionalJumpStatementInLoop?: {
			active?: bool
			...
		}
		UnnecessaryNotNullOperator?: {
			active?: bool
			...
		}
		UnnecessarySafeCall?: {
			active?: bool
			...
		}
		UnreachableCode?: {
			active?: bool
			...
		}
		UnsafeCallOnNullableType?: {
			active?: bool
			...
		}
		UnsafeCast?: {
			active?: bool
			...
		}
		UselessPostfixExpression?: {
			active?: bool
			...
		}
		WrongEqualsTypeParameter?: {
			active?: bool
			...
		}
		...
	}
	style?: {
		active?: bool
		ClassOrdering?: {
			active?: bool
			...
		}
		CollapsibleIfStatements?: {
			active?: bool
			...
		}
		DataClassContainsFunctions?: {
			active?:                   bool
			conversionFunctionPrefix?: string
			...
		}
		DataClassShouldBeImmutable?: {
			active?: bool
			...
		}
		EqualsNullCall?: {
			active?: bool
			...
		}
		EqualsOnSignatureLine?: {
			active?: bool
			...
		}
		ExplicitCollectionElementAccessMethod?: {
			active?: bool
			...
		}
		ExplicitItLambdaParameter?: {
			active?: bool
			...
		}
		ExpressionBodySyntax?: {
			active?:              bool
			includeLineWrapping?: bool
			...
		}
		ForbiddenComment?: {
			active?: bool
			values?: [...string]
			allowedPatterns?: string
			...
		}
		ForbiddenImport?: {
			active?: bool
			imports?: [...string]
			forbiddenPatterns?: string
			...
		}
		ForbiddenMethodCall?: {
			active?: bool
			methods?: [...string]
			...
		}
		ForbiddenPublicDataClass?: {
			active?: bool
			ignorePackages?: [...string]
			...
		}
		ForbiddenVoid?: {
			active?:                bool
			ignoreOverridden?:      bool
			ignoreUsageInGenerics?: bool
			...
		}
		FunctionOnlyReturningConstant?: {
			active?:                    bool
			ignoreOverridableFunction?: bool
			excludedFunctions?:         string
			excludeAnnotatedFunction?: [...string]
			...
		}
		LibraryCodeMustSpecifyReturnType?: {
			active?: bool
			...
		}
		LibraryEntitiesShouldNotBePublic?: {
			active?: bool
			...
		}
		LoopWithTooManyJumpStatements?: {
			active?:       bool
			maxJumpCount?: number
			...
		}
		MagicNumber?: {
			active?: bool
			excludes?: [...string]
			ignoreNumbers?: [...string]
			ignoreHashCodeFunction?:                   bool
			ignorePropertyDeclaration?:                bool
			ignoreLocalVariableDeclaration?:           bool
			ignoreConstantDeclaration?:                bool
			ignoreCompanionObjectPropertyDeclaration?: bool
			ignoreAnnotation?:                         bool
			ignoreNamedArgument?:                      bool
			ignoreEnums?:                              bool
			ignoreRanges?:                             bool
			...
		}
		MandatoryBracesIfStatements?: {
			active?: bool
			...
		}
		MandatoryBracesLoops?: {
			active?: bool
			...
		}
		MaxLineLength?: {
			active?:                   bool
			maxLineLength?:            number
			excludePackageStatements?: bool
			excludeImportStatements?:  bool
			excludeCommentStatements?: bool
			...
		}
		MayBeConst?: {
			active?: bool
			...
		}
		ModifierOrder?: {
			active?: bool
			...
		}
		NestedClassesVisibility?: {
			active?: bool
			...
		}
		NewLineAtEndOfFile?: {
			active?: bool
			...
		}
		NoTabs?: {
			active?: bool
			...
		}
		OptionalAbstractKeyword?: {
			active?: bool
			...
		}
		OptionalUnit?: {
			active?: bool
			...
		}
		OptionalWhenBraces?: {
			active?: bool
			...
		}
		PreferToOverPairSyntax?: {
			active?: bool
			...
		}
		ProtectedMemberInFinalClass?: {
			active?: bool
			...
		}
		RedundantExplicitType?: {
			active?: bool
			...
		}
		RedundantVisibilityModifierRule?: {
			active?: bool
			...
		}
		ReturnCount?: {
			active?:                  bool
			max?:                     number
			excludedFunctions?:       string
			excludeLabeled?:          bool
			excludeReturnFromLambda?: bool
			excludeGuardClauses?:     bool
			...
		}
		SafeCast?: {
			active?: bool
			...
		}
		SerialVersionUIDInSerializableClass?: {
			active?: bool
			...
		}
		SpacingBetweenPackageAndImports?: {
			active?: bool
			...
		}
		ThrowsCount?: {
			active?: bool
			max?:    number
			...
		}
		TrailingWhitespace?: {
			active?: bool
			...
		}
		UnderscoresInNumericLiterals?: {
			active?:                  bool
			acceptableDecimalLength?: number
			...
		}
		UnnecessaryAbstractClass?: {
			active?: bool
			excludeAnnotatedClasses?: [...string]
			...
		}
		UnnecessaryAnnotationUseSiteTarget?: {
			active?: bool
			...
		}
		UnnecessaryApply?: {
			active?: bool
			...
		}
		UnnecessaryInheritance?: {
			active?: bool
			...
		}
		UnnecessaryLet?: {
			active?: bool
			...
		}
		UnnecessaryParentheses?: {
			active?: bool
			...
		}
		UntilInsteadOfRangeTo?: {
			active?: bool
			...
		}
		UnusedImports?: {
			active?: bool
			...
		}
		UnusedPrivateClass?: {
			active?: bool
			...
		}
		UnusedPrivateMember?: {
			active?:       bool
			allowedNames?: string
			...
		}
		UseArrayLiteralsInAnnotations?: {
			active?: bool
			...
		}
		UseCheckNotNull?: {
			active?: bool
			...
		}
		UseCheckOrError?: {
			active?: bool
			...
		}
		UseDataClass?: {
			active?: bool
			excludeAnnotatedClasses?: [...string]
			allowVars?: bool
			...
		}
		UseEmptyCounterpart?: {
			active?: bool
			...
		}
		UseIfInsteadOfWhen?: {
			active?: bool
			...
		}
		UseRequire?: {
			active?: bool
			...
		}
		UseRequireNotNull?: {
			active?: bool
			...
		}
		UselessCallOnNotNull?: {
			active?: bool
			...
		}
		UtilityClassWithPublicConstructor?: {
			active?: bool
			...
		}
		VarCouldBeVal?: {
			active?: bool
			...
		}
		WildcardImport?: {
			active?: bool
			excludes?: [...string]
			excludeImports?: [...string]
			...
		}
		...
	}
	...
}
