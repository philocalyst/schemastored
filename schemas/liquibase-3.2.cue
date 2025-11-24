package mypackage

#Liquibase_3_2: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/liquibase-3.2.json")

	// The root of all Liquibase changes is the changelog file.
	// Liquibase uses a changelog to sequentially list all changes
	// made to your database. Think of it as a ledger. It is a file
	// that contains a record of all your database changes
	// (changesets). Liquibase uses this changelog record to audit
	// your database and execute any changes that are not yet applied
	// to your database.
	databaseChangeLog!: [...{
		// Overrides the file name and path when creating the unique
		// identifier of changesets. It is required when you want to move
		// or rename changelogs.
		logicalFilePath?: string
		context?:         string

		// Controls how object names are quoted in the generated SQL or
		// used in calls to the database. The names of objects are used
		// differently in databases. For example, Oracle converts
		// everything to uppercase (unless quoted). There are three
		// possible values. The default value is LEGACY.
		// LEGACY - the same behavior as in Liquibase 2.0
		// QUOTE_ALL_OBJECTS - every object gets quoted. For example:
		// person becomes "person".
		// QUOTE_ONLY_RESERVED_WORDS - reserved keywords and invalid
		// column names are quoted.
		objectQuotingStrategy?: string

		// Liquibase allows a dynamic substitution of properties in your
		// changelog. The tokens to replace in your changelog are
		// described using the ${property-name} syntax.
		property?: {
			// The name of the file from which the properties should be
			// loaded. It will create a property for all properties in the
			// file. The content of the file must follow the java properties
			// file format.
			file?: string

			// The name of the parameter. Required if file is not set
			name?: string

			// The value of the property. Required if file is not set
			value?: string
			dbms?:  #dbms

			// Contexts in which the property is valid. Expected as a
			// comma-separated list.
			context?: string
			labels?:  string

			// Boolean. Defines whether the property is global or limited to
			// the actual DATABASECHANGELOG. It is given as true or false.
			global?: bool
			target?: string
			...
		}
		preConditions?: #preConditions

		// The changeset tag is a unit of change that Liquibase executes
		// on a database and which is used to group database Change Types
		// together. A list of changes created by multiple changesets are
		// tracked in a changelog.
		//
		// A changeset is uniquely tagged by both an author and an id
		// attributes (author:id), as well as the changelog file path.
		// The id tag is only used as an identifier, it does not direct
		// the order that changes are run and does not have to be an
		// integer. If you do not know or do not want to save the actual
		// author, use a placeholder value such as UNKNOWN. To execute
		// the changeset, you must include both author and id.
		changeSet?: {
			// Specifies an alphanumeric identifier. Required
			id!: string

			// Specifies the creator of the changeset. Required
			author!: string

			// Controls whether a changeset is executed depending on runtime
			// settings. Any string can be used for the context name and they
			// are checked case-insensitively.
			context?: string

			// Controls whether a changeset is executed depending on runtime
			// settings. Any string can be used for the label name and they
			// are checked case-insensitively.
			labels?: string
			dbms?:   #dbms

			// Executes the changeset the first time and each time the
			// changeset has been changed.
			runOnChange?: bool

			// Executes the changeset on every run, even if it has been run
			// before.
			runAlways?: bool

			// Defines whether the migration will fail if an error occurs
			// while executing the changeset. Default value is true.
			failOnError?:      bool
			onValidationFail?: string

			// Specifies whether the changeset can be ran as a single
			// transaction (if possible). Default value is true.
			runInTransaction?: bool

			// Overrides the file name and path when creating the unique
			// identifier of changesets. Required when moving or renaming
			// changelog.
			logicalFilePath?: string

			// Controls how object names are quoted in the generated SQL or
			// used in calls to the database. Different databases do
			// different things to the names of objects. For example, Oracle
			// converts everything to uppercase (unless quoted). There are
			// three possible values. The default value is LEGACY.
			// LEGACY - the same behavior as in Liquibase 2.0
			// QUOTE_ALL_OBJECTS - every object gets quoted. For example:
			// person becomes "person".
			// QUOTE_ONLY_RESERVED_WORDS - reserved keywords and invalid
			// column names are quoted.
			objectQuotingStrategy?: string

			// Stores dates, versions, or any other string of value without
			// using remarks (comments) attributes. Since 3.5
			created?: string

			// Overrides the order in the changelog from where the changeset
			// with the runOrder="first|last" will be run. It is typically
			// used when you want a changeset to be always executed after
			// everything else but don't want to keep moving it to the end of
			// the changelog. Setting the runOrder to last will automatically
			// move it in the final changeset order.Since 3.5
			runOrder?: string

			// Ignores the changeset from the execution. Since 3.6
			ignore?:  bool
			runWith?: string

			// Adds a checksum that is considered valid for this changeset,
			// regardless of what is stored in the database. It is primarily
			// used when you need to change a changeset and don't want errors
			// thrown on databases on which it has already been run (not a
			// recommended procedure). Special value "1:any" will match to
			// any checksum and will not execute the changeset on ANY change.
			// Since 1.7
			validCheckSum?: [...string]
			preConditions?: #preConditions

			// Specifies the description of the changeset. XML comments will
			// provide the same benefit. Future releases of Liquibase may be
			// able to make use of <comment> tag comments to generate
			// documentation.
			comment?: string
			changes?: #changes
			rollback?: matchN(>=1, [close({}), #changes, string, {
				changeSetId!:     string
				changeSetAuthor!: string
				changeSetPath?:   string
				...
			}])
			modifySql?: [...#modifySql]
			...
		}

		// The <include> tag is used within your master changelog to
		// reference other changelogs.
		include?: {
			id?:     string
			author?: string

			// Name of the file you want to import required.
			file?: string

			// File path relative to the changelog file containing the element
			// rather than to the classpath. Default: false
			relativeToChangelogFile?: bool

			// Appends a context (using an AND statement) to all contained
			// changesets.
			context?: string

			// Appends a label to all contained changesets.
			labels?:  string
			ignore?:  string
			created?: string
			...
		}

		// The <includeAll> tag allows you to specify a directory that
		// contains multiple changelog files. It is used within your
		// master changelog file to call on the directory and include all
		// .xml files as changelog files, and all .sql files as
		// individual changes.
		includeAll?: {
			// Name of the path you want to reference.
			path?: string

			// Controls what happens if the path listed does not exist or is
			// an empty directory. Default: false. If set to true, the update
			// will fail.
			errorIfMissingOrEmpty?: bool

			// File path relative to the changelog file containing the element
			// rather than to the classpath. Default: false.
			relativeToChangelogFile?: bool

			// A string containing the name of the class you want to use for
			// sorting.
			resourceComparator?: string

			// A class name that allows you to create custom filters.
			filter?: string

			// Appends a context (using an AND statement) to all contained
			// changesets.
			context?: string
			...
		}
		...
	}]

	// Converts an existing column to be an auto-increment (a.k.a
	// 'identity') column.
	#addAutoIncrement: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column
		columnName!: string

		// When using generationType 'BY DEFAULT' then defaultOnNull =
		// true allows the identity to be used if the identity column is
		// referenced, but a value of NULL is specified.
		defaultOnNull?: bool

		// Type of the generation in 'GENERATED %s AS IDENTITY'. ALWAYS |
		// BY DEFAULT
		generationType?: "ALWAYS" | "BY DEFAULT"

		// Current data type of the column to make auto-increment
		columnDataType?: string

		// Initial integer value of the increment
		startWith?: int

		// Integer value the increment increments at each call
		incrementBy?: int
		...
	}

	// You can typically use the addColumn Change Type when you want
	// to add a new column and deploy it to the table in your
	// database.
	#addColumn: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName
		columns!:     #columns
		...
	}

	// The addDefaultValue Change Type adds a default value to the
	// database definition for the specified column.
	#addDefaultValue: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the column for which to add a default value.
		columnName!: string

		// The current data type of the column for which to add a default
		// value.
		columnDataType?: string

		// The default value. Either this property or one of the other
		// defaultValue* properties are required.
		defaultValue?: string

		// The attribute that sets the default value for a column of a
		// numeric type. For example: integer, bigint, bigdecimal, and
		// others.
		defaultValueNumeric?: number

		// The attribute that sets the default value for a column of a
		// date type. For example: timestamp, datetime, date, and others.
		defaultValueDate?: string

		// The attribute that sets the default value for a column of a
		// boolean type.
		defaultValueBoolean?: bool

		// The attribute that sets the default value for a column using a
		// function which returns value of the same type as the column
		// has.
		defaultValueComputed?: string

		// The attribute that sets value for a specified column by using
		// the value of the existing sequence. With every new input, the
		// next value of the sequence will be taken.
		defaultValueSequenceNext?: string

		// The attribute that sets a unique name for default constraint
		// used for a specific column. It works only along with any of
		// defaultValue* attributes listed.
		defaultValueConstraintName?: string
		...
	}

	// Adds a foreign key constraint to an existing column.
	#addForeignKeyConstraint: {
		// Catalog name of the base table
		baseTableCatalogName?: string

		// Schema name of the base table
		baseTableSchemaName?: string

		// Name of the table containing the column to constraint
		baseTableName!: string

		// Name of column(s) to place the foreign key constraint on.
		// Comma-separate if multiple
		baseColumnNames!: string

		// Name of the new foreign key constraint
		constraintName!: string

		// Schema name of the referenced table
		referencedTableCatalogName?: string

		// Schema name of the referenced table
		referencedTableSchemaName?: string

		// Name of the table the foreign key points to
		referencedTableName!: string

		// Column(s) the foreign key points to. Comma-separate if multiple
		referencedColumnNames!: string

		// Is the foreign key deferrable
		deferrable?: bool

		// Is the foreign key initially deferred
		initiallyDeferred?: bool
		deleteCascade?:     bool

		// ON DELETE functionality. Possible values: 'CASCADE', 'SET
		// NULL', 'SET DEFAULT', 'RESTRICT', 'NO ACTION'
		onDelete?: string

		// ON UPDATE functionality. Possible values: 'CASCADE', 'SET
		// NULL', 'SET DEFAULT', 'RESTRICT', 'NO ACTION'
		onUpdate?:               string
		referencesUniqueColumn?: bool

		// Shall be true if the foreign key should 'ENABLE VALIDATE' set,
		// or false if the foreign key should 'ENABLE NOVALIDATE' set.
		validate?: bool
		...
	}

	// Creates a lookup table containing values stored in a column and
	// creates a foreign key to the new table.
	#addLookupTable: {
		existingTableCatalogName?: string
		existingTableSchemaName?:  string

		// Name of the table containing the data to extract
		existingTableName!: string

		// Name of the column in the new table to create
		existingColumnName!:  string
		newTableCatalogName?: string
		newTableSchemaName?:  string

		// Name of lookup table to create
		newTableName!: string

		// Name of the column in the new table to create
		newColumnName!: string

		// Data type of the new table column
		newColumnDataType?: string

		// Name of the foreign-key constraint to create between the
		// existing table and the lookup table
		constraintName?: string
		...
	}

	// The addNotNullConstraint Change Type adds a NOT NULL constraint
	// to an existing table.
	#addNotNullConstraint: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the column for which to add the constraint.
		columnName!: string

		// The value for which you can set all values that currently equal
		// null in a column. If null values exist and if defaultNullValue
		// is not set, the change will fail.
		defaultNullValue?: string

		// The current data type of the column.
		columnDataType?: string

		// The created constraint name (if database supports names for NOT
		// NULL constraints).
		constraintName?: string

		// The attribute which is true if the NOT NULL constraint has
		// 'ENABLE VALIDATE' set, or which is false if the NOT NULL
		// constrain has 'ENABLE NOVALIDATE' set.
		validate?: bool
		...
	}

	// Adds a primary key out of an existing column or set of columns.
	#addPrimaryKey: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column(s) to create the primary key on. Comma
		// separated if multiple
		columnNames!: string

		// Name of primary key constraint
		constraintName?:      string
		tablespace?:          string
		clustered?:           bool
		forIndexCatalogName?: string
		forIndexSchemaName?:  string
		forIndexName?:        string

		// This is true if the primary key has 'ENABLE VALIDATE' set, or
		// false if the primary key has 'ENABLE NOVALIDATE' set.
		validate?: bool
		...
	}

	// Adds a unique constraint to an existing column or set of
	// columns.
	#addUniqueConstraint: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column(s) to create the unique constraint on. Comma
		// separated if multiple
		columnNames!: string

		// Name of the unique constraint
		constraintName?: string

		// 'Tablespace' to create the index in. Corresponds to file group
		// in mssql
		tablespace?: string

		// True if this constraint is disabled, False otherwise
		disabled?: bool

		// True if this constraint is deferrable, False otherwise
		deferrable?: bool

		// True if this constraint is initially deferred, False otherwise
		initiallyDeferred?:   bool
		forIndexCatalogName?: string
		forIndexSchemaName?:  string
		forIndexName?:        string

		// Whether create a clustered index
		clustered?: bool

		// Should be true if the unique constraint shall 'ENABLE VALIDATE'
		// set, or false if the 'ENABLE NOVALIDATE' shall.
		validate?: bool
		...
	}

	// Alters properties of an existing sequence.
	#alterSequence: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the sequence to alter
		sequenceName!: string

		// New amount the sequence should increment by
		incrementBy?: int

		// New maximum value for the sequence
		maxValue?: int

		// New minimum value for the sequence
		minValue?: int

		// Does the sequence need to be guaranteed to be generated in the
		// order of request?
		ordered?: bool

		// Change the cache size
		cacheSize?: int

		// Data type of the sequence
		dataType?: string

		// Can the sequence cycle when it hits the max value?
		cycle?: bool
		...
	}

	// The name of the catalog
	#catalogName: string

	#changes: [...{
		tagDatabase?:                  #tagDatabase
		createTable?:                  #createTable
		dropTable?:                    #dropTable
		createView?:                   #createView
		renameView?:                   #renameView
		dropView?:                     #dropView
		empty?:                        #empty
		insert?:                       #insert
		addColumn?:                    #addColumn
		sql?:                          #sql
		createProcedure?:              #createProcedure
		dropProcedure?:                #dropProcedure
		sqlFile?:                      #sqlFile
		stop?:                         #stop
		renameTable?:                  #renameTable
		renameColumn?:                 #renameColumn
		dropColumn?:                   #dropColumn
		mergeColumns?:                 #mergeColumns
		modifyDataType?:               #modifyDataType
		createSequence?:               #createSequence
		alterSequence?:                #alterSequence
		dropSequence?:                 #dropSequence
		renameSequence?:               #renameSequence
		createIndex?:                  #createIndex
		dropIndex?:                    #dropIndex
		addNotNullConstraint?:         #addNotNullConstraint
		dropNotNullConstraint?:        #dropNotNullConstraint
		addForeignKeyConstraint?:      #addForeignKeyConstraint
		dropForeignKeyConstraint?:     #dropForeignKeyConstraint
		dropAllForeignKeyConstraints?: #dropAllForeignKeyConstraints
		addPrimaryKey?:                #addPrimaryKey
		dropPrimaryKey?:               #dropPrimaryKey
		addLookupTable?:               #addLookupTable
		addAutoIncrement?:             #addAutoIncrement
		addDefaultValue?:              #addDefaultValue
		dropDefaultValue?:             #dropDefaultValue
		addUniqueConstraint?:          #addUniqueConstraint
		dropUniqueConstraint?:         #dropUniqueConstraint
		setTableRemarks?:              #setTableRemarks
		setColumnRemarks?:             #setColumnRemarks
		customChange?:                 #customChange
		update?:                       #update
		delete?:                       #delete
		loadData?:                     #loadData
		loadUpdateData?:               #loadUpdateData
		executeCommand?:               #executeCommand
		output?:                       #output
		modifySql?:                    #modifySql
		...
	}]

	#column: {
		// The name of the column.
		name!: string

		// The attribute which is used if the value in name isn't actually
		// a column name but a function. Since 3.3.0
		computed?: bool

		// The boolean attribute which allows you to specify that a column
		// should be used in a descending order in the index if it is
		// used in a createIndex command. Default value is false (in an
		// ascending order) Since 3.4
		descending?: bool

		// The column data type.
		type?: string

		// The value for which to set the column. The value will be
		// surrounded by quote marks and nested quote marks will be
		// escaped.
		value?: string

		// The numeric value to set the column to. The value will not be
		// escaped and will not be nested in quote marks.
		valueNumeric?: number

		// The boolean value to set the column to. The actual value string
		// inserted will depend on the database implementation.
		valueBoolean?: bool

		// The date and time value to set the column to. The value is
		// specified in one of the following forms: YYYY-MM-DD, hh:mm:ss,
		// or YYYY-MM-DDThh:mm:ss.
		valueDate?: string

		// The value that is returned from a function or procedure call.
		// This attribute will contain the function to call.
		valueComputed?: string

		// The name of the sequence in which the current value is used.
		valueSequenceCurrent?: string

		// The name of the sequence in which the next value is used.
		valueSequenceNext?: string

		// The path to a file, whose contents will be written as a BLOB
		// (i.e. chunk of binary data).
		//
		// The path to the changelog file location must be either absolute
		// or relative. An example of an absolute path is:
		// /usr/local/somefile.dat on Unix or c:\Directory\somefile.dat
		// on Windows.
		valueBlobFile?: string

		// The path to a file, whose contents will be written as a CLOB
		// (i.e. chunk of character data).
		// The path to the changelog file location must be either absolute
		// or relative. An example of an absolute path is:
		// /usr/local/somefile.dat on Unix or c:\Directory\somefile.dat
		// on Windows.
		valueClobFile?: string

		// The default value for column.
		defaultValue?: string

		// The default numeric value for column.
		defaultValueNumeric?: number

		// The default date and time value for column. The value is
		// specified in one of the following forms: YYYY-MM-DD, hh:mm:ss,
		// or YYYY-MM-DDThh:mm:ss.
		defaultValueDate?: string

		// The default boolean value for column.
		defaultValueBoolean?: bool

		// The default value that is returned from a function or procedure
		// call. This attribute will contain the function to call.
		defaultValueComputed?:        string
		defaultValueSequenceCurrent?: string
		defaultValueSequenceNext?:    string
		defaultValueConstraintName?:  string

		// The auto-increment column. Ignored on databases that do not
		// support the autoincrement/identity functionality.
		autoIncrement?: bool

		// The value auto-increment start. Ignored on databases that do
		// not support autoincrement/identity functionality.
		startWith?: int

		// The value of each step by auto-increment. Ignored on databases
		// that do not support autoincrement/identity functionality.
		incrementBy?:    int
		generationType?: string
		defaultOnNull?:  bool

		// A short description of the column (column comment).
		remarks?: string

		// The name of the encoding (specified in java.nio.Charset
		// javadoc, e.g. "UTF-8") of the CLOB file (specified in
		// valueClobFile) contents.
		encoding?: string

		// The attribute that allows you to control where in the table
		// column order the new column goes if it is used in an addColumn
		// command. Only one of beforeColumn, afterColumn, or position is
		// allowed. Since 3.1
		beforeColumn?: string

		// The attribute that allows you to control where in the table
		// column order the new column goes if it is used in an addColumn
		// command. Only one of beforeColumn, afterColumn, or position is
		// allowed. Since 3.1
		afterColumn?: string

		// The attribute that allows you to control where in the table
		// column order the new column goes if it is used in an addColumn
		// command. Only one of beforeColumn, afterColumn, or position is
		// allowed. Uses one based index. Since 3.1
		position?: number

		// Name of the column in the CSV file from which the value for the
		// column will be taken if its different from the column name.
		// Ignored if index is also defined.
		header?: string

		// Index of the column in the CSV file from which the value for
		// the column will be taken.
		index?: int

		// Constraint definitions
		constraints?: {
			// The attribute that defines whether the column is nullable.
			nullable?: bool

			// The not null constraint name.
			notNullConstraintName?: string

			// The attribute that defines whether the column is a primary key.
			primaryKey?: bool

			// The primary key name Since 1.6.
			primaryKeyName?: string

			// The tablespace to use for the defined primary key.
			primaryKeyTablespace?: string

			// The attribute that defines whether a unique clause should be
			// applied.
			unique?: bool

			// The unique constraint name.
			uniqueConstraintName?: string

			// The foreign key definition.
			references?: string

			// The name of the catalog.
			referencedTableCatalogName?: string

			// The name of the schema.
			referencedTableSchemaName?: string

			// The name of the table.
			referencedTableName?: string

			// The name of the column.
			referencedColumnNames?: string

			// The foreign key name.
			foreignKeyName?: string

			// The attribute that sets delete cascade.
			deleteCascade?: bool

			// The attribute that defines whether constraints are deferrable.
			deferrable?: bool

			// The attribute that defines whether constraints are initially
			// deferred.
			initiallyDeferred?: bool

			// The attribute that defines whether to validate the defined
			// check constraint.
			checkConstraint?: string

			// The attribute that defines whether to validate the defined not
			// null constraint.
			validateNullable?: bool

			// The attribute that defines whether to validate the defined
			// unique constraint.
			validateUnique?: bool

			// The attribute that defines whether to validate the defined
			// primary key constraint.
			validatePrimaryKey?: bool

			// The attribute that defines whether to validate the defined
			// foreign key constraint.
			validateForeignKey?: bool
			...
		}
		...
	}

	// The column constraint and foreign key information. Setting the
	// defaultValue attribute will specify a default value for the
	// column. Setting the value attribute will set all rows existing
	// to the specified value without modifying the column default.
	// See Information about the <column> tag section for more
	// information.
	#columns: [_, ...] & [...{
		column?:    #column
		modifySql?: #modifySql
		...
	}]

	// The createIndex Change Type creates an index on an existing
	// column or a set of columns.
	#createIndex: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the index to create.
		indexName?:      string
		associatedWith?: string

		// The unique values in the index.
		unique?: bool

		// The attribute that creates a clustered index.
		clustered?: bool

		// The tablespace in which you create the index.
		tablespace?: string
		column?:     #column
		columns?:    #columns
		...
	}

	// The createProcedure Change Type defines the definition for a
	// stored procedure. This Change Type is better to use for
	// creating procedures than the raw SQL command because it will
	// not attempt to strip comments or break up lines.
	//
	// Often times it is best to use the CREATE OR REPLACE syntax
	// along with setting runOnChange='true' on the enclosing
	// changeset tag. That way if you need to make a change to your
	// procedure, you can change your existing code rather than
	// creating a new REPLACE PROCEDURE call. The advantage to this
	// approach is that it keeps your changelog smaller and allows
	// you to more easily see what has changed in your procedure code
	// through your source control system's diff command.
	#createProcedure: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// The SQL creating the procedure. You need to define either this
		// attribute or the path attribute. The procedureText attribute
		// is not supported in the XML format; however, you can specify
		// the procedure SQL within <createProcedure></<createProcedure>
		// tags. See the XML example.
		procedureText!: string

		// The name of the procedure. It is required if replaceIfExists=
		// true
		procedureName?: string

		// The file containing the procedure text. Either this attribute
		// or a nested procedure text is required.
		path!: string

		// The encoding used in the file defined in the `path` attribute
		encoding?: string

		// Defines whether the file path is relative to the root changelog
		// file rather than to the classpath.
		relativeToChangelogFile?: bool
		dbms?:                    #dbms

		// If the stored procedure defined by procedureName already exits,
		// alter it instead of creating it.
		replaceIfExists?: bool

		// The comments you can specify in the changeset.
		comments?: string
		...
	}

	// Creates a new database sequence.
	#createSequence: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the sequence to create
		sequenceName!: string

		// The first sequence number to be generated.
		startValue?: int

		// Interval between sequence numbers
		incrementBy?: int

		// The maximum value of the sequence
		maxValue?: int

		// The minimum value of the sequence
		minValue?: int

		// Does the sequence need to be guaranteed to be generated in the
		// order of request?
		ordered?: bool

		// Number of values to fetch per query
		cacheSize?: int

		// Data type of the sequence
		dataType?: string

		// Can the sequence cycle when it hits the max value?
		cycle?: bool
		...
	}

	// You can typically use the createTable Change Type when you want
	// to create a table in your changelog file and then deploy it to
	// your database. It can include columns and another values
	// listed in this documentation.
	#createTable: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the tablespace in which the table is created
		tablespace?: string
		remarks?:    #remarks
		columns!:    #columns
		...
	}

	// Creates a new database view.
	#createView: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the view to create
		viewName?: string
		remarks?:  #remarks

		// Use 'create or replace' syntax
		replaceIfExists?: bool

		// Set to true if selectQuery is the entire view definition. False
		// if the CREATE VIEW header should be added.
		fullDefinition?: bool

		// Path to file containing view definition
		path?: string

		// Encoding used in the file defined in the `path` attribute
		encoding?: string

		// Whether the file path relative to the root changelog file
		// rather than to the classpath.
		relativeToChangelogFile?: bool

		// SQL for generating the view
		selectQuery?: string
		...
	}

	// The customChange type creates a custom Change Type class.
	#customChange: {
		class!: string
		...
	}

	// Specifies logical expression of database type(s) on which the
	// change must be applied. Valid database type names are listed
	// on the supported databases page. It can be a comma-separated
	// list of multiple databases or you can also specify that a
	// change is not applicable to a particular database type by
	// prefixing with !. The keywords all and none are also
	// available.
	#dbms: string

	// Deletes data from an existing table.
	#delete: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName
		where?:       #where
		whereParams?: #whereParams
		...
	}

	// Drops all foreign key constraints for a table.
	#dropAllForeignKeyConstraints: {
		// Catalog name of the table containing columns constrained by
		// foreign keys
		baseTableCatalogName?: string

		// Schema name of the table containing columns constrained by
		// foreign keys
		baseTableSchemaName?: string

		// Name of the table containing columns constrained by foreign
		// keys
		baseTableName!: string
		...
	}

	// Drops an existing column(s).
	//
	// To drop a single column, use the simple form of this element
	// where the tableName and columnName are specified as
	// attributes. To drop several columns, specify the tableName as
	// an attribute, and then specify a set of nested <column> tags.
	// If nested <column> tags are present, the columnName attribute
	// will be ignored.
	#dropColumn: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column to drop, if dropping a single column.
		// Ignored if nested 'column's are defined
		columnName?: string
		columns?:    #columns
		...
	}

	// Removes the database default value for a column.
	#dropDefaultValue: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of column to drop the default value from
		columnName!:     string
		columnDataType?: string
		...
	}

	// Drops an existing foreign key.
	#dropForeignKeyConstraint: {
		baseTableCatalogName?: string
		baseTableSchemaName?:  string

		// Name of the table containing the column constrained by the
		// foreign key
		baseTableName!: string

		// Name of the foreign key constraint to drop
		constraintName!: string
		...
	}

	// The dropIndex Change Type drops an existing index on a column.
	#dropIndex: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName?:   #tableName

		// The name of the index to drop.
		indexName!:      string
		associatedWith?: string
		...
	}

	// Makes a column nullable.
	#dropNotNullConstraint: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column to drop the constraint from
		columnName!: string

		// Current data type of the column
		columnDataType?: string
		...
	}

	// The dropPrimaryKey Change Type drops an existing primary key in
	// the table.
	#dropPrimaryKey: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the primary key.
		constraintName?: string

		// The index to drop.
		dropIndex?: bool
		...
	}

	// Drops an existing procedure
	#dropProcedure: {
		// Name of the stored procedure to drop
		procedureName!: string
		catalogName?:   #catalogName
		schemaName?:    #schemaName
		...
	}

	// Drops an existing sequence.
	#dropSequence: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the sequence to drop
		sequenceName!: string
		...
	}

	// Drops an existing table from your database.
	#dropTable: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Add the `CASCADE CONSTRAINTS` to the statement
		cascadeConstraints?: bool
		...
	}

	// Drops an existing unique constraint.
	#dropUniqueConstraint: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of unique constraint to drop
		constraintName!: string
		uniqueColumns?:  string
		...
	}

	// Drops an existing view.
	#dropView: {
		// Name of the view to drop
		viewName!:    string
		catalogName?: #catalogName
		schemaName?:  #schemaName
		...
	}

	// empty
	#empty: {
		...
	}

	// The executeCommand Change Type executes a system command.
	#executeCommand: {
		// The name of the executable to run
		executable!: string

		// The list of operating systems on which to execute the command
		// (taken from the os.name Java system property)
		os?: string

		// The timeout value for executable to run
		timeout?: string

		// Arguments for the executable
		arg?: {
			// The value of the attribute (for example: '-param')
			value?: string
			...
		}

		// Arguments for the executable
		args?: [...{
			// The value of the attribute (for example: '-param')
			value?: string
			...
		}]
		...
	}

	// You can typically use the insert Change Type when you want to
	// add and deploy the specific data or values to the existing
	// table in your database. It can include columns and another
	// attributes listed in this documentation.
	#insert: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName
		dbms?:        #dbms
		columns?:     #columns
		...
	}

	// Loads data from a CSV file into an existing table when you add
	// it to your changelog.
	#loadData: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// CSV file to load.
		file!: string

		// Whether the file path relative to the root changelog file
		// rather than to the classpath.
		relativeToChangelogFile?: bool

		// Use prepared statements instead of insert statement strings if
		// the database supports it.
		usePreparedStatements?: bool

		// Encoding of the CSV file (defaults to UTF-8).
		encoding?: string

		// Character separating the fields.
		separator?: string

		// The quote character for string fields containing the separator
		// character.
		quotchar?: string

		// Lines starting with this are treated as comment and ignored.
		commentLineStartsWith?: string
		column?:                #column
		columns?:               #columns
		...
	}

	// Loads or updates data from a CSV file into an existing table.
	// Differs from loadData by issuing a SQL batch that checks for
	// the existence of a record. If found, the record is UPDATEd,
	// else the record is INSERTed. Also, generates DELETE statements
	// for a rollback.
	//
	// A value of NULL in a cell will be converted to a database NULL
	// rather than the string 'NULL'
	#loadUpdateData: {
		catalogName?: #catalogName

		// Lines starting with this are treated as comment and ignored.
		commentLineStartsWith?: string
		schemaName?:            #schemaName
		tableName!:             #tableName

		// CSV file to load
		file!: string

		// Whether the file path relative to the root changelog file
		// rather than to the classpath.
		relativeToChangelogFile?: bool

		// Encoding of the CSV file (defaults to UTF-8)
		encoding?: string

		// Comma delimited list of the columns for the primary key
		primaryKey!: string

		// If true, records with no matching database record should be
		// ignored
		onlyUpdate?: bool

		// Character separating the fields.
		separator?: string

		// The quote character for string fields containing the separator
		// character.
		quotchar?: string

		// Use prepared statements instead of insert statement strings if
		// the DB supports it.
		usePreparedStatements?: bool
		column?:                #column
		columns?:               #columns
		...
	}

	// The mergeColumns Change Type concatenates the values in two
	// columns and joins them with a string. The Change Type stores
	// the resulting value in a new column.
	// You can typically use the mergeColumns Change Type when you
	// want to combine the values from two columns into one.
	#mergeColumns: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the column containing the first half of the data
		column1Name!: string

		// The string to place between the values from column1 and column2
		// (may be empty)
		joinString?: string

		// The name of the column containing the second half of the data
		column2Name!: string

		// The name of the column to create
		finalColumnName!: string

		// The data type of the column to create
		finalColumnType!: string
		...
	}

	// Allows you to modify data types.
	#modifyDataType: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the column
		columnName!:  string
		newDataType!: string
		...
	}

	// Although Liquibase supports most standard SQL statements with
	// its Change Types, there are times when you need the generated
	// SQL to be different. The following examples show how to change
	// data types or add additional vendor-specific clauses such as
	// ENGINE INNODB to CREATE TABLE statements. Since 1.9
	#modifySql: {
		dbms?: #dbms

		// Specifies the list of Contexts in which to run the SQL
		// modification. If you do not specify any context, every
		// changeset will be applied. Since 2.0
		context?: string
		labels?:  string

		// Defines whether the SQL modification should be applied to
		// rollback statements. The default value is false. Since 2.0
		applyToRollback?: bool

		// Adds SQL to the beginning of the statement.
		prepend?: {
			value?: string
			...
		}

		// Adds SQL to the end of the statement.
		append?: {
			value?: string
			...
		}

		// Replaces all instances of the text specified.
		replace?: {
			replace?: string
			with?:    string
			...
		}

		// Replaces all instances of the regular expression specified.
		regExpReplace?: {
			replace?: string
			with?:    string
			...
		}
		...
	}

	// Logs a message and continues execution.
	#output: {
		// Message to output
		message?: string

		// Target for message. Possible values: STDOUT, STDERR, FATAL,
		// WARN, INFO, DEBUG. Default value: STDERR
		target?: "STDOUT" | "STDERR" | "FATAL" | "WARN" | "INFO" | "DEBUG"
		...
	}

	// Preconditions are changelog or changeset tags which control the
	// execution of an update based on the state of the database.
	#preConditions: [...{
		// Provides a custom message to output when preconditions fail.
		// Since 2.0
		onFailMessage?: string

		// Provides a custom message to output when preconditions fail.
		// Since 2.0
		onErrorMessage?: string

		// Controls what happens if the preconditions check fails.
		onFail?: matchN(1, ["HALT", "CONTINUE", "MARK_RAN", "WARN"])

		// Controls what happens if there is an error checking whether the
		// precondition passed or not.
		onError?: matchN(1, ["HALT", "CONTINUE", "MARK_RAN", "WARN"])

		// Controls what to do in the updateSQL mode. Since 1.9.5
		onSqlOutput?: matchN(1, ["TEST", "FAIL", "IGNORE"])

		// Defines if the database executed against matches the type
		// specified.
		dbms?: {
			// The type of database expected. Multiple dbms values can be
			// specified using comma-separated values. (required)
			type!: string
			...
		}

		// Defines if the database user executed under matches the
		// username specified.
		runningAs?: {
			// The database user script which is expected to run as.
			// (required)
			username!: string
			...
		}

		// Defines if the specified changeset has already been executed.
		changeSetExecuted?: {
			// The changeset id. (required)
			id!: string

			// The changeset author. (required)
			author!: string

			// The file name (including classpath relative path) of the
			// changeset. (required)
			changeLogFile!: string
			...
		}

		// Defines if the specified column exists in the database.
		columnExists?: {
			// The name of the table's schema.
			schemaName?: string

			// The name of the column's table. (required)
			tableName!: string

			// The name of the column. (required)
			columnName!: string
			...
		}

		// Defines if the specified table exists in the database.
		tableExists?: {
			// The name of the table's schema.
			schemaName?: string

			// The name of the table. (required)
			tableName!: string
			...
		}

		// Defines if the specified view exists in the database.
		viewExists?: {
			// The name of the view's schema.
			schemaName?: string

			// The name of the view. (required)
			viewName!: string
			...
		}

		// Defines if the specified foreign key exists in the database.
		foreignKeyConstraintExists?: {
			// The name of the foreign key's schema.
			schemaName?: string

			// The name of the foreign key. (required)
			foreignKeyName!: string
			...
		}

		// Defines if the specified index exists in the database. You can
		// either specify the indexName attribute or tableName and
		// columnName attributes.
		// Note: There are a few databases where the indexName is not
		// unique, that's why both indexName and tableName can be used.
		indexExists?: {
			// The name of the index's schema.
			schemaName?: string

			// The name of the index.
			indexName?: string

			// The name of the table.
			tableName?: string

			// The name of the column.
			columnName?: string
			...
		}

		// Defines if the specified sequence exists in the database.
		sequenceExists?: {
			// The name of the sequences' schema.
			schemaName?: string

			// The name of the sequence. (required)
			sequenceName!: string
			...
		}

		// Defines if the specified primary key exists in the database.
		// (tableName or primaryKeyName is required)
		primaryKeyExists?: {
			// The name of the primary key's schema.
			schemaName?: string

			// The name of the primary key.
			primaryKeyName?: string

			// The name of the table containing primary key.
			tableName?: string
			...
		}

		// Executes an SQL string and checks the returned value. The SQL
		// must return a single row with a single value.
		//
		// To check a number of rows, use the count SQL function.
		// To check for ranges of values, perform the check in the SQL and
		// return a value that can be easily compared against.
		sqlCheck?: {
			// The value to compare the SQL result to. (required)
			expectedResult!: int
			sql?:            string
			...
		}

		// Checks whether given changelog attribute is present. It fails
		// if the value is not the same as given.
		changeLogPropertyDefined?: {
			// The name of the property to check. (required)
			property!: string

			// The required value for a given property.
			value?: string
			...
		}

		// Can be created by adding a class that implements the
		// liquibase.precondition.CustomPrecondition interface.
		// Parameters on custom classes are set through reflection based
		// on the <param> sub-tags. Pass parameters as strings to the
		// custom precondition.
		//
		// The customPrecondition sub-tags:
		// param - the parameter to pass to the custom precondition.
		// name - the name of the parameter to set. (required)
		// value - a string value to set parameter to. (required)
		customPrecondition?: {
			// The name of the custom precondition class. (required)
			className!: string
			...
		}
		and?: #preConditions
		or?:  #preConditions
		not?: #preConditions
		...
	}]

	// The comments stored for the table/view/column
	#remarks: string

	// Renames an existing column.
	#renameColumn: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Name of the existing column to rename
		oldColumnName!: string

		// Name to rename the column to
		newColumnName!: string

		// Data type of the column
		columnDataType?: string

		// Remarks of the column
		remarks?: string
		...
	}

	// Renames an existing sequence.
	#renameSequence: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the sequence to rename
		oldSequenceName!: string

		// New name for the sequence
		newSequenceName!: string
		...
	}

	// Renames an existing table.
	#renameTable: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the table to rename
		oldTableName!: string

		// New name for the table
		newTableName!: string
		...
	}

	#renameView: {
		catalogName?: #catalogName
		schemaName?:  #schemaName

		// Name of the view to rename
		oldViewName!: string

		// Name to rename the view to
		newViewName!: string
		...
	}

	// The name of the schema
	#schemaName: string

	// The setColumnRemarks Change Type sets remarks on a column.
	#setColumnRemarks: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// The name of the column
		columnName!: string

		// The comment to set on the column
		remarks!: string
		...
	}

	// Sets remarks on a table.
	#setTableRemarks: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName

		// Comment to set on the table
		remarks!: string
		...
	}

	// It is useful for complex changes that aren't supported through
	// Liquibase's automated Change Types and to work around bugs and
	// limitations of Liquibase. The SQL contained in the <SQL>
	// Change Type can be multi-line.
	#sql: {
		// Set to true to remove any comments in the SQL before executing,
		// otherwise false.
		stripComments?: bool

		// Set to false to not have Liquibase split statements on ;'s and
		// GO's. Defaults to true if not set
		splitStatements?: bool

		// Indicates the end of the SQL statement and prevents incomplete
		// SQL statements from being processed when the SQL files contain
		// statements referencing a ; which Liquibase treats as the
		// default end delimiter. You can use the endDelimiter when the
		// changeset contains SQL to create a stored procedure or
		// function that contains the default ; end delimiter to separate
		// the statements inside the procedure.
		// For more information, see The endDelimiter SQL attribute.
		endDelimiter?: string
		dbms?:         #dbms
		comment?:      string

		// Specifies the SQL to execute
		sql!: string
		...
	}

	// The <sqlFile> Change Type is useful for complex changes that
	// are not supported through Liquibase automated Change Types
	// such as stored procedures. The SQL contained in the <sqlFile>
	// Change Type can be multi-line.
	#sqlFile: {
		// Specifies the file path of the SQL file to load.
		path!: string

		// Set to true to remove any comments in the SQL before executing,
		// otherwise false.
		stripComments?: bool

		// Set to false to not have Liquibase split statements on ;'s and
		// GO's. Defaults to true if not set.
		splitStatements?: bool

		// Specifies encoding used in the file defined in the `path`
		// attribute.
		encoding?: string

		// Indicates the end of the SQL statement and prevents incomplete
		// SQL statements from being processed when the SQL files contain
		// statements referencing a ; which Liquibase treats as the
		// default end delimiter. You can use the endDelimiter when the
		// changeset contains SQL to create a stored procedure or
		// function that contains the default ; end delimiter to separate
		// the statements inside the procedure.
		// For more information, see The endDelimiter SQL attribute.
		endDelimiter?: string

		// Indicates whether the file path is relative to the root
		// changelog file rather than to the classpath.
		relativeToChangelogFile?: bool
		dbms?:                    #dbms
		comment?:                 string
		...
	}

	// Stops Liquibase execution with a message. Mainly useful for
	// debugging and stepping through a changelog
	#stop: {
		// Message to output when execution stops
		message?: string
		...
	}

	// The name of the table
	#tableName: string

	// The tagDatabase Change Type applies a tag to the database for
	// future update or rollback.
	#tagDatabase: {
		// The tag to apply
		tag!: string
		...
	}

	// You can typically use the update Change Type when you want to
	// update a table in your changelog file and then deploy this
	// update to your database. It can include columns and another
	// values listed in this documentation.
	#update: {
		catalogName?: #catalogName
		schemaName?:  #schemaName
		tableName!:   #tableName
		columns!:     #columns
		where?:       #where
		whereParams?: #whereParams
		...
	}

	// Allows to define the 'where' condition(s) string
	#where: string

	#whereParams: [...{
		param?: {
			name?: string

			// Value of the attribute.
			// Note: If not set, then the first valueXXX defined is used in
			// the order they appear.
			value?: string

			// integer value of the attribute.
			valueNumeric?: number

			// boolean value of the attribute.
			valueBoolean?: bool

			// Date and/or Time value to set the attribute to. The value shall
			// be specified in one of the following forms: "YYYY-MM-DD",
			// "hh:mm:ss" or "YYYY-MM-DDThh:mm:ss".
			valueDate?: string

			// A value that is returned from a function or procedure call.
			// This attribute shall contain the function name to call.
			valueComputed?: string

			// Name of the sequence which next value is used
			valueSequenceNext?: string

			// Name of the sequence which current value is used
			valueSequenceCurrent?: string
			...
		}
		...
	}]
	...
}
