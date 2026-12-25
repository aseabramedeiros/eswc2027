% COVeR.pl -- Single-file, self-contained SWI-Prolog knowledge base.
% PRIMARY SOURCE: https://github.com/unibz-core/value-and-risk-ontology
% owl/cover.ttl (authors' OWL/gUFO implementation).
% SOURCE STATUS: RDF graph preserved exactly, including OWL restrictions,
% anonymous expressions and gUFO import IRI. No DM or case dependencies.
% UFO STATUS: explicit gUFO typing preserved as facts. The full gUFO
% ontology is NOT reproduced; this file is not an OWL/UFO reasoner.
% Classes and relations below are SCHEMA, not asserted domain individuals.
% Load: ?- ['COVeR.pl'].
% Query: ?- cover_class(C,Label).
% Query: ?- cover_stereotype(C,S).
% Query: ?- cover_subclass_of(C,Ancestor).
% Query: ?- cover_restriction(C,Property,Kind,Filler).
% Query: ?- cover_rdf_triple(S,P,O).

% ----------------------------------------------------------------------
% LAYER 1: Foundational UFO/gUFO references (source-asserted only)
% ----------------------------------------------------------------------

cover_stereotype('Action','EventType').
cover_stereotype('Agent','Category').
cover_stereotype('Attack','EventType').
cover_stereotype('Capability','RoleMixin').
cover_stereotype('CausalLikelihood','Kind').
cover_stereotype('Disposition','Category').
cover_stereotype('Endurant','Category').
cover_stereotype('Event','EventType').
cover_stereotype('ExperienceRiskAssess','SubKind').
cover_stereotype('ExperienceValueAsc','SubKind').
cover_stereotype('GainAscription','SubKind').
cover_stereotype('GainEvent','EventType').
cover_stereotype('HazardousSituation','SituationType').
cover_stereotype('ImpactEvent','EventType').
cover_stereotype('ImpactfulOutcome','SituationType').
cover_stereotype('Intention','Category').
cover_stereotype('Likelihood','Category').
cover_stereotype('LossAscription','SubKind').
cover_stereotype('LossEvent','EventType').
cover_stereotype('LossSituation','SituationType').
cover_stereotype('MentalAspect','Category').
cover_stereotype('Mode','Category').
cover_stereotype('Moment','Category').
cover_stereotype('Object','Category').
cover_stereotype('ObjectAtRisk','RoleMixin').
cover_stereotype('ObjectRiskAssess','SubKind').
cover_stereotype('ObjectValueAsc','SubKind').
cover_stereotype('OpportunityEvent','EventType').
cover_stereotype('Quality','Category').
cover_stereotype('Relator','Category').
cover_stereotype('Risk','SubKind').
cover_stereotype('RiskAssessment','SubKind').
cover_stereotype('RiskAssessor','RoleMixin').
cover_stereotype('RiskEnabler','RoleMixin').
cover_stereotype('RiskEvent','EventType').
cover_stereotype('RiskExperience','EventType').
cover_stereotype('RiskSubject','RoleMixin').
cover_stereotype('RootCauseEvent','EventType').
cover_stereotype('Situation','SituationType').
cover_stereotype('Substantial','Category').
cover_stereotype('ThreatAgent','RoleMixin').
cover_stereotype('ThreatCapability','RoleMixin').
cover_stereotype('ThreatEvent','EventType').
cover_stereotype('ThreatObject','RoleMixin').
cover_stereotype('TriggerEvent','EventType').
cover_stereotype('TriggeringLikelihood','Kind').
cover_stereotype('Trope','Category').
cover_stereotype('Valuation','EventType').
cover_stereotype('Value','Kind').
cover_stereotype('ValueAscComponent','Kind').
cover_stereotype('ValueAscExAnte','SubKind').
cover_stereotype('ValueAscExPost','SubKind').
cover_stereotype('ValueAscription','Kind').
cover_stereotype('ValueAssertion','SubKind').
cover_stereotype('ValueAssessor','RoleMixin').
cover_stereotype('ValueEnabler','RoleMixin').
cover_stereotype('ValueEvent','EventType').
cover_stereotype('ValueExperience','EventType').
cover_stereotype('ValueObject','RoleMixin').
cover_stereotype('ValuePerception','SubKind').
cover_stereotype('ValueSubject','RoleMixin').
cover_stereotype('Vulnerability','RoleMixin').
cover_ufo_parent('Agent','Object').
cover_ufo_parent('Endurant','Endurant').
cover_ufo_parent('Event','Event').
cover_ufo_parent('HazardousSituation','Situation').
cover_ufo_parent('ImpactfulOutcome','Situation').
cover_ufo_parent('LossSituation','Situation').
cover_ufo_parent('Mode','Aspect').
cover_ufo_parent('Moment','Aspect').
cover_ufo_parent('Quality','Quality').
cover_ufo_parent('Relator','Relator').
cover_ufo_parent('Situation','Situation').
cover_ufo_parent('Substantial','Object').
cover_ufo_parent('Trope','Aspect').
cover_ufo_parent('ValueAssessor','FunctionalComplex').
cover_ufo_parent('ValueEnabler','FunctionalComplex').
cover_ufo_parent('ValueObject','FunctionalComplex').
cover_ufo_parent('ValueSubject','FunctionalComplex').
cover_ufo_parent('Vulnerability','IntrinsicMode').

% ----------------------------------------------------------------------
% LAYER 2: Complete COVeR vocabulary from OWL source
% ----------------------------------------------------------------------
cover_class('Action','Action').
cover_class('Agent','Agent').
cover_class('Attack','Attack').
cover_class('Capability','Capability').
cover_class('CausalLikelihood','Causal Likelihood').
cover_class('Disposition','Disposition').
cover_class('Endurant','Endurant').
cover_class('Event','Event').
cover_class('ExperienceRiskAssess','Experience Risk Assess.').
cover_class('ExperienceValueAsc','Experience Value Asc.').
cover_class('GainAscription','Gain Ascription').
cover_class('GainEvent','Gain Event').
cover_class('HazardousSituation','Hazardous Situation').
cover_class('ImpactEvent','Impact Event').
cover_class('ImpactfulOutcome','Impactful Outcome').
cover_class('Intention','Intention').
cover_class('Likelihood','Likelihood').
cover_class('LossAscription','Loss Ascription').
cover_class('LossEvent','Loss Event').
cover_class('LossSituation','Loss Situation').
cover_class('MentalAspect','Mental Aspect').
cover_class('Mode','Mode').
cover_class('Moment','Moment').
cover_class('Object','Object').
cover_class('ObjectAtRisk','Object at Risk').
cover_class('ObjectRiskAssess','Object Risk Assess.').
cover_class('ObjectValueAsc','Object Value Asc.').
cover_class('OpportunityEvent','Opportunity Event').
cover_class('Quality','Quality').
cover_class('Relator','Relator').
cover_class('Risk','Risk').
cover_class('RiskAssessment','Risk Assessment').
cover_class('RiskAssessor','Risk Assessor').
cover_class('RiskEnabler','Risk Enabler').
cover_class('RiskEvent','Risk Event').
cover_class('RiskExperience','Risk Experience').
cover_class('RiskSubject','Risk Subject').
cover_class('RootCauseEvent','Root Cause Event').
cover_class('Situation','Situation').
cover_class('Substantial','Substantial').
cover_class('ThreatAgent','Threat Agent').
cover_class('ThreatCapability','Threat Capability').
cover_class('ThreatEvent','Threat Event').
cover_class('ThreatObject','Threat Object').
cover_class('TriggerEvent','Trigger Event').
cover_class('TriggeringLikelihood','Triggering Likelihood').
cover_class('Trope','Trope').
cover_class('Valuation','Valuation').
cover_class('Value','Value').
cover_class('ValueAscComponent','Value Asc. Component').
cover_class('ValueAscExAnte','Value Asc. Ex Ante').
cover_class('ValueAscExPost','Value Asc. Ex Post').
cover_class('ValueAscription','Value Ascription').
cover_class('ValueAssertion','Value Assertion').
cover_class('ValueAssessor','Value Assessor').
cover_class('ValueEnabler','Value Enabler').
cover_class('ValueEvent','Value Event').
cover_class('ValueExperience','Value Experience').
cover_class('ValueObject','Value Object').
cover_class('ValuePerception','Value Perception').
cover_class('ValueSubject','Value Subject').
cover_class('Vulnerability','Vulnerability').
cover_property('directlyCauses','directly causes').
cover_property('dispositionHasExperienceValueAsc','dispositionHasExperienceValueAsc').
cover_property('experienceRiskAssessHasObjectRiskAssess','experienceRiskAssessHasObjectRiskAssess').
cover_property('experienceRiskAssessHasThreatCapability','experienceRiskAssessHasThreatCapability').
cover_property('experienceValueAscHasObjectValueAsc','experienceValueAscHasObjectValueAsc').
cover_property('hurtByLosEvent','hurt by los event').
cover_property('hurtByLossSituation','hurt by loss situation').
cover_property('impacts','impacts').
cover_property('impacts_1','impacts').
cover_property('intentionHasExperienceRiskAssess','intentionHasExperienceRiskAssess').
cover_property('intentionHasExperienceValueAsc','intentionHasExperienceValueAsc').
cover_property('involves_1','involves').
cover_property('involves_4','involves').
cover_property('isPartOfRiskExperience','is part of risk experience').
cover_property('valueEventHasValueExperience','valueEventHasValueExperience').
cover_property('vulnerabilityHasExperienceRiskAssess','vulnerabilityHasExperienceRiskAssess').
cover_direct_subclass('Action','Event').
cover_direct_subclass('Agent','Substantial').
cover_direct_subclass('Attack','Action').
cover_direct_subclass('Attack','ThreatEvent').
cover_direct_subclass('Capability','Disposition').
cover_direct_subclass('CausalLikelihood','Likelihood').
cover_direct_subclass('Disposition','Mode').
cover_direct_subclass('ExperienceRiskAssess','ExperienceValueAsc').
cover_direct_subclass('ExperienceRiskAssess','RiskAssessment').
cover_direct_subclass('ExperienceValueAsc','ValueAscription').
cover_direct_subclass('GainAscription','ValueAscComponent').
cover_direct_subclass('GainEvent','ImpactEvent').
cover_direct_subclass('ImpactEvent','ValueEvent').
cover_direct_subclass('Intention','MentalAspect').
cover_direct_subclass('Likelihood','Quality').
cover_direct_subclass('LossAscription','ValueAscComponent').
cover_direct_subclass('LossEvent','ImpactEvent').
cover_direct_subclass('LossEvent','RiskEvent').
cover_direct_subclass('MentalAspect','Mode').
cover_direct_subclass('Mode','Trope').
cover_direct_subclass('Object','Substantial').
cover_direct_subclass('ObjectAtRisk','ValueObject').
cover_direct_subclass('ObjectRiskAssess','ObjectValueAsc').
cover_direct_subclass('ObjectRiskAssess','RiskAssessment').
cover_direct_subclass('ObjectValueAsc','ValueAscription').
cover_direct_subclass('OpportunityEvent','TriggerEvent').
cover_direct_subclass('Quality','Trope').
cover_direct_subclass('Risk','Value').
cover_direct_subclass('RiskAssessment','ValueAscExAnte').
cover_direct_subclass('RiskAssessor','ValueAssessor').
cover_direct_subclass('RiskEnabler','ValueEnabler').
cover_direct_subclass('RiskEvent','ValueEvent').
cover_direct_subclass('RiskExperience','ValueExperience').
cover_direct_subclass('RiskSubject','ValueSubject').
cover_direct_subclass('RootCauseEvent','ThreatEvent').
cover_direct_subclass('Substantial','Endurant').
cover_direct_subclass('ThreatAgent','Agent').
cover_direct_subclass('ThreatAgent','ThreatObject').
cover_direct_subclass('ThreatCapability','Capability').
cover_direct_subclass('ThreatEvent','RiskEvent').
cover_direct_subclass('ThreatEvent','TriggerEvent').
cover_direct_subclass('ThreatObject','ValueObject').
cover_direct_subclass('TriggerEvent','ValueEvent').
cover_direct_subclass('TriggeringLikelihood','Likelihood').
cover_direct_subclass('Valuation','Action').
cover_direct_subclass('Value','Quality').
cover_direct_subclass('ValueAscComponent','Relator').
cover_direct_subclass('ValueAscExAnte','ValueAscription').
cover_direct_subclass('ValueAscExPost','ValueAscription').
cover_direct_subclass('ValueAscription','Relator').
cover_direct_subclass('ValueAssertion','ValueAscription').
cover_direct_subclass('ValueAssessor','Agent').
cover_direct_subclass('ValueEnabler','Endurant').
cover_direct_subclass('ValueEvent','Event').
cover_direct_subclass('ValueExperience','Event').
cover_direct_subclass('ValueObject','Endurant').
cover_direct_subclass('ValuePerception','ValueAscription').
cover_direct_subclass('ValueSubject','Agent').
cover_direct_subclass('Vulnerability','Disposition').
cover_property_domain('directlyCauses','ValueEvent').
cover_property_range('directlyCauses','ValueEvent').
cover_property_domain('dispositionHasExperienceValueAsc','Disposition').
cover_property_range('dispositionHasExperienceValueAsc','ExperienceValueAsc').
cover_property_domain('experienceRiskAssessHasObjectRiskAssess','ExperienceRiskAssess').
cover_property_range('experienceRiskAssessHasObjectRiskAssess','ObjectRiskAssess').
cover_property_domain('experienceRiskAssessHasThreatCapability','ExperienceRiskAssess').
cover_property_range('experienceRiskAssessHasThreatCapability','ThreatCapability').
cover_property_domain('experienceValueAscHasObjectValueAsc','ExperienceValueAsc').
cover_property_range('experienceValueAscHasObjectValueAsc','ObjectValueAsc').
cover_property_domain('hurtByLosEvent','Intention').
cover_property_range('hurtByLosEvent','LossEvent').
cover_property_domain('hurtByLossSituation','Intention').
cover_property_range('hurtByLossSituation','LossSituation').
cover_property_domain('impacts','ImpactfulOutcome').
cover_property_range('impacts','Intention').
cover_property_domain('impacts_1','ImpactEvent').
cover_property_range('impacts_1','Intention').
cover_property_domain('intentionHasExperienceRiskAssess','Intention').
cover_property_range('intentionHasExperienceRiskAssess','ExperienceRiskAssess').
cover_property_domain('intentionHasExperienceValueAsc','Intention').
cover_property_range('intentionHasExperienceValueAsc','ExperienceValueAsc').
cover_property_domain('involves_1','ExperienceRiskAssess').
cover_property_range('involves_1','RiskExperience').
cover_property_domain('involves_4','ExperienceValueAsc').
cover_property_range('involves_4','ValueExperience').
cover_property_domain('isPartOfRiskExperience','RiskEvent').
cover_property_range('isPartOfRiskExperience','RiskExperience').
cover_property_domain('valueEventHasValueExperience','ValueEvent').
cover_property_range('valueEventHasValueExperience','ValueExperience').
cover_property_domain('vulnerabilityHasExperienceRiskAssess','Vulnerability').
cover_property_range('vulnerabilityHasExperienceRiskAssess','ExperienceRiskAssess').

% ----------------------------------------------------------------------
% LAYER 3: OWL axioms, blank nodes, RDF lists and restrictions, LOSSLESS
% ----------------------------------------------------------------------
cover_rdf_triple(blank('cb10263d5939852144a5d73779172698990f3d3dcdc431d08d002507d5bc4351de6'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb104c352781319c8e5f48a99e85fbb0bf2de5ba3c0753a7c2eec6569ca58ab9fed'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Object')).
cover_rdf_triple(blank('cb104c352781319c8e5f48a99e85fbb0bf2de5ba3c0753a7c2eec6569ca58ab9fed'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1f7977b94cc485e515519e2cfe8d25fceb898db3e451c4f887105be034cc42c8c')).
cover_rdf_triple(blank('cb108c0904c6e62fb39d65fea210a5c082939c18a387c185eaa1fde496810731075'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(blank('cb108c0904c6e62fb39d65fea210a5c082939c18a387c185eaa1fde496810731075'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1102bdc4d59b5cdea728915feca0bd6281947564871a073616063d5327634b035')).
cover_rdf_triple(blank('cb1102bdc4d59b5cdea728915feca0bd6281947564871a073616063d5327634b035'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ObjectRiskAssess')).
cover_rdf_triple(blank('cb1102bdc4d59b5cdea728915feca0bd6281947564871a073616063d5327634b035'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1179271ef0d36d43ab8ecdb504d4d4a4c167c69ba2f31bd287f82446c52f42fbd'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb11cfb198aa6d91e3dd2fdfd41ae627d3415c39ad711089f0b689ba385fa2a8dfc'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#contributedToTrigger')).
cover_rdf_triple(blank('cb121306650fa14b9e788b9072ea8ef91a361eca3ba0e810309b60c83fad019ffbd'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('http://purl.org/nemo/gufo#IntrinsicMode')).
cover_rdf_triple(blank('cb121306650fa14b9e788b9072ea8ef91a361eca3ba0e810309b60c83fad019ffbd'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb23d024c71e1ef20e26b10286b1da27b5a0738e62225f4e65710a430ada72e3dfb')).
cover_rdf_triple(blank('cb12779956e9b69235a38e1714ab404a6016c4233a37775be4ac5f25d52f23a94e5'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb12f0a3e05389aba3dce5995cf9c29223e47512f960700947120f4a69e24aa1e88'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb140eddbb3b3e475e5d0abbb099a003991dc78816fd8c6b1868cf9ac562843fad7'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb1490377ae2f0905b86bc408716dd043ed462c2c0e09934e4f03fceece6a3ecc8c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#AllDisjointClasses')).
cover_rdf_triple(blank('cb1490377ae2f0905b86bc408716dd043ed462c2c0e09934e4f03fceece6a3ecc8c'),iri('http://www.w3.org/2002/07/owl#members'),blank('cb883b433c9307183521014c8f9b14c4f9e4645c2d34f8b92425b56589e4035819')).
cover_rdf_triple(blank('cb14b62251d7f55399137b696c8efc7c2fed7ff2097bb12bd96743934238f010c42'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#AllDisjointClasses')).
cover_rdf_triple(blank('cb14b62251d7f55399137b696c8efc7c2fed7ff2097bb12bd96743934238f010c42'),iri('http://www.w3.org/2002/07/owl#members'),blank('cb1ae5c37aa9ebe3f773c2c774d481cc74bec109993ae5113b4a4d69648ca46d64c')).
cover_rdf_triple(blank('cb14ecd27c365032cb246dd6119b5a7b28479431440b1b9b27fe6b1c3ecd733bda5'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#AllDisjointClasses')).
cover_rdf_triple(blank('cb14ecd27c365032cb246dd6119b5a7b28479431440b1b9b27fe6b1c3ecd733bda5'),iri('http://www.w3.org/2002/07/owl#members'),blank('cb1d2414669cabe1cb2995b23cd5c51fc3a5e574323ebc185336ae4158f1356cd01')).
cover_rdf_triple(blank('cb161a8515e8422c420ddad9088df0c097bc425115b884ea3de20a9d0f222c4a7dc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb161a8515e8422c420ddad9088df0c097bc425115b884ea3de20a9d0f222c4a7dc'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cba429a4a2b351e49cdc9e7d312491c8872e3afa8136e76ba14f3d91f043395e3a')).
cover_rdf_triple(blank('cb173dee285b63a36ed5a806dedb394bc326d643b67cafa368b795b3a798da9dcc9'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Object')).
cover_rdf_triple(blank('cb173dee285b63a36ed5a806dedb394bc326d643b67cafa368b795b3a798da9dcc9'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1d1bccc115ed203cc16d4c3da71e1546337f18787d4a0481944029361ed245861')).
cover_rdf_triple(blank('cb174c91c017caa3ac712aae89654dc178ff95c4a73192e6eec46e7c187b73aa32b'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#manifestedIn')).
cover_rdf_triple(blank('cb17a2af63157b59f5795ab157689be3d0afcf100c676e013ac8fe366fac884ebdd'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb17a2af63157b59f5795ab157689be3d0afcf100c676e013ac8fe366fac884ebdd'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb1b4a5829a158acf6c30f3c1ce2ceefe0f38bc8ee72d4e3412138ecdb01d7c1536')).
cover_rdf_triple(blank('cb17b96528f205b946f118dd70d8db69510d5fa9be1be5623f9db277e2b5970bdbb'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#AllDisjointClasses')).
cover_rdf_triple(blank('cb17b96528f205b946f118dd70d8db69510d5fa9be1be5623f9db277e2b5970bdbb'),iri('http://www.w3.org/2002/07/owl#members'),blank('cb844b652d20992cb0fa0afcf40e8b6b843d8ad9669a3205d1d6592e3734dd1d05')).
cover_rdf_triple(blank('cb18746a7b5478ac74fa0cb5645523e3dab49b9ec90161c1d5caf087ccb265294b7'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb18746a7b5478ac74fa0cb5645523e3dab49b9ec90161c1d5caf087ccb265294b7'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbe207cafd2d695467d1b579878a443aa65e40864f8dee52831156bd071eafae20')).
cover_rdf_triple(blank('cb18746a7b5478ac74fa0cb5645523e3dab49b9ec90161c1d5caf087ccb265294b7'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(blank('cb197ca15e8632203757e8c8b7cf513e0735f7d0441f755123f14b1bf8d3d38afb9'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#AllDisjointClasses')).
cover_rdf_triple(blank('cb197ca15e8632203757e8c8b7cf513e0735f7d0441f755123f14b1bf8d3d38afb9'),iri('http://www.w3.org/2002/07/owl#members'),blank('cb104c352781319c8e5f48a99e85fbb0bf2de5ba3c0753a7c2eec6569ca58ab9fed')).
cover_rdf_triple(blank('cb19e93a37b5c41b269ca467e71d4f41a89c4fca8e4acfe6710506573a40204fb9c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#TriggerEvent')).
cover_rdf_triple(blank('cb19e93a37b5c41b269ca467e71d4f41a89c4fca8e4acfe6710506573a40204fb9c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1d2d176f7126a3dd690b1d1837e410fb63ea5e3bd0f4eea1ec1bbe988ab1af9e8')).
cover_rdf_triple(blank('cb1a0cc2bc76bc830ddfdb1356ccfdac1a88fb02f7f1754bd8148708bafb8324960'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb1a0cc2bc76bc830ddfdb1356ccfdac1a88fb02f7f1754bd8148708bafb8324960'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb1db159131023569904f4d613ca672b523e8f45cd7c0d9e996a5cf48e33acd0dd2')).
cover_rdf_triple(blank('cb1a18a0bade2ffc846b82e36bb3848b02efc4da03feb29ab7bdc075c8d6c301ba5'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb1a18a0bade2ffc846b82e36bb3848b02efc4da03feb29ab7bdc075c8d6c301ba5'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb19e93a37b5c41b269ca467e71d4f41a89c4fca8e4acfe6710506573a40204fb9c')).
cover_rdf_triple(blank('cb1ae5c37aa9ebe3f773c2c774d481cc74bec109993ae5113b4a4d69648ca46d64c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(blank('cb1ae5c37aa9ebe3f773c2c774d481cc74bec109993ae5113b4a4d69648ca46d64c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb21116c706b8afb703d8ccf1655001dccf738a483b9f9f45dabf290d0756d91c36')).
cover_rdf_triple(blank('cb1b3b0948ac290565c399c8a29931da0f1a74ce5aac1d9873b8e7a057fc4eb986e'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb1b3b0948ac290565c399c8a29931da0f1a74ce5aac1d9873b8e7a057fc4eb986e'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb173dee285b63a36ed5a806dedb394bc326d643b67cafa368b795b3a798da9dcc9')).
cover_rdf_triple(blank('cb1b4439afe3d9f7e0aae48829cd2241251998635fedad16e928b514df55c8151f4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ObjectValueAsc')).
cover_rdf_triple(blank('cb1b4439afe3d9f7e0aae48829cd2241251998635fedad16e928b514df55c8151f4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1b4a5829a158acf6c30f3c1ce2ceefe0f38bc8ee72d4e3412138ecdb01d7c1536'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(blank('cb1b4a5829a158acf6c30f3c1ce2ceefe0f38bc8ee72d4e3412138ecdb01d7c1536'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb22f32692ea5949a5e152225b8dd72aa5b811e71165e0102757815faa228fa5464')).
cover_rdf_triple(blank('cb1c14e45c9c2a6424a309049611e440944d64cc501be93d4f6591418641f042b47'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb1c14e45c9c2a6424a309049611e440944d64cc501be93d4f6591418641f042b47'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb23035a5bbb5e8b00c5ce990759410d0afa35e4184130d90464130ae605f10f627')).
cover_rdf_triple(blank('cb1c15ddad9fcedd1ff83e3a12ac85fe1754326def9d8dbd65eed468ed400942663'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1c15ddad9fcedd1ff83e3a12ac85fe1754326def9d8dbd65eed468ed400942663'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb1c15ddad9fcedd1ff83e3a12ac85fe1754326def9d8dbd65eed468ed400942663'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(blank('cb1c2c20caa7f17dfe399c5156494704dd1ba9183a872371bcbae1e3ed9ce0a2477'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ObjectRiskAssess')).
cover_rdf_triple(blank('cb1c2c20caa7f17dfe399c5156494704dd1ba9183a872371bcbae1e3ed9ce0a2477'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1cfbf6148ce894ca6f7fda6c168756c4c3e8dcfccf924bb7fd93e47a5d0cc5316'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cb1cfbf6148ce894ca6f7fda6c168756c4c3e8dcfccf924bb7fd93e47a5d0cc5316'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb121306650fa14b9e788b9072ea8ef91a361eca3ba0e810309b60c83fad019ffbd')).
cover_rdf_triple(blank('cb1d1bccc115ed203cc16d4c3da71e1546337f18787d4a0481944029361ed245861'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Agent')).
cover_rdf_triple(blank('cb1d1bccc115ed203cc16d4c3da71e1546337f18787d4a0481944029361ed245861'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1d2414669cabe1cb2995b23cd5c51fc3a5e574323ebc185336ae4158f1356cd01'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Mode')).
cover_rdf_triple(blank('cb1d2414669cabe1cb2995b23cd5c51fc3a5e574323ebc185336ae4158f1356cd01'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1ea1b3825110981aa0a934be127db30a3cffdf73c71075772a46af9c0507fc090')).
cover_rdf_triple(blank('cb1d2d176f7126a3dd690b1d1837e410fb63ea5e3bd0f4eea1ec1bbe988ab1af9e8'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(blank('cb1d2d176f7126a3dd690b1d1837e410fb63ea5e3bd0f4eea1ec1bbe988ab1af9e8'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1d8d1269652e17ec4a8ae635b083f571a1c7f45a267dbc0a9149ebc5eddb12593'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1d8d1269652e17ec4a8ae635b083f571a1c7f45a267dbc0a9149ebc5eddb12593'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbb08b17bed73cd63b5cb55aa477872102a8083288566d0fbe5c40c2b6063af9f9')).
cover_rdf_triple(blank('cb1d8d1269652e17ec4a8ae635b083f571a1c7f45a267dbc0a9149ebc5eddb12593'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(blank('cb1db159131023569904f4d613ca672b523e8f45cd7c0d9e996a5cf48e33acd0dd2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(blank('cb1db159131023569904f4d613ca672b523e8f45cd7c0d9e996a5cf48e33acd0dd2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1b4439afe3d9f7e0aae48829cd2241251998635fedad16e928b514df55c8151f4')).
cover_rdf_triple(blank('cb1e7779b6b5a27ad404d41ae26c34437f88c88e1d32b58fc7d1833cb4d5d9d7e98'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1e7779b6b5a27ad404d41ae26c34437f88c88e1d32b58fc7d1833cb4d5d9d7e98'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbd6906dafa811ecd185e391f689a9593b2bcd8f97e819a1fb937e569161a6e3a0')).
cover_rdf_triple(blank('cb1e7779b6b5a27ad404d41ae26c34437f88c88e1d32b58fc7d1833cb4d5d9d7e98'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Vulnerability')).
cover_rdf_triple(blank('cb1e85b534223c5be63ea1c88f300ec959cc203a15c0677324055a6669b9ffb19e8'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1e85b534223c5be63ea1c88f300ec959cc203a15c0677324055a6669b9ffb19e8'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb10263d5939852144a5d73779172698990f3d3dcdc431d08d002507d5bc4351de6')).
cover_rdf_triple(blank('cb1e85b534223c5be63ea1c88f300ec959cc203a15c0677324055a6669b9ffb19e8'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ObjectRiskAssess')).
cover_rdf_triple(blank('cb1ea1b3825110981aa0a934be127db30a3cffdf73c71075772a46af9c0507fc090'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Quality')).
cover_rdf_triple(blank('cb1ea1b3825110981aa0a934be127db30a3cffdf73c71075772a46af9c0507fc090'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb1f5a59891b48b9b18273832f3854a1f842e0b6dd471c1d8106c919850240b79fe'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1f5a59891b48b9b18273832f3854a1f842e0b6dd471c1d8106c919850240b79fe'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbac4129180d96d36cc5283a7cec13521fb6079a771bf77eda3b64228963be19f7')).
cover_rdf_triple(blank('cb1f5a59891b48b9b18273832f3854a1f842e0b6dd471c1d8106c919850240b79fe'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(blank('cb1f5cf0cc09e71afd95b6fd05d4bef5c5a211162fa899dc6ee84fe620e8ca66153'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb1f5cf0cc09e71afd95b6fd05d4bef5c5a211162fa899dc6ee84fe620e8ca66153'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb1f5cf0cc09e71afd95b6fd05d4bef5c5a211162fa899dc6ee84fe620e8ca66153'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskEvent')).
cover_rdf_triple(blank('cb1f7977b94cc485e515519e2cfe8d25fceb898db3e451c4f887105be034cc42c8c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Agent')).
cover_rdf_triple(blank('cb1f7977b94cc485e515519e2cfe8d25fceb898db3e451c4f887105be034cc42c8c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb204db043d41996bb5996422b468c5ecec0b76747cb4212e09a6e861d09b5a922e'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb204db043d41996bb5996422b468c5ecec0b76747cb4212e09a6e861d09b5a922e'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb204db043d41996bb5996422b468c5ecec0b76747cb4212e09a6e861d09b5a922e'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(blank('cb207c68e77f719e6a17666c8b813adc920b512d437ebd9bfd82e49c4f82ace4b9a'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb207c68e77f719e6a17666c8b813adc920b512d437ebd9bfd82e49c4f82ace4b9a'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb12f0a3e05389aba3dce5995cf9c29223e47512f960700947120f4a69e24aa1e88')).
cover_rdf_triple(blank('cb207c68e77f719e6a17666c8b813adc920b512d437ebd9bfd82e49c4f82ace4b9a'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(blank('cb2082cf74b566cdc71906c66f45fe479bcd5a5fd286e1788394eb5c8fb0c872920'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2082cf74b566cdc71906c66f45fe479bcd5a5fd286e1788394eb5c8fb0c872920'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#contributedToTrigger')).
cover_rdf_triple(blank('cb2082cf74b566cdc71906c66f45fe479bcd5a5fd286e1788394eb5c8fb0c872920'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(blank('cb20afc043ee0fc4a40a24fc62f16b61057c4d786d39d02bf323e51a5759b70ac30'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#LossEvent')).
cover_rdf_triple(blank('cb20afc043ee0fc4a40a24fc62f16b61057c4d786d39d02bf323e51a5759b70ac30'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb21116c706b8afb703d8ccf1655001dccf738a483b9f9f45dabf290d0756d91c36'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ObjectValueAsc')).
cover_rdf_triple(blank('cb21116c706b8afb703d8ccf1655001dccf738a483b9f9f45dabf290d0756d91c36'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb2145f19da14fb7d9fecb20052ff1f791f65739397f13d3d5ecb68350486c59218'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2145f19da14fb7d9fecb20052ff1f791f65739397f13d3d5ecb68350486c59218'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbba337ba693dadea0736634f467f5c1f785f4e7fb4d40f1370932de06e6e58a45')).
cover_rdf_triple(blank('cb2145f19da14fb7d9fecb20052ff1f791f65739397f13d3d5ecb68350486c59218'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(blank('cb215965210c97533cf6debe8763385a8dbfe18778ad10488b4325e8780e5f1239d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb215965210c97533cf6debe8763385a8dbfe18778ad10488b4325e8780e5f1239d'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#Risk')).
cover_rdf_triple(blank('cb215965210c97533cf6debe8763385a8dbfe18778ad10488b4325e8780e5f1239d'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb8d00821239554479f21315fb903fdbfe9e8cfbb11dbd0ed08eb37e6da18d2d41')).
cover_rdf_triple(blank('cb215965210c97533cf6debe8763385a8dbfe18778ad10488b4325e8780e5f1239d'),iri('http://www.w3.org/2002/07/owl#qualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb21f34bbdc6991f53c3f09555cc8084feb57c973bf55c15cfdcd71a3ec911dccb7'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb21f34bbdc6991f53c3f09555cc8084feb57c973bf55c15cfdcd71a3ec911dccb7'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb89f7e92b336c3ec8181e080045e55a052184d505d22807f7916ce5ffe76f4157')).
cover_rdf_triple(blank('cb21f34bbdc6991f53c3f09555cc8084feb57c973bf55c15cfdcd71a3ec911dccb7'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Vulnerability')).
cover_rdf_triple(blank('cb22138382ceca356b4f4736360fc332bf6cfbac4d472ac5765591b6f7d1683b3d3'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb22138382ceca356b4f4736360fc332bf6cfbac4d472ac5765591b6f7d1683b3d3'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb22138382ceca356b4f4736360fc332bf6cfbac4d472ac5765591b6f7d1683b3d3'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(blank('cb227278148c8fe3ccd80a4b5e7066b857233132760a0cefba97e32b11665b7017b'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb227278148c8fe3ccd80a4b5e7066b857233132760a0cefba97e32b11665b7017b'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb227278148c8fe3ccd80a4b5e7066b857233132760a0cefba97e32b11665b7017b'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(blank('cb22f32692ea5949a5e152225b8dd72aa5b811e71165e0102757815faa228fa5464'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#OpportunityEvent')).
cover_rdf_triple(blank('cb22f32692ea5949a5e152225b8dd72aa5b811e71165e0102757815faa228fa5464'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb23035a5bbb5e8b00c5ce990759410d0afa35e4184130d90464130ae605f10f627'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Mode')).
cover_rdf_triple(blank('cb23035a5bbb5e8b00c5ce990759410d0afa35e4184130d90464130ae605f10f627'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb278c0f4b2a53a0fa5ed986df44d99507ec25ee2ca7ed4b901437d71a2b394486d')).
cover_rdf_triple(blank('cb230b06fbe7e401ac2ea5cb41819846dacd22da13cc17f9df62e63cf0c769871dc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb230b06fbe7e401ac2ea5cb41819846dacd22da13cc17f9df62e63cf0c769871dc'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb62cb573722eb0bde05c7286947551fa1d5cf452060093219d4219090507d373d')).
cover_rdf_triple(blank('cb230b06fbe7e401ac2ea5cb41819846dacd22da13cc17f9df62e63cf0c769871dc'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ThreatCapability')).
cover_rdf_triple(blank('cb231593cd1e7ab2e252e4a02d21da96019dbe0dc4bac5e168b33a083eb91b4ec4b'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb231593cd1e7ab2e252e4a02d21da96019dbe0dc4bac5e168b33a083eb91b4ec4b'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb39ac6357915dc40682ae808be702e4aed7269befc0be058d95c1ce0b122a4cc7')).
cover_rdf_triple(blank('cb231593cd1e7ab2e252e4a02d21da96019dbe0dc4bac5e168b33a083eb91b4ec4b'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueSubject')).
cover_rdf_triple(blank('cb23d024c71e1ef20e26b10286b1da27b5a0738e62225f4e65710a430ada72e3dfb'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('http://purl.org/nemo/gufo#ExtrinsicMode')).
cover_rdf_triple(blank('cb23d024c71e1ef20e26b10286b1da27b5a0738e62225f4e65710a430ada72e3dfb'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb242a1870df4629a93fa3b62ce7a87d386147928d0ff14f6e049aa6a7b4584348d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#GainAscription')).
cover_rdf_triple(blank('cb242a1870df4629a93fa3b62ce7a87d386147928d0ff14f6e049aa6a7b4584348d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb24e764cfeca5e884fcfca4b3875411ce95ee08601b3fcf66109a6470d610723c4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb24e764cfeca5e884fcfca4b3875411ce95ee08601b3fcf66109a6470d610723c4'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb24e764cfeca5e884fcfca4b3875411ce95ee08601b3fcf66109a6470d610723c4'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(blank('cb2587e37c67a46bfdc7d4c9416dca5b1b533bc36f066b1491fe07b0e1ead29d6b6'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2587e37c67a46bfdc7d4c9416dca5b1b533bc36f066b1491fe07b0e1ead29d6b6'),iri('http://www.w3.org/2002/07/owl#maxQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb2587e37c67a46bfdc7d4c9416dca5b1b533bc36f066b1491fe07b0e1ead29d6b6'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ImpactfulOutcome')).
cover_rdf_triple(blank('cb2587e37c67a46bfdc7d4c9416dca5b1b533bc36f066b1491fe07b0e1ead29d6b6'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_rdf_triple(blank('cb258f5589dfc0d9eb0e63b0a9700f743e99afb56c09d14b7e60e59481c4a0401f2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb258f5589dfc0d9eb0e63b0a9700f743e99afb56c09d14b7e60e59481c4a0401f2'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb258f5589dfc0d9eb0e63b0a9700f743e99afb56c09d14b7e60e59481c4a0401f2'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(blank('cb25906489e0e2339f242b7c5ed6238a134b07964d731a99397571a89b6cfe30b51'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb25906489e0e2339f242b7c5ed6238a134b07964d731a99397571a89b6cfe30b51'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb25906489e0e2339f242b7c5ed6238a134b07964d731a99397571a89b6cfe30b51'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#RiskAssessor')).
cover_rdf_triple(blank('cb25906489e0e2339f242b7c5ed6238a134b07964d731a99397571a89b6cfe30b51'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb268c63366df4a522720626d05a447cb1ebbc912dc8f99960c1b7e02d6a4986e1f'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#GainAscription')).
cover_rdf_triple(blank('cb268c63366df4a522720626d05a447cb1ebbc912dc8f99960c1b7e02d6a4986e1f'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb26b4945721ab613cdae2101278ac3c782ec904e1fe319f8581688616649babb02'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb26b4945721ab613cdae2101278ac3c782ec904e1fe319f8581688616649babb02'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbb6d6449876e404ed9f78981a7f2d31c0fe49fd9ae53b16a00adda1b8d05024e5')).
cover_rdf_triple(blank('cb26b4945721ab613cdae2101278ac3c782ec904e1fe319f8581688616649babb02'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#TriggerEvent')).
cover_rdf_triple(blank('cb270a04305b7722d76cc59e2c44d051362e19ea7cfe368e2be40d03b42d555b545'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb270a04305b7722d76cc59e2c44d051362e19ea7cfe368e2be40d03b42d555b545'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb174c91c017caa3ac712aae89654dc178ff95c4a73192e6eec46e7c187b73aa32b')).
cover_rdf_triple(blank('cb270a04305b7722d76cc59e2c44d051362e19ea7cfe368e2be40d03b42d555b545'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(blank('cb27768a24e6d86fd6949e5c4aea1f44c45715363753d0331cb24333a8793ef27bb'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb27768a24e6d86fd6949e5c4aea1f44c45715363753d0331cb24333a8793ef27bb'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb11cfb198aa6d91e3dd2fdfd41ae627d3415c39ad711089f0b689ba385fa2a8dfc')).
cover_rdf_triple(blank('cb27768a24e6d86fd6949e5c4aea1f44c45715363753d0331cb24333a8793ef27bb'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#HazardousSituation')).
cover_rdf_triple(blank('cb278c0f4b2a53a0fa5ed986df44d99507ec25ee2ca7ed4b901437d71a2b394486d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#Quality')).
cover_rdf_triple(blank('cb278c0f4b2a53a0fa5ed986df44d99507ec25ee2ca7ed4b901437d71a2b394486d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#nil')).
cover_rdf_triple(blank('cb27aa358bc88d8fb515f1b8f876189aafacd8394a67d85810d980ef7c3f16f8c72'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb27aa358bc88d8fb515f1b8f876189aafacd8394a67d85810d980ef7c3f16f8c72'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb27aa358bc88d8fb515f1b8f876189aafacd8394a67d85810d980ef7c3f16f8c72'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(blank('cb27aa358bc88d8fb515f1b8f876189aafacd8394a67d85810d980ef7c3f16f8c72'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb27dfe4a6df96f9f41e2d3ba1a7bb9c499e8824707af990d5c1aa4c5d8b25e5d7d'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb27dfe4a6df96f9f41e2d3ba1a7bb9c499e8824707af990d5c1aa4c5d8b25e5d7d'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb1179271ef0d36d43ab8ecdb504d4d4a4c167c69ba2f31bd287f82446c52f42fbd')).
cover_rdf_triple(blank('cb27dfe4a6df96f9f41e2d3ba1a7bb9c499e8824707af990d5c1aa4c5d8b25e5d7d'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskSubject')).
cover_rdf_triple(blank('cb281aef3bc72c97ad6b51fa72d49fc83b7a6af0f36a471d9aa5b5aaf4bc25c3faf'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb281aef3bc72c97ad6b51fa72d49fc83b7a6af0f36a471d9aa5b5aaf4bc25c3faf'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb281aef3bc72c97ad6b51fa72d49fc83b7a6af0f36a471d9aa5b5aaf4bc25c3faf'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ObjectAtRisk')).
cover_rdf_triple(blank('cb281aef3bc72c97ad6b51fa72d49fc83b7a6af0f36a471d9aa5b5aaf4bc25c3faf'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb289202d2fae89bde6bfa3659a534d36f33ad6411b2b2aa478853866fe4228d653'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb289202d2fae89bde6bfa3659a534d36f33ad6411b2b2aa478853866fe4228d653'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb289202d2fae89bde6bfa3659a534d36f33ad6411b2b2aa478853866fe4228d653'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ValueObject')).
cover_rdf_triple(blank('cb289202d2fae89bde6bfa3659a534d36f33ad6411b2b2aa478853866fe4228d653'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb28a40e636c183b7761fc634f871aedb792b3a29d0845cf2b2ae1bfe70d227c909'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb28a40e636c183b7761fc634f871aedb792b3a29d0845cf2b2ae1bfe70d227c909'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb28a40e636c183b7761fc634f871aedb792b3a29d0845cf2b2ae1bfe70d227c909'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ThreatObject')).
cover_rdf_triple(blank('cb28a40e636c183b7761fc634f871aedb792b3a29d0845cf2b2ae1bfe70d227c909'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb28e26e6e5ed3ad9328103ad106d5241512648381c49818b05bad59677923894ec'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb28e26e6e5ed3ad9328103ad106d5241512648381c49818b05bad59677923894ec'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb28e26e6e5ed3ad9328103ad106d5241512648381c49818b05bad59677923894ec'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#LossEvent')).
cover_rdf_triple(blank('cb29aa8daee7feb6e7f83c749c82c65dbf8b085742809deb24cebeb1ab4aa8afb70'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb29aa8daee7feb6e7f83c749c82c65dbf8b085742809deb24cebeb1ab4aa8afb70'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#manifestedIn')).
cover_rdf_triple(blank('cb29aa8daee7feb6e7f83c749c82c65dbf8b085742809deb24cebeb1ab4aa8afb70'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskEvent')).
cover_rdf_triple(blank('cb2a442cb9dcbd58a2e10db96df3e49ef940f22a434dfb6290e94d714e172334c26'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2a442cb9dcbd58a2e10db96df3e49ef940f22a434dfb6290e94d714e172334c26'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb2a442cb9dcbd58a2e10db96df3e49ef940f22a434dfb6290e94d714e172334c26'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(blank('cb2aaa90b0dc16bc07d65fede6243c65085f33677e0c7634ab500c8faf28db6b028'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2aaa90b0dc16bc07d65fede6243c65085f33677e0c7634ab500c8faf28db6b028'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb2aaa90b0dc16bc07d65fede6243c65085f33677e0c7634ab500c8faf28db6b028'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(blank('cb2b377979eaac29bc707281c8a29aece0075791049675cdc8b63bec753a0f0346c'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2b377979eaac29bc707281c8a29aece0075791049675cdc8b63bec753a0f0346c'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb12779956e9b69235a38e1714ab404a6016c4233a37775be4ac5f25d52f23a94e5')).
cover_rdf_triple(blank('cb2b377979eaac29bc707281c8a29aece0075791049675cdc8b63bec753a0f0346c'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#RiskAssessment')).
cover_rdf_triple(blank('cb2bd77fb61c39cbb7bb6226f95502e34d86061dfb4e772511c790bda5d4643cab4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2bd77fb61c39cbb7bb6226f95502e34d86061dfb4e772511c790bda5d4643cab4'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#manifestedIn')).
cover_rdf_triple(blank('cb2bd77fb61c39cbb7bb6226f95502e34d86061dfb4e772511c790bda5d4643cab4'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(blank('cb2c5347c5175561dfc5e0c65347c772efef29a987ae4341a25674c9e772c901fa1'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2c5347c5175561dfc5e0c65347c772efef29a987ae4341a25674c9e772c901fa1'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbba06d79b1b971590fcf0e84ad7ce8bab6cfb2517077822f8693ec20e4713f105')).
cover_rdf_triple(blank('cb2c5347c5175561dfc5e0c65347c772efef29a987ae4341a25674c9e772c901fa1'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(blank('cb2cbcb604788cfba942139cf15edcbce566acd449e82615dc933f00bada05df957'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2cbcb604788cfba942139cf15edcbce566acd449e82615dc933f00bada05df957'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbcaf201770ff6578b062f63f6455bf2c3da5a2268ca8f9f4aba81f8db52438eb7')).
cover_rdf_triple(blank('cb2cbcb604788cfba942139cf15edcbce566acd449e82615dc933f00bada05df957'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(blank('cb2ebb3c356a99395cffd58e3d0fd47fe6dac0fc35431c57488d25b380d896d8820'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2ebb3c356a99395cffd58e3d0fd47fe6dac0fc35431c57488d25b380d896d8820'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb2ebb3c356a99395cffd58e3d0fd47fe6dac0fc35431c57488d25b380d896d8820'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(blank('cb2f8d02462b1ba6736c6cb41484a2faaea5c682f4ff4728e06f3fa14e3de29c573'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb2f8d02462b1ba6736c6cb41484a2faaea5c682f4ff4728e06f3fa14e3de29c573'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb2f8d02462b1ba6736c6cb41484a2faaea5c682f4ff4728e06f3fa14e3de29c573'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#SituationType')).
cover_rdf_triple(blank('cb2f8d02462b1ba6736c6cb41484a2faaea5c682f4ff4728e06f3fa14e3de29c573'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb303ffc2c6a941e84625984b16fa5519c2a73a14b4c05a1921fcfc8babe2e89ee4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb303ffc2c6a941e84625984b16fa5519c2a73a14b4c05a1921fcfc8babe2e89ee4'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_rdf_triple(blank('cb303ffc2c6a941e84625984b16fa5519c2a73a14b4c05a1921fcfc8babe2e89ee4'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(blank('cb30657750a353e4ed3bf6cdc1115a92e310ac5d58925a7c45f13fba7421b146965'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb30657750a353e4ed3bf6cdc1115a92e310ac5d58925a7c45f13fba7421b146965'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb30657750a353e4ed3bf6cdc1115a92e310ac5d58925a7c45f13fba7421b146965'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#ValueAssessor')).
cover_rdf_triple(blank('cb30657750a353e4ed3bf6cdc1115a92e310ac5d58925a7c45f13fba7421b146965'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cb316df93f40f4d5b33130babb8cb50ac90f823085a447281ce5f031732d56fdcdd'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb316df93f40f4d5b33130babb8cb50ac90f823085a447281ce5f031732d56fdcdd'),iri('http://www.w3.org/2002/07/owl#maxQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb316df93f40f4d5b33130babb8cb50ac90f823085a447281ce5f031732d56fdcdd'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#LossSituation')).
cover_rdf_triple(blank('cb316df93f40f4d5b33130babb8cb50ac90f823085a447281ce5f031732d56fdcdd'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_rdf_triple(blank('cb326e59e44f466e0165cff0a773d22756da5573a469e8a60b0571237aa65938002'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb326e59e44f466e0165cff0a773d22756da5573a469e8a60b0571237aa65938002'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb9e1f3c12aabcd3fc6747e6ad24950cb9c876e0a7c7b15778611e9c6a5c29983d')).
cover_rdf_triple(blank('cb326e59e44f466e0165cff0a773d22756da5573a469e8a60b0571237aa65938002'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#LossEvent')).
cover_rdf_triple(blank('cb33dd57c425a39e1c8add9d3f351330baab209ca0f26124494327388603b0bcb51'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb33dd57c425a39e1c8add9d3f351330baab209ca0f26124494327388603b0bcb51'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb33dd57c425a39e1c8add9d3f351330baab209ca0f26124494327388603b0bcb51'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#EventType')).
cover_rdf_triple(blank('cb33dd57c425a39e1c8add9d3f351330baab209ca0f26124494327388603b0bcb51'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb34ffeb14a001f7c57a1c58126372323cc95c9107ab630df8a5b8edbab2b59e9a5'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb34ffeb14a001f7c57a1c58126372323cc95c9107ab630df8a5b8edbab2b59e9a5'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbe69ee1b465dddd59926eeb1ed6ed189a31918f048c252dd18eec089d4da95c95')).
cover_rdf_triple(blank('cb34ffeb14a001f7c57a1c58126372323cc95c9107ab630df8a5b8edbab2b59e9a5'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#ObjectValueAsc')).
cover_rdf_triple(blank('cb3732db939747d4f37059ac26c3b34cbf8eab762e93736a282d8967c4049b86c7a'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb3732db939747d4f37059ac26c3b34cbf8eab762e93736a282d8967c4049b86c7a'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#Situation')).
cover_rdf_triple(blank('cb3732db939747d4f37059ac26c3b34cbf8eab762e93736a282d8967c4049b86c7a'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_rdf_triple(blank('cb3732db939747d4f37059ac26c3b34cbf8eab762e93736a282d8967c4049b86c7a'),iri('http://www.w3.org/2002/07/owl#qualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb39ac6357915dc40682ae808be702e4aed7269befc0be058d95c1ce0b122a4cc7'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_rdf_triple(blank('cb39b90d975e41b18c33bf86fe89dde291708bfa240c4ba89ea9639481cfa3c1f2a'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb39b90d975e41b18c33bf86fe89dde291708bfa240c4ba89ea9639481cfa3c1f2a'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_rdf_triple(blank('cb39b90d975e41b18c33bf86fe89dde291708bfa240c4ba89ea9639481cfa3c1f2a'),iri('http://www.w3.org/2002/07/owl#someValuesFrom'),iri('https://purl.org/krdb-core/cover#LossEvent')).
cover_rdf_triple(blank('cb3bf0b6529779d264f39dcd2533103984268c81888e9fd6e1b892f98da5e7b2aea'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb3bf0b6529779d264f39dcd2533103984268c81888e9fd6e1b892f98da5e7b2aea'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb3bf0b6529779d264f39dcd2533103984268c81888e9fd6e1b892f98da5e7b2aea'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#EventType')).
cover_rdf_triple(blank('cb3bf0b6529779d264f39dcd2533103984268c81888e9fd6e1b892f98da5e7b2aea'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#externallyDependsOn')).
cover_rdf_triple(blank('cb3d7df064fa6e8b93bc5ac165da2a635f254716f4d8a6b3df0ab175ec487a096ef'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb3d7df064fa6e8b93bc5ac165da2a635f254716f4d8a6b3df0ab175ec487a096ef'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#Value')).
cover_rdf_triple(blank('cb3d7df064fa6e8b93bc5ac165da2a635f254716f4d8a6b3df0ab175ec487a096ef'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cb140eddbb3b3e475e5d0abbb099a003991dc78816fd8c6b1868cf9ac562843fad7')).
cover_rdf_triple(blank('cb3d7df064fa6e8b93bc5ac165da2a635f254716f4d8a6b3df0ab175ec487a096ef'),iri('http://www.w3.org/2002/07/owl#qualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb3e0079f76f706a6232c30bf975f81103e7a42c874996ba50fcf99dff950c176a5'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb3e0079f76f706a6232c30bf975f81103e7a42c874996ba50fcf99dff950c176a5'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb3e0079f76f706a6232c30bf975f81103e7a42c874996ba50fcf99dff950c176a5'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#Situation')).
cover_rdf_triple(blank('cb3e0079f76f706a6232c30bf975f81103e7a42c874996ba50fcf99dff950c176a5'),iri('http://www.w3.org/2002/07/owl#onProperty'),blank('cbe10ed1594b4ad7dd4021b91d93af3612e07c9ac3d7e89b3b1015bdc60f5723b5')).
cover_rdf_triple(blank('cb3fd4aab369f3d819ac43ea1cc6fdcad7d35ed1ca754248b0bbbaa7c96df998c03'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb3fd4aab369f3d819ac43ea1cc6fdcad7d35ed1ca754248b0bbbaa7c96df998c03'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb3fd4aab369f3d819ac43ea1cc6fdcad7d35ed1ca754248b0bbbaa7c96df998c03'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#RiskAssessment')).
cover_rdf_triple(blank('cb3fd4aab369f3d819ac43ea1cc6fdcad7d35ed1ca754248b0bbbaa7c96df998c03'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb4559a78fbcba81cbd684106eeb42d0ed615875ae453d07b6381a68c63475050d2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')).
cover_rdf_triple(blank('cb4559a78fbcba81cbd684106eeb42d0ed615875ae453d07b6381a68c63475050d2'),iri('http://www.w3.org/2002/07/owl#minQualifiedCardinality'),literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger','')).
cover_rdf_triple(blank('cb4559a78fbcba81cbd684106eeb42d0ed615875ae453d07b6381a68c63475050d2'),iri('http://www.w3.org/2002/07/owl#onClass'),iri('https://purl.org/krdb-core/cover#EventType')).
cover_rdf_triple(blank('cb4559a78fbcba81cbd684106eeb42d0ed615875ae453d07b6381a68c63475050d2'),iri('http://www.w3.org/2002/07/owl#onProperty'),iri('http://purl.org/nemo/gufo#externallyDependsOn')).
cover_rdf_triple(blank('cb62cb573722eb0bde05c7286947551fa1d5cf452060093219d4219090507d373d'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb844b652d20992cb0fa0afcf40e8b6b843d8ad9669a3205d1d6592e3734dd1d05'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#LossAscription')).
cover_rdf_triple(blank('cb844b652d20992cb0fa0afcf40e8b6b843d8ad9669a3205d1d6592e3734dd1d05'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb268c63366df4a522720626d05a447cb1ebbc912dc8f99960c1b7e02d6a4986e1f')).
cover_rdf_triple(blank('cb883b433c9307183521014c8f9b14c4f9e4645c2d34f8b92425b56589e4035819'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(blank('cb883b433c9307183521014c8f9b14c4f9e4645c2d34f8b92425b56589e4035819'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb1c2c20caa7f17dfe399c5156494704dd1ba9183a872371bcbae1e3ed9ce0a2477')).
cover_rdf_triple(blank('cb89f7e92b336c3ec8181e080045e55a052184d505d22807f7916ce5ffe76f4157'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb8d00821239554479f21315fb903fdbfe9e8cfbb11dbd0ed08eb37e6da18d2d41'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cb9e1f3c12aabcd3fc6747e6ad24950cb9c876e0a7c7b15778611e9c6a5c29983d'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_rdf_triple(blank('cba429a4a2b351e49cdc9e7d312491c8872e3afa8136e76ba14f3d91f043395e3a'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#LossAscription')).
cover_rdf_triple(blank('cba429a4a2b351e49cdc9e7d312491c8872e3afa8136e76ba14f3d91f043395e3a'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb242a1870df4629a93fa3b62ce7a87d386147928d0ff14f6e049aa6a7b4584348d')).
cover_rdf_triple(blank('cbac4129180d96d36cc5283a7cec13521fb6079a771bf77eda3b64228963be19f7'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_rdf_triple(blank('cbb08b17bed73cd63b5cb55aa477872102a8083288566d0fbe5c40c2b6063af9f9'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cbb6d6449876e404ed9f78981a7f2d31c0fe49fd9ae53b16a00adda1b8d05024e5'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_rdf_triple(blank('cbb96eaf60c525772a60fee76924a20d9ae0041d35255cc50f62bbcdbc3e810eac'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cbb96eaf60c525772a60fee76924a20d9ae0041d35255cc50f62bbcdbc3e810eac'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cbc7356754ddc4fe6112e9ff690f103d79e03783dd0a8c933480cbd1519497d8e2')).
cover_rdf_triple(blank('cbba06d79b1b971590fcf0e84ad7ce8bab6cfb2517077822f8693ec20e4713f105'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_rdf_triple(blank('cbba337ba693dadea0736634f467f5c1f785f4e7fb4d40f1370932de06e6e58a45'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cbc7356754ddc4fe6112e9ff690f103d79e03783dd0a8c933480cbd1519497d8e2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#first'),iri('https://purl.org/krdb-core/cover#GainEvent')).
cover_rdf_triple(blank('cbc7356754ddc4fe6112e9ff690f103d79e03783dd0a8c933480cbd1519497d8e2'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#rest'),blank('cb20afc043ee0fc4a40a24fc62f16b61057c4d786d39d02bf323e51a5759b70ac30')).
cover_rdf_triple(blank('cbcaf201770ff6578b062f63f6455bf2c3da5a2268ca8f9f4aba81f8db52438eb7'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(blank('cbd6906dafa811ecd185e391f689a9593b2bcd8f97e819a1fb937e569161a6e3a0'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cbe10ed1594b4ad7dd4021b91d93af3612e07c9ac3d7e89b3b1015bdc60f5723b5'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#contributedToTrigger')).
cover_rdf_triple(blank('cbe207cafd2d695467d1b579878a443aa65e40864f8dee52831156bd071eafae20'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_rdf_triple(blank('cbe2c496af17b63b5041a9b4797f89d5a12b7c048858ce0f0edd75955b260a2274'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(blank('cbe2c496af17b63b5041a9b4797f89d5a12b7c048858ce0f0edd75955b260a2274'),iri('http://www.w3.org/2002/07/owl#unionOf'),blank('cb108c0904c6e62fb39d65fea210a5c082939c18a387c185eaa1fde496810731075')).
cover_rdf_triple(blank('cbe69ee1b465dddd59926eeb1ed6ed189a31918f048c252dd18eec089d4da95c95'),iri('http://www.w3.org/2002/07/owl#inverseOf'),iri('http://purl.org/nemo/gufo#mediates')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Action'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Action'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Action'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Action'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Action','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Action'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Event')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Agent','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Object')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Agent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Substantial')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Attack','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Action')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Attack'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Capability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Capability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Capability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Capability'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Capability','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Capability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Kind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Causal Likelihood','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb33dd57c425a39e1c8add9d3f351330baab209ca0f26124494327388603b0bcb51')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb3bf0b6529779d264f39dcd2533103984268c81888e9fd6e1b892f98da5e7b2aea')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#CausalLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Likelihood')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Disposition'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Disposition'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Disposition'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Disposition'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Disposition','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Disposition'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Mode')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Endurant'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Endurant'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Endurant'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Endurant'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Endurant','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Endurant'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Endurant')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://purl.org/nemo/gufo#categorizes'),iri('https://purl.org/krdb-core/cover#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb3732db939747d4f37059ac26c3b34cbf8eab762e93736a282d8967c4049b86c7a')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb3e0079f76f706a6232c30bf975f81103e7a42c874996ba50fcf99dff950c176a5')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Event'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Event')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#EventType'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#EventType'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Event Type','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#EventType'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#ConcreteIndividualType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Experience Risk Assess.','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#RiskAssessment')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Experience Value Asc.','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainAscription'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Gain Ascription','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainAscription'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscComponent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Gain Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#GainEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SituationType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Hazardous Situation','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2082cf74b566cdc71906c66f45fe479bcd5a5fd286e1788394eb5c8fb0c872920')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#HazardousSituation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Situation')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Impact Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2587e37c67a46bfdc7d4c9416dca5b1b533bc36f066b1491fe07b0e1ead29d6b6')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb26b4945721ab613cdae2101278ac3c782ec904e1fe319f8581688616649babb02')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactEvent'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cbb96eaf60c525772a60fee76924a20d9ae0041d35255cc50f62bbcdbc3e810eac')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SituationType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Impactful Outcome','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1f5a59891b48b9b18273832f3854a1f842e0b6dd471c1d8106c919850240b79fe')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ImpactfulOutcome'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Situation')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Intention'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Intention'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Intention'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Intention'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Intention','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Intention'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#MentalAspect')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Likelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Likelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Likelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Likelihood'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Likelihood','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Likelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Quality')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossAscription'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Loss Ascription','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossAscription'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscComponent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Loss Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2c5347c5175561dfc5e0c65347c772efef29a987ae4341a25674c9e772c901fa1')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb316df93f40f4d5b33130babb8cb50ac90f823085a447281ce5f031732d56fdcdd')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#RiskEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SituationType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Loss Situation','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb326e59e44f466e0165cff0a773d22756da5573a469e8a60b0571237aa65938002')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#LossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Situation')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#MentalAspect'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#MentalAspect'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#MentalAspect'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#MentalAspect'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Mental Aspect','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#MentalAspect'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Mode')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Mode','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1cfbf6148ce894ca6f7fda6c168756c4c3e8dcfccf924bb7fd93e47a5d0cc5316')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Aspect')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Mode'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Trope')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Moment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Moment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Moment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Moment'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Moment','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Moment'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Aspect')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Object'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Object'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Object'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Object'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Object','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Object'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Substantial')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Object at Risk','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1e7779b6b5a27ad404d41ae26c34437f88c88e1d32b58fc7d1833cb4d5d9d7e98')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1e85b534223c5be63ea1c88f300ec959cc203a15c0677324055a6669b9ffb19e8')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb22138382ceca356b4f4736360fc332bf6cfbac4d472ac5765591b6f7d1683b3d3')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb28e26e6e5ed3ad9328103ad106d5241512648381c49818b05bad59677923894ec')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectAtRisk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueObject')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Object Risk Assess.','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb281aef3bc72c97ad6b51fa72d49fc83b7a6af0f36a471d9aa5b5aaf4bc25c3faf')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ObjectValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#RiskAssessment')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Object Value Asc.','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb289202d2fae89bde6bfa3659a534d36f33ad6411b2b2aa478853866fe4228d653')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ObjectValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#OpportunityEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#OpportunityEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#OpportunityEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#OpportunityEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Opportunity Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#OpportunityEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#TriggerEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Quality','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Quality')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Quality'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Trope')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Relator'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Relator'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Relator'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Relator'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Relator','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Relator'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Relator')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb3fd4aab369f3d819ac43ea1cc6fdcad7d35ed1ca754248b0bbbaa7c96df998c03')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Risk'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Value')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Assessment','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb215965210c97533cf6debe8763385a8dbfe18778ad10488b4325e8780e5f1239d')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb25906489e0e2339f242b7c5ed6238a134b07964d731a99397571a89b6cfe30b51')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscExAnte')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessment'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cbe2c496af17b63b5041a9b4797f89d5a12b7c048858ce0f0edd75955b260a2274')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Assessor','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2b377979eaac29bc707281c8a29aece0075791049675cdc8b63bec753a0f0346c')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAssessor')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Enabler','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1f5cf0cc09e71afd95b6fd05d4bef5c5a211162fa899dc6ee84fe620e8ca66153')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb21f34bbdc6991f53c3f09555cc8084feb57c973bf55c15cfdcd71a3ec911dccb7')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb258f5589dfc0d9eb0e63b0a9700f743e99afb56c09d14b7e60e59481c4a0401f2')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueEnabler')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Experience','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb27dfe4a6df96f9f41e2d3ba1a7bb9c499e8824707af990d5c1aa4c5d8b25e5d7d')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Risk Subject','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb207c68e77f719e6a17666c8b813adc920b512d437ebd9bfd82e49c4f82ace4b9a')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2aaa90b0dc16bc07d65fede6243c65085f33677e0c7634ab500c8faf28db6b028')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RiskSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueSubject')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RootCauseEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RootCauseEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RootCauseEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RootCauseEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Root Cause Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#RootCauseEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ThreatEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://purl.org/nemo/gufo#categorizes'),iri('https://purl.org/krdb-core/cover#SituationType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SituationType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Situation','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Situation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Situation')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#SituationType'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#SituationType'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Situation Type','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#SituationType'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#ConcreteIndividualType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Substantial','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Object')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Endurant')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Substantial'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb1b3b0948ac290565c399c8a29931da0f1a74ce5aac1d9873b8e7a057fc4eb986e')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Threat Agent','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Agent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatAgent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ThreatObject')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Threat Capability','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb28a40e636c183b7761fc634f871aedb792b3a29d0845cf2b2ae1bfe70d227c909')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2bd77fb61c39cbb7bb6226f95502e34d86061dfb4e772511c790bda5d4643cab4')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Capability')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Threat Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb27768a24e6d86fd6949e5c4aea1f44c45715363753d0331cb24333a8793ef27bb')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb39b90d975e41b18c33bf86fe89dde291708bfa240c4ba89ea9639481cfa3c1f2a')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#RiskEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#TriggerEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Threat Object','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb230b06fbe7e401ac2ea5cb41819846dacd22da13cc17f9df62e63cf0c769871dc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2a442cb9dcbd58a2e10db96df3e49ef940f22a434dfb6290e94d714e172334c26')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2ebb3c356a99395cffd58e3d0fd47fe6dac0fc35431c57488d25b380d896d8820')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ThreatObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueObject')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Trigger Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb303ffc2c6a941e84625984b16fa5519c2a73a14b4c05a1921fcfc8babe2e89ee4')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggerEvent'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb17a2af63157b59f5795ab157689be3d0afcf100c676e013ac8fe366fac884ebdd')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Kind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Triggering Likelihood','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2f8d02462b1ba6736c6cb41484a2faaea5c682f4ff4728e06f3fa14e3de29c573')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb4559a78fbcba81cbd684106eeb42d0ed615875ae453d07b6381a68c63475050d2')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#TriggeringLikelihood'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Likelihood')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Category')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Trope','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#Aspect')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Trope'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb1c14e45c9c2a6424a309049611e440944d64cc501be93d4f6591418641f042b47')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Valuation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Valuation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Valuation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Valuation'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Valuation','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Valuation'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Action')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Kind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb27aa358bc88d8fb515f1b8f876189aafacd8394a67d85810d980ef7c3f16f8c72')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Value'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Quality')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Kind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Asc. Component','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Relator')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscComponent'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb161a8515e8422c420ddad9088df0c097bc425115b884ea3de20a9d0f222c4a7dc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExAnte'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExAnte'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExAnte'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExAnte'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Asc. Ex Ante','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExAnte'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExPost'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExPost'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExPost'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExPost'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Asc. Ex Post','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscExPost'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#Kind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Ascription','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb30657750a353e4ed3bf6cdc1115a92e310ac5d58925a7c45f13fba7421b146965')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb3d7df064fa6e8b93bc5ac165da2a635f254716f4d8a6b3df0ab175ec487a096ef')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Relator')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAscription'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb1a0cc2bc76bc830ddfdb1356ccfdac1a88fb02f7f1754bd8148708bafb8324960')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssertion'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssertion'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssertion'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssertion'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Assertion','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssertion'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Assessor','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2cbcb604788cfba942139cf15edcbce566acd449e82615dc933f00bada05df957')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#FunctionalComplex')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueAssessor'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Agent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Enabler','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb18746a7b5478ac74fa0cb5645523e3dab49b9ec90161c1d5caf087ccb265294b7')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1c15ddad9fcedd1ff83e3a12ac85fe1754326def9d8dbd65eed468ed400942663')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb204db043d41996bb5996422b468c5ecec0b76747cb4212e09a6e861d09b5a922e')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#FunctionalComplex')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEnabler'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Endurant')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb270a04305b7722d76cc59e2c44d051362e19ea7cfe368e2be40d03b42d555b545')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Event')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueEvent'),iri('http://www.w3.org/2002/07/owl#equivalentClass'),blank('cb1a18a0bade2ffc846b82e36bb3848b02efc4da03feb29ab7bdc075c8d6c301ba5')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#EventType')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Experience','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb231593cd1e7ab2e252e4a02d21da96019dbe0dc4bac5e168b33a083eb91b4ec4b')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueExperience'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Event')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Object','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb2145f19da14fb7d9fecb20052ff1f791f65739397f13d3d5ecb68350486c59218')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb24e764cfeca5e884fcfca4b3875411ce95ee08601b3fcf66109a6470d610723c4')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb34ffeb14a001f7c57a1c58126372323cc95c9107ab630df8a5b8edbab2b59e9a5')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#FunctionalComplex')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueObject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Endurant')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValuePerception'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#SubKind')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValuePerception'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValuePerception'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValuePerception'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Perception','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValuePerception'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#ValueAscription')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Value Subject','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb1d8d1269652e17ec4a8ae635b083f571a1c7f45a267dbc0a9149ebc5eddb12593')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb227278148c8fe3ccd80a4b5e7066b857233132760a0cefba97e32b11665b7017b')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#FunctionalComplex')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#ValueSubject'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Agent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://purl.org/nemo/gufo#RoleMixin')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Class')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#NamedIndividual')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('Vulnerability','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),blank('cb29aa8daee7feb6e7f83c749c82c65dbf8b085742809deb24cebeb1ab4aa8afb70')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('http://purl.org/nemo/gufo#IntrinsicMode')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#Vulnerability'),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#directlyCauses'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#directlyCauses'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#directlyCauses'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('directly causes','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#directlyCauses'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#dispositionHasExperienceValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#dispositionHasExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Disposition')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#dispositionHasExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasObjectRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasObjectRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ObjectRiskAssess')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasThreatCapability'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceRiskAssessHasThreatCapability'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ThreatCapability')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceValueAscHasObjectValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceValueAscHasObjectValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#experienceValueAscHasObjectValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ObjectValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLosEvent'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLosEvent'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLosEvent'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('hurt by los event','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLosEvent'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#LossEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLossSituation'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('hurt by loss situation','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#hurtByLossSituation'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#LossSituation')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ImpactfulOutcome')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('impacts','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts_1'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts_1'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ImpactEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts_1'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('impacts','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#impacts_1'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceValueAsc'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Intention')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#intentionHasExperienceValueAsc'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_1'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_1'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_1'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('involves','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_1'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_4'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_4'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ExperienceValueAsc')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_4'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('involves','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#involves_4'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#isPartOfRiskExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#isPartOfRiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#RiskEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#isPartOfRiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#label'),literal('is part of risk experience','','en')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#isPartOfRiskExperience'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#RiskExperience')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#valueEventHasValueExperience'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#valueEventHasValueExperience'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#ValueEvent')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#valueEventHasValueExperience'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ValueExperience')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#vulnerabilityHasExperienceRiskAssess'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#ObjectProperty')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#vulnerabilityHasExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#domain'),iri('https://purl.org/krdb-core/cover#Vulnerability')).
cover_rdf_triple(iri('https://purl.org/krdb-core/cover#vulnerabilityHasExperienceRiskAssess'),iri('http://www.w3.org/2000/01/rdf-schema#range'),iri('https://purl.org/krdb-core/cover#ExperienceRiskAssess')).
cover_rdf_triple(iri('thttps://purl.org/krdb-core/cover'),iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Ontology')).
cover_rdf_triple(iri('thttps://purl.org/krdb-core/cover'),iri('http://www.w3.org/2002/07/owl#imports'),iri('http://purl.org/nemo/gufo#')).

% ----------------------------------------------------------------------
% LAYER 4: Operational query interface (sound, deliberately limited)
% ----------------------------------------------------------------------
% Inference is restricted to explicitly asserted named-class rdfs:subClassOf.
% The visited set prevents cycles. No OWL anonymous-expression entailment.
cover_subclass_of(Sub,Super) :-
    nonvar(Sub), !, cover_subclass_path(Sub,Super,[Sub]).
cover_subclass_of(Sub,Super) :-
    cover_class(Sub,_),cover_subclass_path(Sub,Super,[Sub]).
cover_subclass_path(Sub,Super,_) :- cover_direct_subclass(Sub,Super).
cover_subclass_path(Sub,Super,Seen) :-
    cover_direct_subclass(Sub,Mid),
    \+ memberchk(Mid,Seen),
    cover_subclass_path(Mid,Super,[Mid|Seen]).

% Exposes explicit anonymous OWL restriction expressions, not their
% logical consequences. Filler can be an IRI, literal or blank node.
cover_restriction(Class,Property,RestrictionKind,Filler) :-
    cover_rdf_triple(iri(ClassURI),iri('http://www.w3.org/2000/01/rdf-schema#subClassOf'),Node),
    atom_concat('https://purl.org/krdb-core/cover#',Class,ClassURI),
    cover_rdf_triple(Node,iri('http://www.w3.org/1999/02/22-rdf-syntax-ns#type'),iri('http://www.w3.org/2002/07/owl#Restriction')),
    cover_rdf_triple(Node,iri('http://www.w3.org/2002/07/owl#onProperty'),Property),
    member(RestrictionKind,['someValuesFrom','allValuesFrom','hasValue','qualifiedCardinality','minQualifiedCardinality','maxQualifiedCardinality','cardinality','minCardinality','maxCardinality']),
    atom_concat('http://www.w3.org/2002/07/owl#',RestrictionKind,Predicate),
    cover_rdf_triple(Node,iri(Predicate),Filler).

cover_import(IRI) :- cover_rdf_triple(_,iri('http://www.w3.org/2002/07/owl#imports'),iri(IRI)).
cover_owl_class_count(N) :- aggregate_all(count,cover_class(_,_),N).
cover_owl_property_count(N) :- aggregate_all(count,cover_property(_,_),N).
cover_rdf_triple_count(N) :- aggregate_all(count,cover_rdf_triple(_,_,_),N).

% NO automatic instances, negation, classification, or default likelihoods.
% owl:disjointWith, owl:AllDisjointClasses, unionOf and cardinalities remain
% faithfully represented in cover_rdf_triple/3 but are not enforced by rules.



% ======================================================================
% LAYER 5: SOURCE-EXACT OWL EXPRESSION INDEX (derived from cover.ttl)
% These predicates are declarative; they do not assert instance-level data.
% The class expressions retain their OWL structure and qualifiers.
% ======================================================================
cover_equivalent_expression(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb13')).
cover_equivalent_expression(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb40')).
cover_equivalent_expression(local('Substantial'),blank('n271c9a3afc3f4cd1901f402482adc9cbb7')).
cover_equivalent_expression(local('TriggerEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb16')).
cover_equivalent_expression(local('Trope'),blank('n271c9a3afc3f4cd1901f402482adc9cbb22')).
cover_equivalent_expression(local('ValueAscComponent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb34')).
cover_equivalent_expression(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb28')).
cover_equivalent_expression(local('ValueEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb10')).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb1'),[iri('http://purl.org/nemo/gufo#IntrinsicMode'),iri('http://purl.org/nemo/gufo#ExtrinsicMode')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb10'),[local('TriggerEvent'),local('ImpactEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb13'),[local('GainEvent'),local('LossEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb16'),[local('ThreatEvent'),local('OpportunityEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb22'),[local('Mode'),local('Quality')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb28'),[local('ExperienceValueAsc'),local('ObjectValueAsc')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb34'),[local('LossAscription'),local('GainAscription')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb40'),[local('ExperienceRiskAssess'),local('ObjectRiskAssess')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb7'),[local('Object'),local('Agent')]).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb100'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb103'),iri('http://purl.org/nemo/gufo#mediates')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb106'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb112'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb115'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb44'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb46'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb48'),iri('http://purl.org/nemo/gufo#contributedToTrigger')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb51'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb53'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb55'),iri('http://purl.org/nemo/gufo#manifestedIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb57'),iri('http://purl.org/nemo/gufo#contributedToTrigger')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb60'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb63'),iri('http://purl.org/nemo/gufo#broughtAbout')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb66'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb70'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb73'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb77'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb81'),iri('http://purl.org/nemo/gufo#mediates')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb84'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb87'),iri('http://purl.org/nemo/gufo#mediates')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb97'),iri('http://purl.org/nemo/gufo#mediates')).
cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb19'),[local('Mode'),local('Quality')]).
cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb25'),[local('ExperienceValueAsc'),local('ObjectValueAsc')]).
cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb31'),[local('LossAscription'),local('GainAscription')]).
cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb37'),[local('ExperienceRiskAssess'),local('ObjectRiskAssess')]).
cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb4'),[local('Object'),local('Agent')]).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb101'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueAscription')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb102'),blank('n271c9a3afc3f4cd1901f402482adc9cbb103'),some_values_from,local('ObjectValueAsc'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb104'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueObject')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb105'),blank('n271c9a3afc3f4cd1901f402482adc9cbb106'),some_values_from,local('ValueSubject'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb107'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb108'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb109'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb110'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb111'),blank('n271c9a3afc3f4cd1901f402482adc9cbb112'),some_values_from,local('TriggerEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb113'),iri('http://purl.org/nemo/gufo#historicallyDependsOn'),some_values_from,local('ImpactEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb114'),blank('n271c9a3afc3f4cd1901f402482adc9cbb115'),some_values_from,local('ImpactEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb116'),iri('http://purl.org/nemo/gufo#broughtAbout'),max_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ImpactfulOutcome')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb43'),blank('n271c9a3afc3f4cd1901f402482adc9cbb44'),some_values_from,local('Intention'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb45'),blank('n271c9a3afc3f4cd1901f402482adc9cbb46'),some_values_from,local('Intention'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb47'),blank('n271c9a3afc3f4cd1901f402482adc9cbb48'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Situation')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb49'),iri('http://purl.org/nemo/gufo#broughtAbout'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Situation')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb50'),blank('n271c9a3afc3f4cd1901f402482adc9cbb51'),some_values_from,local('Disposition'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb52'),blank('n271c9a3afc3f4cd1901f402482adc9cbb53'),some_values_from,local('Disposition'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb54'),blank('n271c9a3afc3f4cd1901f402482adc9cbb55'),some_values_from,local('Disposition'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb56'),blank('n271c9a3afc3f4cd1901f402482adc9cbb57'),some_values_from,local('HazardousSituation'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb58'),iri('http://purl.org/nemo/gufo#contributedToTrigger'),some_values_from,local('ThreatEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb59'),blank('n271c9a3afc3f4cd1901f402482adc9cbb60'),some_values_from,local('ThreatEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb61'),iri('http://purl.org/nemo/gufo#historicallyDependsOn'),some_values_from,local('LossEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb62'),blank('n271c9a3afc3f4cd1901f402482adc9cbb63'),some_values_from,local('LossEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb64'),iri('http://purl.org/nemo/gufo#broughtAbout'),max_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('LossSituation')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb65'),blank('n271c9a3afc3f4cd1901f402482adc9cbb66'),some_values_from,local('RiskSubject'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb67'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb68'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb69'),blank('n271c9a3afc3f4cd1901f402482adc9cbb70'),some_values_from,local('Vulnerability'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb71'),iri('http://purl.org/nemo/gufo#manifestedIn'),some_values_from,local('RiskEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb72'),blank('n271c9a3afc3f4cd1901f402482adc9cbb73'),some_values_from,local('Vulnerability'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb74'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('LossEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb75'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ThreatEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb76'),blank('n271c9a3afc3f4cd1901f402482adc9cbb77'),some_values_from,local('ThreatCapability'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb78'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ThreatObject')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb79'),iri('http://purl.org/nemo/gufo#manifestedIn'),some_values_from,local('ThreatEvent'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb80'),blank('n271c9a3afc3f4cd1901f402482adc9cbb81'),some_values_from,local('RiskAssessment'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb82'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('RiskAssessor')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb83'),blank('n271c9a3afc3f4cd1901f402482adc9cbb84'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Risk')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb85'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('RiskAssessment')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb86'),blank('n271c9a3afc3f4cd1901f402482adc9cbb87'),some_values_from,local('ObjectRiskAssess'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb88'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ObjectAtRisk')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb89'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb90'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb91'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb92'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb93'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('SituationType')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb94'),iri('http://purl.org/nemo/gufo#externallyDependsOn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb95'),iri('http://purl.org/nemo/gufo#externallyDependsOn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb96'),blank('n271c9a3afc3f4cd1901f402482adc9cbb97'),some_values_from,local('ValueAscription'),none).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb98'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueAssessor')).
cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb99'),blank('n271c9a3afc3f4cd1901f402482adc9cbb100'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Value')).
cover_anonymous_superclass(local('CausalLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb92')).
cover_anonymous_superclass(local('CausalLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb95')).
cover_anonymous_superclass(local('Event'),blank('n271c9a3afc3f4cd1901f402482adc9cbb47')).
cover_anonymous_superclass(local('Event'),blank('n271c9a3afc3f4cd1901f402482adc9cbb49')).
cover_anonymous_superclass(local('HazardousSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb58')).
cover_anonymous_superclass(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb111')).
cover_anonymous_superclass(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb116')).
cover_anonymous_superclass(local('ImpactfulOutcome'),blank('n271c9a3afc3f4cd1901f402482adc9cbb114')).
cover_anonymous_superclass(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb59')).
cover_anonymous_superclass(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb64')).
cover_anonymous_superclass(local('LossSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb62')).
cover_anonymous_superclass(local('Mode'),blank('n271c9a3afc3f4cd1901f402482adc9cbb1')).
cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb72')).
cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb74')).
cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb86')).
cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb91')).
cover_anonymous_superclass(local('ObjectRiskAssess'),blank('n271c9a3afc3f4cd1901f402482adc9cbb88')).
cover_anonymous_superclass(local('ObjectValueAsc'),blank('n271c9a3afc3f4cd1901f402482adc9cbb104')).
cover_anonymous_superclass(local('Risk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb85')).
cover_anonymous_superclass(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb82')).
cover_anonymous_superclass(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb83')).
cover_anonymous_superclass(local('RiskAssessor'),blank('n271c9a3afc3f4cd1901f402482adc9cbb80')).
cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb68')).
cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb69')).
cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb90')).
cover_anonymous_superclass(local('RiskExperience'),blank('n271c9a3afc3f4cd1901f402482adc9cbb65')).
cover_anonymous_superclass(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb43')).
cover_anonymous_superclass(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb67')).
cover_anonymous_superclass(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb78')).
cover_anonymous_superclass(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb79')).
cover_anonymous_superclass(local('ThreatEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb56')).
cover_anonymous_superclass(local('ThreatEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb61')).
cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb75')).
cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb76')).
cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb89')).
cover_anonymous_superclass(local('TriggerEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb113')).
cover_anonymous_superclass(local('TriggeringLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb93')).
cover_anonymous_superclass(local('TriggeringLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb94')).
cover_anonymous_superclass(local('Value'),blank('n271c9a3afc3f4cd1901f402482adc9cbb101')).
cover_anonymous_superclass(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb98')).
cover_anonymous_superclass(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb99')).
cover_anonymous_superclass(local('ValueAssessor'),blank('n271c9a3afc3f4cd1901f402482adc9cbb96')).
cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb108')).
cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb110')).
cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb52')).
cover_anonymous_superclass(local('ValueEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb54')).
cover_anonymous_superclass(local('ValueExperience'),blank('n271c9a3afc3f4cd1901f402482adc9cbb105')).
cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb102')).
cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb109')).
cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb50')).
cover_anonymous_superclass(local('ValueSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb107')).
cover_anonymous_superclass(local('ValueSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb45')).
cover_anonymous_superclass(local('Vulnerability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb71')).

% LAYER 6: LOGICAL CONSEQUENCES OF EXPLICIT NAMED CLASS AXIOMS.
% A class that is a member of an OWL union is subsumed by the union.
% When a named class is equivalent to the union, each union member is its subclass.
cover_direct_entails_subclass(local(Sub),local(Super)) :-
    cover_direct_subclass(Sub,Super).
cover_direct_entails_subclass(Sub,Super) :-
    cover_equivalent_expression(Sub,Super),
    Sub = local(_), Super = local(_).
cover_direct_entails_subclass(Sub,Super) :-
    cover_equivalent_expression(Super,Sub),
    Sub = local(_), Super = local(_).
cover_direct_entails_subclass(Member,Named) :-
    cover_equivalent_expression(Named,Union),
    Named = local(_),
    cover_union(Union,Members),
    member(Member,Members), Member = local(_).

% Cycle-safe transitive closure. Returns only non-reflexive paths unless
% the original axioms themselves imply a reflexive path.
cover_entails_subclass(Sub,Super) :-
    nonvar(Sub), !,
    cover_entails_subclass_path(Sub,Super,[Sub]).
cover_entails_subclass(Sub,Super) :-
    cover_class(Name,_),Sub=local(Name),
    cover_entails_subclass_path(Sub,Super,[Sub]).
cover_entails_subclass_path(Sub,Super,_) :-
    cover_direct_entails_subclass(Sub,Super).
cover_entails_subclass_path(Sub,Super,Visited) :-
    cover_direct_entails_subclass(Sub,Mid),
    \+ memberchk(Mid,Visited),
    cover_entails_subclass_path(Mid,Super,[Mid|Visited]).

% Inverse property axioms are symmetric at the property-schema level.
cover_inverse_property_axiom(P,Q) :- cover_inverse_axiom(P,Q).
cover_inverse_property_axiom(P,Q) :- cover_inverse_axiom(Q,P).

% No new domain axioms or invented instance-level assertions.


% ============================================================================
% LAYER 7: SOURCE-GROUNDED OWL EXPRESSION INTERPRETATION
% ============================================================================
% These predicates query OWL schema expressions already present in cover.ttl.
% They introduce NO new classes, relations, individuals, domain assertions,
% or domain-specific axioms. The imported gUFO IRI is preserved as published;
% this file does not assert or reconstruct external gUFO axioms.
%
% Public API accepts terms local('Name'), iri('...'), blank('...') as used
% by cover_rdf_triple/3. Cardinalities are source literals.
%
% An OWL restriction can be a named class superclass, or a component of a
% named equivalent expression. Preserve the distinction: a subclass axiom
% alone does NOT entail equivalence to its restriction.
%
% Property expressions: a direct property IRI or owl:inverseOf blank node.
cover_property_expression(iri(IRI), property(iri(IRI))) :-
    atom(IRI).
cover_property_expression(blank(Node), inverse_of(Property)) :-
    cover_inverse_axiom(blank(Node),Property).

% OWL expression decoding (only constructors found in the source).
cover_class_expression(local(Name),named(local(Name))) :-
    cover_class(Name,_).
cover_class_expression(iri(IRI),named(iri(IRI))) :-
    atom(IRI).
cover_class_expression(blank(Node),union(Members)) :-
    cover_union(blank(Node),Members).
cover_class_expression(blank(Node),restriction(PropertyExpr,Kind,Value,Qualifier)) :-
    cover_owl_restriction(blank(Node),Property,Kind,Value,Qualifier),
    cover_property_expression(Property,PropertyExpr).

% A class can have a named superclass or a restriction/union superclass.
cover_superclass_expression(local(Name),Expression) :-
    cover_direct_subclass(Name,Super),
    cover_class_expression(local(Super),Expression).
cover_superclass_expression(Class,Expression) :-
    cover_anonymous_superclass(Class,Node),
    cover_class_expression(Node,Expression).

% Exact source restriction with its owning class and original blank node.
% Only direct rdfs:subClassOf anonymous restrictions are included here.
cover_direct_class_restriction(Class,Node,PropertyExpr,Kind,Value,Qualifier) :-
    cover_anonymous_superclass(Class,Node),
    cover_owl_restriction(Node,Property,Kind,Value,Qualifier),
    cover_property_expression(Property,PropertyExpr).

% Qualified cardinality is normalized as a number for convenient inspection;
% it is not silently converted to an instance-generation or validation rule.
cover_cardinality_axiom(Class,PropertyExpr,Kind,N,Qualifier,Node) :-
    cover_direct_class_restriction(Class,Node,PropertyExpr,Kind,
                                   literal(Lexical,_,_),Qualifier),
    memberchk(Kind,[min_qualified_cardinality,max_qualified_cardinality,
                    qualified_cardinality]),
    atom_number(Lexical,N).

% Existential restrictions, including those with inverse property expressions.
cover_existential_axiom(Class,PropertyExpr,Filler,Node) :-
    cover_direct_class_restriction(Class,Node,PropertyExpr,
                                   some_values_from,Filler,none).

% Inheritance of restrictions through asserted and entailed class hierarchy.
% This returns a source restriction of an ancestor, not an instance assertion.
cover_inherited_restriction(Class,SourceClass,Node,PropertyExpr,Kind,Value,Qualifier) :-
    cover_direct_class_restriction(Class,Node,PropertyExpr,Kind,Value,Qualifier),
    SourceClass=Class.
cover_inherited_restriction(Class,SourceClass,Node,PropertyExpr,Kind,Value,Qualifier) :-
    cover_entails_subclass(Class,SourceClass),
    Class \= SourceClass,
    cover_direct_class_restriction(SourceClass,Node,PropertyExpr,Kind,Value,Qualifier).

% Named-class equivalence and union-member implications are source-derived.
% Do not infer that every subclass of a union is a subclass of each member.
cover_equivalent_named_class(A,B) :-
    cover_equivalent_expression(A,B),
    A=local(_), B=local(_).
cover_equivalent_named_class(A,B) :-
    cover_equivalent_expression(B,A),
    A=local(_), B=local(_).
cover_equivalent_union(Named,Members) :-
    cover_equivalent_expression(Named,Union),
    Named=local(_), cover_union(Union,Members).
cover_equivalent_union(Named,Members) :-
    cover_equivalent_expression(Union,Named),
    Named=local(_), cover_union(Union,Members).

% Disjointness is pairwise entailed by a published AllDisjointClasses axiom.
cover_disjoint_pair(A,B,SourceNode) :-
    cover_all_disjoint_axiom(SourceNode,Members),
    select(A,Members,Rest), member(B,Rest).
cover_disjoint_pair(A,B,SourceNode) :-
    cover_all_disjoint_axiom(SourceNode,Members),
    select(B,Members,Rest), member(A,Rest).

% Schema-level validation: a class cannot be a subclass of two disjoint
% classes without contradiction. This check does not require ABox individuals.
cover_schema_disjoint_conflict(Class,A,B,SourceNode) :-
    cover_disjoint_pair(A,B,SourceNode),
    (Class=A ; cover_entails_subclass(Class,A)),
    (Class=B ; cover_entails_subclass(Class,B)).

% Integrity of the embedded source representation; no domain assumptions.
cover_source_integrity(triple_count,Actual,Expected) :-
    Expected=731,
    aggregate_all(count,cover_rdf_triple(_,_,_),Actual).
cover_source_integrity(class_count,Actual,Expected) :-
    Expected=62,
    aggregate_all(count,cover_class(_,_),Actual).
cover_source_integrity(property_count,Actual,Expected) :-
    Expected=16,
    aggregate_all(count,cover_property(_,_),Actual).

% ============================================================================
% LAYER 8: SELF-DOCUMENTED TEST QUERIES (RUN MANUALLY IN SWI-PROLOG)
% ============================================================================
% Load:
%   ?- ['COVeR.pl'].
%
% Source preservation:
%   ?- cover_source_integrity(triple_count,731,731).
%   ?- cover_source_integrity(class_count,62,62).
%   ?- cover_source_integrity(property_count,16,16).
%
% Named ontology classes and gUFO typing:
%   ?- cover_class('RiskAssessment',Label).
%   ?- cover_stereotype('RiskAssessment',Stereotype).
%   ?- cover_ufo_parent('Relator',Parent).
%
% Class hierarchy and named equivalent unions:
%   ?- cover_entails_subclass(local('RiskAssessment'),Ancestor).
%   ?- cover_equivalent_union(Named,Members).
%   ?- cover_union(Node,Members).
%
% All qualified cardinality axioms attached to classes:
%   ?- cover_cardinality_axiom(Class,Property,Kind,N,Qualifier,Node).
%   ?- cover_cardinality_axiom(local('Event'),P,qualified_cardinality,1,Q,N).
%
% All existential axioms attached to classes:
%   ?- cover_existential_axiom(Class,Property,Filler,Node).
%   ?- cover_existential_axiom(local('ThreatCapability'),P,F,N).
%
% Source OWL expressions, including inverse-property restrictions:
%   ?- cover_class_expression(Node,Expression).
%   ?- cover_property_expression(Node,inverse_of(Property)).
%   ?- cover_inverse_property_axiom(P,Q).
%
% Restrictions inherited through the class hierarchy:
%   ?- cover_inherited_restriction(local('ThreatCapability'),Source,Node,P,K,V,Q).
%
% All disjoint class declarations and source-traceable pairs:
%   ?- cover_all_disjoint_axiom(Node,Classes).
%   ?- cover_disjoint_pair(local('Mode'),local('Quality'),Node).
%   ?- cover_schema_disjoint_conflict(Class,A,B,SourceNode).
%
% Enumerate all published RDF triples:
%   ?- cover_rdf_triple(S,P,O).
%
% Note: These are source-grounded schema operations, not an OWL 2 DL or
% complete gUFO reasoner. No external files or modules are loaded.
