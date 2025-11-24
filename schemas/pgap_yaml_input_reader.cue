// NCBI PGAP submol YAML
//
// NCBI Prokaryotic Genome Annotation Pipeline (PGAP) input
// metadata (submol) JSON/YAML configuration file
package mypackage

#Pgap_yaml_input_reader: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pgap_yaml_input_reader")
	close({
		// Schema
		//
		// The value of this keyword MUST be a URI (containing a scheme)
		// and this URI MUST be normalized.
		$schema?: string

		// Consortium
		//
		// Name of the project that generated the genome assembly
		consortium?: string

		// Free text comment about the genome assembly
		//
		// Appears in the COMMENT section of each GenBank sequence record.
		comment?: string

		// Reserved
		//
		// NCBI internal flag used for testing.
		tp_assembly?: bool

		// SRA assembly data
		//
		// Sequence reads used to build the assembly
		sra?: [...close({
			// SRA Accession
			//
			// Sequence Read Archive (SRA) accession for the run (with SRR,
			// ERR or DRR prefix)
			accession!: string
		})]

		// Author(s) of the genome assembly
		//
		// Optional, but include if intending to submit to GenBank.
		// Authors can be different from the contact.
		authors!: [...close({
			author!: close({
				// First name
				first_name!: string

				// Last name
				last_name!: string

				// First letter of middle name
				middle_initial?: string
			})
		})]

		// BioProject ID (PRJXX) for the project, if available
		bioproject?: string

		// BioSample ID (SAMXXX) for the sequenced sample, if available
		biosample?: string

		// Submitter contact information
		//
		// Optional, but include if intending to submit to GenBank. The
		// main contact for this genome assembly.
		contact_info!: close({
			// State or region
			state?: string

			// Fax number
			fax?: string

			// City
			city!: string

			// Country
			country!: string

			// Department or division submitting the genome assembly
			department!: string

			// Email address
			email!: string

			// First name
			first_name!: string

			// First letter of middle name
			middle_initial?: string

			// Last name
			last_name!: string

			// Organization or consortium submitting the genome assembly
			organization!: string

			// Phone number
			phone?: string

			// Postal code
			postal_code!: string

			// Street address
			street!: string
		})
		fasta?: close({
			// Class of input type
			class?: string

			// Location of input file
			location?: string
		})

		// Locus tag prefix
		//
		// One to 9-letter prefix to use for naming genes on this genome
		// assembly. If an official locus tag prefix was already reserved
		// from an INSDC organization (GenBank, ENA or DDBJ) for the
		// given BioSample and BioProject pair, provide here. Otherwise,
		// provide a string of your choice. If no value is provided, the
		// prefix 'pgaptmp' will be used. See more details in this Note
		// about locus tags at:
		// https://github.com/ncbi/pgap/wiki/Input-Files#Note-about-locus-tags
		locus_tag_prefix?: string
		organism?: close({
			// Strain
			//
			// Strain of the sequenced organism
			strain?: string

			// Genus and species
			//
			// Binomial name or, if the species is unknown, genus for the
			// sequenced organism. This identifier must be valid in NCBI
			// Taxonomy. See Taxonomy information for how to find out if the
			// name is valid:
			// https://github.com/ncbi/pgap/wiki/Input-Files#Taxonomy-information
			genus_species?: string
		})

		// Publication describing the genome assembly
		publications?: [...close({
			publication!: close({
				// Author(s)
				authors?: [...close({
					author?: close({
						// First name
						first_name!: string

						// Last name
						last_name!: string

						// First letter of middle name
						middle_initial?: string
					})
				})]

				// Publication status
				//
				// Can be only one of: published, in-press, unpublished
				status?: "published" | "in-press" | "unpublished"

				// PubMed ID for the publication
				pmid?: int

				// Title
				title?: string
			})
		})]

		// Topology of the sequences included in the fasta file
		//
		// Possible values are linear or circular. Circular means that the
		// first base in the sequence is adjacent to the last base.
		// Please provide the topology in the metadata YAML file only if
		// it is applicable to ALL sequences in the fasta file. If some
		// sequences in the assembled genome are circular and others
		// linear, include the topology in the definition line of each
		// sequence in the fasta file with the tag value pair
		// [topology=circular] or [topology=linear], after the SeqID and
		// a space (e.g. >seq1 [topology=circular]). If the topology is
		// provided in neither the metadata YAML nor the fasta file, the
		// sequences will be presumed to be linear.
		topology?: string

		// Location of the sequences included in the fasta file
		//
		// Possible values are chromosome or plasmid. Please provide the
		// location in the metadata YAML file only if it is applicable to
		// ALL sequences in the fasta file. If some sequences in the
		// assembled genome are chromosomes and others plasmids, include
		// the location in the definition line of each sequence in the
		// fasta file with the tag value pair [location=chromosome] or
		// [location=plasmid], after the SeqID and a space (e.g. >seq1
		// [location=plasmid]). In plasmid case add
		// [plasmid-name=<plasmidname>]. If the location is provided in
		// neither the metadata YAML nor the fasta file, the sequences
		// will be presumed to be chromosome. Note: since 2021 releases
		// of PGAPx this will affect noticeably the annotation on the
		// molecule
		location?: string
	})
}
