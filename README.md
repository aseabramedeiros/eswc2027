# Ontology-Grounded Semantic Bridging for Decision Support

**ESWC 2027 — Research Artifacts**

## Overview

This repository contains the ontological resources, formal knowledge models, executable semantic bridging rules, and experimental results accompanying the paper *Ontology-Grounded Semantic Bridging for Decision Support*.

## Repository Structure

```text
eswc2027/
├── README.md
├── .gitignore
├── ontology/
│   ├── UFO_Service_Contract_Ontology.pl
│   └── KOA_Service_Contract_TBox.pl
├── knowledge_construction/
│   ├── KOA_semantic_unpacking.pl
│   ├── KOA_ontological_unpacking.pl
│   └── KOA_semantic_bridging.pl
├── knowledge_bases/
│   └── contracts/
└── evaluation/
    ├── sbm_validation/
    └── neural_complementation/
```

## Artifact Description

### 1. Ontological Resources

Directory: [`ontology/`](ontology/)

| File | Description |
| --- | --- |
| [`UFO_Service_Contract_Ontology.pl`](ontology/UFO_Service_Contract_Ontology.pl) | Prolog representation based on the Service Contract Ontology, UFO-L, and UFO-S. |
| [`KOA_Service_Contract_TBox.pl`](ontology/KOA_Service_Contract_TBox.pl) | Common terminological model (TBox) guiding the construction of contract-specific knowledge models. |

**Paper reference:** Sections 2.1 and 4.1.

### 2. Knowledge Construction

Directory: [`knowledge_construction/`](knowledge_construction/)

| File | Description |
| --- | --- |
| [`KOA_semantic_unpacking.pl`](knowledge_construction/KOA_semantic_unpacking.pl) | Formal representation of decision requirements resulting from Semantic Unpacking. |
| [`KOA_ontological_unpacking.pl`](knowledge_construction/KOA_ontological_unpacking.pl) | Ontologically enriched Decision Model (DM), grounded in COVeR. |
| [`KOA_semantic_bridging.pl`](knowledge_construction/KOA_semantic_bridging.pl) | Semantic Bridging Model (SBM), including executable evidence signatures, inference rules, and decision policies. |

**Paper reference:** Sections 3 and 4.1.

### 3. Formal Knowledge Models

Directory: [`knowledge_bases/contracts/`](knowledge_bases/contracts/)

Contains 91 contract-specific Formal Knowledge Models (FKMs) generated through ontology-guided Semantic Onboarding. Each Prolog file represents contractual knowledge, including ontological assertions, contractual relationships, and documentary provenance.

**Paper reference:** Sections 4.1 and 5.1.

### 4. Experimental Evaluation

Directory: [`evaluation/`](evaluation/)

| Directory | Description |
| --- | --- |
| [`sbm_validation/`](evaluation/sbm_validation/) | Validation artifacts and reports associated with the Semantic Bridging Model (JSON and Markdown). |
| [`neural_complementation/`](evaluation/neural_complementation/) | Recorded neural assessments and complementary classification results (CSV, JSON, and Markdown). |

**Paper reference:** Sections 5.2 and 5.3.

## Execution Environment

All `.pl` files contain **Prolog** code and formal knowledge representations intended for use with [SWI-Prolog](https://www.swi-prolog.org/).

Symbolic reasoning operates independently of neural complementation and does not require access to an external LLM. The recorded neural complementation results can be inspected separately.

## Reproducibility

The repository supports inspection of the formal models, executable semantic bridging rules, and recorded experimental results. Detailed execution instructions and reproduction procedures remain to be documented and verified.

## Data Availability

Artifact availability is subject to applicable organizational confidentiality and disclosure restrictions.

Author information is omitted from this README to preserve anonymity during peer review.
