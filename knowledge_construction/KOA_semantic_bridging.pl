% KOA — Semantic Bridge Model (SBM2), revision 9, 2026-12-17.
% Decision Domain: cybersecurity criticality of BNDES service contracts.
% Self-contained rule model: no FKM consulted, embedded or altered at load time.
% The input FKM is parsed as DATA only (ground facts, no execution).
% A context is one agreement and exactly one explicitly identified provider.
% Multiple providers require separate scoped contexts; no unspecified aggregation.
% Decision Model projection: source-exact expressions, origins, perspectives,
% quotes and level/matrix associations. No new COVeR axioms.
% Evolution of the thesis SBM: signatures bind action, target, legal moment,
% bearer, agreement and clause. The action identifier and its exact normalized
% label are lexical aliases, not fixed contract IDs. Scoped action signatures
% are the primary route; complete controlled statements remain explicit-evidence
% fallback. No fuzzy score. Revision 8 defines a residual low decision by NAF.
% A signed proof denotes CONTRACTED scope, not actual performance or loss.
% NAF is used for specified absence conditions and the residual classification.
% The closed decision policy does not close, alter or complete the FKM or DM2.
% The epistemic calculus is unchanged: negative SEMANTIC evidence must be
% explicit or derived from an incompatible positive assertion. NAF generates
% no witnesses or factual assertions. Contradicted != unprovable.
% Unresolved criteria/questions are available as separate assessments.
% Local closure is limited to registered ground FKM facts.
% No FKM-specific rule, contract instance, new COVeR axiom, or old 0.70 threshold.
% 13 DM2 question units are evaluated separately, not extra matrix conditions.
% B11 and B18 retain unresolved enumerations. B16 uses the explicit OR of M01
% as the specification-approved interpretation of the same hosting condition.
% No claims of risk events or threat agents from duties.
%
% Scope limitations: the FKM's legal moments do not formally encode all exceptions,
% targets, scales, or event realization. Object-signature guards conservatively
% reject marked ambiguity; they are not a full Portuguese semantic parser.
% The six matrix conditions do not define an explicit medium condition or
% multi-level precedence. Revision 7 adds an explicit operational policy
% to the SBM (NOT a new DM source rule or ontological axiom), using the
% descriptive profiles and selecting the highest supported candidate.
% Pending enumerations stay pending until their operator is validated at DM level.
% Scope evidence and lexical vocabulary may be extended after corpus evaluation,
% without per-contract rules or changes to DM2/FKM.
% Revision 3: qualified ET evidence, applicability, source paragraphs, and
% explicit signature policies for required versus conditional technical actions.
% See section 2A for definitions and limitations. Original DM2 rules unchanged.
% Revision 5 supersedes pilot revision 4: directly uses the ontology-grounded
% legal positions and documentary records of the FKM; no fkm_* annotations,
% resource categorization inferred in onboarding, ontology extensions, or
% assumptions about subsequent exploration. Main clauses, ET and signed annexes
% share the same evidence policy. Exact action/target pairs are bridge vocabulary,
% not ontological predicates. Conditions and provenance are mandatory.
% New: sbm_qualified_record/10, sbm_qualified_evidence/3, sbm_v5_self_test/0,
% sbm_compact_result/2 (all 40 assessment units without repeated trace output).
% ?- sbm_load_fkm('contract.pl',C), sbm_compact_result(C,R).
% ?- sbm_load_fkm('contract.pl',C), sbm_qualified_record(C,O,Cl,R,M,A,T,K,S,Src).
% ?- sbm_load_fkm('contract.pl',C), sbm_qualified_evidence(C,question(acesso_fisico),H).
% ?- sbm_v5_self_test.
% Input file is read-only. No contract, party, source page, item or risk row IDs
% are built into bridge rules. All DM2 formula/evidence/mapping facts unchanged.
% The bridge distinguishes contractual scope (including necessary capacities)
% from execution, and retains inconclusive evidence independently of decision.
%
% Revision 6: independent bridge-only refinements. Fix ET link to a validated
% main document anchor; retain strict source validation for actual witnesses.
% Admit precise scope and capability signatures with explicit modal policies.
% Combine jointly necessary, compatible evidence only with a named composition
% and complete sources. No FKM, DM2, TBox, or classification-formula changes.
% ?- sbm_v6_self_test.
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_compact_result(C,R).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_witness(C,Component,Polarity,Proof).
%
% Revision 7 (human-review policy): finite, agreement/provider-scoped NAF.
% Signed witnesses and all 40 assessment formulas/states remain as in v6.
% S/C/P/U report evidential status; met/not_met/partial/unresolved report
% operational satisfaction. P/U never become S through NAF.
% Upper levels: positive S of a matrix or descriptive condition. Lower levels:
% positive anchor + absence guards + no contradictory/conflicting profile.
% Matrix M06 is an independent positive anchor for low. See section 4A.
% All supporting candidates are retained; select greatest ordinal level.
% The new policy is a reviewed operational interpretation, not a verbatim
% rule supplied by COVeR or the BNDES source. No additional assessment units.
% ?- sbm_v7_self_test.
% ?- sbm_v7_integrity.
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_decision_report(C,Report).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_decision_assess(C,b03,Unit).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_matrix_classification(C,MatrixOnly).
%
% Revision 8: explicitly authorized closed decision policy. Restore the Prolog
% negation/inequality operators in the v7 guard clauses to match their intended
% semantics (and the previous source-level evaluator). Preserve ALL v7
% witnesses, S/C/P/U units, lower-profile guards, and positive candidates.
% Select the highest supported candidate if one exists (critica > alta > media
% > baixa); otherwise apply NAF to the finite set of supported candidates and
% assign baixa with status default_low_naf. This is a decision default, not a
% signed proof or a claim that critical assets, capacity, or risk are absent.
% In particular, unresolved and conflicting criteria remain visible; a valid
% context with no supported candidate may be defaulted even with such evidence.
% A malformed/non-loadable FKM is not a context and is not classified.
% The policy produces a level for every valid evaluated context by design;
% classification completeness is not semantic coverage or accuracy.
% sbm_supported_level/4 continues to enumerate supported profiles ONLY, never
% a default. sbm_classification_basis/2 and decision_report/2 disclose the basis.
% ?- sbm_v8_integrity.
% ?- sbm_v8_self_test.
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_classification_basis(C,Basis).
% 
% Revision 9: scope-specific medium profile. A signed B07 (restricted
% operational system access) or B10 (local/reversible impact) can anchor
% medium independently of the sensitivity restriction in B06. The latter
% remains mandatory for a B06 anchor; known contradictions/conflicts and
% B08/B09 safeguards remain operative. Higher supported levels take precedence.
% New exact action/target/role/condition signatures recognize explicitly
% limited remote system access and service-desk access, never mere telephone
% support, physical presence, confidentiality or generic technical activity.
% No privileged or performed access is asserted; the restriction is of the
% contracted operational path. Residual baixa by NAF remains explicit.
% No changed DM2, TBox, FKM or prior signed signature. See section 11.
% ?- sbm_v9_integrity.
% ?- sbm_v9_self_test.
%
% Queries (SWI-Prolog):
% ?- [ 'KOA_semantic_bridging_v9.pl' ].
% ?- sbm_level(Level,Order).
% ?- sbm_rule(criterion(Level,Criterion),Id,Formula).
% ?- sbm_rule(matrix(Condition,Level),Id,Formula).
% ?- sbm_load_fkm('path/to/contract.pl',Context),
%    sbm_assess(Context,Level,Criterion,State,Trace).
% ?- sbm_load_fkm('path/to/contract.pl',Context),
%    sbm_matrix_assess(Context,Condition,Level,State,Trace).
% ?- sbm_load_fkm('path/to/contract.pl',Context),
%    sbm_classification(Context,Result).
% ?- sbm_load_fkm('path/to/contract.pl',Context),
%    sbm_candidate(Context,Topic,Evidence).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_summary(C,Summary).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_question_assess(C,acesso_fisico,S,T).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_unresolved_assessments(C,Queue).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_scope_evidence(C,Aspect,Proof).
% ?- sbm_load_fkm('path/to/contract.pl',C), sbm_et_evidence(C,Clause,Aspect,Evidence).
% ?- sbm_self_test.
% ?- sbm_et_self_test.
% Optional read-only normalization if an original FKM has a raw apostrophe:
% ?- sbm_load_fkm_recover_clauses('path/to/contract.pl',C,Repairs).
%
:- encoding(utf8).
:- discontiguous sbm_rule/3, sbm_dm_expression/3, sbm_dm_origin/2,
                 sbm_dm_evidence/4, sbm_dm_mapping/6, sbm_rationale/2,
                 sbm_dm_condition/2, sbm_signature/4, sbm_witness/4,
                 sbm_scope_evidence/3, sbm_optional_interface/2, sbm_et_signature/8.
:- discontiguous sbm_qualified_record/10, sbm_qualified_evidence/3, sbm_et_policy/2, sbm_v6_composition/4.
:- discontiguous sbm_v7_et_policy_role/3.
:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(readutil)).

sbm_source(dm2,"KOA_ontological_unpacking_v3.pl","b69c031eff30ce99ca1a081dfcce5f0d36c291aeaf0ea8d2af9d215edfc7a2fd").
sbm_source(historical_sbm,"KOA_semantic_ground(20261208-151626).pl","00a6734317fcb1f67c0d3ddd66cb2140f76f5ec78881c2bc55c95614f853f09a").
sbm_source(bridge_spec,"KOA_matriz_semantic_bridging_DM2_v1.md","44b0198b7630f036ed652c01a0d81678822c322e919f4f02d528483bd6a31741").
sbm_source(cover_reference,"COVeR(2).pl","f14573655ab0a480d4905e9a3647315c6fedf6c139d2e0ddbde9d5905c727567").
sbm_source(previous_bridge,"KOA_semantic_bridging_v3.pl","eccf47050eb084672fb11da9e2ddc7a47fbb57f70a26a678666b60ec7da08a96").
sbm_source(contract_ontology,"UFO_Service_Contract_Ontology.pl","9c026a2b08221b0f7a5a6e9cab4d438016c91639de58498e6395eab2b2ccff61").
sbm_source(previous_decision_policy,"KOA_semantic_bridging_v6.pl","a1339e005ba3a5bd3bb6bdce14f1cccaa9204699a9649f0708e4928df8a16ff9").
sbm_source(frozen_tbox,"KOA_Service_Contract_TBox.pl","e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21").
sbm_source(previous_closed_decision_policy,"KOA_semantic_bridging_v7.pl","42a4806e4f21e9017bbf77df124912bc2be45302f82d2213fc5bf864e6dc16a8").
sbm_source(previous_medium_policy,"KOA_semantic_bridging_v8.pl","0ae54c6bac945178e820a8c273b96c2cc7d40000fb7196ef60b6843369b80574").
% --- DM2 projection / executable bridge rules ---
sbm_level(baixa,1).
sbm_level(media,2).
sbm_level(alta,3).
sbm_level(critica,4).
sbm_rule(criterion(baixa,apenas_dados_publicos_ou_administrativos),b01,atom(exclusive_public_admin_data)).
sbm_dm_expression(criterion(baixa,apenas_dados_publicos_ou_administrativos),criterio_apenas_dados_publicos_ou_administrativos,only(data_scope(ativo_informacao,one_of([publico,administrativo])))).
sbm_dm_condition(criterion(baixa,apenas_dados_publicos_ou_administrativos),"Apenas dados públicos ou administrativos").
sbm_dm_origin(criterion(baixa,apenas_dados_publicos_ou_administrativos),clause(d_8bf9ccdf9870,1)).
sbm_dm_evidence(criterion(baixa,apenas_dados_publicos_ou_administrativos),clause(d_8bf9ccdf9870,1),"CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").
sbm_dm_mapping(criterion(baixa,apenas_dados_publicos_ou_administrativos),ativo_informacao,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_rationale(criterion(baixa,apenas_dados_publicos_ou_administrativos),"Escopo de dados restrito aos públicos ou administrativos. ObjectAtRisk é papel contextual; não se infere dado sensível ou ausência de risco.").
sbm_rule(criterion(baixa,sem_acesso_ou_somente_leitura),b02,any([atom(no_system_access),atom(read_only_system_access)])).
sbm_dm_expression(criterion(baixa,sem_acesso_ou_somente_leitura),criterio_sem_acesso_ou_somente_leitura,or(no_system_access(ativo_ti),only(access_mode(ativo_ti,leitura)))).
sbm_dm_condition(criterion(baixa,sem_acesso_ou_somente_leitura),"Nenhum ou somente leitura").
sbm_dm_origin(criterion(baixa,sem_acesso_ou_somente_leitura),clause(d_8bf9ccdf9870,2)).
sbm_dm_evidence(criterion(baixa,sem_acesso_ou_somente_leitura),clause(d_8bf9ccdf9870,2),"CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").
sbm_dm_mapping(criterion(baixa,sem_acesso_ou_somente_leitura),ativo_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(baixa,sem_acesso_ou_somente_leitura),capacidade_acesso,'Capability',contextual_role,absent_or_restricted,107).
sbm_rationale(criterion(baixa,sem_acesso_ou_somente_leitura),"A dimensão Sistemas admite duas alternativas: nenhum acesso ou somente leitura. Capability é a perspectiva contextual do acesso negado ou limitado, não a afirmação de uma capacidade de ameaça.").
sbm_rule(criterion(baixa,nao_hospeda_nao_opera),b03,all([neg(hosts_infrastructure),neg(operates_infrastructure)])).
sbm_dm_expression(criterion(baixa,nao_hospeda_nao_opera),criterio_nao_hospeda_nao_opera,and(explicit_negative(hosting(infraestrutura_ti)),explicit_negative(operation(infraestrutura_ti)))).
sbm_dm_condition(criterion(baixa,nao_hospeda_nao_opera),"Não hospeda, não opera").
sbm_dm_origin(criterion(baixa,nao_hospeda_nao_opera),clause(d_8bf9ccdf9870,3)).
sbm_dm_evidence(criterion(baixa,nao_hospeda_nao_opera),clause(d_8bf9ccdf9870,3),"CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").
sbm_dm_mapping(criterion(baixa,nao_hospeda_nao_opera),infraestrutura_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(baixa,nao_hospeda_nao_opera),capacidade_operacao,'Capability',contextual_role,activities_excluded,107).
sbm_rationale(criterion(baixa,nao_hospeda_nao_opera),"A hospedagem e a operação de infraestrutura são explicitamente negadas no critério; não se deduz inexistência de toda capacidade operacional.").
sbm_rule(criterion(baixa,nao_recebe_contas_privilegiadas),b04,neg(receives_privileged_accounts)).
sbm_dm_expression(criterion(baixa,nao_recebe_contas_privilegiadas),criterio_nao_recebe_contas_privilegiadas,explicit_negative(receives_privileged_accounts(prestador_servico))).
sbm_dm_condition(criterion(baixa,nao_recebe_contas_privilegiadas),"Não recebe contas privilegiadas").
sbm_dm_origin(criterion(baixa,nao_recebe_contas_privilegiadas),clause(d_8bf9ccdf9870,4)).
sbm_dm_evidence(criterion(baixa,nao_recebe_contas_privilegiadas),clause(d_8bf9ccdf9870,4),"CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").
sbm_dm_mapping(criterion(baixa,nao_recebe_contas_privilegiadas),prestador_servico,'Agent',contextual_role,agent_under_assessment,105).
sbm_dm_mapping(criterion(baixa,nao_recebe_contas_privilegiadas),capacidade_acesso,'Capability',contextual_role,privileged_access_excluded,107).
sbm_rationale(criterion(baixa,nao_recebe_contas_privilegiadas),"A condição exclui recebimento de contas privilegiadas; não nega todas as formas de acesso.").
sbm_rule(criterion(baixa,nao_afeta_servicos_essenciais),b05,neg(affects_essential_services)).
sbm_dm_expression(criterion(baixa,nao_afeta_servicos_essenciais),criterio_nao_afeta_servicos_essenciais,explicit_negative(affects(essential_services))).
sbm_dm_condition(criterion(baixa,nao_afeta_servicos_essenciais),"Não afeta serviços essenciais").
sbm_dm_origin(criterion(baixa,nao_afeta_servicos_essenciais),clause(d_8bf9ccdf9870,5)).
sbm_dm_evidence(criterion(baixa,nao_afeta_servicos_essenciais),clause(d_8bf9ccdf9870,5),"CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").
sbm_dm_mapping(criterion(baixa,nao_afeta_servicos_essenciais),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_subject,140).
sbm_dm_mapping(criterion(baixa,nao_afeta_servicos_essenciais),evento_impacto,'ImpactEvent',contextual_role,impact_excluded_for_essential_services,117).
sbm_rationale(criterion(baixa,nao_afeta_servicos_essenciais),"Exclui efeito sobre serviços essenciais. ImpactEvent serve de perspectiva de avaliação; não se afirma interrupção nem evento ocorrido.").
sbm_rule(criterion(media,dados_internos_nao_sensiveis),b06,all([atom(internal_data),neg(sensitive_data)])).
sbm_dm_expression(criterion(media,dados_internos_nao_sensiveis),criterio_dados_internos_nao_sensiveis,and(data_scope(ativo_informacao,interno),explicit_negative(data_sensitivity(ativo_informacao,sensivel)))).
sbm_dm_condition(criterion(media,dados_internos_nao_sensiveis),"Dados internos, mas não sensíveis").
sbm_dm_origin(criterion(media,dados_internos_nao_sensiveis),clause(d_96547f3b1f1e,1)).
sbm_dm_evidence(criterion(media,dados_internos_nao_sensiveis),clause(d_96547f3b1f1e,1),"CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").
sbm_dm_mapping(criterion(media,dados_internos_nao_sensiveis),ativo_informacao,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_rationale(criterion(media,dados_internos_nao_sensiveis),"Dados internos e não sensíveis constituem restrição explícita de escopo, não caracterização positiva de dados sensíveis.").
sbm_rule(criterion(media,acesso_operacional_restrito),b07,all([atom(operational_access),atom(restricted_operational_access)])).
sbm_dm_expression(criterion(media,acesso_operacional_restrito),criterio_acesso_operacional_restrito,restricted(operational_access(ativo_ti))).
sbm_dm_condition(criterion(media,acesso_operacional_restrito),"Acesso operacional restrito").
sbm_dm_origin(criterion(media,acesso_operacional_restrito),clause(d_96547f3b1f1e,2)).
sbm_dm_evidence(criterion(media,acesso_operacional_restrito),clause(d_96547f3b1f1e,2),"CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").
sbm_dm_mapping(criterion(media,acesso_operacional_restrito),ativo_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(media,acesso_operacional_restrito),capacidade_acesso,'Capability',contextual_role,restricted_capability,107).
sbm_rationale(criterion(media,acesso_operacional_restrito),"Capability contextualiza o acesso operacional restrito; não implica acesso irrestrito nem ameaça.").
sbm_rule(criterion(media,nao_hospeda_producao),b08,neg(hosts_production)).
sbm_dm_expression(criterion(media,nao_hospeda_producao),criterio_nao_hospeda_producao,explicit_negative(hosting(producao))).
sbm_dm_condition(criterion(media,nao_hospeda_producao),"Não hospeda produção").
sbm_dm_origin(criterion(media,nao_hospeda_producao),clause(d_96547f3b1f1e,3)).
sbm_dm_evidence(criterion(media,nao_hospeda_producao),clause(d_96547f3b1f1e,3),"CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").
sbm_dm_mapping(criterion(media,nao_hospeda_producao),infraestrutura_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(media,nao_hospeda_producao),capacidade_operacao,'Capability',contextual_role,production_hosting_excluded,107).
sbm_rationale(criterion(media,nao_hospeda_producao),"A negação recai sobre hospedagem de produção, sem excluir outras operações ou hospedagens.").
sbm_rule(criterion(media,sem_privilegio),b09,neg(privileged_access)).
sbm_dm_expression(criterion(media,sem_privilegio),criterio_sem_privilegio,explicit_negative(privileged_access(prestador_servico))).
sbm_dm_condition(criterion(media,sem_privilegio),"Sem privilégio").
sbm_dm_origin(criterion(media,sem_privilegio),clause(d_96547f3b1f1e,4)).
sbm_dm_evidence(criterion(media,sem_privilegio),clause(d_96547f3b1f1e,4),"CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").
sbm_dm_mapping(criterion(media,sem_privilegio),prestador_servico,'Agent',contextual_role,agent_under_assessment,105).
sbm_dm_mapping(criterion(media,sem_privilegio),capacidade_acesso,'Capability',contextual_role,privileged_access_excluded,107).
sbm_rationale(criterion(media,sem_privilegio),"Ausência de privilégio como condição explícita, não ausência de acesso ou evidência de contrato.").
sbm_rule(criterion(media,impacto_local_e_reversivel),b10,same_clause([atom(local_impact),atom(reversible_impact)])).
sbm_dm_expression(criterion(media,impacto_local_e_reversivel),criterio_impacto_local_e_reversivel,and(impact_scope(local),impact_reversibility(reversivel))).
sbm_dm_condition(criterion(media,impacto_local_e_reversivel),"Impacto local e reversível").
sbm_dm_origin(criterion(media,impacto_local_e_reversivel),clause(d_96547f3b1f1e,5)).
sbm_dm_evidence(criterion(media,impacto_local_e_reversivel),clause(d_96547f3b1f1e,5),"CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").
sbm_dm_mapping(criterion(media,impacto_local_e_reversivel),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_subject,140).
sbm_dm_mapping(criterion(media,impacto_local_e_reversivel),evento_impacto,'ImpactEvent',contextual_role,impact_scope_under_assessment,117).
sbm_dm_mapping(criterion(media,impacto_local_e_reversivel),resultado_impacto,'ImpactfulOutcome',contextual_role,reversibility_under_assessment,118).
sbm_rationale(criterion(media,impacto_local_e_reversivel),"Localidade e reversibilidade qualificam o impacto descrito. COVeR distingue evento e situação resultante; não se presume evento de perda ocorrido.").
sbm_rule(criterion(alta,dados_pessoais_financeiros_estrategicos),b11,pending([atom(personal_data_scope),atom(financial_data_scope),atom(strategic_data_scope)])).
sbm_dm_expression(criterion(alta,dados_pessoais_financeiros_estrategicos),criterio_dados_pessoais_financeiros_estrategicos,data_categories(ativo_informacao,[pessoal,financeiro,estrategico])).
sbm_dm_condition(criterion(alta,dados_pessoais_financeiros_estrategicos),"Dados pessoais, financeiros, estratégicos").
sbm_dm_origin(criterion(alta,dados_pessoais_financeiros_estrategicos),clause(d_b3c666cd7367,1)).
sbm_dm_evidence(criterion(alta,dados_pessoais_financeiros_estrategicos),clause(d_b3c666cd7367,1),"CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").
sbm_dm_mapping(criterion(alta,dados_pessoais_financeiros_estrategicos),ativo_informacao,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_rationale(criterion(alta,dados_pessoais_financeiros_estrategicos),"As categorias de dados são preservadas como categorias enumeradas da fonte, sem impor agregação lógica e sem equiparar automaticamente todas a uma classe de dado sensível.").
sbm_rule(criterion(alta,opera_sistemas_de_negocio),b12,same_clause([atom(operates_system),atom(operates_business_system)])).
sbm_dm_expression(criterion(alta,opera_sistemas_de_negocio),criterio_opera_sistemas_de_negocio,operation(sistemas_de_negocio)).
sbm_dm_condition(criterion(alta,opera_sistemas_de_negocio),"Opera sistemas de negócio").
sbm_dm_origin(criterion(alta,opera_sistemas_de_negocio),clause(d_b3c666cd7367,2)).
sbm_dm_evidence(criterion(alta,opera_sistemas_de_negocio),clause(d_b3c666cd7367,2),"CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").
sbm_dm_mapping(criterion(alta,opera_sistemas_de_negocio),ativo_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(alta,opera_sistemas_de_negocio),capacidade_operacao,'Capability',contextual_role,operational_context,107).
sbm_dm_mapping(criterion(alta,opera_sistemas_de_negocio),acao_prestacao,'Action',conditional_specialization,action_context,104).
sbm_rationale(criterion(alta,opera_sistemas_de_negocio),"Operação de sistemas de negócio é contexto de ação e capacidade operacional; não equivale a evento de ameaça.").
sbm_rule(criterion(alta,opera_producao),b13,same_clause([atom(operates_environment),atom(operates_production_environment)])).
sbm_dm_expression(criterion(alta,opera_producao),criterio_opera_producao,operation(producao)).
sbm_dm_condition(criterion(alta,opera_producao),"Opera produção").
sbm_dm_origin(criterion(alta,opera_producao),clause(d_b3c666cd7367,3)).
sbm_dm_evidence(criterion(alta,opera_producao),clause(d_b3c666cd7367,3),"CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").
sbm_dm_mapping(criterion(alta,opera_producao),infraestrutura_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(alta,opera_producao),capacidade_operacao,'Capability',contextual_role,operational_context,107).
sbm_dm_mapping(criterion(alta,opera_producao),acao_prestacao,'Action',conditional_specialization,action_context,104).
sbm_rationale(criterion(alta,opera_producao),"Operação de produção contextualiza capacidade e ação no ambiente de TI, sem inferir ameaça ou perda.").
sbm_rule(criterion(alta,pode_receber_acessos_elevados),b14,same_clause([atom(possible_access_grant),atom(elevated_access_grant)])).
sbm_dm_expression(criterion(alta,pode_receber_acessos_elevados),criterio_pode_receber_acessos_elevados,possible(receives_elevated_access(prestador_servico))).
sbm_dm_condition(criterion(alta,pode_receber_acessos_elevados),"Pode receber acessos elevados").
sbm_dm_origin(criterion(alta,pode_receber_acessos_elevados),clause(d_b3c666cd7367,4)).
sbm_dm_evidence(criterion(alta,pode_receber_acessos_elevados),clause(d_b3c666cd7367,4),"CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").
sbm_dm_mapping(criterion(alta,pode_receber_acessos_elevados),prestador_servico,'Agent',contextual_role,agent_under_assessment,105).
sbm_dm_mapping(criterion(alta,pode_receber_acessos_elevados),capacidade_acesso,'Capability',contextual_role,possible_elevated_access,107).
sbm_rationale(criterion(alta,pode_receber_acessos_elevados),"A modalidade pode é preservada; não implica concessão efetiva de acesso nem ThreatCapability.").
sbm_rule(criterion(alta,pode_interromper_servicos_criticos),b15,same_clause([atom(possible_service_interruption),atom(possible_critical_service_interruption)])).
sbm_dm_expression(criterion(alta,pode_interromper_servicos_criticos),criterio_pode_interromper_servicos_criticos,possible(interruption(critical_services))).
sbm_dm_condition(criterion(alta,pode_interromper_servicos_criticos),"Pode interromper serviços críticos").
sbm_dm_origin(criterion(alta,pode_interromper_servicos_criticos),clause(d_b3c666cd7367,5)).
sbm_dm_evidence(criterion(alta,pode_interromper_servicos_criticos),clause(d_b3c666cd7367,5),"CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").
sbm_dm_mapping(criterion(alta,pode_interromper_servicos_criticos),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_subject,140).
sbm_dm_mapping(criterion(alta,pode_interromper_servicos_criticos),evento_interrupcao,'LossEvent',conditional_specialization,potential_loss_event,122).
sbm_rationale(criterion(alta,pode_interromper_servicos_criticos),"Interrupção potencial de serviços críticos é contextualizada como possível LossEvent quando prejudicial, não como perda ocorrida.").
sbm_rule(criterion(critica,hospeda_sistemas_dados),b16,any([atom(hosts_company_data),atom(hosts_company_systems)])).
sbm_dm_expression(criterion(critica,hospeda_sistemas_dados),criterio_hospeda_sistemas_dados,hosting(scope(sistemas_dados))).
sbm_dm_condition(criterion(critica,hospeda_sistemas_dados),"Sim").
sbm_dm_origin(criterion(critica,hospeda_sistemas_dados),level(t_040c9c3750ee,lvl_hospeda_sistemas_dados,1)).
sbm_dm_evidence(criterion(critica,hospeda_sistemas_dados),level(t_040c9c3750ee,lvl_hospeda_sistemas_dados,1),"Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").
sbm_dm_mapping(criterion(critica,hospeda_sistemas_dados),capacidade_operacao,'Capability',contextual_role,operational_context,107).
sbm_dm_mapping(criterion(critica,hospeda_sistemas_dados),ativo_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(critica,hospeda_sistemas_dados),ativo_informacao,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_rationale(criterion(critica,hospeda_sistemas_dados),"Hospedagem de sistemas/dados é contexto operacional de objetos em risco, sem definir combinação adicional dos itens da fonte.").
sbm_rule(criterion(critica,opera_identidade_redes_seguranca),b17,any([atom(operates_identity),atom(operates_networks),atom(operates_security)])).
sbm_dm_expression(criterion(critica,opera_identidade_redes_seguranca),criterio_opera_identidade_redes_seguranca,operation(one_of([identidade,redes,seguranca]))).
sbm_dm_condition(criterion(critica,opera_identidade_redes_seguranca),"Sim").
sbm_dm_origin(criterion(critica,opera_identidade_redes_seguranca),level(t_040c9c3750ee,lvl_opera_identidade,2)).
sbm_dm_evidence(criterion(critica,opera_identidade_redes_seguranca),level(t_040c9c3750ee,lvl_opera_identidade,2),"Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").
sbm_dm_mapping(criterion(critica,opera_identidade_redes_seguranca),capacidade_operacao,'Capability',contextual_role,operational_context,107).
sbm_dm_mapping(criterion(critica,opera_identidade_redes_seguranca),ativo_ti,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(critica,opera_identidade_redes_seguranca),acao_prestacao,'Action',conditional_specialization,action_context,104).
sbm_rationale(criterion(critica,opera_identidade_redes_seguranca),"A operação de identidade, redes ou segurança contextualiza ações e capacidades; não define o prestador como ameaça.").
sbm_rule(criterion(critica,detem_chaves_logs_backups),b18,pending([atom(custody_keys),atom(custody_logs),atom(custody_backups)])).
sbm_dm_expression(criterion(critica,detem_chaves_logs_backups),criterio_detem_chaves_logs_backups,holds(scope(chaves_logs_backups))).
sbm_dm_condition(criterion(critica,detem_chaves_logs_backups),"Sim").
sbm_dm_origin(criterion(critica,detem_chaves_logs_backups),level(t_040c9c3750ee,lvl_detem_chaves,3)).
sbm_dm_evidence(criterion(critica,detem_chaves_logs_backups),level(t_040c9c3750ee,lvl_detem_chaves,3),"Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").
sbm_dm_mapping(criterion(critica,detem_chaves_logs_backups),ativo_informacao,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_dm_mapping(criterion(critica,detem_chaves_logs_backups),prestador_servico,'Agent',contextual_role,agent_under_assessment,105).
sbm_dm_mapping(criterion(critica,detem_chaves_logs_backups),capacidade_acesso,'Capability',contextual_role,possible_access_context,107).
sbm_rationale(criterion(critica,detem_chaves_logs_backups),"Posse ou custódia de chaves, logs e backups contextualiza ativos e possibilidade de acesso, mas não implica uso efetivo ou conta privilegiada.").
sbm_rule(criterion(critica,processa_dados_sensiveis_em_escala),b19,same_clause([atom(processes_data),atom(sensitive_processed_data),atom(large_scale_processing)])).
sbm_dm_expression(criterion(critica,processa_dados_sensiveis_em_escala),criterio_processa_dados_sensiveis_em_escala,processing(dados_sensiveis,em_escala)).
sbm_dm_condition(criterion(critica,processa_dados_sensiveis_em_escala),"Sim").
sbm_dm_origin(criterion(critica,processa_dados_sensiveis_em_escala),level(t_040c9c3750ee,lvl_processa_dados_sensiveis,4)).
sbm_dm_evidence(criterion(critica,processa_dados_sensiveis_em_escala),level(t_040c9c3750ee,lvl_processa_dados_sensiveis,4),"Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").
sbm_dm_mapping(criterion(critica,processa_dados_sensiveis_em_escala),acao_prestacao,'Action',conditional_specialization,action_context,104).
sbm_dm_mapping(criterion(critica,processa_dados_sensiveis_em_escala),dados_sensiveis,'ObjectAtRisk',contextual_role,object_under_assessment,128).
sbm_rationale(criterion(critica,processa_dados_sensiveis_em_escala),"Processamento de dados sensíveis em escala preserva a qualificação textual sem criar limiar quantitativo.").
sbm_rule(criterion(critica,impacto_sistemico),b20,atom(systemic_impact)).
sbm_dm_expression(criterion(critica,impacto_sistemico),criterio_impacto_sistemico,impact_scope(sistemico)).
sbm_dm_condition(criterion(critica,impacto_sistemico),"Sim").
sbm_dm_origin(criterion(critica,impacto_sistemico),level(t_040c9c3750ee,lvl_impacto_sistemico,5)).
sbm_dm_evidence(criterion(critica,impacto_sistemico),level(t_040c9c3750ee,lvl_impacto_sistemico,5),"Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").
sbm_dm_mapping(criterion(critica,impacto_sistemico),evento_impacto,'ImpactEvent',contextual_role,impact_scope_under_assessment,117).
sbm_dm_mapping(criterion(critica,impacto_sistemico),resultado_impacto,'ImpactfulOutcome',contextual_role,outcome_scope_under_assessment,118).
sbm_dm_mapping(criterion(critica,impacto_sistemico),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_subject,140).
sbm_rationale(criterion(critica,impacto_sistemico),"Impacto sistêmico é descrição da abrangência do impacto. Evento e resultado são distintos na COVeR; perda efetiva não é pressuposta.").
sbm_rule(matrix(hospeda_dados_ou_sistemas,critica),m01,any([atom(hosts_company_data),atom(hosts_company_systems)])).
sbm_dm_expression(matrix(hospeda_dados_ou_sistemas,critica),matriz_hospeda_dados_ou_sistemas,or(hospeda(prestador_servico,dados),hospeda(prestador_servico,sistemas))).
sbm_dm_origin(matrix(hospeda_dados_ou_sistemas,critica),clause(d_c0ce96e1f03e,1)).
sbm_dm_evidence(matrix(hospeda_dados_ou_sistemas,critica),clause(d_c0ce96e1f03e,1),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(hospeda_dados_ou_sistemas,critica),clause(d_8d7009fa63c2,1)).
sbm_dm_evidence(matrix(hospeda_dados_ou_sistemas,critica),clause(d_8d7009fa63c2,1),"Hospeda dados ou sistemas da empresa? CRÍTICO", "chunk:2").
sbm_dm_mapping(matrix(hospeda_dados_ou_sistemas,critica),capacidade_operacao,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(matrix(hospeda_dados_ou_sistemas,critica),ativo_informacao,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(matrix(hospeda_dados_ou_sistemas,critica),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rationale(matrix(hospeda_dados_ou_sistemas,critica),"Hospedagem dá contexto a objetos em risco, não presume vulnerabilidade.").
sbm_rule(matrix(opera_identidade_redes_seguranca,critica),m02,any([atom(operates_identity),atom(operates_networks),atom(operates_security)])).
sbm_dm_expression(matrix(opera_identidade_redes_seguranca,critica),matriz_opera_identidade_redes_seguranca,or(opera(prestador_servico,identidade),opera(prestador_servico,redes),opera(prestador_servico,seguranca))).
sbm_dm_origin(matrix(opera_identidade_redes_seguranca,critica),clause(d_c0ce96e1f03e,2)).
sbm_dm_evidence(matrix(opera_identidade_redes_seguranca,critica),clause(d_c0ce96e1f03e,2),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(opera_identidade_redes_seguranca,critica),clause(d_fcaf74b83512,1)).
sbm_dm_evidence(matrix(opera_identidade_redes_seguranca,critica),clause(d_fcaf74b83512,1),"Opera identidade, redes, segurança? CRÍTICO", "chunk:2").
sbm_dm_mapping(matrix(opera_identidade_redes_seguranca,critica),capacidade_operacao,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(matrix(opera_identidade_redes_seguranca,critica),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(matrix(opera_identidade_redes_seguranca,critica),objetivo_protecao,'Intention',conceptual_scope,contextual_perspective,119).
sbm_rationale(matrix(opera_identidade_redes_seguranca,critica),"Operação de recursos críticos, não ataque.").
sbm_rule(matrix(processa_dados_pessoais_sigilosos,alta),m03,any([atom(processes_personal_data),atom(processes_confidential_data)])).
sbm_dm_expression(matrix(processa_dados_pessoais_sigilosos,alta),matriz_processa_dados_pessoais_sigilosos,or(processa(prestador_servico,dados_pessoais),processa(prestador_servico,dados_sigilosos))).
sbm_dm_origin(matrix(processa_dados_pessoais_sigilosos,alta),clause(d_c0ce96e1f03e,3)).
sbm_dm_evidence(matrix(processa_dados_pessoais_sigilosos,alta),clause(d_c0ce96e1f03e,3),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(processa_dados_pessoais_sigilosos,alta),clause(d_76337ca1e176,1)).
sbm_dm_evidence(matrix(processa_dados_pessoais_sigilosos,alta),clause(d_76337ca1e176,1),"Processa dados pessoais/sigilosos? ALTO", "chunk:2").
sbm_dm_mapping(matrix(processa_dados_pessoais_sigilosos,alta),acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).
sbm_dm_mapping(matrix(processa_dados_pessoais_sigilosos,alta),ativo_informacao,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(matrix(processa_dados_pessoais_sigilosos,alta),dados_sensiveis,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rationale(matrix(processa_dados_pessoais_sigilosos,alta),"Tratamento de informação, não violação.").
sbm_rule(matrix(acesso_privilegiado,alta),m04,atom(privileged_access)).
sbm_dm_expression(matrix(acesso_privilegiado,alta),matriz_acesso_privilegiado,acesso_privilegiado(prestador_servico)).
sbm_dm_origin(matrix(acesso_privilegiado,alta),clause(d_c0ce96e1f03e,4)).
sbm_dm_evidence(matrix(acesso_privilegiado,alta),clause(d_c0ce96e1f03e,4),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(acesso_privilegiado,alta),clause(d_25173198ce02,1)).
sbm_dm_evidence(matrix(acesso_privilegiado,alta),clause(d_25173198ce02,1),"Tem acesso privilegiado? ALTO", "chunk:2").
sbm_dm_mapping(matrix(acesso_privilegiado,alta),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(matrix(acesso_privilegiado,alta),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_rationale(matrix(acesso_privilegiado,alta),"Privilégio é capacidade contextual, não capacidade de ameaça automaticamente.").
sbm_rule(matrix(pode_parar_servico_essencial,alta),m05,same_clause([atom(possible_service_interruption),atom(possible_essential_service_interruption)])).
sbm_dm_expression(matrix(pode_parar_servico_essencial,alta),matriz_pode_parar_servico_essencial,possivel(interrompe(prestador_servico,servico_essencial))).
sbm_dm_origin(matrix(pode_parar_servico_essencial,alta),clause(d_c0ce96e1f03e,5)).
sbm_dm_evidence(matrix(pode_parar_servico_essencial,alta),clause(d_c0ce96e1f03e,5),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(pode_parar_servico_essencial,alta),clause(d_ebb158a1cf34,1)).
sbm_dm_evidence(matrix(pode_parar_servico_essencial,alta),clause(d_ebb158a1cf34,1),"Pode parar serviço essencial? ALTO", "chunk:2").
sbm_dm_mapping(matrix(pode_parar_servico_essencial,alta),capacidade_operacao,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(matrix(pode_parar_servico_essencial,alta),evento_interrupcao,'LossEvent',conditional_specialization,contextual_perspective,122).
sbm_dm_mapping(matrix(pode_parar_servico_essencial,alta),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_perspective,140).
sbm_rationale(matrix(pode_parar_servico_essencial,alta),"Modalidade de possibilidade preservada; não afirma interrupção.").
sbm_rule(matrix(apenas_suporte_administrativo,baixa),m06,atom(exclusive_administrative_support)).
sbm_dm_expression(matrix(apenas_suporte_administrativo,baixa),matriz_apenas_suporte_administrativo,somente(suporte_administrativo(prestador_servico))).
sbm_dm_origin(matrix(apenas_suporte_administrativo,baixa),clause(d_c0ce96e1f03e,6)).
sbm_dm_evidence(matrix(apenas_suporte_administrativo,baixa),clause(d_c0ce96e1f03e,6),"Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").
sbm_dm_origin(matrix(apenas_suporte_administrativo,baixa),clause(d_718c1a0cb278,1)).
sbm_dm_evidence(matrix(apenas_suporte_administrativo,baixa),clause(d_718c1a0cb278,1),"Apenas suporte administrativo? BAIXO", "chunk:2").
sbm_dm_mapping(matrix(apenas_suporte_administrativo,baixa),acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).
sbm_dm_mapping(matrix(apenas_suporte_administrativo,baixa),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_rationale(matrix(apenas_suporte_administrativo,baixa),"Restrição de escopo; não demonstra inexistência de risco.").
sbm_rule(relevance,r01,any([atom(manipulates_sensitive_data),atom(supports_main_system)])).
sbm_dm_expression(relevance,servico_relevante,or(manipula(servico,dados_sensiveis),suporta(servico,sistema_principal))).
sbm_dm_origin(relevance,element(k_621a69ca4472)).
sbm_dm_origin(relevance,clause(d_ceb39a3f800d,1)).
sbm_dm_evidence(relevance,clause(d_ceb39a3f800d,1),"O BNDES classifica como relevante todo serviço que manipula informação sensível ou que suporta seus sistemas principais - aqueles imprescindíveis para continuidade de processo crítico, ou seja, aquele definido como de recuperação urgente de acordo com a metodologia de gestão de continuidade de negócios.", "chunk:0").
sbm_dm_mapping(relevance,acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).
sbm_dm_mapping(relevance,dados_sensiveis,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(relevance,sistema_principal,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rationale(relevance,"Disjunção de relevância preservada; não se equipara a um nível de criticidade.").
% --- Signatures: exact whole-clause, explicit actor and scope; no arbitrary keywords. ---
% Historical thesis signature trace (comparison only). The DM2 questions have
% their own definitions; these correspondences do not assert equivalence, do not
% restore the old level rules, and do not transfer the 0.70 threshold.
sbm_historical_signature(crit_001,sig_001,question(acesso_dados_sensiveis)).
sbm_historical_signature(crit_002,sig_002,question(suporte_processo_sistema)).
sbm_historical_signature(crit_003,sig_003,question(alocacao_acesso)).
sbm_historical_signature(crit_003,sig_003,question(criticidade_ativo_acessado)).
sbm_historical_signature(crit_004,sig_004,question(acesso_administrativo)).
sbm_historical_signature(crit_005,sig_005,question(acesso_fisico)).
sbm_historical_signature(crit_005,sig_005,question(acesso_area_critica)).
sbm_historical_signature(crit_006,sig_006,question(pretensao_subcontratar)).
sbm_historical_signature(crit_007,sig_007,question(direito_auditoria)).
sbm_historical_signature(crit_008,sig_008,question(desativacao_exclusao)).
sbm_historical_signature(crit_009,sig_009,question(seguro_responsabilidade)).
sbm_historical_signature(crit_010,sig_010,question(compartilhamento_dados)).
sbm_historical_signature(crit_011,sig_011,question(subcontratacao_transferencia)).

% --- DM2 questionnaire projection (separate from the decision matrix) ---
sbm_rule(question(acesso_dados_sensiveis),q01,atom(access_sensitive_data)).
sbm_dm_expression(question(acesso_dados_sensiveis),acesso_dados_sensiveis,acesso(prestador_servico,dados_sensiveis)).
sbm_dm_origin(question(acesso_dados_sensiveis),element(qf_80bb7a4c46ad)).
sbm_dm_evidence(question(acesso_dados_sensiveis),element(qf_80bb7a4c46ad),"1. O prestador de serviço terá acesso a informações sensíveis (dados pessoais, informações sigilosas)?", "chunk:2").
sbm_dm_evidence(question(acesso_dados_sensiveis),element(qf_80bb7a4c46ad),"1. O prestador de serviço terá acesso a informações sensíveis (dados pessoais, informações sigilosas)?", "chunk_2").
sbm_rationale(question(acesso_dados_sensiveis),"Acesso potencial e objeto da exposição; não afirma incidente.").
sbm_dm_mapping(question(acesso_dados_sensiveis),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(acesso_dados_sensiveis),dados_sensiveis,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(acesso_dados_sensiveis),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_rule(question(suporte_processo_sistema),q02,any([atom(supports_critical_process),atom(access_main_system)])).
sbm_dm_expression(question(suporte_processo_sistema),suporte_processo_sistema,or(suporta(servico,processo_critico),acesso(servico,sistema_principal))).
sbm_dm_origin(question(suporte_processo_sistema),element(qf_ce12a3404c43)).
sbm_dm_evidence(question(suporte_processo_sistema),element(qf_ce12a3404c43),"2. O serviço a ser prestado suporta algum processo crítico do Banco ou envolve acesso a sistemas principais de TI?", "chunk:2").
sbm_dm_evidence(question(suporte_processo_sistema),element(qf_ce12a3404c43),"2. O serviço a ser prestado suporta algum processo crítico do Banco ou envolve acesso a sistemas principais de TI?", "chunk_2").
sbm_rationale(question(suporte_processo_sistema),"Preserva a alternativa suporte a processo ou acesso a sistema.").
sbm_dm_mapping(question(suporte_processo_sistema),acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).
sbm_dm_mapping(question(suporte_processo_sistema),sistema_principal,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(suporte_processo_sistema),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(question(suporte_processo_sistema),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_perspective,140).
sbm_rule(question(alocacao_acesso),q03,same_clause([atom(staff_allocated_at_bank),atom(staff_access_it_asset)])).
sbm_dm_expression(question(alocacao_acesso),alocacao_acesso,and(alocacao(colaborador,bndes),acesso(colaborador,ativo_ti))).
sbm_dm_origin(question(alocacao_acesso),element(qf_f76bbe3e8446)).
sbm_dm_evidence(question(alocacao_acesso),element(qf_f76bbe3e8446),"3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk:2").
sbm_dm_evidence(question(alocacao_acesso),element(qf_f76bbe3e8446),"3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk_2").
sbm_rationale(question(alocacao_acesso),"Distingue alocação do acesso; não presume ameaça.").
sbm_dm_mapping(question(alocacao_acesso),colaborador,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(alocacao_acesso),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(alocacao_acesso),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_rule(question(criticidade_ativo_acessado),q04,atom(accessed_asset_critical)).
sbm_dm_expression(question(criticidade_ativo_acessado),criticidade_ativo_acessado,critico_para_seguranca(ativo_ti)).
sbm_dm_origin(question(criticidade_ativo_acessado),element(qf_f76bbe3e8446)).
sbm_dm_evidence(question(criticidade_ativo_acessado),element(qf_f76bbe3e8446),"3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk:2").
sbm_dm_evidence(question(criticidade_ativo_acessado),element(qf_f76bbe3e8446),"3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk_2").
sbm_rationale(question(criticidade_ativo_acessado),"Segunda pergunta do frame; criticidade de ativo não é criticidade do prestador.").
sbm_dm_mapping(question(criticidade_ativo_acessado),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(criticidade_ativo_acessado),objetivo_protecao,'Intention',conceptual_scope,contextual_perspective,119).
sbm_rule(question(acesso_administrativo),q05,atom(administrative_access)).
sbm_dm_expression(question(acesso_administrativo),acesso_administrativo,acesso_administrativo(prestador_servico,ativo_ti)).
sbm_dm_origin(question(acesso_administrativo),element(qf_28fd52a53ee1)).
sbm_dm_evidence(question(acesso_administrativo),element(qf_28fd52a53ee1),"4. A contratação envolve acesso administrativo a recursos de TI do Banco?", "chunk:2").
sbm_dm_evidence(question(acesso_administrativo),element(qf_28fd52a53ee1),"4. A contratação envolve acesso administrativo a recursos de TI do Banco?", "chunk_2").
sbm_rationale(question(acesso_administrativo),"Capacidade de acesso, não ataque.").
sbm_dm_mapping(question(acesso_administrativo),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(acesso_administrativo),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_dm_mapping(question(acesso_administrativo),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rule(question(acesso_fisico),q06,atom(physical_access_facilities)).
sbm_dm_expression(question(acesso_fisico),acesso_fisico,acesso_fisico(colaborador,instalacoes_bndes)).
sbm_dm_origin(question(acesso_fisico),element(qf_3c57c4e46a0a)).
sbm_dm_evidence(question(acesso_fisico),element(qf_3c57c4e46a0a),"5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk:2").
sbm_dm_evidence(question(acesso_fisico),element(qf_3c57c4e46a0a),"5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk_2").
sbm_rationale(question(acesso_fisico),"Acesso físico perguntado, distinto de exploração.").
sbm_dm_mapping(question(acesso_fisico),colaborador,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(acesso_fisico),infraestrutura_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(acesso_fisico),capacidade_acesso,'Capability',contextual_role,contextual_perspective,107).
sbm_rule(question(acesso_area_critica),q07,atom(physical_access_critical_area)).
sbm_dm_expression(question(acesso_area_critica),acesso_area_critica,acesso_fisico(colaborador,area_com_ativo_ti_critico)).
sbm_dm_origin(question(acesso_area_critica),element(qf_3c57c4e46a0a)).
sbm_dm_evidence(question(acesso_area_critica),element(qf_3c57c4e46a0a),"5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk:2").
sbm_dm_evidence(question(acesso_area_critica),element(qf_3c57c4e46a0a),"5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk_2").
sbm_rationale(question(acesso_area_critica),"Segunda pergunta: área com ativo crítico.").
sbm_dm_mapping(question(acesso_area_critica),colaborador,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(acesso_area_critica),infraestrutura_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(acesso_area_critica),ativo_ti,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rule(question(pretensao_subcontratar),q08,atom(intends_subcontracting)).
sbm_dm_expression(question(pretensao_subcontratar),pretensao_subcontratar,intencao(prestador_servico,subcontratar(servico))).
sbm_dm_origin(question(pretensao_subcontratar),element(qf_0427e2e0197f)).
sbm_dm_evidence(question(pretensao_subcontratar),element(qf_0427e2e0197f),"6. O prestador de serviço pretende subcontratar os serviços?", "chunk:2").
sbm_dm_evidence(question(pretensao_subcontratar),element(qf_0427e2e0197f),"6. O prestador de serviço pretende subcontratar os serviços?", "chunk_2").
sbm_rationale(question(pretensao_subcontratar),"Distingue intenção e execução.").
sbm_dm_mapping(question(pretensao_subcontratar),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(pretensao_subcontratar),intencao_subcontratar,'Intention',conditional_specialization,contextual_perspective,119).
sbm_dm_mapping(question(pretensao_subcontratar),subcontratado,'Agent',contextual_role,contextual_perspective,105).
sbm_rule(question(direito_auditoria),q09,atom(bank_audit_right)).
sbm_dm_expression(question(direito_auditoria),direito_auditoria,previsao_contratual(direito_auditoria(bndes))).
sbm_dm_origin(question(direito_auditoria),element(qf_ad95c5a983a0)).
sbm_dm_evidence(question(direito_auditoria),element(qf_ad95c5a983a0),"7. Haverá previsão contratual de direito de auditoria por parte do Banco?", "chunk:2").
sbm_dm_evidence(question(direito_auditoria),element(qf_ad95c5a983a0),"7. Haverá previsão contratual de direito de auditoria por parte do Banco?", "chunk_2").
sbm_rationale(question(direito_auditoria),"Direito contratual permanece termo local; não é RiskAssessment nem auditoria realizada.").
sbm_dm_mapping(question(direito_auditoria),bndes_avaliador,'RiskAssessor',contextual_role,contextual_perspective,136).
sbm_rule(question(desativacao_exclusao),q10,same_clause([atom(formal_offboarding),atom(guaranteed_secure_deletion)])).
sbm_dm_expression(question(desativacao_exclusao),desativacao_exclusao,processo_formal(and(desativacao(prestador_servico),garantia(exclusao_segura(dados))))).
sbm_dm_origin(question(desativacao_exclusao),element(qf_90dcbea1cdcd)).
sbm_dm_evidence(question(desativacao_exclusao),element(qf_90dcbea1cdcd),"8. Há algum processo formalmente estabelecido para desativação do prestador de serviço e de garantia de exclusão segura de dados?", "chunk:2").
sbm_dm_evidence(question(desativacao_exclusao),element(qf_90dcbea1cdcd),"8. Há algum processo formalmente estabelecido para desativação do prestador de serviço e de garantia de exclusão segura de dados?", "chunk_2").
sbm_rationale(question(desativacao_exclusao),"Processo e garantia de exclusão segura; não afirmar execução nem redução de risco.").
sbm_dm_mapping(question(desativacao_exclusao),acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).
sbm_dm_mapping(question(desativacao_exclusao),ativo_informacao,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(desativacao_exclusao),objetivo_protecao,'Intention',conceptual_scope,contextual_perspective,119).
sbm_rule(question(seguro_responsabilidade),q11,atom(civil_liability_insurance)).
sbm_dm_expression(question(seguro_responsabilidade),seguro_responsabilidade,previsao_contratual(seguro_responsabilidade_civil(prestador_servico))).
sbm_dm_origin(question(seguro_responsabilidade),element(qf_69bda7c1b507)).
sbm_dm_evidence(question(seguro_responsabilidade),element(qf_69bda7c1b507),"9. Haverá previsão de apólice de seguro de responsabilidade civil pelo prestador de serviço para mitigação de riscos para o Banco?", "chunk:2").
sbm_dm_evidence(question(seguro_responsabilidade),element(qf_69bda7c1b507),"9. Haverá previsão de apólice de seguro de responsabilidade civil pelo prestador de serviço para mitigação de riscos para o Banco?", "chunk_2").
sbm_rationale(question(seguro_responsabilidade),"Seguro é instrumento contratual local; não elimina ameaça nem equivale a Risk.").
sbm_dm_mapping(question(seguro_responsabilidade),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(seguro_responsabilidade),bndes_sujeito_risco,'RiskSubject',contextual_role,contextual_perspective,140).
sbm_rule(question(compartilhamento_dados),q12,atom(bank_shares_personal_data_with_provider)).
sbm_dm_expression(question(compartilhamento_dados),compartilhamento_dados,compartilhamento(dados_pessoais,contratante,prestador_servico)).
sbm_dm_origin(question(compartilhamento_dados),element(qf_d53afaf9ea29)).
sbm_dm_evidence(question(compartilhamento_dados),element(qf_d53afaf9ea29),"1. Haverá compartilhamento de dados pessoais da contratante com o prestador de serviço?", "chunk:2").
sbm_dm_evidence(question(compartilhamento_dados),element(qf_d53afaf9ea29),"1. Haverá compartilhamento de dados pessoais da contratante com o prestador de serviço?", "chunk_2").
sbm_rationale(question(compartilhamento_dados),"Compartilhamento perguntado; não é vazamento.").
sbm_dm_mapping(question(compartilhamento_dados),prestador_servico,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(compartilhamento_dados),ativo_informacao,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_rule(question(subcontratacao_transferencia),q13,same_clause([atom(subcontracted_services),atom(personal_data_transfer_to_subcontractor)])).
sbm_dm_expression(question(subcontratacao_transferencia),subcontratacao_transferencia,and(subcontratacao(servico),transferencia(dados_pessoais,terceiro,subcontratado))).
sbm_dm_origin(question(subcontratacao_transferencia),element(qf_f4196e8230c0)).
sbm_dm_evidence(question(subcontratacao_transferencia),element(qf_f4196e8230c0),"2. Haverá subcontratação que envolva a transferência de dados pessoais do terceiro para o subcontratado?", "chunk:2").
sbm_dm_evidence(question(subcontratacao_transferencia),element(qf_f4196e8230c0),"2. Haverá subcontratação que envolva a transferência de dados pessoais do terceiro para o subcontratado?", "chunk_2").
sbm_rationale(question(subcontratacao_transferencia),"Distingue transferência autorizada e evento de perda.").
sbm_dm_mapping(question(subcontratacao_transferencia),subcontratado,'Agent',contextual_role,contextual_perspective,105).
sbm_dm_mapping(question(subcontratacao_transferencia),ativo_informacao,'ObjectAtRisk',contextual_role,contextual_perspective,128).
sbm_dm_mapping(question(subcontratacao_transferencia),acao_prestacao,'Action',conditional_specialization,contextual_perspective,104).

sbm_signature(s001,clause_assertion,"O contratado trata exclusivamente dados públicos ou administrativos no âmbito deste contrato.",[pos(exclusive_public_admin_data)]).
sbm_signature(s002,clause_assertion,"O contratado trata dados não públicos e não administrativos no âmbito deste contrato.",[neg(exclusive_public_admin_data)]).
sbm_signature(s003,clause_assertion,"O contratado não tem acesso a sistemas do BNDES no âmbito deste contrato.",[pos(no_system_access)]).
sbm_signature(s004,clause_assertion,"O contratado tem acesso a sistemas do BNDES no âmbito deste contrato.",[neg(no_system_access)]).
sbm_signature(s005,clause_assertion,"O contratado tem acesso aos sistemas do BNDES exclusivamente para leitura.",[pos(read_only_system_access),neg(no_system_access)]).
sbm_signature(s006,clause_assertion,"O contratado tem acesso de escrita aos sistemas do BNDES no âmbito deste contrato.",[neg(read_only_system_access),neg(no_system_access)]).
sbm_signature(s007,clause_assertion,"O contratado hospeda infraestrutura de TI do BNDES no âmbito deste contrato.",[pos(hosts_infrastructure)]).
sbm_signature(s008,clause_assertion,"O contratado não hospeda infraestrutura de TI do BNDES no âmbito deste contrato.",[neg(hosts_infrastructure)]).
sbm_signature(s009,clause_assertion,"O contratado opera infraestrutura de TI do BNDES no âmbito deste contrato.",[pos(operates_infrastructure)]).
sbm_signature(s010,clause_assertion,"O contratado não opera infraestrutura de TI do BNDES no âmbito deste contrato.",[neg(operates_infrastructure)]).
sbm_signature(s011,clause_assertion,"O contratado recebe contas privilegiadas no âmbito deste contrato.",[pos(receives_privileged_accounts)]).
sbm_signature(s012,clause_assertion,"O contratado não recebe contas privilegiadas no âmbito deste contrato.",[neg(receives_privileged_accounts)]).
sbm_signature(s013,clause_assertion,"O serviço contratado afeta serviços essenciais do BNDES.",[pos(affects_essential_services)]).
sbm_signature(s014,clause_assertion,"O serviço contratado não afeta serviços essenciais do BNDES.",[neg(affects_essential_services)]).
sbm_signature(s015,clause_assertion,"O contratado trata dados internos do BNDES no âmbito deste contrato.",[pos(internal_data)]).
sbm_signature(s016,clause_assertion,"O contratado não trata dados internos do BNDES no âmbito deste contrato.",[neg(internal_data)]).
sbm_signature(s017,clause_assertion,"O contratado trata exclusivamente dados internos não sensíveis do BNDES no âmbito deste contrato.",[pos(internal_data),neg(sensitive_data)]).
sbm_signature(s018,clause_assertion,"O contratado trata dados sensíveis do BNDES no âmbito deste contrato.",[pos(sensitive_data)]).
sbm_signature(s019,clause_assertion,"O contratado não trata dados sensíveis do BNDES no âmbito deste contrato.",[neg(sensitive_data)]).
sbm_signature(s020,clause_assertion,"O contratado tem acesso operacional aos sistemas do BNDES no âmbito deste contrato.",[pos(operational_access)]).
sbm_signature(s021,clause_assertion,"O contratado não tem acesso operacional aos sistemas do BNDES no âmbito deste contrato.",[neg(operational_access)]).
sbm_signature(s022,clause_assertion,"O contratado tem acesso operacional restrito aos sistemas do BNDES no âmbito deste contrato.",[pos(operational_access),pos(restricted_operational_access)]).
sbm_signature(s023,clause_assertion,"O contratado tem acesso operacional irrestrito aos sistemas do BNDES no âmbito deste contrato.",[pos(operational_access),neg(restricted_operational_access)]).
sbm_signature(s024,clause_assertion,"O contratado hospeda o ambiente de produção do BNDES.",[pos(hosts_production)]).
sbm_signature(s025,clause_assertion,"O contratado não hospeda ambientes de produção do BNDES no âmbito deste contrato.",[neg(hosts_production)]).
sbm_signature(s026,clause_assertion,"O contratado tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato.",[pos(privileged_access)]).
sbm_signature(s027,clause_assertion,"O contratado não tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato.",[neg(privileged_access)]).
sbm_signature(s028,clause_assertion,"O contratado possui acesso privilegiado aos sistemas do BNDES no âmbito deste contrato.",[pos(privileged_access)]).
sbm_signature(s029,clause_assertion,"O impacto do serviço contratado é local.",[pos(local_impact)]).
sbm_signature(s030,clause_assertion,"O impacto do serviço contratado não é local.",[neg(local_impact)]).
sbm_signature(s031,clause_assertion,"O impacto do serviço contratado é reversível.",[pos(reversible_impact)]).
sbm_signature(s032,clause_assertion,"O impacto do serviço contratado é irreversível.",[neg(reversible_impact)]).
sbm_signature(s033,clause_assertion,"O impacto do serviço contratado é local e reversível.",[pos(local_impact),pos(reversible_impact)]).
sbm_signature(s034,clause_assertion,"O contratado processa dados pessoais do BNDES no âmbito deste contrato.",[pos(personal_data_scope),pos(processes_personal_data),pos(processes_data)]).
sbm_signature(s035,clause_assertion,"O contratado não processa dados pessoais do BNDES no âmbito deste contrato.",[neg(processes_personal_data)]).
sbm_signature(s036,clause_assertion,"O contratado trata dados financeiros do BNDES no âmbito deste contrato.",[pos(financial_data_scope)]).
sbm_signature(s037,clause_assertion,"O contratado não trata dados financeiros do BNDES no âmbito deste contrato.",[neg(financial_data_scope)]).
sbm_signature(s038,clause_assertion,"O contratado trata dados estratégicos do BNDES no âmbito deste contrato.",[pos(strategic_data_scope)]).
sbm_signature(s039,clause_assertion,"O contratado não trata dados estratégicos do BNDES no âmbito deste contrato.",[neg(strategic_data_scope)]).
sbm_signature(s040,clause_assertion,"O contratado opera o sistema objeto deste contrato.",[pos(operates_system)]).
sbm_signature(s041,clause_assertion,"O contratado não opera sistemas do BNDES no âmbito deste contrato.",[neg(operates_system)]).
sbm_signature(s042,clause_assertion,"O contratado opera sistemas de negócio do BNDES no âmbito deste contrato.",[pos(operates_system),pos(operates_business_system)]).
sbm_signature(s043,clause_assertion,"O contratado não opera sistemas de negócio do BNDES no âmbito deste contrato.",[neg(operates_business_system)]).
sbm_signature(s044,clause_assertion,"O contratado opera o ambiente de TI objeto deste contrato.",[pos(operates_environment)]).
sbm_signature(s045,clause_assertion,"O contratado não opera ambientes de TI do BNDES no âmbito deste contrato.",[neg(operates_environment)]).
sbm_signature(s046,clause_assertion,"O contratado opera o ambiente de produção do BNDES no âmbito deste contrato.",[pos(operates_environment),pos(operates_production_environment)]).
sbm_signature(s047,clause_assertion,"O contratado não opera ambientes de produção do BNDES no âmbito deste contrato.",[neg(operates_production_environment)]).
sbm_signature(s048,clause_assertion,"O contratado pode receber acesso aos sistemas do BNDES no âmbito deste contrato.",[pos(possible_access_grant)]).
sbm_signature(s049,clause_assertion,"O contratado não pode receber acesso aos sistemas do BNDES no âmbito deste contrato.",[neg(possible_access_grant)]).
sbm_signature(s050,clause_assertion,"O contratado pode receber acessos elevados aos sistemas do BNDES no âmbito deste contrato.",[pos(possible_access_grant),pos(elevated_access_grant)]).
sbm_signature(s051,clause_assertion,"O contratado não pode receber acessos elevados aos sistemas do BNDES no âmbito deste contrato.",[neg(elevated_access_grant)]).
sbm_signature(s052,clause_assertion,"A atuação do contratado pode interromper o serviço objeto deste contrato.",[pos(possible_service_interruption)]).
sbm_signature(s053,clause_assertion,"A atuação do contratado não pode interromper o serviço objeto deste contrato.",[neg(possible_service_interruption)]).
sbm_signature(s054,clause_assertion,"A atuação do contratado pode interromper serviços críticos do BNDES.",[pos(possible_service_interruption),pos(possible_critical_service_interruption)]).
sbm_signature(s055,clause_assertion,"A atuação do contratado não pode interromper serviços críticos do BNDES no âmbito deste contrato.",[neg(possible_critical_service_interruption)]).
sbm_signature(s056,clause_assertion,"O contratado hospeda dados do BNDES no âmbito deste contrato.",[pos(hosts_company_data)]).
sbm_signature(s057,clause_assertion,"O contratado não hospeda dados do BNDES no âmbito deste contrato.",[neg(hosts_company_data)]).
sbm_signature(s058,clause_assertion,"O contratado hospeda sistemas do BNDES no âmbito deste contrato.",[pos(hosts_company_systems)]).
sbm_signature(s059,clause_assertion,"O contratado não hospeda sistemas do BNDES no âmbito deste contrato.",[neg(hosts_company_systems)]).
sbm_signature(s060,clause_assertion,"O contratado hospeda dados e sistemas do BNDES no âmbito deste contrato.",[pos(hosts_company_data),pos(hosts_company_systems)]).
sbm_signature(s061,clause_assertion,"O contratado não hospeda dados nem sistemas do BNDES no âmbito deste contrato.",[neg(hosts_company_data),neg(hosts_company_systems)]).
sbm_signature(s062,clause_assertion,"O contratado opera sistemas de identidade do BNDES no âmbito deste contrato.",[pos(operates_identity)]).
sbm_signature(s063,clause_assertion,"O contratado não opera sistemas de identidade do BNDES no âmbito deste contrato.",[neg(operates_identity)]).
sbm_signature(s064,clause_assertion,"O contratado opera redes do BNDES no âmbito deste contrato.",[pos(operates_networks)]).
sbm_signature(s065,clause_assertion,"O contratado não opera redes do BNDES no âmbito deste contrato.",[neg(operates_networks)]).
sbm_signature(s066,clause_assertion,"O contratado opera sistemas de segurança do BNDES no âmbito deste contrato.",[pos(operates_security)]).
sbm_signature(s067,clause_assertion,"O contratado não opera sistemas de segurança do BNDES no âmbito deste contrato.",[neg(operates_security)]).
sbm_signature(s068,clause_assertion,"O contratado não opera sistemas de identidade, redes nem sistemas de segurança do BNDES no âmbito deste contrato.",[neg(operates_identity),neg(operates_networks),neg(operates_security)]).
sbm_signature(s069,clause_assertion,"O contratado detém chaves criptográficas do BNDES no âmbito deste contrato.",[pos(custody_keys)]).
sbm_signature(s070,clause_assertion,"O contratado não detém chaves criptográficas do BNDES no âmbito deste contrato.",[neg(custody_keys)]).
sbm_signature(s071,clause_assertion,"O contratado detém logs do BNDES no âmbito deste contrato.",[pos(custody_logs)]).
sbm_signature(s072,clause_assertion,"O contratado não detém logs do BNDES no âmbito deste contrato.",[neg(custody_logs)]).
sbm_signature(s073,clause_assertion,"O contratado detém backups do BNDES no âmbito deste contrato.",[pos(custody_backups)]).
sbm_signature(s074,clause_assertion,"O contratado não detém backups do BNDES no âmbito deste contrato.",[neg(custody_backups)]).
sbm_signature(s075,clause_assertion,"O contratado processa dados do BNDES no âmbito deste contrato.",[pos(processes_data)]).
sbm_signature(s076,clause_assertion,"O contratado não processa dados do BNDES no âmbito deste contrato.",[neg(processes_data)]).
sbm_signature(s077,clause_assertion,"O contratado processa dados sensíveis do BNDES no âmbito deste contrato.",[pos(processes_data),pos(sensitive_processed_data),pos(manipulates_sensitive_data)]).
sbm_signature(s078,clause_assertion,"O contratado não processa dados sensíveis do BNDES no âmbito deste contrato.",[neg(sensitive_processed_data)]).
sbm_signature(s079,clause_assertion,"O contratado processa dados do BNDES em larga escala no âmbito deste contrato.",[pos(processes_data),pos(large_scale_processing)]).
sbm_signature(s080,clause_assertion,"O contratado não processa dados em larga escala no âmbito deste contrato.",[neg(large_scale_processing)]).
sbm_signature(s081,clause_assertion,"O contratado processa dados sensíveis do BNDES em larga escala no âmbito deste contrato.",[pos(processes_data),pos(sensitive_processed_data),pos(large_scale_processing),pos(manipulates_sensitive_data)]).
sbm_signature(s082,clause_assertion,"O impacto do serviço contratado é sistêmico.",[pos(systemic_impact)]).
sbm_signature(s083,clause_assertion,"O impacto do serviço contratado não é sistêmico.",[neg(systemic_impact)]).
sbm_signature(s084,clause_assertion,"O impacto do serviço contratado é estritamente local.",[neg(systemic_impact)]).
sbm_signature(s085,clause_assertion,"O contratado processa dados sigilosos do BNDES no âmbito deste contrato.",[pos(processes_confidential_data),pos(processes_data)]).
sbm_signature(s086,clause_assertion,"O contratado não processa dados sigilosos do BNDES no âmbito deste contrato.",[neg(processes_confidential_data)]).
sbm_signature(s087,clause_assertion,"A atuação do contratado pode interromper serviços essenciais do BNDES.",[pos(possible_service_interruption),pos(possible_essential_service_interruption)]).
sbm_signature(s088,clause_assertion,"A atuação do contratado não pode interromper serviços essenciais do BNDES no âmbito deste contrato.",[neg(possible_essential_service_interruption)]).
sbm_signature(s089,clause_assertion,"O objeto deste contrato limita-se exclusivamente a suporte administrativo.",[pos(exclusive_administrative_support)]).
sbm_signature(s090,clause_assertion,"O objeto deste contrato inclui serviços além do suporte administrativo.",[neg(exclusive_administrative_support)]).
sbm_signature(s091,clause_assertion,"O contratado manipula informações sensíveis do BNDES no âmbito deste contrato.",[pos(manipulates_sensitive_data)]).
sbm_signature(s092,clause_assertion,"O contratado não manipula informações sensíveis do BNDES no âmbito deste contrato.",[neg(manipulates_sensitive_data)]).
sbm_signature(s093,clause_assertion,"O contratado suporta sistemas principais do BNDES no âmbito deste contrato.",[pos(supports_main_system)]).
sbm_signature(s094,clause_assertion,"O contratado não suporta sistemas principais do BNDES no âmbito deste contrato.",[neg(supports_main_system)]).
sbm_signature(s095,clause_assertion,"O contratado não trata dados pessoais do BNDES no âmbito deste contrato.",[neg(personal_data_scope)]).
% Normative signatures: exact explicit legal moment and action, corroborated by a
% complete clause. Establish service scope or specified authorization possibility,
% never occurrence of actions or actual technical capacity from permission.
sbm_signature(n01,normative(duty_to_act,host_company_data),"O contratado deverá hospedar dados do BNDES no âmbito deste contrato.",[pos(hosts_company_data)]).
sbm_signature(n02,normative(duty_to_act,host_company_systems),"O contratado deverá hospedar sistemas do BNDES no âmbito deste contrato.",[pos(hosts_company_systems)]).
sbm_signature(n03,normative(duty_to_act,operate_identity_systems),"O contratado deverá operar sistemas de identidade do BNDES no âmbito deste contrato.",[pos(operates_identity)]).
sbm_signature(n04,normative(duty_to_act,operate_networks),"O contratado deverá operar redes do BNDES no âmbito deste contrato.",[pos(operates_networks)]).
sbm_signature(n05,normative(duty_to_act,operate_security_systems),"O contratado deverá operar sistemas de segurança do BNDES no âmbito deste contrato.",[pos(operates_security)]).
sbm_signature(n06,normative(duty_to_act,operate_business_systems),"O contratado deverá operar sistemas de negócio do BNDES no âmbito deste contrato.",[pos(operates_system),pos(operates_business_system)]).
sbm_signature(n07,normative(duty_to_act,operate_production_environment),"O contratado deverá operar o ambiente de produção do BNDES no âmbito deste contrato.",[pos(operates_environment),pos(operates_production_environment)]).
sbm_signature(n08,normative(duty_to_act,host_production_environment),"O contratado deverá hospedar o ambiente de produção do BNDES no âmbito deste contrato.",[pos(hosts_production)]).
sbm_signature(n09,normative(duty_to_act,operate_infrastructure),"O contratado deverá operar infraestrutura de TI do BNDES no âmbito deste contrato.",[pos(operates_infrastructure)]).
sbm_signature(n10,normative(duty_to_act,host_infrastructure),"O contratado deverá hospedar infraestrutura de TI do BNDES no âmbito deste contrato.",[pos(hosts_infrastructure)]).
sbm_signature(n11,normative(duty_to_act,process_personal_data),"O contratado deverá processar dados pessoais do BNDES no âmbito deste contrato.",[pos(personal_data_scope),pos(processes_personal_data),pos(processes_data)]).
sbm_signature(n12,normative(duty_to_act,process_confidential_data),"O contratado deverá processar dados sigilosos do BNDES no âmbito deste contrato.",[pos(processes_confidential_data),pos(processes_data)]).
sbm_signature(n13,normative(duty_to_act,process_sensitive_data),"O contratado deverá processar dados sensíveis do BNDES no âmbito deste contrato.",[pos(processes_data),pos(sensitive_processed_data),pos(manipulates_sensitive_data)]).
sbm_signature(n14,normative(duty_to_act,process_sensitive_data_at_scale),"O contratado deverá processar dados sensíveis do BNDES em larga escala no âmbito deste contrato.",[pos(processes_data),pos(sensitive_processed_data),pos(large_scale_processing),pos(manipulates_sensitive_data)]).
sbm_signature(n15,normative(duty_to_act,support_main_systems),"O contratado deverá prestar suporte aos sistemas principais do BNDES no âmbito deste contrato.",[pos(supports_main_system)]).
sbm_signature(n16,normative(permission_to_act,receive_elevated_access),"O contratado poderá receber acessos elevados aos sistemas do BNDES no âmbito deste contrato.",[pos(possible_access_grant),pos(elevated_access_grant)]).
sbm_signature(n17,normative(duty_to_act,provide_administrative_support),"O contratado deverá prestar exclusivamente suporte administrativo no âmbito deste contrato.",[pos(exclusive_administrative_support)]).
% Contextual signatures reflect actual FKM action vocabulary. These are not truthmakers.
% --- Compositional signatures: Action type / target + bearer + modality + scope ---
% action_signature(ID,ScopePolicy,BearerRole,LegalMoment,Aliases,Effects,Rationale).
% Aliases are whole action identifiers or whole normalized action labels; no substring hit.
% object = affirmative object clause; contractual = explicit normative provision with
% no unresolved exception/conditional marker; permission = explicit possibility only.
% These are proposed bridge rules, not statements from COVeR or learned classifier weights.
sbm_action_signature(a01,object,provider,duty_to_act,[host_company_data,host_bndes_data,hospedar_dados_do_bndes],[pos(hosts_company_data)],"Hospedagem contratada de dados, não fornecimento de equipamentos.").
sbm_action_signature(a02,object,provider,duty_to_act,[host_company_systems,host_bndes_systems,hospedar_sistemas_do_bndes],[pos(hosts_company_systems)],"Hospedagem contratada de sistemas.").
sbm_action_signature(a03,object,provider,duty_to_act,[operate_identity_systems,operate_identity_management_systems,operar_sistemas_de_identidade],[pos(operates_identity)],"Operação explícita de identidade.").
sbm_action_signature(a04,object,provider,duty_to_act,[operate_networks,operate_bndes_networks,operar_redes],[pos(operates_networks)],"Operação explícita de redes.").
sbm_action_signature(a05,object,provider,duty_to_act,[operate_security_systems,operate_security_controls,operar_sistemas_de_seguranca],[pos(operates_security)],"Operação explícita de segurança.").
sbm_action_signature(a06,object,provider,duty_to_act,[operate_business_systems,operar_sistemas_de_negocio],[pos(operates_system),pos(operates_business_system)],"Operação explícita de sistemas de negócio.").
sbm_action_signature(a07,object,provider,duty_to_act,[operate_production_environment,operar_ambiente_de_producao],[pos(operates_environment),pos(operates_production_environment)],"Operação, não mero suporte, de produção.").
sbm_action_signature(a08,object,provider,duty_to_act,[host_production_environment,hospedar_ambiente_de_producao],[pos(hosts_production)],"Hospedagem de produção.").
sbm_action_signature(a09,object,provider,duty_to_act,[operate_infrastructure,operate_it_infrastructure,operar_infraestrutura_de_ti],[pos(operates_infrastructure)],"Operação de infraestrutura.").
sbm_action_signature(a10,object,provider,duty_to_act,[host_infrastructure,host_it_infrastructure,hospedar_infraestrutura_de_ti],[pos(hosts_infrastructure)],"Hospedagem de infraestrutura.").
sbm_action_signature(a11,object,provider,duty_to_act,[process_personal_data,treat_personal_data,processar_dados_pessoais,tratar_dados_pessoais],[pos(personal_data_scope),pos(processes_personal_data),pos(processes_data)],"Tratamento é objeto do serviço, não previsão genérica da LGPD.").
sbm_action_signature(a12,object,provider,duty_to_act,[process_confidential_data,process_classified_confidential_data,processar_dados_sigilosos],[pos(processes_confidential_data),pos(processes_data)],"Processamento contratual de dados sigilosos.").
sbm_action_signature(a13,object,provider,duty_to_act,[process_sensitive_data,processar_dados_sensiveis],[pos(processes_data),pos(sensitive_processed_data),pos(manipulates_sensitive_data),pos(sensitive_data)],"Sensibilidade explicitamente qualificada.").
sbm_action_signature(a14,object,provider,duty_to_act,[process_sensitive_data_at_scale,process_sensitive_data_on_large_scale,processar_dados_sensiveis_em_larga_escala],[pos(processes_data),pos(sensitive_processed_data),pos(manipulates_sensitive_data),pos(sensitive_data),pos(large_scale_processing)],"Escala explicitamente qualificada, sem estimativa numérica.").
sbm_action_signature(a15,object,provider,duty_to_act,[support_main_systems,support_main_it_systems,suportar_sistemas_principais],[pos(supports_main_system)],"Suporte principal explicitamente especificado.").
sbm_action_signature(a16,permission,provider,permission_to_act,[receive_elevated_access,receive_privileged_access,receber_acesso_elevado],[pos(possible_access_grant),pos(elevated_access_grant)],"Permissão expressa demonstra possibilidade jurídica, não acesso efetivo.").
sbm_action_signature(a17,object,provider,duty_to_act,[use_privileged_access,access_systems_as_administrator,usar_acesso_privilegiado],[pos(privileged_access),neg(no_system_access)],"Acesso privilegiado requerido pelo escopo.").
sbm_action_signature(a18,object,provider,duty_to_act,[receive_privileged_accounts,receber_contas_privilegiadas],[pos(receives_privileged_accounts),pos(possible_access_grant),pos(elevated_access_grant)],"Recebimento exigido não equivale a utilização efetiva.").
sbm_action_signature(a19,object,provider,duty_to_act,[access_systems_read_only,access_systems_exclusively_for_reading,acessar_sistemas_somente_leitura],[pos(read_only_system_access),neg(no_system_access)],"Restrição de leitura explícita.").
sbm_action_signature(a20,object,provider,duty_to_act,[access_systems_for_write,write_to_systems,acessar_sistemas_para_escrita],[neg(read_only_system_access),neg(no_system_access)],"Escrita incompatível com somente leitura.").
sbm_action_signature(a21,object,provider,duty_to_act,[access_operational_systems,acessar_sistemas_operacionais],[pos(operational_access),neg(no_system_access)],"Acesso operacional sem afirmar restrição.").
sbm_action_signature(a22,object,provider,duty_to_act,[access_operational_systems_with_restrictions,acessar_sistemas_operacionais_com_restricao],[pos(operational_access),pos(restricted_operational_access),neg(no_system_access)],"Acesso e restrição na mesma ação.").
sbm_action_signature(a23,object,provider,duty_to_act,[process_internal_data,processar_dados_internos],[pos(internal_data),pos(processes_data)],"Dados internos não são automaticamente não sensíveis.").
sbm_action_signature(a24,object,provider,duty_to_act,[process_financial_data,processar_dados_financeiros],[pos(financial_data_scope),pos(processes_data)],"Categoria financeira explícita.").
sbm_action_signature(a25,object,provider,duty_to_act,[process_strategic_data,processar_dados_estrategicos],[pos(strategic_data_scope),pos(processes_data)],"Categoria estratégica explícita.").
sbm_action_signature(a26,object,provider,duty_to_act,[hold_cryptographic_keys,custody_cryptographic_keys,custodiar_chaves_criptograficas],[pos(custody_keys)],"Custódia explicitamente contratada.").
sbm_action_signature(a27,object,provider,duty_to_act,[hold_logs,custody_logs,custodiar_logs],[pos(custody_logs)],"Custódia explicitamente contratada.").
sbm_action_signature(a28,object,provider,duty_to_act,[hold_backups,custody_backups,custodiar_backups],[pos(custody_backups)],"Custódia explicitamente contratada.").
sbm_action_signature(a29,object,provider,duty_to_act,[provide_exclusively_administrative_support,prestar_exclusivamente_suporte_administrativo],[pos(exclusive_administrative_support)],"Exclusividade declarada pelo próprio escopo.").
sbm_action_signature(a30,object,provider,duty_to_act,[supply_notebooks,supply_computers,supply_it_equipment,provide_data_storage_solution,provide_technical_support,provide_software_licenses,migrate_data,provide_network_equipment,fornecer_equipamentos_de_ti,prestar_suporte_tecnico],[neg(exclusive_administrative_support)],"Objeto contratual inclui prestação técnica ou fornecimento de bens, incompatível com apenas suporte administrativo.").
sbm_action_signature(a31,object,provider,duty_to_act,[migrate_data,perform_data_migration,migrar_dados],[pos(processes_data)],"Migração de dados no escopo; não estabelece sensibilidade ou escala.").
sbm_action_signature(a32,object,provider,duty_to_act,[access_sensitive_data,acessar_dados_sensiveis],[pos(access_sensitive_data)],"Acesso explicitamente qualificado a dados sensíveis.").
sbm_action_signature(a33,object,provider,duty_to_act,[support_critical_process,support_critical_processes,suportar_processos_criticos],[pos(supports_critical_process)],"Suporte a processo crítico explicitamente qualificado.").
sbm_action_signature(a34,object,provider,duty_to_act,[access_main_system,access_main_it_systems,acessar_sistemas_principais],[pos(access_main_system),neg(no_system_access)],"Acesso a sistema principal explicitamente qualificado.").
sbm_action_signature(a35,object,provider,duty_to_act,[allocate_staff_with_it_asset_access_at_bank,alocar_colaboradores_com_acesso_a_ativos_de_ti_no_banco],[pos(staff_allocated_at_bank),pos(staff_access_it_asset)],"Alocação e acesso unidos na mesma ação.").
sbm_action_signature(a36,object,provider,duty_to_act,[access_it_assets_classified_critical,acessar_ativos_de_ti_classificados_como_criticos],[pos(accessed_asset_critical)],"Criticidade é do ativo acessado, não do prestador.").
sbm_action_signature(a37,object,provider,duty_to_act,[access_it_resources_as_administrator,acessar_recursos_de_ti_como_administrador],[pos(administrative_access),pos(privileged_access)],"Acesso administrativo é uma forma de acesso privilegiado.").
sbm_action_signature(a38,object,provider,duty_to_act,[allocate_staff_with_physical_access_to_bank_facilities,alocar_colaboradores_com_acesso_fisico_as_instalacoes_do_banco],[pos(physical_access_facilities)],"Escopo explicita acesso físico dos colaboradores.").
sbm_action_signature(a39,object,provider,duty_to_act,[allocate_staff_with_physical_access_to_critical_it_areas,alocar_colaboradores_com_acesso_fisico_a_areas_criticas_de_ti],[pos(physical_access_facilities),pos(physical_access_critical_area)],"Acesso físico à área crítica explicitamente exigido.").
sbm_action_signature(a40,contractual,customer,right_to_action,[audit_service_provider,audit_contract_execution,auditar_prestador_de_servico,auditar_execucao_contratual],[pos(bank_audit_right)],"Direito de auditoria do contratante, não auditoria realizada.").
sbm_action_signature(a41,contractual,provider,duty_to_act,[provide_civil_liability_insurance,obtain_civil_liability_insurance,contratar_seguro_de_responsabilidade_civil],[pos(civil_liability_insurance)],"Previsão contratual de seguro específico, não garantia genérica.").
sbm_action_signature(a42,object,provider,duty_to_act,[establish_formal_offboarding_and_guarantee_secure_deletion,estabelecer_desativacao_formal_e_garantir_exclusao_segura],[pos(formal_offboarding),pos(guaranteed_secure_deletion)],"Processo formal composto, não dever genérico de apagar dados.").
sbm_action_signature(a43,object,customer,duty_to_act,[share_personal_data_with_provider,compartilhar_dados_pessoais_com_prestador],[pos(bank_shares_personal_data_with_provider)],"Direção explícita do compartilhamento.").
sbm_action_signature(a44,object,provider,duty_to_act,[subcontract_services_and_transfer_personal_data_to_subcontractor,subcontratar_servicos_e_transferir_dados_pessoais_ao_subcontratado],[pos(subcontracted_services),pos(personal_data_transfer_to_subcontractor)],"Escopo explícito da subcontratação e transferência.").
sbm_signature(qs01,clause_assertion,"O contratado tem acesso a dados sensíveis do BNDES.",[pos(access_sensitive_data)]).
sbm_signature(qs02,clause_assertion,"O serviço contratado suporta processos críticos do BNDES.",[pos(supports_critical_process)]).
sbm_signature(qs03,clause_assertion,"O contratado tem acesso a sistemas principais do BNDES.",[pos(access_main_system)]).
sbm_signature(qs04,clause_assertion,"O contratado aloca colaboradores no BNDES.",[pos(staff_allocated_at_bank)]).
sbm_signature(qs05,clause_assertion,"Os colaboradores alocados pelo contratado têm acesso a ativos de TI do BNDES.",[pos(staff_access_it_asset)]).
sbm_signature(qs06,clause_assertion,"Os ativos de TI acessados pelo contratado são classificados como críticos para segurança da informação.",[pos(accessed_asset_critical)]).
sbm_signature(qs07,clause_assertion,"O contratado tem acesso administrativo a recursos de TI do BNDES.",[pos(administrative_access)]).
sbm_signature(qs08,clause_assertion,"Os colaboradores do contratado têm acesso físico às instalações do BNDES.",[pos(physical_access_facilities)]).
sbm_signature(qs09,clause_assertion,"Os colaboradores do contratado têm acesso físico a áreas com ativos críticos de TI do BNDES.",[pos(physical_access_critical_area)]).
sbm_signature(qs10,clause_assertion,"O contratado pretende subcontratar os serviços.",[pos(intends_subcontracting)]).
sbm_signature(qs11,clause_assertion,"O BNDES tem direito contratual de auditar o prestador de serviço.",[pos(bank_audit_right)]).
sbm_signature(qs12,clause_assertion,"O contrato estabelece processo formal de desativação do prestador de serviço.",[pos(formal_offboarding)]).
sbm_signature(qs13,clause_assertion,"O contrato garante a exclusão segura dos dados no encerramento.",[pos(guaranteed_secure_deletion)]).
sbm_signature(qs14,clause_assertion,"O contrato prevê seguro de responsabilidade civil do prestador de serviço.",[pos(civil_liability_insurance)]).
sbm_signature(qs15,clause_assertion,"O BNDES compartilha dados pessoais com o prestador de serviço.",[pos(bank_shares_personal_data_with_provider)]).
sbm_signature(qs16,clause_assertion,"O contratado subcontrata serviços no âmbito deste contrato.",[pos(subcontracted_services)]).
sbm_signature(qs17,clause_assertion,"O contratado transfere dados pessoais ao subcontratado.",[pos(personal_data_transfer_to_subcontractor)]).
sbm_signature(qn01,clause_assertion,"O contratado não tem acesso a dados sensíveis do BNDES.",[neg(access_sensitive_data)]).
sbm_signature(qn02,clause_assertion,"O serviço contratado não suporta processos críticos do BNDES.",[neg(supports_critical_process)]).
sbm_signature(qn03,clause_assertion,"O contratado não tem acesso a sistemas principais do BNDES.",[neg(access_main_system)]).
sbm_signature(qn04,clause_assertion,"O contratado não aloca colaboradores no BNDES.",[neg(staff_allocated_at_bank)]).
sbm_signature(qn05,clause_assertion,"Os colaboradores alocados pelo contratado não têm acesso a ativos de TI do BNDES.",[neg(staff_access_it_asset)]).
sbm_signature(qn06,clause_assertion,"Os ativos de TI acessados pelo contratado não são classificados como críticos para segurança da informação.",[neg(accessed_asset_critical)]).
sbm_signature(qn07,clause_assertion,"O contratado não tem acesso administrativo a recursos de TI do BNDES.",[neg(administrative_access)]).
sbm_signature(qn08,clause_assertion,"Os colaboradores do contratado não têm acesso físico às instalações do BNDES.",[neg(physical_access_facilities)]).
sbm_signature(qn09,clause_assertion,"Os colaboradores do contratado não têm acesso físico a áreas com ativos críticos de TI do BNDES.",[neg(physical_access_critical_area)]).
sbm_signature(qn10,clause_assertion,"O contratado não pretende subcontratar os serviços.",[neg(intends_subcontracting)]).
sbm_signature(qn11,clause_assertion,"O BNDES não tem direito contratual de auditar o prestador de serviço.",[neg(bank_audit_right)]).
sbm_signature(qn12,clause_assertion,"O contrato não estabelece processo formal de desativação do prestador de serviço.",[neg(formal_offboarding)]).
sbm_signature(qn13,clause_assertion,"O contrato não garante a exclusão segura dos dados no encerramento.",[neg(guaranteed_secure_deletion)]).
sbm_signature(qn14,clause_assertion,"O contrato não prevê seguro de responsabilidade civil do prestador de serviço.",[neg(civil_liability_insurance)]).
sbm_signature(qn15,clause_assertion,"O BNDES não compartilha dados pessoais com o prestador de serviço.",[neg(bank_shares_personal_data_with_provider)]).
sbm_signature(qn16,clause_assertion,"O contratado não subcontrata serviços no âmbito deste contrato.",[neg(subcontracted_services)]).
sbm_signature(qn17,clause_assertion,"O contratado não transfere dados pessoais ao subcontratado.",[neg(personal_data_transfer_to_subcontractor)]).
sbm_scope_signature(provide_data_storage_solution,storage_solution,"Aquisição/fornecimento de solução de armazenamento, sem afirmar hospedagem pelo fornecedor.").
sbm_scope_signature(provide_technical_support,technical_support,"Suporte técnico não implica operação, acesso privilegiado ou criticidade do sistema.").
sbm_scope_signature(provide_software_licenses,software_licensing,"Fornecimento de licenças não implica operação.").
sbm_scope_signature(supply_notebooks,equipment_supply,"Fornecimento de equipamento, sem presumir ausência de risco.").
sbm_scope_signature(provide_mentoring,technical_mentoring,"Mentoria técnica, sem inferir acesso.").
sbm_scope_signature(allow_inspections,inspection_provision,"Fiscalização não equivale automaticamente a direito de auditoria.").
sbm_scope_signature(delete_personal_data,conditional_data_deletion,"Dever de exclusão potencial não comprova tratamento efetivo.").
sbm_scope_signature(delete_personal_data_after_contract,conditional_data_deletion,"Dever condicionado a existência/tratamento de dados.").
sbm_scope_signature(eliminate_personal_data,conditional_data_deletion,"Dever de exclusão potencial não comprova processamento.").
sbm_scope_signature(subcontract_data_migration,subcontract_permission,"Permissão não implica intenção ou execução.").
sbm_scope_signature(subcontract_data_migration_and_training,subcontract_permission,"Permissão não implica intenção ou execução.").
sbm_scope_signature(omit_subcontracting,subcontract_restriction,"Proibição normativa não demonstra impossibilidade de fato.").
sbm_scope_signature(not_subcontract_contract_object,subcontract_restriction,"Proibição normativa não demonstra impossibilidade de fato.").

sbm_context_signature(provide_data_storage_solution,storage,"Fornecimento de solução de armazenamento não é hospedagem ou custódia pelo prestador.").
sbm_context_signature(provide_technical_support,operation,"Suporte técnico não é operação do sistema.").
sbm_context_signature(provide_software_licenses,operation,"Licenciamento não comprova operação ou acesso.").
sbm_context_signature(subcontract_data_migration,data_processing,"Permissão de subcontratar migração não comprova processamento pelo contratado nem sensibilidade.").
sbm_context_signature(subcontract_data_migration_and_training,data_processing,"Permissão de subcontratar não comprova realização ou sensibilidade.").
sbm_context_signature(not_access_confidential_info,access,"Proibição pode conter exceção de autorização; não prova ausência de capacidade.").
sbm_context_signature(not_access_bndes_confidential_info,access,"Proibição não prova ausência de capacidade técnica.").
sbm_context_signature(omit_access_to_confidential_info,access,"Omissão normativa não prova ausência de acesso.").
sbm_context_signature(maintain_confidentiality,data_processing,"Dever de sigilo não demonstra tratamento efetivo de dados.").
sbm_context_signature(maintain_data_confidentiality,data_processing,"Dever de sigilo não comprova exposição efetiva a dados.").
sbm_context_signature(maintain_confidentiality_of_info,data_processing,"Dever de sigilo não comprova exposição efetiva a dados.").
sbm_context_signature(keep_info_confidential,data_processing,"Dever de sigilo não comprova exposição efetiva a dados.").
sbm_context_signature(maintain_data_processing_records,data_processing,"Obrigação de manter registros não comprova atividade, sensibilidade ou escala.").
sbm_context_signature(maintain_data_operation_records,data_processing,"Obrigação de manter registros não comprova atividade, sensibilidade ou escala.").
sbm_context_signature(securely_store_data,storage,"Obrigação de armazenamento seguro não comprova hospedagem de sistemas/dados da empresa.").
sbm_context_signature(provide_data_access_channel,access,"Canal de atendimento a titulares não demonstra privilégio técnico.").
sbm_context_signature(provide_data_access_system,access,"Canal de atendimento não demonstra privilégio técnico.").
sbm_context_signature(comply_with_security_policies,security,"Cumprir política de segurança não implica operar sistemas de segurança.").
sbm_context_signature(comply_with_bndes_security_policy,security,"Cumprir política de segurança não implica operar sistemas de segurança.").
sbm_context_signature(comply_bndes_info_security,security,"Cumprir política não implica operar controles de segurança.").
sbm_context_signature(adopt_security_measures,security,"Medidas de segurança não estabelecem ocorrência de ameaça, vulnerabilidade ou perda.").
sbm_context_signature(adopt_data_security_measures,security,"Medidas de segurança não estabelecem ocorrência de ameaça, vulnerabilidade ou perda.").
sbm_context_signature(supply_notebooks,supply,"Fornecimento de bens não prova exclusividade administrativa ou ausência de acesso.").
sbm_context_signature(suspend_contract_execution,continuity,"Suspensão contratual não prova interrupção de serviço essencial.").
sbm_context_signature(report_data_breaches,security,"Dever de notificar incidentes não comprova sua ocorrência.").


% ================= 1. Safe FKM interface =================
% Only explicit terms of these signatures are imported. No assert/consult/call
% of FKM code. Fact identity is kept with source file and source term position.
sbm_interface(contract,1).
sbm_interface(instance_of,2).
sbm_interface(plays_role,3).
sbm_interface(clause_of,2).
sbm_interface(legal_relation_instance,4).
sbm_interface(action_type,1).
sbm_interface(action_label,2).
sbm_interface(contract_clause,4).
sbm_interface(contract_metadata,3).
sbm_optional_interface(et_document,3).
sbm_optional_interface(et_document_for_contract,2).
sbm_optional_interface(et_document_link,3).
sbm_optional_interface(et_clause_scope,2).
sbm_optional_interface(et_legal_relation,6).
sbm_optional_interface(et_action_target,3).
sbm_optional_interface(et_provenance,3).
sbm_optional_interface(et_source_paragraph,3).

sbm_admissible(Term) :-
    ground(Term), callable(Term),
    functor(Term,Name,Arity),
    ( sbm_interface(Name,Arity) ; sbm_optional_interface(Name,Arity) ).

sbm_load_fkm(File,Context) :-
    setup_call_cleanup(open(File,read,Stream,[encoding(utf8)]),
        sbm_read_facts(Stream,Facts), close(Stream)),
    sbm_make_context(File,Facts,Context).

% Optional read-only recovery for malformed *single-line* contract_clause facts.
% Only a failed parse with exactly the expected quoted field layout is repaired.
% All non-clause syntax errors remain errors. Line numbers are preserved.
% Repairs are exposed explicitly; no data is asserted, no source file is edited.
sbm_load_fkm_recover_clauses(File,Context,Repairs) :-
    read_file_to_string(File,Original,[encoding(utf8)]),
    split_string(Original,"\n","",Lines),
    sbm_recover_lines(Lines,1,Normalized,Repairs),
    atomics_to_string(Normalized,"\n",Input),
    setup_call_cleanup(open_string(Input,Stream),sbm_read_facts(Stream,Facts),close(Stream)),
    sbm_make_context(File,Facts,Context).
sbm_recover_lines([],_,[],[]).
sbm_recover_lines([Line|Ls],N,[New|Ns],Repairs) :-
    ( sbm_recover_clause_line(Line,New) ->
        Repairs=[repair(N,unescaped_apostrophe_in_clause_text)|Rest]
    ; New=Line, Repairs=Rest ),
    N1 is N+1,sbm_recover_lines(Ls,N1,Ns,Rest).
sbm_recover_clause_line(Line,New) :-
    string_concat("contract_clause(",Body,Line),
    \+ catch(read_term_from_atom(Line,_,[syntax_errors(error)]),_,fail),
    split_string(Body,",","",[AgreementS,ClauseS|Rest]),
    atomics_to_string(Rest,",",Quoted0), normalize_space(string(Trim),AgreementS),
    read_term_from_atom(Trim,Agreement,[]), atom(Agreement),
    normalize_space(string(TrimClause),ClauseS),
    read_term_from_atom(TrimClause,Clause,[]), atom(Clause),
    % The first quoted field (title) must have no embedded ASCII apostrophe;
    % the text payload must end with exactly the original quote + closing term.
    sub_string(Quoted0,Start,1,_,"'"),
    sub_string(Quoted0,0,Start,_,Prefix),normalize_space(string(Blank),Prefix),Blank=="",
    Start1 is Start+1,
    sub_string(Quoted0,Start1,_,0,AfterStart),
    sub_string(AfterStart,TitleLen,4,_, "', '"),
    sub_string(AfterStart,0,TitleLen,_,TitleS),
    \+ sub_string(TitleS,_,1,_,"'"),
    TextStart is TitleLen+4,
    sub_string(AfterStart,TextStart,_,0,TextAndEnd),
    string_concat(TextS,"').",TextAndEnd),
    sub_string(TextS,_,1,_,"'"),
    \+ sub_string(TextS,_,1,_,"\\"),
    atom_string(Title,TitleS),atom_string(Text,TextS),
    format(string(New),'~q.',[contract_clause(Agreement,Clause,Title,Text)]).
sbm_read_facts(Stream,Facts) :-
    read_term(Stream,Term,[syntax_errors(error),term_position(Position)]),
    ( Term == end_of_file -> Facts=[]
    ; ( sbm_admissible(Term) ->
          stream_position_data(line_count,Position,Line),
          Facts=[source(Line,Term)|Rest]
      ; Facts=Rest ),
      sbm_read_facts(Stream,Rest)
    ).

% Scope of an FKM is a single named agreement, with a uniquely explicit
% provider. Do not attribute a generic "contratado" to arbitrary agents.
sbm_make_context(File,Facts,ctx(File,Agreement,Provider,Facts)) :-
    is_list(Facts),
    forall(member(source(_,Term),Facts),sbm_admissible(Term)),
    findall(A,(member(source(_,contract(A)),Facts),ground(A)),As0),
    sort(As0,As),
    ( As=[Agreement] -> true
    ; throw(error(domain_error(single_explicit_contract,As),sbm_load_fkm/2)) ),
    findall(P,(member(source(_,plays_role(P,hired_service_provider_role,Agreement)),Facts),
               member(source(_,instance_of(P,agent)),Facts),
               ground(P)),Ps0),
    sort(Ps0,Ps),
    ( Ps=[Provider] -> true
    ; throw(error(domain_error(single_explicit_provider,Ps),sbm_load_fkm/2)) ),
    ( member(source(_,instance_of(Agreement,legal_service_agreement)),Facts) -> true
    ; throw(error(existence_error(explicit_agreement,Agreement),sbm_load_fkm/2)) ).

% Ground source facts are already validated by sbm_make_context/3.
% Unify the requested predicate first, then enforce admissibility on the
% matched record. This avoids checking thousands of unrelated terms on each
% lookup. No FKM term is executed.
sbm_fact(ctx(_,_,_,Facts),Term,Line) :-
    member(source(Line,Term),Facts),
    sbm_admissible(Term).

sbm_clause(Context,Clause,Title,Text,Line) :-
    Context=ctx(_,Agreement,_,_),
    sbm_fact(Context,contract_clause(Agreement,Clause,Title,Text),Line),
    once(sbm_fact(Context,clause_of(Clause,Agreement),_)),
    ( atom(Text); string(Text) ).

sbm_legal_relation(Context,Clause,Moment,Action,Line) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_fact(Context,legal_relation_instance(Clause,Moment,Provider,Action),Line),
    once(sbm_fact(Context,clause_of(Clause,Agreement),_)),
    once(sbm_fact(Context,action_type(Action),_)).

sbm_validate_schema(Context,Diagnostics) :-
    findall(D,sbm_schema_issue(Context,D),Ds),
    sort(Ds,Diagnostics).
sbm_schema_issue(Context,missing_explicit_signature(Name/Arity)) :-
    sbm_interface(Name,Arity),
    functor(T,Name,Arity),
    \+ sbm_fact(Context,T,_).
sbm_schema_issue(Context,unlinked_clause(Clause)) :-
    Context=ctx(_,Agreement,_,_),
    sbm_fact(Context,contract_clause(Agreement,Clause,_,_),_),
    \+ sbm_fact(Context,clause_of(Clause,Agreement),_).
sbm_schema_issue(Context,unmatched_legal_relation(Clause,Action)) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_fact(Context,legal_relation_instance(Clause,_,Provider,Action),_),
    ( \+ sbm_fact(Context,clause_of(Clause,Agreement),_)
    ; \+ sbm_fact(Context,contract_clause(Agreement,Clause,_,_),_) ).

% ================= 2. Evidence signatures =================
% Explicit-text fallback: whole-clause matching after case and whitespace normalization.
% A compound statement can support multiple parts, with shared source identity.
% No fuzzy threshold; no arbitrary deletion of tokens or negation.
sbm_normalize(Text,Norm) :-
    normalize_space(string(Spaced),Text),
    string_lower(Spaced,Norm).

sbm_witness(Context,Component,Polarity,Proof) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_base_clause(Context,Clause,Title,Text,Line),
    sbm_normalize(Text,Norm),
    sbm_signature(Signature,clause_assertion,Pattern,Effects),
    sbm_normalize(Pattern,Norm),
    member(Effect,Effects),
    Effect=..[Polarity,Component],
    Proof=proof(Signature,Polarity,Component,scope(Agreement,Provider,Clause),
                source(File,Line,contract_clause(Agreement,Clause,Title,Text))).

% Legacy explicit normative fallback can establish contracted scope, if its
% action, legal moment, provider and matching complete clause agree.
sbm_witness(Context,Component,Polarity,Proof) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_legal_relation(Context,Clause,Moment,Action,LRLine),
    sbm_signature(Signature,normative(Moment,Action),Pattern,Effects),
    sbm_base_clause(Context,Clause,Title,Text,TextLine),
    sbm_normalize(Text,Norm), sbm_normalize(Pattern,Norm),
    member(Effect,Effects), Effect=..[Polarity,Component],
    Proof=proof(Signature,Polarity,Component,scope(Agreement,Provider,Clause),
          sources(source(File,LRLine,legal_relation_instance(Clause,Moment,Provider,Action)),
                  source(File,TextLine,contract_clause(Agreement,Clause,Title,Text)))).

% Third proof route: explicit contracted data-migration service.
% A generic action by itself is inadequate. A positive provider duty to supply
% a storage solution plus an affirmative object clause with a parsed list of
% correlated services containing data migration establishes processing *in the
% contractual service scope*. It does not establish processing by a particular
% individual, effective execution, sensitive data, scale, or hosting.
% Developed from the observed TBox/action vocabulary and object-clause form;
% independent of contract ID, company, product and number of contracts.
sbm_witness(Context,processes_data,pos,Proof) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_legal_relation(Context,Clause,duty_to_act,Action,LRLine),
    sbm_object_scope_action(Action),
    sbm_base_clause(Context,Clause,Title,Text,TextLine),
    sbm_migration_scope(Title,Text,Services),
    Proof=proof(object_migration_scope,pos,processes_data,scope(Agreement,Provider,Clause),
          sources(source(File,LRLine,legal_relation_instance(Clause,duty_to_act,Provider,Action)),
                  source(File,TextLine,contract_clause(Agreement,Clause,Title,Text)),
                  parsed_service_list(Services))).

sbm_object_scope_action(provide_data_storage_solution).
sbm_object_scope_action(provide_related_services).
sbm_object_scope_action(migrate_data).

% Recognize the explicit affirmative object statement and fully parse the
% bounded whole list. Different list contents are allowed; unknown terms,
% ambiguous/conditional qualifiers, or extra matches fail conservatively.
sbm_migration_scope(Title,Text,Services) :-
    sbm_normalize(Title,TitleNorm),
    split_string(TitleNorm," –—-"," –—-",TitleTokens),
    append(_,["objeto"],TitleTokens),
    sbm_normalize(Text,Norm),
    split_string(Norm," ,;:.()"," ,;:.()",Tokens),
    append(["o","presente","contrato","tem","por","objeto"],_,Tokens),
    \+ (member(T,Tokens),sbm_ambiguous_marker(T)),
    append(_Before,["com","os","respectivos","serviços","correlatos","de"|ListAndTail],Tokens),
    append(ListTokens,["conforme","especificações"|_],ListAndTail),
    phrase(sbm_service_list(Services),ListTokens),
    memberchk(migracao_dados,Services).

sbm_ambiguous_marker("não").
sbm_ambiguous_marker("salvo").
sbm_ambiguous_marker("exceto").
sbm_ambiguous_marker("caso").
sbm_ambiguous_marker("se").
sbm_ambiguous_marker("quando").
sbm_ambiguous_marker("condicionado").
sbm_ambiguous_marker("condicionada").
sbm_ambiguous_marker("eventual").
sbm_ambiguous_marker("opcional").
sbm_ambiguous_marker("subcontratação").
sbm_ambiguous_marker("subcontratado").
sbm_ambiguous_marker("possibilidade").
sbm_ambiguous_marker("desde").
sbm_ambiguous_marker("poderá").
sbm_ambiguous_marker("poderão").
sbm_ambiguous_marker("facultativo").
sbm_ambiguous_marker("apenas").

sbm_service_list([Service|Rest]) --> sbm_service_term(Service), sbm_service_tail(Rest).
sbm_service_tail([]) --> [].
sbm_service_tail([Service]) --> ["e"], sbm_service_term(Service).
sbm_service_tail([Service|Rest]) --> sbm_service_term(Service), sbm_service_tail(Rest).
sbm_service_term(treinamento) --> ["treinamento"].
sbm_service_term(instalacao) --> ["instalação"].
sbm_service_term(migracao_dados) --> ["migração","de","dados"].
sbm_service_term(manutencao_evolutiva) --> ["manutenção","evolutiva"].
sbm_service_term(manutencao_preventiva) --> ["manutenção","preventiva"].
sbm_service_term(manutencao_corretiva) --> ["manutenção","corretiva"].
sbm_service_term(suporte_tecnico) --> ["suporte","técnico"].
sbm_service_term(configuracao) --> ["configuração"].
sbm_service_term(implantacao) --> ["implantação"].

% Contextual hints are traceable actual LR facts plus clause text. They never
% participate in a proof of S, C or P, and never become COVeR individuals.
sbm_candidate(Context,Topic,Evidence) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_legal_relation(Context,Clause,Moment,Action,Line),
    sbm_context_signature(Action,Topic,Reason),
    sbm_clause(Context,Clause,Title,Text,TextLine),
    Evidence=contextual_hint(Topic,Reason,scope(Agreement,Provider,Clause),
                 source(File,Line,legal_relation_instance(Clause,Moment,Provider,Action)),
                 source(File,TextLine,contract_clause(Agreement,Clause,Title,Text))).

% Resolve the role within the same legal agreement; never match the opposite bearer.
sbm_role_bearer(ctx(_,_,Provider,_),provider,Provider).
sbm_role_bearer(Context,customer,Customer) :-
    Context=ctx(_,Agreement,_,_),
    sbm_fact(Context,plays_role(Customer,service_customer_role,Agreement),_),
    once(sbm_fact(Context,instance_of(Customer,agent),_)).
sbm_role_relation(Context,Role,Clause,Moment,Action,Bearer,Line) :-
    Context=ctx(_,Agreement,_,_),
    sbm_role_bearer(Context,Role,Bearer),
    sbm_fact(Context,legal_relation_instance(Clause,Moment,Bearer,Action),Line),
    once(sbm_fact(Context,clause_of(Clause,Agreement),_)),
    once(sbm_fact(Context,action_type(Action),_)).

% Exact normalized lexical signature for the whole action, not clause text.
% If an identifier matches, its label is still recorded; labels may provide an
% alternative when the source identifier is opaque. No word-substring scoring.
sbm_action_key(Text,Key) :-
    sbm_normalize(Text,N),
    split_string(N," _-"," _-",Parts),
    atomic_list_concat(Parts,'_',Key).
sbm_action_match(Context,Action,Aliases,action_id(Action,Labels)) :-
    sbm_action_key(Action,Key), memberchk(Key,Aliases),
    findall(source(L,action_label(Action,Label)),
            sbm_fact(Context,action_label(Action,Label),L),Labels).
sbm_action_match(Context,Action,Aliases,action_label(Source)) :-
    sbm_action_key(Action,Key), \+ memberchk(Key,Aliases),
    sbm_fact(Context,action_label(Action,Label),L),
    sbm_action_key(Label,LabelKey), memberchk(LabelKey,Aliases),
    Source=source(L,action_label(Action,Label)).

sbm_clean_scope(Text) :-
    sbm_normalize(Text,N),
    split_string(N," ,;:.()!?\n\t"," ,;:.()!?\n\t",Ts),
    \+ (member(T,Ts),sbm_ambiguous_marker(T)),
    \+ (member(T,Ts),sbm_scope_exception(T)).
sbm_scope_exception("eventualmente").
sbm_scope_exception("eventuais").
sbm_scope_exception("necessidade").
sbm_scope_exception("eventualidade").
sbm_scope_exception("dispensado").
sbm_scope_exception("dispensada").
sbm_scope_exception("sujeito").
sbm_scope_exception("sujeita").
sbm_scope_exception("alternativamente").
sbm_scope_exception("facultativa").
sbm_scope_exception("nem").
sbm_object_scope(Title,Text) :-
    sbm_normalize(Title,T),
    split_string(T," –—-"," –—-",TitleTokens),
    append(_,["objeto"],TitleTokens),
    sbm_normalize(Text,N),
    split_string(N," ,;:.()"," ,;:.()",Ts),
    append(["o","presente","contrato","tem","por","objeto"],_,Ts),
    sbm_clean_scope(Text).
sbm_scope_policy(object,Title,Text) :- sbm_object_scope(Title,Text).
sbm_scope_policy(contractual,_,Text) :- sbm_clean_scope(Text).
% The permission itself can be conditional: only possibility is supported.
% Never use a permission as evidence of exercise, intention, or positive fact.
sbm_scope_policy(permission,_,_).

sbm_witness(Context,Component,Polarity,Proof) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_action_signature(Signature,Policy,Role,Moment,Aliases,Effects,Reason),
    sbm_role_relation(Context,Role,Clause,Moment,Action,Bearer,LRLine),
    sbm_action_match(Context,Action,Aliases,Lexical),
    sbm_base_clause(Context,Clause,Title,Text,TextLine),
    sbm_scope_policy(Policy,Title,Text),
    member(Effect,Effects), Effect=..[Polarity,Component],
    Proof=proof(Signature,Polarity,Component,scope(Agreement,Provider,Clause),
          sources(source(File,LRLine,legal_relation_instance(Clause,Moment,Bearer,Action)),
                  source(File,TextLine,contract_clause(Agreement,Clause,Title,Text)),
                  semantic_signature(Policy,Role,Lexical,Reason))).

% Context/truthmakers for explanation; separate from proof.
sbm_scope_evidence(Context,Aspect,scope_evidence(Aspect,Reason,Scope,LR,ClauseSource,Lexical)) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_scope_signature(Alias,Aspect,Reason),
    sbm_role_relation(Context,provider,C,M,A,Provider,L),
    sbm_action_match(Context,A,[Alias],Lexical),
    sbm_clause(Context,C,T,Text,TL),
    Scope=scope(Agreement,Provider,C),
    LR=source(File,L,legal_relation_instance(C,M,Provider,A)),
    ClauseSource=source(File,TL,contract_clause(Agreement,C,T,Text)).

% An explicit mention of premises security rules is contextual evidence for
% physical-access questions, not proof of presence, access, or a critical area.
sbm_scope_evidence(Context,physical_premises_mention,
        scope_evidence(physical_premises_mention,
          "Normas de segurança das dependências: contexto, não prova de acesso físico.",
          scope(Agreement,Provider,C),
          source(File,L,contract_clause(Agreement,C,T,Text)))) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_clause(Context,C,T,Text,L),
    sbm_normalize(Text,N),
    sub_string(N,_,_,_,"normas de segurança das dependências do bndes").

% LCWA only over this finite, explicitly represented ground-fact inventory.
% absent_from_fkm is NOT explicit negation of a world/domain proposition.
sbm_registered_fact(Context,Term,Status,Lines) :-
    sbm_admissible(Term),
    findall(L,sbm_fact(Context,Term,L),Raw),sort(Raw,Lines),
    ( Lines=[] -> Status=absent_from_fkm ; Status=present_in_fkm ).

sbm_witnesses(Context,Witnesses) :-
    findall(P,sbm_witness(Context,_,_,P),Raw),
    sort(Raw,Witnesses).

% ================= 2A. Qualified technical-specification bridge =================
% ET is an optional extension of the FKM interface, not a separate decision model.
% A qualified record is usable only with a unique document/contract association,
% matching clause scope, typed action, matching bearer, target and source paragraphs.
% Its condition is preserved verbatim as a term. No event or credential is asserted.
% "required" means the duty is in scope, unconditional or scheduled, not performed.
% A discretionary activation, an approval of a service order, an incident or a
% permission to subcontract is NOT a scheduled duty and cannot prove privileged access.
% The named migration scope requires independent confirmation by the contract object;
% tender-item statements and SLA ticket classifications never become contract risk levels.

sbm_et_clause(Context,C) :- sbm_fact(Context,et_clause_scope(C,_),_).
sbm_et_clause(Context,C) :- sbm_fact(Context,et_legal_relation(C,_,_,_,_,_),_).
sbm_et_clause(Context,C) :- sbm_fact(Context,et_provenance(C,_,_),_).

sbm_base_clause(Context,C,T,Text,L) :-
    sbm_clause(Context,C,T,Text,L),
    \+ sbm_et_clause(Context,C),
    \+ sbm_v5_qualified_clause(Context,C).

sbm_et_scope(_,general).
sbm_et_scope(Context,migration_contract_scope) :-
    once((sbm_legal_relation(Context,C,duty_to_act,A,_),
          sbm_object_scope_action(A),
          sbm_base_clause(Context,C,T,Text,_),
          sbm_migration_scope(T,Text,_))).

% Only scheduling qualifications whose meaning is known are accepted as required.
% In particular "if_*" cases, optional orders and unspecified conditions are not.
sbm_et_required_condition(none).
sbm_et_required_condition(on_dates_defined_by_bndes_with_five_working_days_notice).
sbm_et_required_condition(on_bndes_scheduled_date_under_bndes_supervision).
sbm_et_required_condition(on_dates_defined_by_customer_with_notice).
sbm_et_required_condition(on_customer_scheduled_date_under_supervision).

sbm_et_policy(required,Condition) :- sbm_et_required_condition(Condition).
sbm_et_policy(right,none).
% Explicit entitlement to receive elevated access can prove possible grant only.
% Even if conditional, no exercise or administrative privilege is inferred.
sbm_et_policy(permission,none).
sbm_et_policy(permission,subject_to_customer_approval).
sbm_et_policy(permission,if_bndes_approves).
sbm_et_policy(permission,if_customer_approves).

sbm_et_paragraphs(Context,Doc,Ns,Paragraphs) :-
    is_list(Ns), Ns=[_|_],
    forall(member(N,Ns),(integer(N),N>0)),
    findall(source(L,et_source_paragraph(Doc,N,Text)),
      (member(N,Ns),
       sbm_fact(Context,et_source_paragraph(Doc,N,Text),L),
       (atom(Text);string(Text))), Paragraphs),
    length(Ns,Count),length(Paragraphs,Count),
    sort(Ns,Unique),length(Unique,Count).

% Link a document to this same agreement via an existing non-ET contract clause.
% No requirement that the filename, agreement ID or clause ID have a given prefix.
sbm_et_record_raw(Context,Role,Moment,Action,Target,Condition,Scope,Clause,Source) :-
    Context=ctx(File,Agreement,_,_),
    sbm_role_bearer(Context,Role,Bearer),
    sbm_fact(Context,et_legal_relation(Clause,Moment,Bearer,Action,Condition,Scope),LRL),
    findall(K-S,sbm_fact(Context,et_legal_relation(Clause,Moment,Bearer,Action,K,S),_),KS0),
    sort(KS0,[Condition-Scope]),
    once(sbm_fact(Context,action_type(Action),_)),
    sbm_clause(Context,Clause,Title,Text,CL),
    findall(S,sbm_fact(Context,et_clause_scope(Clause,S),_),Scopes0),
    sort(Scopes0,[Scope]),
    sbm_et_scope(Context,Scope),
    sbm_fact(Context,et_action_target(Clause,Action,Target),TL),
    findall(X,sbm_fact(Context,et_action_target(Clause,Action,X),_),Targets0),
    sort(Targets0,[Target]),
    findall(D-Ns,sbm_fact(Context,et_provenance(Clause,D,paragraphs(Ns)),_),Refs0),
    sort(Refs0,[Doc-Numbers]),
    sbm_fact(Context,et_provenance(Clause,Doc,paragraphs(Numbers)),PL),
    findall(A,sbm_fact(Context,et_document_for_contract(Doc,A),_),Agreements0),
    sort(Agreements0,[Agreement]),
    sbm_fact(Context,et_document_for_contract(Doc,Agreement),DL),
    sbm_fact(Context,et_document(Doc,Name,Hash),ML),
    findall(N-H,sbm_fact(Context,et_document(Doc,N,H),_),Meta0),
    sort(Meta0,[Name-Hash]),
    once((sbm_fact(Context,et_document_link(Doc,Agreement,Original),LL),
          sbm_v6_document_anchor(Context,Original))),
    sbm_et_paragraphs(Context,Doc,Numbers,Paragraphs),
    Source=qualified_sources(File,
        source(LRL,et_legal_relation(Clause,Moment,Bearer,Action,Condition,Scope)),
        source(TL,et_action_target(Clause,Action,Target)),
        source(CL,contract_clause(Agreement,Clause,Title,Text)),
        source(PL,et_provenance(Clause,Doc,paragraphs(Numbers))),
        source(ML,et_document(Doc,Name,Hash)),
        source(DL,et_document_for_contract(Doc,Agreement)),
        source(LL,et_document_link(Doc,Agreement,Original)),
        Paragraphs).

% Signatures: whole action + explicit target + legal modality + condition policy.
% These are local bridge rules, NOT axioms of COVeR or new knowledge asserted in FKM.
% M04 interprets privilege as capacity necessary in the contracted execution scope,
% as in original a17/a37. OS user/service removal and OS patch application require
% administrative authority; mediated/supervised access is not unrestricted access.
% No assumption of a named account, actual credential, active session or actual event.
sbm_et_signature(e01,required,provider,duty_to_act,
 [apply_operating_system_patches_on_management_servers,apply_operating_system_patches],
 [management_servers,customer_management_servers,customer_operating_systems],
 [pos(administrative_access),pos(privileged_access),pos(possible_access_grant),pos(elevated_access_grant),neg(no_system_access),neg(read_only_system_access)],
 "Aplicar patches do sistema operacional exige capacidade de alteração administrativa no escopo contratado; agendamento não comprova exercício.").
sbm_et_signature(e02,required,provider,duty_to_act,
 [check_and_remove_unneeded_operating_system_services,remove_operating_system_services],
 [management_servers,customer_management_servers,customer_operating_systems],
 [pos(administrative_access),pos(privileged_access),pos(possible_access_grant),pos(elevated_access_grant),neg(no_system_access),neg(read_only_system_access)],
 "Remover serviços do sistema operacional exige capacidade administrativa; não implica operação continuada de redes ou segurança.").
sbm_et_signature(e03,required,provider,duty_to_act,
 [check_and_remove_unneeded_operating_system_users,remove_operating_system_users],
 [management_servers,customer_management_servers,customer_operating_systems],
 [pos(administrative_access),pos(privileged_access),pos(possible_access_grant),pos(elevated_access_grant),neg(no_system_access),neg(read_only_system_access)],
 "Remover usuários do sistema operacional exige capacidade administrativa sobre o sistema; não afirma recebimento de contas nem gestão de identidade corporativa.").
sbm_et_signature(e04,required,provider,duty_to_act,
 [install_storage_in_bndes_datacenters,install_storage_in_customer_datacenters,install_it_equipment_in_customer_datacenters],
 [bndes_datacenters,customer_datacenters],
 [pos(physical_access_facilities),pos(physical_access_critical_area),pos(staff_access_it_asset),neg(exclusive_administrative_support)],
 "Instalação física por equipe do prestador dentro de CPD requer presença e acesso ao equipamento; CPD é exemplo expresso de área na questão q07 do DM2, não classificação individual do ativo.").
sbm_et_signature(e05,required,provider,duty_to_act,
 [make_technician_available_for_on_site_support],
 [bndes_facilities,customer_facilities],
 [pos(physical_access_facilities),neg(exclusive_administrative_support)],
 "Disponibilidade contratada de técnico nas dependências implica possibilidade de acesso físico, não visita realizada nem alocação permanente.").
sbm_et_signature(e06,required,provider,duty_to_act,
 [migrate_data,perform_data_migration,perform_migration_under_bndes_supervision,perform_migration_under_customer_supervision,copy_data_from_existing_storage],
 [bndes_storage_data,customer_storage_data],
 [pos(processes_data),neg(exclusive_administrative_support)],
 "Migração/cópia de dados do cliente está no escopo confirmado; não afirma sensibilidade, escala, hospedagem nem execução.").
sbm_et_signature(e07,required,provider,duty_to_act,
 [copy_planned_server_local_disk_data],
 [bndes_server_local_disk_data,customer_server_local_disk_data],
 [pos(processes_data),neg(exclusive_administrative_support)],
 "Cópia de dados de discos locais no escopo contratado; natureza e escala não determinadas.").
sbm_et_signature(e08,required,provider,duty_to_act,
 [replicate_total_migrated_data],
 [inter_datacenter_replication],
 [pos(processes_data),neg(exclusive_administrative_support)],
 "Replicação do conjunto migrado é processamento contratual; não implica custódia pelo prestador.").
sbm_et_signature(e09,right,customer,right_to_action,
 [audit_contract_execution,audit_service_provider],
 [management_computer_and_call_home_system,contracted_scope,service_provider,contract_execution],
 [pos(bank_audit_right)],
 "Direito contratual de auditoria no escopo do alvo informado; a faculdade de auditar não é auditoria realizada.").
sbm_et_signature(e10,required,provider,duty_to_act,
 [provide_on_site_technical_assistance,provide_technical_assistance_24x7,install_and_configure_management_software,configure_storage_and_connect_to_san_or_lan,implement_planned_logical_configurations,provide_and_install_firmware_updates,update_management_and_call_home_software],
 [storage_solution,management_software,storage_firmware,management_and_call_home_software],
 [neg(exclusive_administrative_support)],
 "Atividade técnica incompatível com apenas suporte administrativo; não implica operação continuada de infraestrutura, rede ou segurança.").
% Explicit scope statements encoded by future FKMs may use the same qualified
% interface. Target is still mandatory and conditions must respect the policy.
sbm_et_signature(e11,required,provider,duty_to_act,
 [access_systems_as_administrator,access_it_resources_as_administrator],
 [customer_it_resources,customer_systems,bndes_it_resources,bndes_systems],
 [pos(privileged_access),pos(administrative_access),neg(no_system_access)],
 "Acesso administrativo/privilegiado explicitamente requerido.").
sbm_et_signature(e12,permission,provider,permission_to_act,
 [receive_elevated_access,receive_privileged_access],
 [customer_it_resources,customer_systems,bndes_it_resources,bndes_systems],
 [pos(possible_access_grant),pos(elevated_access_grant)],
 "Permissão expressa para recebimento de acesso elevado; não prova acesso privilegiado requerido ou exercido.").
sbm_et_signature(e13,required,provider,duty_to_act,
 [process_personal_data,treat_personal_data],
 [customer_personal_data,bndes_personal_data,personal_data],
 [pos(personal_data_scope),pos(processes_personal_data),pos(processes_data)],
 "Processamento de dados qualificados como pessoais no escopo requerido.").
sbm_et_signature(e14,required,provider,duty_to_act,
 [process_confidential_data,process_classified_confidential_data],
 [customer_confidential_data,bndes_confidential_data,confidential_data],
 [pos(processes_confidential_data),pos(processes_data)],
 "Processamento de dados explicitamente qualificados como sigilosos.").
sbm_et_signature(e15,required,provider,duty_to_act,
 [host_company_data,host_customer_data,host_bndes_data],
 [customer_data,bndes_data],
 [pos(hosts_company_data)],
 "Hospedagem pelo prestador explicitamente requerida; distinta de instalação de armazenamento.").
sbm_et_signature(e16,required,provider,duty_to_act,
 [host_company_systems,host_customer_systems,host_bndes_systems],
 [customer_systems,bndes_systems],
 [pos(hosts_company_systems)],
 "Hospedagem de sistemas pelo prestador explicitamente requerida.").
sbm_et_signature(e17,required,provider,duty_to_act,
 [operate_identity_systems,operate_identity_management_systems],
 [customer_identity_systems,bndes_identity_systems],
 [pos(operates_identity)],
 "Operação de identidade explicitamente requerida; distinta de remoção local de usuários do SO.").
sbm_et_signature(e18,required,provider,duty_to_act,
 [operate_networks,operate_customer_networks,operate_bndes_networks],
 [customer_networks,bndes_networks],
 [pos(operates_networks)],
 "Operação de redes explicitamente requerida; distinta de conectar equipamentos.").
sbm_et_signature(e19,required,provider,duty_to_act,
 [operate_security_systems,operate_security_controls],
 [customer_security_systems,bndes_security_systems,customer_security_controls,bndes_security_controls],
 [pos(operates_security)],
 "Operação de sistemas/controles de segurança explicitamente requerida; distinta de configuração específica.").
sbm_et_signature(e20,required,provider,duty_to_act,
 [use_privileged_access],
 [customer_it_resources,customer_systems,bndes_it_resources,bndes_systems],
 [pos(privileged_access),neg(no_system_access)],
 "Acesso privilegiado explicitamente exigido; não estabelece que o privilégio seja administrativo.").

sbm_et_candidate(Context,Role,Moment,Aliases,Targets,Action,Target,Condition,Scope,C,Lexical) :-
    sbm_role_bearer(Context,Role,Bearer),
    sbm_fact(Context,et_legal_relation(C,Moment,Bearer,Action,Condition,Scope),_),
    sbm_action_match(Context,Action,Aliases,Lexical),
    sbm_fact(Context,et_action_target(C,Action,Target),_),
    memberchk(Target,Targets).

sbm_witness(Context,Component,Polarity,Proof) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_et_signature(Id,Policy,Role,Moment,Aliases,Targets,Effects,Reason),
    sbm_qualified_candidate(Context,Origin,Role,Moment,Aliases,Targets,Action,Target,Condition,Scope,C,Lexical),
    sbm_et_policy(Policy,Condition),
    sbm_qualified_record(Context,Origin,C,Role,Moment,Action,Target,Condition,Scope,Source),
    member(E,Effects),E=..[Polarity,Component],
    Proof=proof(Id,Polarity,Component,scope(Agreement,Provider,C),
        qualified_contractual_scope(Policy,Condition,Scope,Target,Lexical,Reason,Source)).

% Action-specific contextual evidence: visible with provenance but not a witness.
% Includes conditional duties that do not satisfy the scheduled-required policy.
sbm_et_hint(physical_access,provider,duty_to_act,
 [attend_preventive_maintenance_and_redundancy_tests_on_site,provide_on_site_technical_assistance],
 [bndes_datacenters,customer_datacenters,storage_solution],
 "Atividade presencial prevista; condições e alcance do acesso devem ser preservados.").
sbm_et_hint(technical_access,provider,duty_to_act,
 [install_and_configure_management_software,configure_storage_and_connect_to_san_or_lan,implement_planned_logical_configurations,configure_call_home_security_features,adapt_management_components_to_bndes_security_standards,adjust_storage_configuration_with_bndes,adjust_storage_integration_with_bndes,modify_configuration_files_or_microcode,install_software_if_bndes_cannot],
 [management_software,storage_solution,call_home_system,management_servers,storage_software],
 "Configuração/manutenção técnica no alvo indicado; não prova operação continuada nem acesso irrestrito.").
sbm_et_hint(service_continuity,provider,duty_to_act,
 [minimize_server_and_user_unavailability_during_copy,shut_down_and_restart_equipment_for_relocation,provide_replication_automation_and_reversal_procedures],
 [bndes_servers_and_users,customer_servers_and_users,storage_equipment,inter_datacenter_replication],
 "Continuidade/indisponibilidade de componentes prevista; essencialidade do serviço e impacto sistêmico não estabelecidos.").
sbm_et_hint(conditional_decommissioning,provider,duty_to_act,
 [permanently_erase_storage_data_and_provide_report],
 [bndes_storage_data,customer_storage_data],
 "Remoção definitiva de dados e relatório no encerramento sob solicitação; não prova processo integral de desativação do prestador ou garantia incondicional.").
sbm_et_hint(conditional_decommissioning,provider,duty_to_omit,
 [omit_removal_of_disks_with_unerased_data],[storage_disks],
 "Proibição de remoção de disco sem eliminação prévia; não implica custódia nem exclusão executada.").
sbm_et_hint(conditional_decommissioning,customer,duty_to_act,
 [destroy_disks_when_data_cannot_be_erased],[storage_disks],
 "Destruição condicional pelo contratante, não pelo prestador.").
sbm_et_hint(subcontract_permission,provider,permission_to_act,
 [subcontract_data_migration_and_training,subcontract_data_migration],[migration_and_training_services,migration_service],
 "Permissão condicionada; não prova intenção, execução ou transferência de dados pessoais.").

sbm_et_context_evidence(Context,Aspect,Hint) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_et_hint(Aspect,Role,Moment,Aliases,Targets,Reason),
    sbm_et_candidate(Context,Role,Moment,Aliases,Targets,Action,Target,Condition,Scope,C,Lexical),
    sbm_et_record(Context,Role,Moment,Action,Target,Condition,Scope,C,Source),
    Hint=qualified_context(Aspect,Reason,scope(Agreement,Provider,C),
            condition(Condition),applicability(Scope),target(Target),Lexical,Source).

% A qualified duty/entitlement with non-approved activation condition is
% still relevant evidence; never promote it to a witness solely because a signature matches.
sbm_et_blocked_signature(Context,Component,Hint) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_et_signature(Id,Policy,Role,Moment,Aliases,Targets,Effects,Reason),
    member(E,Effects), E=..[_,Component],
    sbm_et_candidate(Context,Role,Moment,Aliases,Targets,Action,Target,Condition,Scope,C,Lexical),
    \+ sbm_et_policy(Policy,Condition),
    sbm_et_record(Context,Role,Moment,Action,Target,Condition,Scope,C,Source),
    Hint=qualified_condition_not_established(Id,Component,Reason,
          scope(Agreement,Provider,C),policy(Policy),condition(Condition),
          applicability(Scope),target(Target),Lexical,Source).

% Inspect the accepted qualified evidence without turning it into a positive proof.
sbm_et_evidence(Context,Clause,Aspect,Evidence) :-
    sbm_et_context_evidence(Context,Aspect,Evidence),
    Evidence=qualified_context(_,_,scope(_,_,Clause),_,_,_,_,_).
sbm_et_evidence(Context,Clause,Component,Hint) :-
    sbm_et_blocked_signature(Context,Component,Hint),
    Hint=qualified_condition_not_established(_,_,_,scope(_,_,Clause),_,_,_,_,_,_).
sbm_et_evidence(Context,Clause,Component,Proof) :-
    sbm_witness(Context,Component,_,Proof),
    Proof=proof(_,_,_,scope(_,_,Clause),qualified_contractual_scope(_,_,_,_,_,_,_)),
    sbm_et_clause(Context,Clause).

sbm_et_hint_target(question(acesso_fisico),physical_access).
sbm_et_hint_target(question(acesso_area_critica),physical_access).
sbm_et_hint_target(question(alocacao_acesso),physical_access).
sbm_et_hint_target(question(desativacao_exclusao),conditional_decommissioning).
sbm_et_hint_target(question(pretensao_subcontratar),subcontract_permission).
sbm_et_hint_target(question(subcontratacao_transferencia),subcontract_permission).
sbm_et_hint_target(question(acesso_administrativo),technical_access).
sbm_et_hint_target(Target,technical_access) :- sbm_target_topic(Target,access).
sbm_et_hint_target(Target,technical_access) :- sbm_target_topic(Target,security).
sbm_et_hint_target(Target,technical_access) :- sbm_target_topic(Target,operation).
sbm_et_hint_target(Target,service_continuity) :- sbm_target_topic(Target,continuity).
sbm_et_hint_target(Target,conditional_decommissioning) :- sbm_target_topic(Target,storage).
sbm_et_hint_target(Target,subcontract_permission) :- sbm_target_topic(Target,data_processing).


% ================= 3. Epistemic calculus =================
% conflict flag is separate from U. Conflict has priority at the assessed
% formula; this is deliberately conservative even if another OR branch is S.
% No derivation failure is interpreted as explicit negative evidence.
sbm_proof_of(Ws,C,Pol,P) :-
    member(P,Ws), P=proof(_,Pol,C,_,_).

sbm_atomic(Ws,C,Orientation,State,Conflict,leaf(C,Orientation,State,Conflict,Pos,Neg)) :-
    findall(P,sbm_proof_of(Ws,C,pos,P),Pos),
    findall(N,sbm_proof_of(Ws,C,neg,N),Neg),
    ( Pos\=[], Neg\=[] -> State=u, Conflict=true
    ; Conflict=false,
      ( Pos\=[] -> (Orientation=pos -> State=s ; State=c)
      ; Neg\=[] -> (Orientation=pos -> State=c ; State=s)
      ; State=u ) ).

sbm_eval(atom(C),Ws,S,K,T) :- sbm_atomic(Ws,C,pos,S,K,T).
sbm_eval(neg(C),Ws,S,K,T) :- sbm_atomic(Ws,C,neg,S,K,T).
sbm_eval(all(Fs),Ws,S,K,conjunction(S,K,Ts)) :-
    sbm_eval_list(Fs,Ws,States,Flags,Ts),
    sbm_conflict(Flags,K),
    ( K=true -> S=u
    ; memberchk(c,States) -> S=c
    ; sbm_all_state(States,s) -> S=s
    ; (memberchk(s,States);memberchk(p,States)) -> S=p
    ; S=u ).
sbm_eval(any(Fs),Ws,S,K,disjunction(S,K,Ts)) :-
    sbm_eval_list(Fs,Ws,States,Flags,Ts),
    sbm_conflict(Flags,K),
    ( K=true -> S=u
    ; memberchk(s,States) -> S=s
    ; sbm_all_state(States,c) -> S=c
    ; S=u ).
sbm_eval(pending(Fs),Ws,u,K,operator_not_specified(Ts)) :-
    sbm_eval_list(Fs,Ws,_,Flags,Ts),
    sbm_conflict(Flags,K).
% Composite conditions about a single scenario/target: never join loosely
% related clauses. Report all grounded components and per-clause results.
% Global explicit negative assertions apply to the same contract-wide scope.
sbm_eval(same_clause(Fs),Ws,S,K,scoped_conjunction(S,K,Global,Local)) :-
    sbm_eval(all(Fs),Ws,GlobalState,K,Global),
    findall(Cl,member(proof(_,_,_,scope(_,_,Cl),_),Ws),Cls0),
    sort(Cls0,Cls),
    findall(clause(Cl,State,Trace),
      ( member(Cl,Cls),
        include(sbm_in_clause(Cl),Ws,Scoped),
        sbm_eval(all(Fs),Scoped,State,_,Trace)
      ),Local),
    ( K=true -> S=u
    ; GlobalState=c -> S=c
    ; member(clause(_,s,_),Local) -> S=s
    ; member(clause(_,p,_),Local) -> S=p
    ; S=u ).
sbm_in_clause(Cl,proof(_,_,_,scope(_,_,Cl),_)).
sbm_eval_list([],_,[],[],[]).
sbm_eval_list([F|Fs],Ws,[S|Ss],[K|Ks],[T|Ts]) :-
    sbm_eval(F,Ws,S,K,T),
    sbm_eval_list(Fs,Ws,Ss,Ks,Ts).
sbm_conflict(Flags,true) :- memberchk(true,Flags), !.
sbm_conflict(_,false).
sbm_all_state([S|Ss],S) :- forall(member(X,Ss),X==S).

% ================= 4. Assessment and ontological provenance =================
sbm_assess(Context,Level,Criterion,State,Trace) :-
    sbm_assess_target(Context,criterion(Level,Criterion),State,Trace).
sbm_matrix_assess(Context,Condition,Level,State,Trace) :-
    sbm_assess_target(Context,matrix(Condition,Level),State,Trace).
sbm_relevance_assess(Context,State,Trace) :-
    sbm_assess_target(Context,relevance,State,Trace).

sbm_assess_target(Context,Target,State,Trace) :-
    sbm_rule(Target,Rule,Formula),
    sbm_witnesses(Context,Ws),
    sbm_assess_using(Context,Ws,Target,Rule,Formula,State,Trace).

sbm_assess_using(Context,Ws,Target,Rule,Formula,State,Trace) :-
    Context=ctx(File,Agreement,Provider,_),
    sbm_eval(Formula,Ws,State,Conflict,ProofTree),
    sbm_dm_expression(Target,Unit,Expression),
    findall(origin(O,Q,L),sbm_dm_evidence(Target,O,Q,L),Origins0),
    sort(Origins0,Origins),
    findall(O,sbm_dm_origin(Target,O),Refs0),sort(Refs0,Refs),
    findall(perspective(C,Class,Kind,Use,cover_reference(Line)),
       sbm_dm_mapping(Target,C,Class,Kind,Use,Line),Mappings),
    ( sbm_rationale(Target,Rationale) -> true ; Rationale="" ),
    findall(H,(sbm_candidate(Context,Topic,H),sbm_target_topic(Target,Topic)),Hints0),
    findall(H,(sbm_scope_evidence(Context,Aspect,H),sbm_scope_target(Target,Aspect)),ScopedHints),
    findall(H,(sbm_et_hint_target(Target,Aspect),sbm_et_context_evidence(Context,Aspect,H)),ETHints),
    findall(H,(sbm_formula_component(Formula,Component),
               sbm_et_blocked_signature(Context,Component,H)),BlockedHints),
    findall(H,sbm_qualified_evidence(Context,Target,H),QualifiedHints),
    append([Hints0,ScopedHints,ETHints,BlockedHints,QualifiedHints],AllHints),
    sort(AllHints,Hints),
    Trace=assessment(rule(Rule),scope(File,Agreement,Provider),
            decision_model(Unit,Expression,Refs,Origins),
            ontological_perspectives(Mappings,Rationale),
            proof_formula(Formula),proof_tree(ProofTree),conflict(Conflict),
            contextual_hints_not_proof(Hints)).

% Context hints are filtered to relevant targets; not logical evidence.
sbm_target_topic(criterion(baixa,apenas_dados_publicos_ou_administrativos),supply).
sbm_target_topic(criterion(baixa,apenas_dados_publicos_ou_administrativos),data_processing).
sbm_target_topic(criterion(baixa,sem_acesso_ou_somente_leitura),access).
sbm_target_topic(criterion(baixa,nao_hospeda_nao_opera),storage).
sbm_target_topic(criterion(baixa,nao_hospeda_nao_opera),operation).
sbm_target_topic(criterion(baixa,nao_recebe_contas_privilegiadas),access).
sbm_target_topic(criterion(baixa,nao_afeta_servicos_essenciais),continuity).
sbm_target_topic(criterion(media,dados_internos_nao_sensiveis),data_processing).
sbm_target_topic(criterion(media,acesso_operacional_restrito),access).
sbm_target_topic(criterion(media,nao_hospeda_producao),storage).
sbm_target_topic(criterion(media,sem_privilegio),access).
sbm_target_topic(criterion(media,impacto_local_e_reversivel),continuity).
sbm_target_topic(criterion(alta,dados_pessoais_financeiros_estrategicos),data_processing).
sbm_target_topic(criterion(alta,opera_sistemas_de_negocio),operation).
sbm_target_topic(criterion(alta,opera_producao),operation).
sbm_target_topic(criterion(alta,pode_receber_acessos_elevados),access).
sbm_target_topic(criterion(alta,pode_interromper_servicos_criticos),continuity).
sbm_target_topic(criterion(critica,hospeda_sistemas_dados),storage).
sbm_target_topic(criterion(critica,opera_identidade_redes_seguranca),security).
sbm_target_topic(criterion(critica,opera_identidade_redes_seguranca),operation).
sbm_target_topic(criterion(critica,detem_chaves_logs_backups),storage).
sbm_target_topic(criterion(critica,processa_dados_sensiveis_em_escala),data_processing).
sbm_target_topic(criterion(critica,impacto_sistemico),continuity).
sbm_target_topic(matrix(hospeda_dados_ou_sistemas,critica),storage).
sbm_target_topic(matrix(opera_identidade_redes_seguranca,critica),operation).
sbm_target_topic(matrix(opera_identidade_redes_seguranca,critica),security).
sbm_target_topic(matrix(processa_dados_pessoais_sigilosos,alta),data_processing).
sbm_target_topic(matrix(acesso_privilegiado,alta),access).
sbm_target_topic(matrix(pode_parar_servico_essencial,alta),continuity).
sbm_target_topic(matrix(apenas_suporte_administrativo,baixa),supply).
sbm_target_topic(relevance,data_processing).
sbm_target_topic(relevance,operation).

% Scope evidence is not a proof. Keep relevant hints in the existing trace slot.
sbm_scope_topic(storage_solution,storage).
sbm_scope_topic(storage_solution,data_processing).
sbm_scope_topic(technical_support,operation).
sbm_scope_topic(technical_support,security).
sbm_scope_topic(technical_mentoring,operation).
sbm_scope_topic(software_licensing,operation).
sbm_scope_topic(equipment_supply,supply).
sbm_scope_topic(conditional_data_deletion,data_processing).
sbm_scope_topic(subcontract_permission,data_processing).
sbm_scope_topic(subcontract_restriction,data_processing).
sbm_scope_target(Target,Aspect) :-
    sbm_scope_topic(Aspect,Topic),sbm_target_topic(Target,Topic).
sbm_scope_target(question(direito_auditoria),inspection_provision).
sbm_scope_target(question(pretensao_subcontratar),subcontract_permission).
sbm_scope_target(question(pretensao_subcontratar),subcontract_restriction).
sbm_scope_target(question(subcontratacao_transferencia),subcontract_permission).
sbm_scope_target(question(desativacao_exclusao),conditional_data_deletion).
sbm_scope_target(question(acesso_dados_sensiveis),conditional_data_deletion).
sbm_scope_target(question(acesso_fisico),technical_support).
sbm_scope_target(question(acesso_fisico),physical_premises_mention).
sbm_scope_target(question(acesso_area_critica),physical_premises_mention).
sbm_scope_target(question(alocacao_acesso),physical_premises_mention).
sbm_scope_target(question(acesso_area_critica),technical_support).
sbm_scope_target(question(alocacao_acesso),technical_support).

% Matrix-only projection is a distinct inspection of the six DM2 conditions.
% It does not apply the v7 operational policy or decide the final classification.
sbm_matrix_classification(Context,classification(Status,Levels,Matrix)) :-
    sbm_witnesses(Context,Ws),
    sbm_matrix_classification_using(Context,Ws,Status,Levels,Matrix).
sbm_matrix_classification_using(Context,Ws,Status,Levels,Matrix) :-
    findall(result(Condition,Level,State,Trace),
      ( sbm_rule(matrix(Condition,Level),Rule,Formula),
        sbm_assess_using(Context,Ws,matrix(Condition,Level),Rule,Formula,State,Trace)
      ),Matrix),
    findall(L,member(result(_,L,s,_),Matrix),L0),
    sort(L0,Levels),
    ( Levels=[] -> Status=undetermined
    ; Levels=[_] -> Status=one_supported_level
    ; Status=multiple_supported_levels ).
% ================= 4A. Revision 7: explicit decision policy =================
% Source: human-review request to allow absence conditions of lower profiles
% to succeed under NAF when signed contractual scope does not defeat them.
% This policy is not a change to the DM, COVeR, TBox, FKM or signatures.
% NAF is local to the finite witness set of one agreement/provider context.
% It is defeasible: rerun the policy when evidence is added. Silence about
% a positive requirement (e.g. restricted access, solely public data) does
% not meet it. A conflict (even when epistemic U) never licenses NAF.
%
% A permitted default is keyed by the actual DM2 bridge unit and orientation.
% B02 "nenhum ou somente leitura": only the no-access alternative can default,
% not the read-only alternative. The other listed defaults apply to negative
% literals only. B11/B18 remain unresolved; no NAF on upper levels/questions.
sbm_v7_naf(b02,atom(no_system_access)).
sbm_v7_naf(b03,neg(hosts_infrastructure)).
sbm_v7_naf(b03,neg(operates_infrastructure)).
sbm_v7_naf(b04,neg(receives_privileged_accounts)).
sbm_v7_naf(b05,neg(affects_essential_services)).
sbm_v7_naf(b06,neg(sensitive_data)).
sbm_v7_naf(b08,neg(hosts_production)).
sbm_v7_naf(b09,neg(privileged_access)).

% Defeaters of a DEFAULT, not additional signed proofs or logical equivalences.
% More specific or related positive signatures may make defaulting unsafe.
% A related proof can block NAF without establishing explicit contradiction.
sbm_v7_defeaters(atom(no_system_access),[read_only_system_access,operational_access,
    possible_access_grant,elevated_access_grant,privileged_access,
    administrative_access,access_main_system,staff_access_it_asset]).
sbm_v7_defeaters(neg(hosts_infrastructure),[hosts_company_data,hosts_company_systems,hosts_production]).
sbm_v7_defeaters(neg(operates_infrastructure),[operates_environment,operates_system,
    operates_networks,operates_security,operates_identity,operates_production_environment]).
sbm_v7_defeaters(neg(receives_privileged_accounts),[privileged_access,administrative_access,elevated_access_grant]).
sbm_v7_defeaters(neg(affects_essential_services),[possible_essential_service_interruption]).
sbm_v7_defeaters(neg(sensitive_data),[sensitive_processed_data,manipulates_sensitive_data,
    access_sensitive_data,personal_data_scope,processes_personal_data,processes_confidential_data]).
sbm_v7_defeaters(neg(hosts_production),[]).
sbm_v7_defeaters(neg(privileged_access),[receives_privileged_accounts,administrative_access,elevated_access_grant]).

sbm_v7_opposite(atom(C),neg,C).
sbm_v7_opposite(neg(C),pos,C).
sbm_v7_blockers(F,Ws,Blocked) :-
    sbm_v7_defeaters(F,Components),
    findall(P,(member(C,Components),sbm_proof_of(Ws,C,pos,P)),Ps),
    sort(Ps,Blocked).

% Decision-state atoms are deliberately different at the public interface.
sbm_v7_state(s,met).
sbm_v7_state(c,not_met).
sbm_v7_state(p,partial).
sbm_v7_state(u,unresolved).

% Deterministic recursive interpretation only for B02-B06/B08-B09.
% Where no NAF exists under a formula, return v6 result and proof tree unchanged;
% in particular same_clause and pending keep their original semantics.
sbm_v7_has_naf(Id,F) :- sbm_v7_naf(Id,F), !.
sbm_v7_has_naf(Id,all(Fs)) :- member(F,Fs),sbm_v7_has_naf(Id,F), !.
sbm_v7_has_naf(Id,any(Fs)) :- member(F,Fs),sbm_v7_has_naf(Id,F), !.

sbm_v7_eval(Id,F,Ws,D,K,T) :-
    ( sbm_v7_has_naf(Id,F) ->
        sbm_v7_eval_policy(Id,F,Ws,D,K,T)
    ; sbm_eval(F,Ws,D,K,Ep), T=evidential(F,Ep) ).

sbm_v7_eval_policy(Id,F,Ws,D,K,decision_leaf(F,D,K,Basis,Ep)) :-
    sbm_v7_naf(Id,F), !,
    sbm_eval(F,Ws,E,K,Ep),
    ( K=true -> D=u,Basis=conflict
    ; E=s -> D=s,Basis=signed_evidence
    ; E=c -> D=c,Basis=signed_counterevidence
    ; sbm_v7_blockers(F,Ws,Blocked), Blocked\=[] ->
        D=u,Basis=default_blocked(Blocked)
    ; sbm_v7_opposite(F,Pol,C),
      ground(Pol-C), \+ sbm_proof_of(Ws,C,Pol,_) ->
        D=s,Basis=naf(no_proof(Pol,C),scope(agreement_provider),no_default_blockers)
    ; D=u,Basis=unresolved ).
sbm_v7_eval_policy(Id,all(Fs),Ws,D,K,decision_conjunction(D,K,Ts)) :-
    sbm_v7_eval_list(Id,Fs,Ws,Ss,Ks,Ts),
    sbm_conflict(Ks,K),
    ( K=true -> D=u
    ; memberchk(c,Ss) -> D=c
    ; sbm_all_state(Ss,s) -> D=s
    ; (memberchk(s,Ss);memberchk(p,Ss)) -> D=p
    ; D=u ).
sbm_v7_eval_policy(Id,any(Fs),Ws,D,K,decision_disjunction(D,K,Ts)) :-
    sbm_v7_eval_list(Id,Fs,Ws,Ss,Ks,Ts),
    sbm_conflict(Ks,K),
    ( K=true -> D=u
    ; memberchk(s,Ss) -> D=s
    ; sbm_all_state(Ss,c) -> D=c
    ; D=u ).
sbm_v7_eval_list(_,[],_,[],[],[]).
sbm_v7_eval_list(Id,[F|Fs],Ws,[S|Ss],[K|Ks],[T|Ts]) :-
    sbm_v7_eval(Id,F,Ws,S,K,T),
    sbm_v7_eval_list(Id,Fs,Ws,Ss,Ks,Ts).

sbm_v7_class_unit(criterion(L,_),L).
sbm_v7_class_unit(matrix(_,L),L).
sbm_v7_unit_using(Ws,Id,T,decision_unit(Id,T,E,K,D,Trace)) :-
    sbm_rule(T,Id,F),
    sbm_eval(F,Ws,E,K,_),
    sbm_v7_eval(Id,F,Ws,D0,K,Trace),
    sbm_v7_state(D0,D).
sbm_v7_units(Ws,Units) :-
    findall(U,(sbm_rule(T,Id,_),sbm_v7_class_unit(T,_),
               sbm_v7_unit_using(Ws,Id,T,U)),Units).
% Public inspection of ANY of the 40 units. No default for relevance/questions.
sbm_decision_assess(Context,Id,Unit) :-
    sbm_witnesses(Context,Ws),
    sbm_v7_unit_using(Ws,Id,_,Unit).

sbm_v7_unit_met(Units,Id) :- memberchk(decision_unit(Id,_,_,false,met,_),Units).
sbm_v7_unit_signed(Units,Id) :- memberchk(decision_unit(Id,_,s,false,met,_),Units).
sbm_v7_all_met(Units,Ids) :- forall(member(Id,Ids),sbm_v7_unit_met(Units,Id)).
sbm_v7_profile_consistent(Units,Level) :-
    \+ (member(decision_unit(_,criterion(Level,_),E,K,D,_),Units),
        (E=c;K=true;D=not_met)).
sbm_v7_higher_conflict(Units,Level) :-
    sbm_level(Level,R),
    member(decision_unit(_,T,_,true,_,_),Units),
    sbm_v7_class_unit(T,L),sbm_level(L,H),H>R.
sbm_v7_lower_allowed(Units,Level) :-
    sbm_v7_profile_consistent(Units,Level),
    \+ sbm_v7_higher_conflict(Units,Level).

% A profile with non-sensitive data restrictions cannot ignore signed
% evidence of sensitive data or scope that contradicts its positive anchor.
% These safeguards do not change v6 states, and do not generate proofs.
sbm_v7_low_scope_ok(Ws) :-
    \+ (member(C,[internal_data,sensitive_data,sensitive_processed_data,manipulates_sensitive_data,
           access_sensitive_data,personal_data_scope,processes_personal_data,processes_confidential_data]),
        sbm_proof_of(Ws,C,pos,_)).
sbm_v7_guard_met(Id,F,Ws) :- sbm_v7_eval(Id,F,Ws,s,false,_).

% Candidate derivations: the profiles are the operational interpretation of
% the descriptive DM2 conditions, with no score, quota or contract-specific
% rule. NAF cannot support an upper level. Any signed sufficient upper-level
% descriptive or matrix condition yields a candidate (including B14, which
% expresses capacity for elevated grant, not an actual grant). B11/B18
% remain pending, hence cannot yield a candidate.
sbm_v7_candidate(_,Units,L,upper_signed(Id,T)) :-
    member(L,[alta,critica]),
    member(decision_unit(Id,T,s,false,met,_),Units),
    sbm_v7_class_unit(T,L).
% Low: M06 remains an independent signed matrix anchor; it is not a default.
sbm_v7_candidate(Ws,Units,baixa,low_matrix(m06)) :-
    sbm_v7_unit_signed(Units,m06),
    sbm_v7_lower_allowed(Units,baixa),
    sbm_v7_low_scope_ok(Ws),
    sbm_v7_all_met(Units,[b02,b03,b04,b05]).
% Alternatively, a signed data-restriction or access-restriction anchor and
% all absence/access guards are required; B01 may be U if B02 has signed proof,
% but no contrary evidence of non-public/admin data is allowed.
sbm_v7_candidate(Ws,Units,baixa,low_profile(anchor(A),guards([b02,b03,b04,b05]))) :-
    sbm_v7_lower_allowed(Units,baixa),sbm_v7_low_scope_ok(Ws),
    member(A,[b01,b02]),sbm_v7_unit_signed(Units,A),
    sbm_v7_all_met(Units,[b02,b03,b04,b05]).
% Medium, revised in v9: B06 requires affirmative internal data AND its
% non-sensitivity restriction. For B07/B10, B06's sensitivity restriction
% is not an independent mandatory guard; the three anchors address different
% dimensions. Evidence that contradicts the medium profile, conflicts, and
% the shared absence guards B08/B09 STILL apply. No affirmative anchor by NAF.
sbm_v7_medium_anchor(Units,b06) :- sbm_v7_unit_met(Units,b06).
sbm_v7_medium_anchor(Units,b07) :- sbm_v7_unit_signed(Units,b07).
sbm_v7_medium_anchor(Units,b10) :- sbm_v7_unit_signed(Units,b10).
sbm_v9_medium_guards(b06,Ws,[b08,b09,non_sensitive_data]) :-
    sbm_v7_guard_met(b06,neg(sensitive_data),Ws).
sbm_v9_medium_guards(b07,_,[b08,b09]).
sbm_v9_medium_guards(b10,_,[b08,b09]).
sbm_v7_candidate(Ws,Units,media,medium_profile(anchor(A),guards(Guards))) :-
    sbm_v7_lower_allowed(Units,media),
    sbm_v7_medium_anchor(Units,A),
    sbm_v7_all_met(Units,[b08,b09]),
    sbm_v9_medium_guards(A,Ws,Guards).

% Every supported candidate/derivation is retained even if a higher level wins.
% This is the v7 support calculus, deliberately indeterminate without support.
% The v8 residual default is separate, not inserted into the candidate set.
sbm_v7_select(Ws,Units,Status,Levels,Candidates) :-
    findall(R-L-Reason,(sbm_v7_candidate(Ws,Units,L,Reason),sbm_level(L,R)),Raw),
    sort(Raw,Ordered),
    findall(candidate(L,Reason),member(_-L-Reason,Ordered),Candidates),
    findall(R-L,member(R-L-_,Ordered),Rank0),sort(Rank0,Ranked),
    ( Ranked=[] -> Status=undetermined,Levels=[]
    ; Ranked=[_-L] -> Status=one_supported_level,Levels=[L]
    ; last(Ranked,_-L),Status=highest_supported_level,Levels=[L] ).

% ================= 4B. Revision 8: closed residual decision policy =================
% All supported candidates come exclusively from section 4A. NAF over the
% completed finite candidate list proves failure of a supported classification,
% not the real-world absence of any criterion. The empty list is NOT a proof
% of the baixa profile. No default candidate or witness is manufactured.
sbm_v8_residual(Candidates,default_naf(no_supported_candidate([critica,alta,media,baixa]),
                                      scope(agreement_provider),not_proof_of_absence)) :-
    ground(Candidates),
    \+ member(candidate(critica,_),Candidates),
    \+ member(candidate(alta,_),Candidates),
    \+ member(candidate(media,_),Candidates),
    \+ member(candidate(baixa,_),Candidates).
sbm_v8_select(Ws,Units,Status,Levels,Candidates,Basis) :-
    sbm_v7_select(Ws,Units,SupportStatus,Supported,Candidates),
    ( Supported=[L] ->
        Status=SupportStatus,Levels=[L],
        findall(R,member(candidate(L,R),Candidates),Reasons),
        Basis=supported_profile(L,Reasons)
    ; Supported=[],sbm_v8_residual(Candidates,Basis),
        Status=default_low_naf,Levels=[baixa] ).

% Fail (or propagate context-validation error) before any residual decision
% when an arbitrary/unbound/invalid context is passed directly by a caller.
sbm_v8_context(Context) :-
    ground(Context),
    Context=ctx(File,Agreement,Provider,Facts),
    sbm_make_context(File,Facts,ctx(File,Agreement,Provider,Facts)).

% Public classification always selects one level for a successfully evaluated
% context. default_low_naf is distinguishable from one/highest_supported_level.
% The six original matrix traces stay epistemic; decision_report/2 contains
% the full operational trace. sbm_supported_level/4 never enumerates defaults.
sbm_classification(Context,classification(Status,Levels,Matrix)) :-
    sbm_v8_context(Context),
    sbm_witnesses(Context,Ws),
    sbm_v7_units(Ws,Units),
    sbm_v8_select(Ws,Units,Status,Levels,_,_),
    sbm_matrix_classification_using(Context,Ws,_,_,Matrix).
sbm_classification_basis(Context,Basis) :-
    sbm_v8_context(Context),
    sbm_witnesses(Context,Ws),sbm_v7_units(Ws,Units),
    sbm_v8_select(Ws,Units,_,_,_,Basis).
sbm_supported_level(Context,Level,Reason,Trace) :-
    sbm_decision_report(Context,decision_report(_,_,_,_,Candidates,Units,Guards)),
    member(candidate(Level,Reason),Candidates),
    Trace=decision_trace(Units,Guards).
sbm_decision_report(Context,decision_report(Agreement,Provider,Status,Levels,Candidates,Units,Guards)) :-
    sbm_v8_context(Context),
    Context=ctx(_,Agreement,Provider,_),
    sbm_witnesses(Context,Ws),
    sbm_v7_units(Ws,Units),
    sbm_v8_select(Ws,Units,Status,Levels,Candidates,Basis),
    sbm_v7_eval(b06,neg(sensitive_data),Ws,S,K,T),
    sbm_v7_state(S,D),
    findall(P,(member(C,[internal_data,sensitive_data,sensitive_processed_data,manipulates_sensitive_data,
           access_sensitive_data,personal_data_scope,processes_personal_data,processes_confidential_data]),
           sbm_proof_of(Ws,C,pos,P)),LowBlockers0),sort(LowBlockers0,LowBlockers),
    findall(higher_conflict(L,Id,Target),
        (member(L,[baixa,media]),sbm_level(L,R),
         member(decision_unit(Id,Target,_,true,_,_),Units),
         sbm_v7_class_unit(Target,H),sbm_level(H,HR),HR>R),Conflicts),
    findall(unresolved_upper(Id,Target,E,K0),
        ( member(decision_unit(Id,Target,E,K0,_,_),Units),
          sbm_v7_class_unit(Target,L0),memberchk(L0,[alta,critica]),
          memberchk(E,[p,u]) ),UnresolvedUpper),
    Guards=[guard(non_sensitive_data,D,K,T),guard(low_scope_blockers,LowBlockers),
            guard(higher_conflicts,Conflicts),guard(classification_basis,Basis),
            guard(unresolved_upper_units,UnresolvedUpper)].

% Descriptive profile for every level (including medium), no numeric score.
sbm_level_profile(Context,Level,Profile) :-
    sbm_level(Level,_),
    sbm_witnesses(Context,Ws),
    findall(result(C,S,T),
      ( sbm_rule(criterion(Level,C),Rule,F),
        sbm_assess_using(Context,Ws,criterion(Level,C),Rule,F,S,T)
      ),Profile).
sbm_explanation(Context,Target,State,Explanation) :-
    sbm_assess_target(Context,Target,State,Explanation).

% Question frames are NOT classification conditions; keep thesis-style semantic
% questions available for explanation and comparison.
sbm_question_assess(Context,Question,State,Trace) :-
    sbm_assess_target(Context,question(Question),State,Trace).

% Select only unresolved assessments. No new assert/1, no
% automatic substitution into the symbolic result. Trace contains the original
% symbolic status, DM2 origins, COVeR perspectives and evidence/proof tree.
sbm_unresolved_assessments(Context,Queue) :-
    sbm_witnesses(Context,Ws),
    findall(pending(Target,State,Trace),
      ( sbm_rule(Target,Rule,F),
        sbm_assess_using(Context,Ws,Target,Rule,F,State,Trace),
        memberchk(State,[p,u]) ),Queue).

sbm_summary(Context,summary(Agreement,Provider,Status,Levels,Matrix,Criteria,Questions,Relevance)) :-
    Context=ctx(_,Agreement,Provider,_),
    sbm_classification(Context,classification(Status,Levels,FullMatrix)),
    findall(matrix(C,L,S),member(result(C,L,S,_),FullMatrix),Matrix),
    sbm_witnesses(Context,Ws),
    findall(criterion(L,C,S),(sbm_rule(criterion(L,C),_,F),sbm_eval(F,Ws,S,_,_)),Criteria),
    findall(question(Q,S),(sbm_rule(question(Q),_,F),sbm_eval(F,Ws,S,_,_)),Questions),
    sbm_rule(relevance,_,RF),sbm_eval(RF,Ws,Relevance,_,_).

% ================= 5. Structural integrity and in-memory synthetic tests =================
% No synthetic fact is asserted into the program or into an FKM. The sample
% contexts are constructed only while running tests; no real contract IDs.
sbm_formula_component(atom(C),C).
sbm_formula_component(neg(C),C).
sbm_formula_component(all(Fs),C) :- member(F,Fs),sbm_formula_component(F,C).
sbm_formula_component(any(Fs),C) :- member(F,Fs),sbm_formula_component(F,C).
sbm_formula_component(pending(Fs),C) :- member(F,Fs),sbm_formula_component(F,C).
sbm_formula_component(same_clause(Fs),C) :- member(F,Fs),sbm_formula_component(F,C).

sbm_integrity :-
    sbm_et_integrity,
    findall(L,sbm_level(L,_),Ls), length(Ls,4), sort(Ls,UniqueLs),length(UniqueLs,4),
    forall(sbm_level(L,_),(findall(C,sbm_rule(criterion(L,C),_,_),Cs),
                                 sort(Cs,Us),length(Cs,5),length(Us,5))),
    findall(C,sbm_rule(matrix(C,_),_,_),Ms),length(Ms,6),sort(Ms,UM),length(UM,6),
    findall(M,sbm_dm_mapping(criterion(_,_),_,M,_,_,_),Mappings),length(Mappings,44),
    findall(Q,sbm_rule(question(Q),_,_),Qs),length(Qs,13),sort(Qs,UQs),length(UQs,13),
    forall(sbm_rule(T,_,F),
       ( once(sbm_dm_expression(T,_,_)),once(sbm_dm_origin(T,_)),
         once(sbm_dm_mapping(T,_,_,_,_,_)),
         forall(sbm_formula_component(F,C),
            ( once(sbm_declared_effect(pos(C))),
              once(sbm_declared_effect(neg(C))) )) )).

% Qualified effects can only address components already defined by DM2.
sbm_et_integrity :-
    findall(Id,sbm_et_signature(Id,_,_,_,_,_,_,_),Ids),
    sort(Ids,Unique),length(Ids,N),length(Unique,N),
    forall(sbm_et_signature(_,Policy,Role,Moment,Aliases,Targets,Effects,_),
        ( sbm_v7_et_policy_role(Policy,Role,Moment),
          once(sbm_et_policy(Policy,_)),
          Aliases=[_|_],Targets=[_|_],Effects=[_|_],
          forall(member(E,Effects),
              ( E=..[Pol,C],memberchk(Pol,[pos,neg]),
                once((sbm_rule(_,_,F),sbm_formula_component(F,C))) )) )).

% Integrity only: v6 introduced these pre-existing modal policies.
sbm_v7_et_policy_role(accompanied_remote,provider,permission_to_act).
sbm_v7_et_policy_role(approved_plan,provider,duty_to_act).
sbm_v7_et_policy_role(assisted_stage,provider,duty_to_act).
sbm_v7_et_policy_role(conditional_removal,provider,duty_to_act).
sbm_v7_et_policy_role(end_request,provider,duty_to_act).
sbm_v7_et_policy_role(implementation_selection,provider,duty_to_act).
sbm_v7_et_policy_role(implementation_workflows,provider,duty_to_act).
sbm_v7_et_policy_role(license_scope,provider,duty_to_act).
sbm_v7_et_policy_role(necessary_privilege,provider,permission_to_act).
sbm_v7_et_policy_role(on_site_demand,provider,duty_to_act).
sbm_v7_et_policy_role(operation_stage,provider,duty_to_act).
sbm_v7_et_policy_role(permission,provider,permission_to_act).
sbm_v7_et_policy_role(required,customer,duty_to_act).
sbm_v7_et_policy_role(required,provider,duty_to_act).
sbm_v7_et_policy_role(right,customer,right_to_action).
sbm_v7_et_policy_role(technical_remedy,provider,duty_to_act).
sbm_v7_et_policy_role(transition_deletion,provider,duty_to_act).
sbm_v7_et_policy_role(transition_stage,provider,duty_to_act).

sbm_declared_effect(Effect) :- sbm_signature(_,_,_,Effects),member(Effect,Effects).
sbm_declared_effect(Effect) :- sbm_action_signature(_,_,_,_,_,Effects,_),member(Effect,Effects).
sbm_declared_effect(Effect) :- sbm_et_signature(_,_,_,_,_,_,Effects,_),member(Effect,Effects).
sbm_declared_effect(pos(possible_service_interruption)).
sbm_declared_effect(pos(access_sensitive_data)).
sbm_declared_effect(pos(formal_offboarding)).

sbm_test_context(Texts,Context) :-
    findall(source(N,contract_clause(test_agreement,C,"TEST",Text)),
            (nth1(N,Texts,Text),format(atom(C),'clause_~d',[N])),Clauses),
    findall(source(N,clause_of(C,test_agreement)),
            (nth1(N,Texts,_),format(atom(C),'clause_~d',[N])),Links),
    append([[source(1,contract(test_agreement)),
             source(2,instance_of(test_agreement,legal_service_agreement)),
             source(3,instance_of(test_provider,agent)),
             source(4,plays_role(test_provider,hired_service_provider_role,test_agreement))],
            Clauses,Links],Facts),
    sbm_make_context(synthetic,Facts,Context).

sbm_self_test :-
    sbm_integrity,
    sbm_et_self_test,
    \+ sbm_admissible(plays_role(_,_,_)),
    \+ sbm_admissible((legal_relation_instance(_,_,_,_):-true)),
    sbm_test_context([],Empty),
    forall(sbm_assess(Empty,_,_,S,_),S==u),
    sbm_classification(Empty,classification(default_low_naf,[baixa],_)),
    sbm_test_context(["O contratado tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato."],High),
    sbm_matrix_assess(High,acesso_privilegiado,alta,s,_),
    sbm_assess(High,media,sem_privilegio,c,_),
    sbm_classification(High,classification(one_supported_level,[alta],_)),
    sbm_test_context(["O contratado não tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato."],NoPriv),
    sbm_assess(NoPriv,media,sem_privilegio,s,_),
    sbm_matrix_assess(NoPriv,acesso_privilegiado,alta,c,_),
    sbm_test_context(["O contratado não hospeda infraestrutura de TI do BNDES no âmbito deste contrato."],Partial),
    sbm_assess(Partial,baixa,nao_hospeda_nao_opera,p,_),
    sbm_test_context(["O contratado não hospeda infraestrutura de TI do BNDES no âmbito deste contrato.",
                      "O contratado não opera infraestrutura de TI do BNDES no âmbito deste contrato."],Both),
    sbm_assess(Both,baixa,nao_hospeda_nao_opera,s,_),
    sbm_test_context(["O contratado tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato.",
                      "O contratado não tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato."],Conflict),
    sbm_matrix_assess(Conflict,acesso_privilegiado,alta,u,_),
    sbm_test_context(["O contratado hospeda dados do BNDES no âmbito deste contrato."],Hosting),
    sbm_matrix_assess(Hosting,hospeda_dados_ou_sistemas,critica,s,_),
    sbm_assess(Hosting,critica,hospeda_sistemas_dados,s,_),
    sbm_test_context(["O contratado pode receber acessos elevados aos sistemas do BNDES no âmbito deste contrato."],Possible),
    sbm_assess(Possible,alta,pode_receber_acessos_elevados,s,_),
    sbm_matrix_assess(Possible,acesso_privilegiado,alta,u,_),
    sbm_test_context(["O impacto do serviço contratado é local.",
                      "O impacto do serviço contratado é reversível."],Separate),
    sbm_assess(Separate,media,impacto_local_e_reversivel,p,_),
    sbm_test_context(["O impacto do serviço contratado é local e reversível."],Same),
    sbm_assess(Same,media,impacto_local_e_reversivel,s,_),
    sbm_test_context(["Caso autorizado, o contratado tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato."],Conditional),
    sbm_matrix_assess(Conditional,acesso_privilegiado,alta,u,_),
    sbm_test_context(["O contratado deverá hospedar dados do BNDES no âmbito deste contrato."],Norm0),
    Norm0=ctx(F,A,P,Facts0),
    append(Facts0,[source(10,action_type(host_company_data)),
                   source(11,legal_relation_instance(clause_1,duty_to_act,P,host_company_data))],Facts),
    sbm_make_context(F,Facts,Norm),
    sbm_matrix_assess(Norm,hospeda_dados_ou_sistemas,critica,s,_),
    sbm_matrix_assess(Norm0,hospeda_dados_ou_sistemas,critica,u,_),
    sbm_migration_scope("CLÁUSULA PRIMEIRA – OBJETO",
       "O presente contrato tem por objeto aquisição de solução, com os respectivos serviços correlatos de instalação, migração de dados e suporte técnico, conforme especificações contratuais.",Services),
    memberchk(migracao_dados,Services),
    \+ sbm_migration_scope("CLÁUSULA PRIMEIRA – OBJETO",
       "O presente contrato tem por objeto aquisição de solução, com os respectivos serviços correlatos de instalação, migração de dados e suporte técnico, conforme especificações, salvo quando dispensado.",_),
    sbm_test_object_context(provide_data_storage_solution,duty_to_act,
      "O presente contrato tem por objeto o fornecimento de solução de armazenamento.",Supply),
    sbm_matrix_assess(Supply,hospeda_dados_ou_sistemas,critica,u,_),
    sbm_matrix_assess(Supply,apenas_suporte_administrativo,baixa,c,_),
    sbm_test_object_context(process_personal_data,duty_to_act,
      "O presente contrato tem por objeto o tratamento de dados pessoais.",Processing),
    sbm_matrix_assess(Processing,processa_dados_pessoais_sigilosos,alta,s,_),
    sbm_classification(Processing,classification(one_supported_level,[alta],_)),
    sbm_test_object_context(operate_networks,duty_to_act,
      "O presente contrato tem por objeto a operação de redes.",Networks),
    sbm_matrix_assess(Networks,opera_identidade_redes_seguranca,critica,s,_),
    sbm_test_object_context(process_personal_data,duty_to_act,
      "O presente contrato tem por objeto eventual tratamento de dados pessoais.",ConditionalData),
    sbm_matrix_assess(ConditionalData,processa_dados_pessoais_sigilosos,alta,u,_),
    sbm_test_object_context(receive_elevated_access,permission_to_act,
      "O contratado poderá receber acesso elevado.",Permission),
    sbm_assess(Permission,alta,pode_receber_acessos_elevados,s,_),
    sbm_matrix_assess(Permission,acesso_privilegiado,alta,u,_),
    sbm_question_assess(Empty,acesso_fisico,u,_),
    sbm_registered_fact(Empty,action_type(access_physical_area),absent_from_fkm,[]),
    sbm_unresolved_assessments(Empty,Q),member(pending(question(acesso_fisico),u,_),Q),
    sbm_recover_clause_line("contract_clause(test_agreement,clause_x,'TEST','CONTRA'TADO').",Fixed),
    read_term_from_atom(Fixed,contract_clause(test_agreement,clause_x,'TEST',Recovered),[]),
    atom_string(Recovered,"CONTRA'TADO").

sbm_test_object_context(Action,Moment,Text,Context) :-
    sbm_test_context([],ctx(F,A,P,Facts0)),
    append(Facts0,[source(5,clause_of(object_clause,A)),
                   source(6,contract_clause(A,object_clause,"CLÁUSULA PRIMEIRA - OBJETO",Text)),
                   source(7,action_type(Action)),
                   source(8,legal_relation_instance(object_clause,Moment,P,Action))],Facts),
    sbm_make_context(F,Facts,Context).

% ================= 6. Qualified ET regression tests (synthetic inputs only) =================
% Every input is a synthetic in-memory data context, not a contract-specific rule.
% Builds one ET clause plus one original parent clause.
sbm_test_et_context(Action,Target,Role,Moment,Condition,Scope,Context) :-
    sbm_test_context(["Original contractual statement."],ctx(F,A,P,Base)),
    Customer=test_customer,
    ( Role==provider -> Bearer=P ; Bearer=Customer ),
    append(Base,[
      source(20,plays_role(Customer,service_customer_role,A)),
      source(21,instance_of(Customer,agent)),
      source(22,action_type(Action)),
      source(23,clause_of(spec_clause,A)),
      source(24,contract_clause(A,spec_clause,"Technical annex","Synthetic technical requirement.")),
      source(25,et_legal_relation(spec_clause,Moment,Bearer,Action,Condition,Scope)),
      source(26,et_action_target(spec_clause,Action,Target)),
      source(27,et_clause_scope(spec_clause,Scope)),
      source(28,et_provenance(spec_clause,test_document,paragraphs([1]))),
      source(29,et_source_paragraph(test_document,1,"Synthetic technical requirement.")),
      source(30,et_document(test_document,"synthetic.docx","synthetic-hash")),
      source(31,et_document_for_contract(test_document,A)),
      source(32,et_document_link(test_document,A,clause_1))
    ],Facts),
    sbm_make_context(F,Facts,Context).

sbm_without_et_predicate(ctx(F,A,P,Facts),Name,ctx(F,A,P,Filtered)) :-
    exclude(sbm_source_functor(Name),Facts,Filtered).
sbm_source_functor(Name,source(_,Term)) :- functor(Term,Name,_).

sbm_et_self_test :-
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,provider,
                        duty_to_act,on_dates_defined_by_customer_with_notice,general,Admin),
    sbm_classification(Admin,classification(one_supported_level,[alta],_)),
    sbm_matrix_assess(Admin,acesso_privilegiado,alta,s,_),
    sbm_assess(Admin,alta,pode_receber_acessos_elevados,s,_),
    sbm_assess(Admin,media,sem_privilegio,c,_),
    sbm_question_assess(Admin,acesso_administrativo,s,_),
    sbm_matrix_assess(Admin,opera_identidade_redes_seguranca,critica,u,_),
    sbm_assess(Admin,baixa,nao_recebe_contas_privilegiadas,u,_),
    sbm_et_evidence(Admin,spec_clause,privileged_access,Proof),
    Proof=proof(e03,pos,privileged_access,_,qualified_contractual_scope(required,
           on_dates_defined_by_customer_with_notice,general,customer_management_servers,_,_,_)),
    % A conditional optional service is not a scheduled duty.
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,provider,
                        duty_to_act,if_customer_approved_service_order,general,Optional),
    sbm_matrix_assess(Optional,acesso_privilegiado,alta,u,_),
    Optional=ctx(OF,OA,OP,OFacts),
    append(OFacts,[source(50,contract_clause(OA,spec_clause,"Projected statement",
                    "O contratado tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato.")),
                   source(51,legal_relation_instance(spec_clause,duty_to_act,OP,remove_operating_system_users))],ProjectedFacts),
    sbm_make_context(OF,ProjectedFacts,Projected),
    sbm_matrix_assess(Projected,acesso_privilegiado,alta,u,_),
    sbm_et_evidence(Optional,spec_clause,privileged_access,Blocked),
    Blocked=qualified_condition_not_established(e03,privileged_access,_,_,_,_,_,_,_,_),
    % Wrong bearer, legal moment, target, provenance or applicability cannot prove privilege.
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,customer,
                        duty_to_act,none,general,WrongRole),
    sbm_matrix_assess(WrongRole,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,provider,
                        permission_to_act,none,general,WrongMoment),
    sbm_matrix_assess(WrongMoment,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(remove_operating_system_users,unrelated_target,provider,
                        duty_to_act,none,general,WrongTarget),
    sbm_matrix_assess(WrongTarget,acesso_privilegiado,alta,u,_),
    sbm_without_et_predicate(Admin,et_source_paragraph,NoParagraph),
    sbm_matrix_assess(NoParagraph,acesso_privilegiado,alta,u,_),
    sbm_without_et_predicate(Admin,et_document_for_contract,NoAssociation),
    sbm_matrix_assess(NoAssociation,acesso_privilegiado,alta,u,_),
    sbm_without_et_predicate(Admin,et_document_link,NoLink),
    sbm_matrix_assess(NoLink,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,provider,
                        duty_to_act,none,migration_contract_scope,UnconfirmedScope),
    sbm_matrix_assess(UnconfirmedScope,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(remove_operating_system_users,customer_management_servers,provider,
                        duty_to_act,none,tender_item_iii,WrongScope),
    sbm_matrix_assess(WrongScope,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(install_it_equipment_in_customer_datacenters,customer_datacenters,provider,
                        duty_to_act,none,general,Installation),
    sbm_question_assess(Installation,acesso_fisico,s,_),
    sbm_question_assess(Installation,acesso_area_critica,s,_),
    sbm_question_assess(Installation,alocacao_acesso,p,_),
    sbm_question_assess(Installation,criticidade_ativo_acessado,u,_),
    sbm_matrix_assess(Installation,hospeda_dados_ou_sistemas,critica,u,_),
    sbm_matrix_assess(Installation,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(audit_contract_execution,contract_execution,customer,
                        right_to_action,none,general,Audit),
    sbm_question_assess(Audit,direito_auditoria,s,_),
    sbm_test_et_context(receive_privileged_access,customer_systems,provider,
                        permission_to_act,subject_to_customer_approval,general,Possible),
    sbm_assess(Possible,alta,pode_receber_acessos_elevados,s,_),
    sbm_matrix_assess(Possible,acesso_privilegiado,alta,u,_),
    sbm_test_et_context(subcontract_data_migration_and_training,migration_and_training_services,
                        provider,permission_to_act,if_customer_approves,general,Subcontract),
    sbm_question_assess(Subcontract,pretensao_subcontratar,u,_),
    sbm_question_assess(Subcontract,subcontratacao_transferencia,u,_),
    sbm_test_et_context(permanently_erase_storage_data_and_provide_report,customer_storage_data,
                        provider,duty_to_act,at_contract_end_and_customer_request,general,Deletion),
    sbm_question_assess(Deletion,desativacao_exclusao,u,_),
    sbm_test_et_context(host_customer_systems,customer_systems,provider,
                        duty_to_act,none,general,Hosting),
    sbm_classification(Hosting,classification(one_supported_level,[critica],_)),
    sbm_test_et_context(process_personal_data,customer_personal_data,provider,
                        duty_to_act,none,general,Data),
    sbm_matrix_assess(Data,processa_dados_pessoais_sigilosos,alta,s,_),
    sbm_test_et_context(migrate_data,customer_storage_data,provider,
                        duty_to_act,none,general,Migration),
    sbm_assess(Migration,critica,processa_dados_sensiveis_em_escala,p,_),
    sbm_matrix_assess(Migration,processa_dados_pessoais_sigilosos,alta,u,_),
    % Contradictory direct evidence preserves U, not a forced high classification.
    Admin=ctx(F,A,P,AFacts),
    append(AFacts,[source(60,clause_of(negative_clause,A)),
                   source(61,contract_clause(A,negative_clause,"Explicit counter-evidence",
                     "O contratado não tem acesso privilegiado aos sistemas do BNDES no âmbito deste contrato."))],CFacts),
    sbm_make_context(F,CFacts,Conflict),
    Conflict=ctx(_,_,P,_),
    sbm_matrix_assess(Conflict,acesso_privilegiado,alta,u,_).

% ================= 7. Uniform ontology-grounded documentary bridge =================
% This interface accepts only existing ground records; no new FKM semantics.
% For the current reified FKM, the legal moment must be individually linked
% to the same agreement, actor, source, action, and condition. Early non-reified
% ET representations remain usable only through their complete qualified record.
sbm_optional_interface(class,1).
sbm_optional_interface(subclass_of,2).
sbm_optional_interface(correlates,2).
sbm_optional_interface(relator_component,2).
sbm_optional_interface(contract_legal_relation,6).
sbm_optional_interface(contract_action_target,3).
sbm_optional_interface(contract_provenance,3).
sbm_optional_interface(contract_provenance_page,3).
sbm_optional_interface(contract_source_unit,4).
sbm_optional_interface(annex_legal_relation,6).
sbm_optional_interface(annex_action_target,3).
sbm_optional_interface(annex_provenance,5).
sbm_optional_interface(annex_source_unit,5).
sbm_optional_interface(annex_document_status,3).
sbm_optional_interface(annex_documentary_assertion,5).
sbm_optional_interface(onboarding_source,4).
sbm_optional_interface(source_page,3).
sbm_optional_interface(contract_risk_allocation,7).
sbm_optional_interface(contract_risk_allocation_source,4).
sbm_optional_interface(et_provenance_page,3).
sbm_optional_interface(et_source_item,3).
sbm_optional_interface(et_source_location,3).
sbm_optional_interface(legal_moment_source,2).
sbm_optional_interface(legal_moment_bearer,2).
sbm_optional_interface(legal_moment_action,2).
sbm_optional_interface(legal_moment_condition,2).
sbm_optional_interface(legal_moment_part_of_agreement,2).

sbm_v5_qualified_clause(Ctx,C) :- sbm_fact(Ctx,contract_legal_relation(C,_,_,_,_,_),_).
sbm_v5_qualified_clause(Ctx,C) :- sbm_fact(Ctx,annex_legal_relation(C,_,_,_,_,_),_).
sbm_v5_qualified_clause(Ctx,C) :- sbm_fact(Ctx,contract_provenance(C,_,_),_).
sbm_v5_qualified_clause(Ctx,C) :- sbm_fact(Ctx,annex_provenance(C,_,_,_,_),_).
sbm_v5_qualified_clause(Ctx,C) :- sbm_fact(Ctx,legal_moment_source(_,C),_).

sbm_v5_relation_pred(main,contract_legal_relation,contract_action_target).
sbm_v5_relation_pred(et,et_legal_relation,et_action_target).
sbm_v5_relation_pred(annex,annex_legal_relation,annex_action_target).

sbm_v5_fact_source(Ctx,Term,source(L,Term)) :- once(sbm_fact(Ctx,Term,L)).
sbm_v5_unique(Ctx,Template,Goal,Value) :-
    findall(Template,sbm_fact(Ctx,Goal,_),Values),
    sort(Values,[Value]).
sbm_v5_legal_path(Ctx,M,legal_moment,Path) :-
    sbm_v5_class_path(Ctx,M,legal_moment,[M],Path).
sbm_v5_class_path(_,M,M,_,[]).
sbm_v5_class_path(Ctx,M,Top,Visited,[source(L,subclass_of(M,Parent))|Tail]) :-
    M \== Top, sbm_fact(Ctx,subclass_of(M,Parent),L),
    \+ memberchk(Parent,Visited),
    sbm_v5_class_path(Ctx,Parent,Top,[Parent|Visited],Tail).

% Exact agreement-specific role plus reified legal moment; no inference of
% an individual right from a class-level correlates/2 axiom.
sbm_v5_component(provider,legal_entitlement,hsp_entitlement).
sbm_v5_component(provider,legal_burden_or_lack,hsp_burden_or_lack).
sbm_v5_component(customer,legal_entitlement,sc_entitlement).
sbm_v5_component(customer,legal_burden_or_lack,sc_burden_or_lack).
sbm_v5_position(Ctx,C,R,M,A,K,individual_legal_moment(I,Path,Refs)) :-
    Ctx=ctx(_,Agreement,_,_),sbm_role_bearer(Ctx,R,B),
    sbm_v5_unique(Ctx,I0,legal_moment_source(I0,C),I),
    sbm_v5_unique(Ctx,C0,legal_moment_source(I,C0),C),
    sbm_v5_unique(Ctx,B0,legal_moment_bearer(I,B0),B),
    sbm_v5_unique(Ctx,A0,legal_moment_action(I,A0),A),
    sbm_v5_unique(Ctx,K0,legal_moment_condition(I,K0),K),
    sbm_v5_unique(Ctx,G0,legal_moment_part_of_agreement(I,G0),Agreement),
    % A position has both its concrete legal-moment class and the
    % role-specific component class in the supplied ontology.
    sbm_v5_component(R,Branch,ComponentClass),
    once(sbm_v5_class_path(Ctx,M,Branch,[M],_)),
    findall(M0,sbm_fact(Ctx,instance_of(I,M0),_),Types0),
    sort(Types0,Types),sort([M,ComponentClass],Types),
    once(sbm_v5_legal_path(Ctx,M,legal_moment,Path)),
    Terms=[class(M),instance_of(I,M),instance_of(I,ComponentClass),
           relator_component(legal_service_agreement,ComponentClass),legal_moment_source(I,C),
           legal_moment_bearer(I,B),legal_moment_action(I,A),
           legal_moment_condition(I,K),legal_moment_part_of_agreement(I,Agreement)],
    maplist(sbm_v5_fact_source(Ctx),Terms,Refs).
sbm_v5_position(Ctx,_,_,_,_,_,non_reified_record) :-
    \+ sbm_fact(Ctx,legal_moment_source(_,_),_),
    \+ sbm_fact(Ctx,legal_moment_bearer(_,_),_),
    \+ sbm_fact(Ctx,legal_moment_part_of_agreement(_,_),_).

sbm_v5_document(Ctx,Doc,document(source(L,onboarding_source(Doc,Name,Hash,Count)))) :-
    sbm_v5_unique(Ctx,meta(N,H,P),onboarding_source(Doc,N,H,P),meta(Name,Hash,Count)),
    integer(Count),Count>0,
    sbm_fact(Ctx,onboarding_source(Doc,Name,Hash,Count),L).
sbm_v5_pages(Ctx,Doc,Pages) :-
    is_list(Pages),Pages=[_|_],sort(Pages,U),same_length(U,Pages),
    once(sbm_fact(Ctx,onboarding_source(Doc,_,_,Count),_)),
    forall(member(P,Pages),(integer(P),P>0,P=<Count,
         sbm_v5_unique(Ctx,Tx,source_page(Doc,P,Tx),_))).
sbm_v5_main_units(Ctx,Doc,Ns,Units,Joined) :-
    is_list(Ns),Ns=[_|_],sort(Ns,U),same_length(U,Ns),
    forall(member(N,Ns),(integer(N),N>0)),
    findall(source(L,contract_source_unit(Doc,N,I,Tx)),
      (member(N,Ns),sbm_fact(Ctx,contract_source_unit(Doc,N,I,Tx),L)),Units),
    same_length(Ns,Units),
    findall(Tx,member(source(_,contract_source_unit(_,_,_,Tx)),Units),Texts),
    atomics_to_string(Texts," ",Joined).
sbm_v5_origin(Ctx,main,C,Text,main_source(DocInfo,Ref,PageRef,Units)) :-
    sbm_v5_unique(Ctx,D-N,contract_provenance(C,D,paragraphs(N)),Doc-Ns),
    sbm_v5_unique(Ctx,P,contract_provenance_page(C,Doc,pages(P)),Pages),
    sbm_v5_document(Ctx,Doc,DocInfo),sbm_v5_pages(Ctx,Doc,Pages),
    sbm_v5_main_units(Ctx,Doc,Ns,Units,Joined),
    sbm_normalize(Text,Norm),sbm_normalize(Joined,Norm),
    sbm_v5_fact_source(Ctx,contract_provenance(C,Doc,paragraphs(Ns)),Ref),
    sbm_v5_fact_source(Ctx,contract_provenance_page(C,Doc,pages(Pages)),PageRef).
sbm_v5_signed(signed_representative_term_as_indicated_in_pdf).
sbm_v5_signed(signed_term_as_indicated_in_pdf).
sbm_v5_signed(executed_contract_annex).
sbm_v5_origin(Ctx,annex,C,Text,annex_source(DocInfo,Status,Ref,UnitRef)) :-
    Ctx=ctx(_,Agreement,_,_),
    sbm_v5_unique(Ctx,ref(D,N,U,Ps),annex_provenance(C,D,N,U,Ps),ref(Doc,Annex,Unit,Pages)),
    sbm_v5_unique(Ctx,S,annex_document_status(Agreement,Annex,S),St),sbm_v5_signed(St),
    sbm_v5_document(Ctx,Doc,DocInfo),sbm_v5_pages(Ctx,Doc,Pages),
    sbm_v5_unique(Ctx,Tx,annex_source_unit(Doc,Annex,Unit,Pages,Tx),SourceText),
    sbm_normalize(Text,Norm),sbm_normalize(SourceText,Norm),
    sbm_v5_fact_source(Ctx,annex_document_status(Agreement,Annex,St),Status),
    sbm_v5_fact_source(Ctx,annex_provenance(C,Doc,Annex,Unit,Pages),Ref),
    sbm_v5_fact_source(Ctx,annex_source_unit(Doc,Annex,Unit,Pages,SourceText),UnitRef).

% For reified PDF-based technical records, require matching unit text and
% pages. The document association comes from et_document_for_contract/2,
% the original contract clause link, and matching name/hash of the PDF
% (not from an added FKM-specific association predicate).
sbm_v5_et_location(Ctx,C,Doc,Ns,Location) :-
    sbm_v5_unique(Ctx,P,et_provenance_page(C,Doc,pages(P)),Pages),
    sbm_v5_unique(Ctx,N-H,et_document(Doc,N,H),Name-Hash),
    findall(D,sbm_fact(Ctx,onboarding_source(D,Name,Hash,_),_),Ds),sort(Ds,[PDF]),
    sbm_v5_document(Ctx,PDF,DocInfo),sbm_v5_pages(Ctx,PDF,Pages),
    forall(member(N,Ns),(sbm_v5_unique(Ctx,Ps,et_source_location(Doc,N,pages(Ps)),LocPages),LocPages=[_|_],sbm_v5_pages(Ctx,PDF,LocPages))),
    findall(P,(member(N,Ns),
       sbm_v5_unique(Ctx,Ps,et_source_location(Doc,N,pages(Ps)),PL),
       member(P,PL)),RawPages),
    sort(RawPages,UniquePages),sort(Pages,UniquePages),
    findall(source(L,et_source_item(Doc,N,I)),
       (member(N,Ns),sbm_fact(Ctx,et_source_item(Doc,N,I),L)),Items),
    findall(source(L,et_source_location(Doc,N,P)),
       (member(N,Ns),sbm_fact(Ctx,et_source_location(Doc,N,P),L)),Locations),
    sbm_v5_fact_source(Ctx,et_provenance_page(C,Doc,pages(Pages)),PageRef),
    Location=pdf_location(DocInfo,PageRef,Items,Locations).
% Previously generated paragraph-based ETs can have no PDF location. Never
% discard location data on a reified record in order to obtain a witness.
sbm_v5_et_source(Ctx,C,Text,Position,Location) :-
    ( Position=individual_legal_moment(_,_,_) ->
        sbm_v5_unique(Ctx,D-N,et_provenance(C,D,paragraphs(N)),Doc-Ns),
        sbm_et_paragraphs(Ctx,Doc,Ns,Paragraphs),
        findall(T,member(source(_,et_source_paragraph(_,_,T)),Paragraphs),Texts),
        atomics_to_string(Texts," ",Joined),sbm_normalize(Text,Norm),sbm_normalize(Joined,Norm),
        sbm_v5_et_location(Ctx,C,Doc,Ns,Location)
    ; Location=paragraph_based_document ).

sbm_et_record(Ctx,R,M,A,T,K,S,C,qualified_with_ontology(Raw,Position,Location)) :-
    sbm_et_record_raw(Ctx,R,M,A,T,K,S,C,Raw),
    sbm_v5_position(Ctx,C,R,M,A,K,Position),
    Ctx=ctx(_,Agreement,_,_),
    sbm_v5_unique(Ctx,T0-X0,contract_clause(Agreement,C,T0,X0),Title-Text),
    sbm_clause(Ctx,C,Title,Text,_),
    sbm_v5_et_source(Ctx,C,Text,Position,Location).

sbm_qualified_record(Ctx,et,C,R,M,A,T,K,S,Source) :-
    sbm_et_record(Ctx,R,M,A,T,K,S,C,Source).
sbm_qualified_record(Ctx,O,C,R,M,A,T,K,S,
        qualified_with_ontology(body_or_annex(File,Relation,Target,Clause,Provenance),Position)) :-
    member(O,[main,annex]),sbm_v5_relation_pred(O,Pred,Tgt),
    Ctx=ctx(File,Agreement,_,_),sbm_role_bearer(Ctx,R,B),
    Term=..[Pred,C,M,B,A,K,S],sbm_fact(Ctx,Term,L),
    Q=..[Pred,C,M,B,A,K0,S0],sbm_v5_unique(Ctx,K0-S0,Q,K-S),
    once(sbm_fact(Ctx,action_type(A),_)),
    TT=..[Tgt,C,A,T0],sbm_v5_unique(Ctx,T0,TT,T),
    TTerm=..[Tgt,C,A,T],sbm_v5_fact_source(Ctx,TTerm,Target),
    sbm_v5_unique(Ctx,Title0-Text0,contract_clause(Agreement,C,Title0,Text0),Title-Text),
    sbm_clause(Ctx,C,Title,Text,CL),sbm_et_scope(Ctx,S),
    sbm_v5_position(Ctx,C,R,M,A,K,Position),
    sbm_v5_origin(Ctx,O,C,Text,Provenance),
    Relation=source(L,Term),Clause=source(CL,contract_clause(Agreement,C,Title,Text)).

sbm_qualified_candidate(Ctx,O,R,M,Aliases,Targets,A,T,K,S,C,Lexical) :-
    sbm_v5_relation_pred(O,Pred,Tgt),sbm_role_bearer(Ctx,R,B),
    Term=..[Pred,C,M,B,A,K,S],sbm_fact(Ctx,Term,_),
    sbm_action_match(Ctx,A,Aliases,Lexical),
    TT=..[Tgt,C,A,T],sbm_fact(Ctx,TT,_),memberchk(T,Targets).

% Generic decision-side signatures on existing action identifiers/targets.
% In no case do they add a type, fact or rule to an FKM. The rationale describes
% a semantic entailment only within the scope represented by the legal position.
sbm_et_signature(e21,required,provider,duty_to_act,
 [provide_mobile_voice_sms_data_services,provide_mobile_telecommunication_services,provide_telecommunication_services],
 [customer_mobile_lines,contracted_mobile_services,contracted_telecommunication_services],
 [neg(exclusive_administrative_support)],
 "Prestar serviços de telecomunicações é atividade técnica, não apenas suporte administrativo; não implica operar a rede interna do contratante.").
sbm_et_signature(e22,required,provider,duty_to_act,
 [lend_smartphones,lend_smartphones_and_accessories,supply_mobile_devices,supply_it_equipment],
 [customer_mobile_devices,customer_it_equipment],
 [neg(exclusive_administrative_support)],
 "Cessão ou fornecimento de equipamentos de TI excede suporte administrativo; não implica acesso aos dados dos usuários.").
sbm_et_signature(e23,required,provider,duty_to_act,
 [group_device_usage_per_area_code_invoice,provide_all_service_usage_details_via_portal,compile_service_usage_records,provide_service_usage_records],
 [mobile_usage_records,mobile_service_usage_records,service_usage_records],
 [pos(processes_data)],
 "Agrupar e disponibilizar registros de utilização requer tratamento desses registros no escopo contratado; não determina que identifiquem pessoas, contenham dados sigilosos ou estejam em larga escala.").
sbm_et_signature(e24,required,provider,duty_to_act,
 [provide_technical_support,provide_on_site_technical_support,provide_technical_assistance],
 [customer_it_equipment,customer_systems,customer_it_resources,contracted_technical_support],
 [neg(exclusive_administrative_support)],
 "Suporte técnico excede suporte administrativo sem implicar operação do sistema.").
sbm_et_signature(e25,required,provider,duty_to_act,
 [operate_business_systems,operate_customer_business_systems],
 [customer_business_systems,bndes_business_systems],
 [pos(operates_system),pos(operates_business_system)],
 "Operação requerida de sistemas de negócio explicitamente vinculados ao contratante.").
sbm_et_signature(e26,required,provider,duty_to_act,
 [operate_production_environment,operate_customer_production_environment],
 [customer_production_environment,bndes_production_environment],
 [pos(operates_environment),pos(operates_production_environment)],
 "Operação requerida de ambiente explicitamente identificado como produção do contratante.").
sbm_et_signature(e27,required,provider,duty_to_act,
 [process_sensitive_data,process_customer_sensitive_data],
 [customer_sensitive_data,bndes_sensitive_data,sensitive_data],
 [pos(processes_data),pos(sensitive_processed_data),pos(sensitive_data),pos(manipulates_sensitive_data)],
 "Tratamento de dados explicitamente sensíveis; nenhuma escala inferida.").
sbm_et_signature(e28,required,provider,duty_to_act,
 [process_sensitive_data_at_scale,process_sensitive_data_at_large_scale],
 [customer_sensitive_data,bndes_sensitive_data,sensitive_data],
 [pos(processes_data),pos(sensitive_processed_data),pos(sensitive_data),pos(manipulates_sensitive_data),pos(large_scale_processing)],
 "Tratamento sensível em larga escala explicitamente requerido.").
sbm_et_signature(e29,required,provider,duty_to_act,
 [access_sensitive_data],
 [customer_sensitive_data,bndes_sensitive_data,sensitive_data],
 [pos(access_sensitive_data)],"Acesso a dados sensíveis explicitamente contratado.").
sbm_et_signature(e30,required,provider,duty_to_act,
 [support_critical_process,support_critical_processes],
 [customer_critical_processes,bndes_critical_processes],
 [pos(supports_critical_process)],"Suporte a processos explicitamente qualificados como críticos.").
sbm_et_signature(e31,required,provider,duty_to_act,
 [access_main_system,access_main_systems,access_main_it_systems],
 [customer_main_systems,bndes_main_systems],
 [pos(access_main_system),neg(no_system_access)],"Acesso a sistemas principais do contratante.").
sbm_et_signature(e32,required,provider,duty_to_act,
 [support_main_systems],[customer_main_systems,bndes_main_systems],
 [pos(supports_main_system)],"Suporte a sistemas principais; não implica acesso.").
sbm_et_signature(e33,required,provider,duty_to_act,
 [provide_civil_liability_insurance,obtain_civil_liability_insurance],
 [civil_liability_insurance,provider_civil_liability_insurance],
 [pos(civil_liability_insurance)],"Previsão de seguro de responsabilidade civil, não garantia de execução genérica.").
sbm_et_signature(e34,required,provider,duty_to_act,
 [access_it_assets_classified_critical],[customer_critical_it_assets,bndes_critical_it_assets],
 [pos(accessed_asset_critical)],"A classificação crítica do ativo acessado é explícita.").
sbm_et_signature(e35,required,provider,duty_to_act,
 [visit_customer_facilities,perform_on_site_service,allocate_staff_with_physical_access_to_bank_facilities],
 [customer_facilities,bndes_facilities],
 [pos(physical_access_facilities)],"Presença física expressamente requerida, não visita ocorrida nem área crítica.").
sbm_et_signature(e36,required,provider,duty_to_act,
 [allocate_staff_with_it_asset_access_at_bank],[customer_it_assets,bndes_it_assets],
 [pos(staff_allocated_at_bank),pos(staff_access_it_asset)],
 "Alocação e acesso a ativos de TI expressos na mesma obrigação.").
sbm_et_signature(e37,required,provider,duty_to_act,
 [establish_formal_offboarding_and_guarantee_secure_deletion],[customer_data,bndes_data],
 [pos(formal_offboarding),pos(guaranteed_secure_deletion)],
 "Exige processo formal e garantia de exclusão segura; simples obrigação de devolver recursos não basta.").
% Customer sharing is a distinct entitlement/duty configuration. This
% signature needs both actor and target; it cannot infer sharing from receipt.
sbm_et_signature(e38,required,customer,duty_to_act,
 [share_personal_data_with_provider],[customer_personal_data,bndes_personal_data],
 [pos(bank_shares_personal_data_with_provider)],"Compartilhamento de dados pessoais pelo contratante com o prestador, expressamente requerido.").
sbm_et_signature(e39,required,provider,duty_to_act,
 [subcontract_services_and_transfer_personal_data_to_subcontractor],[customer_personal_data,bndes_personal_data],
 [pos(subcontracted_services),pos(personal_data_transfer_to_subcontractor)],
 "Subcontratação e transferência exigidas no mesmo escopo; mera possibilidade não satisfaz intenção ou realização.").
sbm_et_signature(e40,required,provider,duty_to_act,
 [access_systems_read_only,access_systems_exclusively_for_reading],[customer_systems,bndes_systems],
 [pos(read_only_system_access),neg(no_system_access)],"Acesso explicitamente limitado à leitura.").
sbm_et_signature(e41,required,provider,duty_to_act,
 [access_operational_systems_with_restrictions],[customer_systems,bndes_systems,customer_operational_systems],
 [pos(operational_access),pos(restricted_operational_access),neg(no_system_access)],"Restrição operacional explícita.").
sbm_et_signature(e42,required,provider,duty_to_act,
 [hold_cryptographic_keys,custody_cryptographic_keys],[customer_cryptographic_keys,bndes_cryptographic_keys],
 [pos(custody_keys)],"Custódia expressa de chaves; operador da enumeração permanece pendente.").
sbm_et_signature(e43,required,provider,duty_to_act,
 [hold_logs,custody_logs],[customer_logs,bndes_logs],
 [pos(custody_logs)],"Custódia expressa de logs.").
sbm_et_signature(e44,required,provider,duty_to_act,
 [hold_backups,custody_backups],[customer_backups,bndes_backups],
 [pos(custody_backups)],"Custódia expressa de backups.").
sbm_et_signature(e45,required,provider,duty_to_act,
 [process_financial_data],[customer_financial_data,bndes_financial_data],
 [pos(financial_data_scope),pos(processes_data)],"Categoria financeira expressa.").
sbm_et_signature(e46,required,provider,duty_to_act,
 [process_strategic_data],[customer_strategic_data,bndes_strategic_data],
 [pos(strategic_data_scope),pos(processes_data)],"Categoria estratégica expressa.").
sbm_et_signature(e47,required,provider,duty_to_act,
 [provide_exclusively_administrative_support],[administrative_support,contracted_administrative_support],
 [pos(exclusive_administrative_support)],"Exclusividade expressa do objeto contratado.").

% Prospective service unavailability from a risk-allocation row: actor is
% identified in CAUSE, never inferred from allocation of liability. The
% whole controlled sentence form is recognized. No essential/critical
% service type is inferred from employee impact, SLA or telecom technology.
sbm_v5_service_unavailable(Cause,Service) :-
    sbm_normalize(Cause,N),
    split_string(N," ,;:.!?()"," ,;:.!?()",Tokens),
    append(["impossibilidade","de","execução","do","serviço","de"],Rest,Tokens),
    append(ServiceTokens,["gerada","por","ação","ou","inação","da","contratada"],Rest),
    ServiceTokens=[_|_],
    \+ (member(T,ServiceTokens),sbm_ambiguous_marker(T)),
    atomics_to_string(ServiceTokens," ",Service).
sbm_v5_risk_row(Ctx,Id,Cause,Impact,Source) :-
    Ctx=ctx(File,Agreement,_,_),
    sbm_fact(Ctx,contract_risk_allocation(Agreement,Id,Cat,Cause,Impact,Mit,Alloc),L),
    sbm_v5_unique(Ctx,row(C,X,Y,Z,B),contract_risk_allocation(Agreement,Id,C,X,Y,Z,B),
                      row(Cat,Cause,Impact,Mit,Alloc)),
    sbm_v5_unique(Ctx,ref(D,P,N),contract_risk_allocation_source(Id,D,P,N),ref(Doc,Page,Row)),
    integer(Row),Row>0,sbm_v5_document(Ctx,Doc,DocInfo),sbm_v5_pages(Ctx,Doc,[Page]),
    % The FKM contains already extracted table cells; the PDF layout text
    % may interleave columns. Validate the row/page reference, not a fabricated
    % continuous quote across PDF columns.
    sbm_v5_fact_source(Ctx,contract_risk_allocation_source(Id,Doc,Page,Row),Ref),
    Source=risk_row(File,source(L,contract_risk_allocation(Agreement,Id,Cat,Cause,Impact,Mit,Alloc)),Ref,DocInfo).
sbm_witness(Ctx,possible_service_interruption,pos,
        proof(e48,pos,possible_service_interruption,scope(Agreement,Provider,scenario(Id)),
              prospective_unavailability(Service,Source))) :-
    Ctx=ctx(_,Agreement,Provider,_),
    sbm_v5_risk_row(Ctx,Id,Cause,_,Source),
    sbm_v5_service_unavailable(Cause,Service).

% Non-proving related evidence. Exact descriptive action matches, never
% invented capability/type assertions. Include conditions and source.
sbm_v5_context(physical,[identify_and_report_scheduled_workers_and_assets_to_access,
                         ensure_staff_and_subcontractor_compliance_with_site_security_and_designated_accesses,
                         remediate_indoor_coverage_gap],
                        [customer_facilities,bndes_facilities]).
sbm_v5_context(operation,[possess_own_mobile_network_infrastructure],
                         [provider_mobile_network,provider_network]).
sbm_v5_context(operation,[maintain_provider_owned_indoor_coverage_equipment,manage_provider_owned_indoor_coverage_equipment],
                         [provider_owned_equipment_at_bndes,provider_owned_equipment_at_customer]).
sbm_v5_context(access,[reset_voicemail_password],[customer_voicemail]).
sbm_v5_context(access,[activate_or_deactivate_data_services,provide_optional_service_management_portal,provide_customer_technicians_portal_access],
                      [customer_mobile_lines,provider_service_management_portal]).
sbm_v5_context(data_processing,[maintain_confidentiality,maintain_confidentiality_and_limit_access,
                               maintain_confidentiality_of_private_bndes_system_information,
                               protect_personal_data_privacy,process_personal_data_lawfully_for_specified_purposes,
                               protect_obtained_personal_data_and_maintain_confidentiality,
                               record_personal_data_processing_operations,
                               guarantee_communication_confidentiality_and_inviolability,
                               report_roaming_usage_location_operator_dates_times_and_volume],
                              [nonpublic_customer_information,customer_confidential_information,private_bndes_system_information,
                               personal_data,obtained_personal_data,customer_mobile_communications,mobile_device_usage_records]).
sbm_v5_context(subcontract,[subcontract_authorized_installation_scope,subcontract_coverage_equipment_installation,
                            subcontract_distinct_companies_by_location,subcontract_at_start_or_during_execution],
                           [indoor_coverage_installation]).
sbm_v5_context(offboarding,[delete_personal_data_from_own_database,revoke_professional_access_profiles,
                           delete_professional_mailboxes],
                          [accessed_personal_data,provider_staff_access_profiles,provider_staff_mailboxes]).
sbm_v5_context(continuity,[resolve_total_interruption_or_unusable_quality],[contracted_mobile_services]).
sbm_v5_hint_target(T,Topic) :- sbm_target_topic(T,Topic).
sbm_v5_hint_target(question(acesso_fisico),physical).
sbm_v5_hint_target(question(acesso_area_critica),physical).
sbm_v5_hint_target(question(alocacao_acesso),physical).
sbm_v5_hint_target(question(acesso_administrativo),access).
sbm_v5_hint_target(question(acesso_dados_sensiveis),data_processing).
sbm_v5_hint_target(question(compartilhamento_dados),data_processing).
sbm_v5_hint_target(question(pretensao_subcontratar),subcontract).
sbm_v5_hint_target(question(subcontratacao_transferencia),subcontract).
sbm_v5_hint_target(question(desativacao_exclusao),offboarding).
sbm_qualified_evidence(Ctx,T,related_documentary_scope(Topic,O,C,R,M,A,Target,K,S,Source)) :-
    sbm_v5_hint_target(T,Topic),sbm_v5_context(Topic,Aliases,Targets),
    sbm_qualified_candidate(Ctx,O,R,M,Aliases,Targets,A,Target,K,S,C,_),
    sbm_qualified_record(Ctx,O,C,R,M,A,Target,K,S,Source).
sbm_qualified_evidence(Ctx,T,qualified_condition_not_established(Id,Component,O,C,K,S,Source)) :-
    sbm_rule(T,_,F),sbm_formula_component(F,Component),
    sbm_et_signature(Id,Pol,R,M,Aliases,Targets,Effects,_),
    member(E,Effects),E=..[_,Component],
    sbm_qualified_candidate(Ctx,O,R,M,Aliases,Targets,A,Target,K,S,C,_),
    \+ sbm_et_policy(Pol,K),
    sbm_qualified_record(Ctx,O,C,R,M,A,Target,K,S,Source).

% Signed acknowledgement is documentary scope evidence. It does not establish
% which data/operations, or who accessed them in technical execution. For Q01
% only, section 8 validates the explicitly confidential acknowledgement.
sbm_qualified_evidence(Ctx,T,signed_acknowledgement(File,Assertion,Status,Unit,DocInfo)) :-
    sbm_v5_hint_target(T,data_processing),
    Ctx=ctx(File,A,P,_),
    sbm_fact(Ctx,annex_documentary_assertion(A,N,U,P,AssertionValue),L),
    sbm_v5_ack_alias(AssertionValue),
    sbm_v5_unique(Ctx,S,annex_document_status(A,N,S),St),sbm_v5_signed(St),
    sbm_fact(Ctx,annex_source_unit(D,N,U,Pages,Text),UL),
    sbm_v5_document(Ctx,D,DocInfo),sbm_v5_pages(Ctx,D,Pages),
    sbm_v5_fact_source(Ctx,annex_document_status(A,N,St),Status),
    Assertion=source(L,annex_documentary_assertion(A,N,U,P,AssertionValue)),
    Unit=source(UL,annex_source_unit(D,N,U,Pages,Text)).

% Compact, deterministic full profile. All 40 units, counting each once.
sbm_compact_result(Ctx,result(Agreement,Provider,Status,Levels,Assessments,Counts)) :-
    sbm_v8_context(Ctx),
    Ctx=ctx(_,Agreement,Provider,_),sbm_witnesses(Ctx,Ws),
    findall(unit(Id,T,S,K),(sbm_rule(T,Id,F),sbm_eval(F,Ws,S,K,_)),Assessments),
    sbm_v7_units(Ws,DecisionUnits),
    sbm_v8_select(Ws,DecisionUnits,Status,Levels,_,_),
    findall(State-N,(member(State,[s,c,p,u]),
      findall(1,member(unit(_,_,State,_),Assessments),Ones),length(Ones,N)),Counts).

% Synthetic tests. These are not contract instances in the SBM.
% v3's existing self tests continue to exercise the decision calculus; tests
% below additionally exercise document scope, target discrimination, and
% new qualified action signatures.
sbm_v5_self_test :-
    sbm_self_test,
    sbm_v5_reified_self_test,
    sbm_test_et_context(provide_mobile_voice_sms_data_services,customer_mobile_lines,
                        provider,duty_to_act,none,general,Telecom),
    sbm_matrix_assess(Telecom,apenas_suporte_administrativo,baixa,c,_),
    sbm_matrix_assess(Telecom,opera_identidade_redes_seguranca,critica,u,_),
    sbm_test_et_context(operate_networks,provider_network,provider,duty_to_act,none,general,Own),
    sbm_matrix_assess(Own,opera_identidade_redes_seguranca,critica,u,_),
    sbm_test_et_context(operate_networks,customer_networks,provider,duty_to_act,none,general,Customer),
    sbm_matrix_assess(Customer,opera_identidade_redes_seguranca,critica,s,_),
    sbm_test_et_context(provide_all_service_usage_details_via_portal,mobile_service_usage_records,
                        provider,duty_to_act,none,general,Usage),
    sbm_assess(Usage,critica,processa_dados_sensiveis_em_escala,p,_),
    sbm_matrix_assess(Usage,processa_dados_pessoais_sigilosos,alta,u,_),
    sbm_test_et_context(process_personal_data,customer_personal_data,provider,duty_to_act,if_processing,general,Conditional),
    sbm_matrix_assess(Conditional,processa_dados_pessoais_sigilosos,alta,u,_),
    sbm_v5_service_unavailable("Impossibilidade de execução do serviço de suporte gerada por ação ou inação da Contratada.", "suporte"),
    \+ sbm_v5_service_unavailable("Impossibilidade de execução do serviço de suporte gerada pelo contratante.",_),
    sbm_compact_result(Telecom,result(_,_,default_low_naf,[baixa],Units,_)),length(Units,40).

% ================= 8. Documentary composition with explicit source unity =================
% Q01 asks whether the provider will have access to sensitive INFORMATION,
% expressly including either personal data OR confidential information.
% The signed representative's affirmative recognition of contact with private
% business information, classified by the text as business/industrial secrets,
% is evidence of contractual exposure. This is not proof of processing (M03),
% actual sessions, data categories in the illustrative lists, or an incident.
sbm_v5_ack_alias(acknowledges_contact_with_bndes_system_private_information).
sbm_v5_ack_alias(acknowledges_contact_with_customer_private_information).
sbm_v5_confidential_ack(Ctx,C,Source) :-
    Ctx=ctx(_,A,P,_),
    sbm_fact(Ctx,annex_documentary_assertion(A,N,U,P,Assertion),AL),
    sbm_v5_ack_alias(Assertion),
    sbm_fact(Ctx,annex_provenance(C,D,N,U,Pages),_),
    sbm_qualified_record(Ctx,annex,C,provider,duty_to_act,Action,Target,none,general,Record),
    sbm_action_match(Ctx,Action,
       [maintain_confidentiality_of_private_bndes_system_information,
        maintain_confidentiality_of_private_customer_information],Lexical),
    memberchk(Target,[bndes_system_private_information,customer_private_information]),
    sbm_v5_unique(Ctx,Tx,annex_source_unit(D,N,U,Pages,Tx),Text),
    sbm_normalize(Text,Norm),
    sub_string(Norm,_,_,_,"estabelece contato com informações privadas"),
    (sub_string(Norm,_,_,_,"segredo de indústria ou de negócio");
     sub_string(Norm,_,_,_,"informações sigilosas")),
    Source=confidential_exposure(source(AL,annex_documentary_assertion(A,N,U,P,Assertion)),
                                 Lexical,Record).
sbm_witness(Ctx,access_sensitive_data,pos,
    proof(e49,pos,access_sensitive_data,scope(A,P,C),Source)) :-
    Ctx=ctx(_,A,P,_),sbm_v5_confidential_ack(Ctx,C,Source).

% Q10: formal contractual offboarding steps. Explicit end-of-agreement
% requirements may apply to resources/accounts *if they exist* without
% needing proof of their original existence. Three obligations from the
% SAME documentary unit establish the formal procedure, not secure erasure.
% No joining of separate clauses or different source paragraphs.
sbm_v5_unit_key(Ctx,main,C,D,paragraphs(Ns)) :-
    sbm_v5_unique(Ctx,X-Y,contract_provenance(C,X,Y),D-paragraphs(Ns)).
sbm_v5_unit_key(Ctx,et,C,D,paragraphs(Ns)) :-
    sbm_v5_unique(Ctx,X-Y,et_provenance(C,X,Y),D-paragraphs(Ns)).
sbm_v5_offboarding_step(Ctx,O,C,D,Ns,Action,Target,Conditions,Source) :-
    sbm_qualified_candidate(Ctx,O,provider,duty_to_act,[Action],[Target],A,Target,K,general,C,_),
    memberchk(K,Conditions),
    sbm_v5_unit_key(Ctx,O,C,D,Ns),
    sbm_qualified_record(Ctx,O,C,provider,duty_to_act,A,Target,K,general,Source).
sbm_v5_offboarding(Ctx,key(O,D,Ns),Sources) :-
    sbm_v5_offboarding_step(Ctx,O,C1,D,Ns,return_customer_resources,customer_resources,
                            [at_contract_end,at_contract_end_if_provided],S1),
    sbm_v5_offboarding_step(Ctx,O,C2,D,Ns,revoke_professional_access_profiles,provider_staff_access_profiles,
                            [at_contract_end,at_contract_end_if_existing],S2),
    sbm_v5_offboarding_step(Ctx,O,C3,D,Ns,delete_professional_mailboxes,provider_staff_mailboxes,
                            [at_contract_end,at_contract_end_if_existing],S3),
    sort([C1,C2,C3],Ids),length(Ids,3),
    Sources=co_documented_end_of_contract_steps(S1,S2,S3).
sbm_witness(Ctx,formal_offboarding,pos,
    proof(e50,pos,formal_offboarding,scope(A,P,documentary_unit(Key)),Sources)) :-
    Ctx=ctx(_,A,P,_),sbm_v5_offboarding(Ctx,Key,Sources).

% Synthetic reified legal position: exact agreement, legal-moment class/path,
% role component, source paragraph and PDF page. No real contract data.
sbm_v5_test_main_context(Action,Target,Condition,Context) :-
    Text="Synthetic documented requirement.",
    sbm_test_context([Text],ctx(F,A,P,Facts0)),
    append(Facts0,[
      source(100,class(duty_to_act)),source(101,class(duty)),
      source(102,class(legal_burden_or_lack)),source(103,class(legal_moment)),
      source(104,class(hsp_burden_or_lack)),
      source(105,subclass_of(duty_to_act,duty)),
      source(106,subclass_of(duty,legal_burden_or_lack)),
      source(107,subclass_of(legal_burden_or_lack,legal_moment)),
      source(108,relator_component(legal_service_agreement,hsp_burden_or_lack)),
      source(109,instance_of(test_position,duty_to_act)),
      source(110,instance_of(test_position,hsp_burden_or_lack)),
      source(111,legal_moment_source(test_position,clause_1)),
      source(112,legal_moment_bearer(test_position,P)),
      source(113,legal_moment_action(test_position,Action)),
      source(114,legal_moment_condition(test_position,Condition)),
      source(115,legal_moment_part_of_agreement(test_position,A)),
      source(116,action_type(Action)),
      source(117,contract_legal_relation(clause_1,duty_to_act,P,Action,Condition,general)),
      source(118,contract_action_target(clause_1,Action,Target)),
      source(119,contract_provenance(clause_1,test_pdf,paragraphs([1]))),
      source(120,contract_provenance_page(clause_1,test_pdf,pages([1]))),
      source(121,contract_source_unit(test_pdf,1,"1",Text)),
      source(122,onboarding_source(test_pdf,"synthetic.pdf","synthetic-hash",1)),
      source(123,source_page(test_pdf,1,Text))
    ],Facts),
    sbm_make_context(F,Facts,Context).
sbm_v5_reified_self_test :-
    sbm_v5_test_main_context(operate_networks,customer_networks,none,Valid),
    sbm_qualified_record(Valid,main,clause_1,provider,duty_to_act,operate_networks,
                         customer_networks,none,general,_),
    sbm_matrix_assess(Valid,opera_identidade_redes_seguranca,critica,s,_),
    sbm_without_et_predicate(Valid,legal_moment_bearer,MissingBearer),
    sbm_matrix_assess(MissingBearer,opera_identidade_redes_seguranca,critica,u,_),
    sbm_without_et_predicate(Valid,contract_source_unit,MissingUnit),
    sbm_matrix_assess(MissingUnit,opera_identidade_redes_seguranca,critica,u,_),
    sbm_v5_test_main_context(operate_networks,provider_network,none,OwnNetwork),
    sbm_matrix_assess(OwnNetwork,opera_identidade_redes_seguranca,critica,u,_),
    sbm_v5_test_main_context(operate_networks,customer_networks,if_authorized,Conditional),
    sbm_matrix_assess(Conditional,opera_identidade_redes_seguranca,critica,u,_).

% ---------------------------------------------------------------------------
% Revision 6 — scoped semantic expansion (bridge, not ontology or FKM)
% ---------------------------------------------------------------------------
% An incorporation anchor is not itself a substantive action witness.
% Prefer source-validated contractual body when provenance is present;
% legacy paragraph-based documents are accepted only at a real main clause.
% Do NOT make this predicate available to the legacy proof route.
sbm_v6_document_anchor(Ctx,C) :-
    Ctx=ctx(_,Agreement,_,_),
    sbm_v5_unique(Ctx,T-X,contract_clause(Agreement,C,T,X),Title-Text),
    sbm_clause(Ctx,C,Title,Text,_),
    \+ sbm_et_clause(Ctx,C),
    \+ sbm_fact(Ctx,annex_provenance(C,_,_,_,_),_),
    \+ sbm_fact(Ctx,annex_legal_relation(C,_,_,_,_,_),_),
    ( sbm_fact(Ctx,contract_provenance(C,_,_),_) ->
        sbm_v5_origin(Ctx,main,C,Text,_)
    ; sbm_base_clause(Ctx,C,Title,Text,_) ).

% Policies deliberately local to the signatures that use them. An activation
% condition is not erased: it is included in the proof. Required performance
% at a specified stage is different from optional selection of a service.
sbm_et_policy(license_scope,within_customer_license_scope).
sbm_et_policy(approved_plan,according_to_approved_architecture_and_plan).
sbm_et_policy(implementation_selection,selected_by_bndes_technical_team).
sbm_et_policy(implementation_workflows,for_two_selected_ingestions).
sbm_et_policy(operation_stage,after_definitive_implementation_acceptance).
sbm_et_policy(technical_remedy,if_appliance_affected).
sbm_et_policy(technical_remedy,if_operational_problem).
sbm_et_policy(technical_remedy,if_defect_detected).
sbm_et_policy(technical_remedy,if_failure_or_defect_found).
sbm_et_policy(assisted_stage,after_each_implementation_stage).
sbm_et_policy(on_site_demand,if_bndes_requests_during_first_30_days_of_each_assisted_operation_stage).
sbm_et_policy(on_site_demand,if_customer_requests_during_assisted_operation).
sbm_et_policy(end_request,at_contract_end_and_bndes_request).
sbm_et_policy(end_request,at_contract_end_and_customer_request).
sbm_et_policy(conditional_removal,upon_customer_request).
sbm_et_policy(conditional_removal,if_bndes_requests).
sbm_et_policy(conditional_removal,if_customer_requests).
sbm_et_policy(necessary_privilege,unless_bndes_withholds_access_to_preserve_confidentiality).
sbm_et_policy(necessary_privilege,unless_customer_withholds_access_to_preserve_confidentiality).
sbm_et_policy(accompanied_remote,if_accompanied_by_customer_technician).
sbm_et_policy(transition_stage,during_transition_to_new_service_provider).
sbm_et_policy(transition_deletion,after_transfer_confirmation_and_within_five_days_of_formal_request).
sbm_et_policy(hosting_location,subject_to_specified_location_and_availability).

% Direct exact action/target signatures. Technical capacity is not ownership,
% ongoing operation, a privileged account, or unrestricted access. Contracts
% are assessed for the contracted service, not for performed actions.
sbm_et_signature(e51,required,provider,duty_to_act,
 [provide_technical_support,provide_support_for_all_software_and_accessories,provide_technical_support_24x7],
 [customer_big_ip_virtual_appliances,customer_virtual_appliances,customer_microsoft_365_solution,customer_cloud_productivity_solution],
 [neg(exclusive_administrative_support)],
 "Suporte técnico à solução excede suporte exclusivamente administrativo.").
sbm_et_signature(e52,required,provider,duty_to_act,
 [provide_software_update_and_support,provide_software_updates_and_support],
 [customer_hcl_notes_domino_collaboration_platform,customer_collaboration_platform,customer_software_platform],
 [neg(exclusive_administrative_support)],
 "Atualização e suporte de software são atividades técnicas; não implicam acesso administrativo.").
sbm_et_signature(e53,license_scope,provider,duty_to_act,
 [obtain_and_install_virtual_appliance_releases,obtain_and_install_appliance_releases],
 [customer_big_ip_virtual_appliances,customer_virtual_appliances],
 [pos(administrative_access),pos(privileged_access),pos(possible_access_grant),pos(elevated_access_grant),neg(no_system_access),neg(read_only_system_access),neg(exclusive_administrative_support)],
 "Instalar releases diretamente no appliance do contratante exige capacidade de alterar sua configuração/versão; a licença delimita o escopo, não a existência de conta nem o exercício do acesso.").
sbm_et_signature(e54,technical_remedy,provider,duty_to_act,
 [restore_affected_virtual_appliance_normal_operation,resolve_problems_limiting_or_preventing_operation],
 [customer_big_ip_virtual_appliances,customer_virtual_appliances],
 [pos(possible_service_interruption),neg(exclusive_administrative_support)],
 "Obrigação de restabelecer a operação quando afetada identifica cenário de indisponibilidade; não prova essencialidade nem interrupção ocorrida.").
sbm_et_signature(e55,required,provider,duty_to_act,
 [provide_cloud_analytical_data_platform_services,provide_platform_implementation_service,provide_technical_support_and_updates],
 [cloud_analytical_data_platform,cloud_data_platform],
 [neg(exclusive_administrative_support)],
 "Fornecimento, implantação e suporte da plataforma de dados excedem o escopo exclusivamente administrativo.").
sbm_et_signature(e56,approved_plan,provider,duty_to_act,
 [deploy_and_configure_solution],
 [cloud_analytical_data_platform,cloud_data_platform],
 [neg(exclusive_administrative_support)],
 "Implantação e configuração no plano aprovado é escopo técnico; não prova acesso administrativo direto ao ambiente do contratante.").
sbm_et_signature(e57,implementation_selection,provider,duty_to_act,
 [implement_ingestion_from_internal_bndes_database,implement_ingestion_from_internal_customer_database],
 [bndes_internal_database_data,customer_internal_database_data],
 [pos(processes_data),pos(internal_data),neg(exclusive_administrative_support)],
 "Ingestão obrigatória de dados internos, selecionados pelo cliente, é processamento; a natureza sensível e a escala não são inferidas.").
sbm_et_signature(e58,implementation_workflows,provider,duty_to_act,
 [replicate_existing_production_processing_conversions_and_transformations],
 [bndes_on_premises_data_workflows,customer_on_premises_data_workflows],
 [pos(processes_data),neg(exclusive_administrative_support)],
 "Replicar fluxos de transformação na solução contratada é tratamento de dados, não operação do ambiente de produção original.").
sbm_et_signature(e59,operation_stage,provider,duty_to_act,
 [ensure_continuous_operation_of_contracted_solution],
 [cloud_analytical_data_platform,cloud_data_platform],
 [neg(exclusive_administrative_support)],
 "Garantir continuidade da solução é obrigação técnica; não confunde garantia de disponibilidade com operação direta de produção ou serviço essencial.").
sbm_et_signature(e60,necessary_privilege,provider,permission_to_act,
 [receive_strictly_necessary_privileges],
 [bndes_it_infrastructure,customer_it_infrastructure],
 [pos(possible_access_grant),pos(operational_access),pos(restricted_operational_access)],
 "Possibilidade de acesso operacional limitado à necessidade da prestação, com ressalva de retenção de acesso. Não qualifica o privilégio como elevado ou administrativo.").
sbm_et_signature(e61,accompanied_remote,provider,permission_to_act,
 [access_customer_workstation_remotely_in_passive_mode],
 [customer_workstation,bndes_workstation],
 [pos(possible_access_grant)],
 "Acesso remoto passivo acompanhado previsto: não estabelece exclusividade de leitura no contrato inteiro.").
sbm_et_signature(e62,on_site_demand,provider,duty_to_act,
 [make_technician_available_for_on_site_support],
 [bndes_facilities,customer_facilities],
 [pos(physical_access_facilities),neg(exclusive_administrative_support)],
 "Atendimento presencial previsto e exigível durante etapa de operação assistida caso solicitado; não prova ocorrência, área crítica ou alocação permanente.").
sbm_et_signature(e63,end_request,provider,duty_to_act,
 [permanently_erase_storage_data_and_provide_report,securely_erase_storage_data_and_provide_report],
 [bndes_storage_data,customer_storage_data],
 [pos(formal_offboarding),pos(guaranteed_secure_deletion)],
 "Procedimento de desativação com remoção definitiva, preservação da confidencialidade e relatório ao término se solicitado; garantia contratual condicionada, não exclusão já efetuada.").
sbm_et_signature(e64,conditional_removal,provider,duty_to_act,
 [ensure_secure_irrecoverable_removal_of_stored_information,irreversibly_remove_stored_information],
 [customer_data,bndes_data,bndes_information,customer_information],
 [pos(guaranteed_secure_deletion)],
 "Remoção irrecuperável se solicitada, sem inferir procedimento completo de desativação a partir desta cláusula isolada.").
sbm_et_signature(e65,transition_deletion,provider,duty_to_act,
 [delete_all_stored_data_and_provide_proof],
 [bndes_stored_data,customer_stored_data],
 [pos(formal_offboarding)],
 "Exclusão contratual documentada no processo de transição após confirmação e pedido; a segurança da remoção exige evidência adicional.").
sbm_et_signature(e66,required,provider,duty_to_act,
 [support_messaging_calendar_scheduling_and_databases,support_existing_lotuscript_applications],
 [hcl_domino_collaboration_features,customer_lotuscript_applications],
 [neg(exclusive_administrative_support)],
 "Suporte funcional a plataforma corporativa e aplicações não equivale a apenas suporte administrativo nem prova acesso ao sistema principal.").
sbm_et_signature(e67,assisted_stage,provider,duty_to_act,
 [provide_assisted_operation_support],
 [customer_microsoft_365_solution,customer_cloud_productivity_solution],
 [neg(exclusive_administrative_support)],
 "Operação assistida é suporte técnico, não prova operação autônoma de sistemas de negócio.").
sbm_et_signature(e68,required,provider,duty_to_act,
 [maintain_and_update_all_contracted_solution_components,implement_enterprise_mobility_security_and_migrate_legacy_policies,implement_defender_dlp_edr_conditional_access_and_lockbox,migrate_and_implement_current_security_policies,create_and_configure_least_privilege_administration_roles],
 [customer_microsoft_365_solution,customer_security_systems,customer_security_controls,customer_identity_systems],
 [neg(exclusive_administrative_support)],
 "Configuração, implementação e atualização de controles e componentes excedem suporte administrativo; não implicam por si mesmas a sua operação continuada pelo prestador.").
sbm_et_signature(e69,required,provider,duty_to_act,
 [use_only_brazilian_it_infrastructure_for_information_storage_and_processing,use_only_domestic_it_infrastructure_for_information_storage_and_processing],
 [bndes_information,customer_information],
 [pos(processes_data)],
 "Obrigação expressa de armazenar e processar as informações manejadas na prestação; não qualifica sensibilidade nem volume.").

% Composition is allowed only through a named rule with exact predicates and
% linked documentary scope. Same provider/agreement and SAME ET document.
% The two records supply different premises; neither alone implies the result.
sbm_v6_et_doc(Ctx,C,Doc) :-
    sbm_v5_unique(Ctx,D,et_provenance(C,D,paragraphs(_)),Doc).
sbm_v6_et_premise(Ctx,Action,Target,Policy,C,Proof) :-
    sbm_qualified_candidate(Ctx,et,provider,duty_to_act,[Action],[Target],A,Target,K,general,C,Lex),
    sbm_et_policy(Policy,K),
    sbm_qualified_record(Ctx,et,C,provider,duty_to_act,A,Target,K,general,Src),
    Proof=premise(Action,Target,K,Lex,Src).

% Related action/target families are decision-side lexical mappings only;
% no class membership or identity is inserted into the FKM. The platform
% must be hosted in full and store the customer's data as a required feature.
sbm_v6_cloud_pair(host_complete_analytical_data_platform_in_single_public_cloud,cloud_analytical_data_platform,
                  ensure_encrypted_storage_of_bndes_corporate_data_at_rest,bndes_corporate_data).
sbm_v6_cloud_pair(host_complete_analytical_data_platform_in_single_public_cloud,cloud_analytical_data_platform,
                  ensure_encrypted_storage_of_customer_corporate_data_at_rest,customer_corporate_data).
sbm_v6_cloud_pair(host_complete_data_platform_in_public_cloud,cloud_data_platform,
                  ensure_encrypted_storage_of_customer_corporate_data_at_rest,customer_corporate_data).
sbm_v6_composition(Ctx,e70,Key,[pos(hosts_company_data),pos(hosts_infrastructure),neg(exclusive_administrative_support)],Sources) :-
    sbm_v6_cloud_pair(A,T,B,U),
    sbm_v6_et_premise(Ctx,A,T,hosting_location,C1,P1),
    sbm_v6_et_premise(Ctx,B,U,required,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    Key=composition(e70,D,[C1,C2]),
    Sources=joint_contractual_scope("Hospedagem integral de plataforma que deve armazenar dados corporativos do contratante: hospedagem contratada de dados e infraestrutura da solução, inclusive via nuvem de terceiro; não afirma propriedade nem operação da rede interna.",[P1,P2]).

% The formal deletion request in transition is a specialization of a customer
% request to remove stored information; the general secure-removal requirement
% also covers that stored information. The trigger stays explicit.
sbm_v6_transition_pair(bndes_stored_data,bndes_information).
sbm_v6_transition_pair(customer_stored_data,customer_information).
sbm_v6_composition(Ctx,e71,Key,[pos(formal_offboarding),pos(guaranteed_secure_deletion)],Sources) :-
    sbm_v6_transition_pair(T,U),
    sbm_v6_et_premise(Ctx,delete_all_stored_data_and_provide_proof,T,transition_deletion,C1,P1),
    sbm_v6_et_premise(Ctx,irreversibly_remove_stored_information,U,conditional_removal,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    Key=composition(e71,D,[C1,C2]),
    Sources=joint_contractual_scope("Procedimento formal de exclusão após transferência confirmada e pedido formal, combinado à obrigação geral de remoção irrecuperável de informações armazenadas mediante pedido do cliente. Não afirma que houve desativação ou exclusão.",[P1,P2]).

sbm_witness(Ctx,Component,Polarity,
    proof(Id,Polarity,Component,scope(A,P,Key),Sources)) :-
    Ctx=ctx(_,A,P,_),
    sbm_v6_composition(Ctx,Id,Key,Effects,Sources),
    member(E,Effects), E=..[Polarity,Component].

% Regression checks: no changes in the DM formulas and no evidence without
% relevant modality, source validation, or target. Use SWI-Prolog.
sbm_v6_self_test :-
    sbm_v5_reified_self_test,
    sbm_v5_test_main_context(operate_networks,customer_networks,none,Root),
    sbm_v6_document_anchor(Root,clause_1),
    \+ sbm_base_clause(Root,clause_1,_,_,_),
    sbm_without_et_predicate(Root,contract_source_unit,Broken),
    \+ sbm_v6_document_anchor(Broken,clause_1),
    sbm_v5_test_main_context(obtain_and_install_virtual_appliance_releases,customer_virtual_appliances,within_customer_license_scope,Install),
    sbm_matrix_assess(Install,acesso_privilegiado,alta,s,_),
    sbm_v5_test_main_context(obtain_and_install_virtual_appliance_releases,customer_virtual_appliances,if_authorized,Optional),
    sbm_matrix_assess(Optional,acesso_privilegiado,alta,u,_),
    sbm_v5_test_main_context(obtain_and_install_virtual_appliance_releases,provider_virtual_appliances,within_customer_license_scope,Own),
    sbm_matrix_assess(Own,acesso_privilegiado,alta,u,_),
    findall(Id,sbm_rule(_,Id,_),Ids),sort(Ids,Us),length(Ids,40),length(Us,40).

% Complementary entitlement/implementation records: the customer grants only
% necessary privileges and the provider must configure administration roles.
% An expressly permitted operational path can require elevated access without
% implying that it was granted, is unconditional, or is actually exercised.
sbm_v6_admin_pair(grant_only_strictly_necessary_privileges,customer_it_resources,
                  create_and_configure_least_privilege_administration_roles,customer_identity_systems).
sbm_v6_admin_pair(grant_only_strictly_necessary_privileges,bndes_it_resources,
                  create_and_configure_least_privilege_administration_roles,bndes_identity_systems).
sbm_v6_composition(Ctx,e72,Key,[pos(possible_access_grant),pos(elevated_access_grant)],Sources) :-
    sbm_v6_admin_pair(A,T,B,U),
    sbm_qualified_candidate(Ctx,et,customer,duty_to_act,[A],[T],Act,T,none,general,C1,Lex),
    sbm_qualified_record(Ctx,et,C1,customer,duty_to_act,Act,T,none,general,S1),
    sbm_v6_et_premise(Ctx,B,U,required,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    Key=composition(e72,D,[C1,C2]),
    Sources=joint_contractual_scope("Concessão prevista de privilégios estritamente necessários e configuração obrigatória de perfis administrativos da identidade: a via de implantação pelo prestador pode exigir acesso elevado. A alternativa de execução pelo contratante continua possível; não prova acesso privilegiado efetivamente concedido nem obrigação incondicional de acesso.",[premise(A,T,none,Lex,S1),P2]).
sbm_et_signature(e73,transition_stage,provider,duty_to_act,
 [perform_and_assist_transfer_of_stored_data],
 [bndes_stored_data,customer_stored_data],
 [pos(processes_data)],
 "Transferência dos dados armazenados na transição é tratamento dos dados, sem pressupor sensibilidade ou escala.").

% The remote update is a provider duty, not just an entitlement to releases.
% Supervision by the customer's technical staff does not remove the capability
% necessary to change the shared collaboration platform (servers and clients).
sbm_v6_remote_update_pair(provide_software_update_and_support,
                          perform_remote_software_update_and_technical_support,
                          customer_hcl_notes_domino_collaboration_platform).
sbm_v6_remote_update_pair(provide_software_update_and_support,
                          perform_remote_software_update_and_technical_support,
                          customer_collaboration_platform).
sbm_v6_composition(Ctx,e74,Key,
    [pos(administrative_access),pos(privileged_access),pos(possible_access_grant),
     pos(elevated_access_grant),neg(no_system_access),neg(read_only_system_access),
     neg(exclusive_administrative_support)],Sources) :-
    sbm_v6_remote_update_pair(A,B,T),
    sbm_v6_et_premise(Ctx,A,T,required,C1,P1),
    sbm_v6_et_premise(Ctx,B,T,required,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    % The first source must explicitly cover both server and client software.
    sbm_clause(Ctx,C1,_,Text,_),sbm_normalize(Text,N),
    sub_string(N,_,_,_,"servidores e clientes"),
    Key=composition(e74,D,[C1,C2]),
    Sources=joint_contractual_scope("O objeto abrange software dos servidores e clientes da plataforma de colaboração; o prestador deve executar atualização e suporte remotamente. A alteração de software da plataforma servidora exige capacidade administrativa; acompanhamento pelo contratante não elimina essa capacidade. Nenhuma conta ou sessão é afirmada.",[P1,P2]).

% M02 does not specify ownership of the operated network. Permit the network
% directly delivering the contracted service, not any internal provider resource.
% Both the telecom-service obligation and the dedicated own-network requirement
% are necessary. Mere possession, resale, or lending equipment is insufficient.
sbm_v6_network_pair(provide_mobile_voice_sms_data_services,customer_mobile_lines,
                    possess_own_mobile_network_infrastructure,provider_mobile_network).
sbm_v6_network_pair(provide_mobile_telecommunication_services,contracted_mobile_services,
                    possess_own_mobile_network_infrastructure,provider_mobile_network).
sbm_v6_composition(Ctx,e75,Key,[pos(operates_networks),neg(exclusive_administrative_support)],Sources) :-
    sbm_v6_network_pair(A,T,B,U),
    sbm_v6_et_premise(Ctx,A,T,required,C1,P1),
    sbm_v6_et_premise(Ctx,B,U,required,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    Key=composition(e75,D,[C1,C2]),
    Sources=joint_contractual_scope("Prestação obrigatória de comunicação por linhas do cliente em conjunto com exigência de infraestrutura própria de rede para a prestação. Operação da rede que entrega o serviço contratado é abrangida pela condição M02, que não exige titularidade pelo contratante; não implica operação da rede interna do contratante.",[P1,P2]).

% Q06 describes exposure in the contracted execution scope. Both specific
% maintenance inside the customer's premises and the scheduled access protocol
% are explicit and conditional. This is not an assertion of a past visit.
sbm_et_policy(installed_equipment,if_equipment_installed).
sbm_et_policy(scheduled_site,if_on_site_service_scheduled_with_48_hours_notice).
sbm_v6_site_pair(maintain_provider_owned_indoor_coverage_equipment,provider_owned_equipment_at_bndes,
                 identify_and_report_scheduled_workers_and_assets_to_access,bndes_facilities).
sbm_v6_site_pair(maintain_provider_owned_indoor_coverage_equipment,provider_owned_equipment_at_customer,
                 identify_and_report_scheduled_workers_and_assets_to_access,customer_facilities).
sbm_v6_composition(Ctx,e76,Key,[pos(physical_access_facilities)],Sources) :-
    sbm_v6_site_pair(A,T,B,U),
    sbm_v6_et_premise(Ctx,A,T,installed_equipment,C1,P1),
    sbm_v6_et_premise(Ctx,B,U,scheduled_site,C2,P2),
    C1\=C2,sbm_v6_et_doc(Ctx,C1,D),sbm_v6_et_doc(Ctx,C2,D),
    Key=composition(e76,D,[C1,C2]),
    Sources=joint_contractual_scope("Manutenção contratada de equipamentos de cobertura nas instalações do cliente se instalados, com previsão expressa do acesso de trabalhadores quando programado atendimento no local. Exposição física condicional; não prova visita, acesso a área crítica ou permanência.",[P1,P2]).


% ================= 9. Revision 7: structural and synthetic policy tests =================
% Run ?- sbm_v7_integrity. and ?- sbm_v7_self_test.
% These are isolated finite witness sets. They contain no real FKM/contract,
% nor assert any proof in the knowledge base. The regression is independent
% from document-parser tests carried forward from previous revisions.
sbm_v7_integrity :-
    sbm_integrity,
    findall(Id,sbm_rule(_,Id,_),Ids),sort(Ids,Unique),
    length(Ids,40),length(Unique,40),
    findall(Id-F,sbm_v7_naf(Id,F),Defaults),sort(Defaults,DU),
    length(Defaults,8),length(DU,8),
    forall(sbm_v7_naf(Id,F),
       (sbm_rule(criterion(L,_),Id,Formula),memberchk(L,[baixa,media]),
        sbm_v7_formula_literal(Formula,F),once(sbm_v7_defeaters(F,_)),
        sbm_v7_opposite(F,_,C),once(sbm_declared_effect(pos(C))),
        once(sbm_declared_effect(neg(C))))),
    forall(sbm_v7_defeaters(_,Cs),forall(member(C,Cs),
        once((sbm_rule(_,_,F),sbm_formula_component(F,C))))),
    sbm_v7_units([],Us),length(Us,26).
sbm_v7_formula_literal(F,F) :- (F=atom(_);F=neg(_)).
sbm_v7_formula_literal(all(Fs),F) :- member(X,Fs),sbm_v7_formula_literal(X,F).
sbm_v7_formula_literal(any(Fs),F) :- member(X,Fs),sbm_v7_formula_literal(X,F).

sbm_v7_fixture(Effects,Ws) :-
    findall(proof(test,Pol,C,scope(test_agreement,test_provider,test_clause),synthetic),
        (member(E,Effects),E=..[Pol,C]),Ws).
sbm_v7_fixture_class(Effects,Status,Levels,Cands,Units) :-
    sbm_v7_fixture(Effects,Ws),sbm_v7_units(Ws,Units),
    sbm_v7_select(Ws,Units,Status,Levels,Cands).

sbm_v7_self_test :-
    % Silence succeeds only in the absence decision layer. No positive anchor.
    sbm_v7_fixture_class([],undetermined,[],[],Empty),
    memberchk(decision_unit(b03,_,u,false,met,_),Empty),
    memberchk(decision_unit(b02,_,u,false,met,_),Empty),
    memberchk(decision_unit(b06,_,u,false,partial,_),Empty),
    memberchk(decision_unit(b11,_,u,false,unresolved,_),Empty),
    memberchk(decision_unit(b18,_,u,false,unresolved,_),Empty),
    % Partial negative conjunction: one signed negative, one NAF.
    sbm_v7_fixture_class([neg(hosts_infrastructure)],undetermined,[],[],Part),
    memberchk(decision_unit(b03,_,p,false,met,_),Part),
    % Positive and conflicting evidence must not be overridden by failure.
    sbm_v7_fixture_class([pos(hosts_infrastructure)],undetermined,[],[],Host),
    memberchk(decision_unit(b03,_,c,false,not_met,_),Host),
    sbm_v7_fixture_class([pos(hosts_infrastructure),neg(hosts_infrastructure)],
        undetermined,[],[],Conflict),
    memberchk(decision_unit(b03,_,u,true,unresolved,_),Conflict),
    % Lower profile supported by genuinely positive evidence.
    sbm_v7_fixture_class([pos(exclusive_public_admin_data)],one_supported_level,[baixa],LC,_),
    memberchk(candidate(baixa,low_profile(anchor(b01),_)),LC),
    sbm_v7_fixture_class([pos(exclusive_administrative_support)],one_supported_level,[baixa],LM,_),
    memberchk(candidate(baixa,low_matrix(m06)),LM),
    sbm_v7_fixture_class([pos(read_only_system_access),neg(no_system_access)],
        one_supported_level,[baixa],_,_),
    sbm_v7_fixture_class([pos(internal_data)],one_supported_level,[media],MC,Medium),
    memberchk(decision_unit(b06,_,p,false,met,_),Medium),
    memberchk(candidate(media,medium_profile(anchor(b06),_)),MC),
    sbm_v7_fixture_class([pos(operational_access),pos(restricted_operational_access)],
        one_supported_level,[media],_,_),
    sbm_v7_fixture_class([pos(local_impact),pos(reversible_impact)],one_supported_level,[media],_,_),
    % Indeterminate if competing scope blocks default, or affirmative anchor
    % is absent in a profile despite multiple successfully defaulted guards.
    sbm_v7_fixture_class([pos(internal_data),pos(access_sensitive_data)],
        undetermined,[],[],Sensitive),
    memberchk(decision_unit(b06,_,p,false,partial,_),Sensitive),
    sbm_v7_fixture_class([pos(exclusive_public_admin_data),neg(no_system_access)],
        undetermined,[],[],_),
    sbm_v7_fixture_class([pos(internal_data),pos(privileged_access),neg(privileged_access)],
        undetermined,[],[],_),
    % Upper levels use signed conditions only, including descriptive B14.
    sbm_v7_fixture_class([pos(possible_access_grant),pos(elevated_access_grant)],
        one_supported_level,[alta],_,Possible),
    memberchk(decision_unit(m04,_,u,false,unresolved,_),Possible),
    sbm_v7_fixture_class([pos(privileged_access),pos(hosts_company_data)],
        highest_supported_level,[critica],Both,_),
    memberchk(candidate(alta,upper_signed(m04,_)),Both),
    memberchk(candidate(critica,upper_signed(m01,_)),Both),
    % Public classification and compact output share one v7 decision policy;
    % a signed clause yields true medium and epistemic partial on B06.
    sbm_test_context(["O contratado trata dados internos do BNDES no âmbito deste contrato."],Context),
    sbm_assess(Context,media,dados_internos_nao_sensiveis,p,_),
    sbm_decision_assess(Context,b06,decision_unit(b06,_,p,false,met,_)),
    sbm_classification(Context,classification(one_supported_level,[media],_)),
    sbm_compact_result(Context,result(_,_,one_supported_level,[media],Units,Counts)),
    length(Units,40),findall(N,member(_-N,Counts),Ns),sum_list(Ns,40).


% ================= 10. Revision 8 tests: closed decision, open evidence =================
% Retain v7 support tests. The v8 policy must not convert an epistemic U/P to S
% or C, create a low support candidate, or hide conflicts in the report.
sbm_v8_integrity :-
    sbm_v7_integrity,
    sbm_v7_units([],Units),
    sbm_v8_select([],Units,default_low_naf,[baixa],[],
        default_naf(no_supported_candidate([critica,alta,media,baixa]),
                    scope(agreement_provider),not_proof_of_absence)).
sbm_v8_fixture_class(Effects,Status,Levels,Cands,Basis,Units) :-
    sbm_v7_fixture(Effects,Ws),sbm_v7_units(Ws,Units),
    sbm_v8_select(Ws,Units,Status,Levels,Cands,Basis).
sbm_v8_self_test :-
    \+ sbm_classification(invalid_context,_),
    sbm_v7_self_test,
    sbm_v8_fixture_class([],default_low_naf,[baixa],[],default_naf(_,_,_),Empty),
    memberchk(decision_unit(b01,_,u,false,unresolved,_),Empty),
    memberchk(decision_unit(b11,_,u,false,unresolved,_),Empty),
    memberchk(decision_unit(b03,_,u,false,met,_),Empty),
    sbm_v8_fixture_class([pos(internal_data),pos(access_sensitive_data)],
        default_low_naf,[baixa],[],default_naf(_,_,_),Partial),
    memberchk(decision_unit(b06,_,p,false,partial,_),Partial),
    sbm_v8_fixture_class([pos(privileged_access),neg(privileged_access)],
        default_low_naf,[baixa],[],default_naf(_,_,_),Conflict),
    memberchk(decision_unit(m04,_,u,true,unresolved,_),Conflict),
    sbm_v8_fixture_class([pos(exclusive_public_admin_data)],one_supported_level,
        [baixa],_,supported_profile(baixa,_),_),
    sbm_v8_fixture_class([pos(internal_data)],one_supported_level,
        [media],_,supported_profile(media,_),_),
    sbm_v8_fixture_class([pos(privileged_access)],one_supported_level,
        [alta],_,supported_profile(alta,_),_),
    sbm_v8_fixture_class([pos(privileged_access),pos(hosts_company_data)],
        highest_supported_level,[critica],Candidates,supported_profile(critica,_),_),
    memberchk(candidate(alta,upper_signed(m04,_)),Candidates),
    \+ sbm_v8_residual(Candidates,_),
    sbm_test_context([],Context),
    sbm_classification(Context,classification(default_low_naf,[baixa],_)),
    sbm_classification_basis(Context,default_naf(_,_,_)),
    \+ sbm_supported_level(Context,_,_,_),
    sbm_decision_report(Context,decision_report(_,_,default_low_naf,[baixa],[],_,Guards)),
    memberchk(guard(classification_basis,default_naf(_,_,_)),Guards),
    sbm_compact_result(Context,result(_,_,default_low_naf,[baixa],Assessments,Counts)),
    length(Assessments,40),memberchk(u-40,Counts).


% ================= 11. Revision 9: bounded operational-access signatures =================
% All signatures use the existing qualified-record validator. Role, target,
% action, activation condition, single agreement, and documentary
% provenance are mandatory. Positive effects denote a contracted capacity,
% not an assertion that the permission was exercised or is non-privileged.
% The known possible/elevated privilege guards still govern classification.
sbm_et_policy(restricted_exception,if_exception_authorized_and_homologated_tools_used).
sbm_et_policy(restricted_exception,if_exceptional_customer_authorization_and_approved_tools_and_controls).
sbm_et_policy(explicit_access_approval,subject_to_customer_approval).
sbm_v7_et_policy_role(explicit_access_approval,provider,permission_to_act).
sbm_et_policy(alternative_site_authorization,if_customer_authorizes_alternative_unit).
sbm_v7_et_policy_role(restricted_exception,provider,permission_to_act).
sbm_v7_et_policy_role(alternative_site_authorization,customer,duty_to_act).

sbm_et_signature(e77,accompanied_remote,provider,permission_to_act,
 [access_customer_workstation_remotely_in_passive_mode],
 [customer_workstation,bndes_workstation],
 [pos(operational_access),pos(restricted_operational_access)],
 "Acesso remoto passivo à estação do cliente, acompanhado por técnico do cliente: capacidade operacional limitada ao modo e supervisão previstos. Não implica atuação administrativa nem exclusividade de leitura em todo o contrato.").
sbm_et_signature(e78,restricted_exception,provider,permission_to_act,
 [access_remotely_from_external_networks],
 [customer_systems],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Acesso remoto aos sistemas do cliente somente como exceção autorizada e via ferramentas homologadas; capacidade operacional condicionada, não acesso elevado demonstrado.").
sbm_et_signature(e79,restricted_exception,provider,permission_to_act,
 [access_customer_environment_remotely_from_external_networks],
 [customer_it_resources],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Acesso ao ambiente do cliente apenas mediante autorização excepcional e ferramentas e controles aprovados pelo cliente.").
sbm_et_signature(e80,explicit_access_approval,provider,permission_to_act,
 [access_from_external_networks_using_approved_tools],
 [customer_it_resources],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Acesso operacional remoto mediante uso de ferramentas aprovadas; a autorização contratual é condição do acesso.").
sbm_et_signature(e81,explicit_access_approval,provider,permission_to_act,
 [use_remote_access_from_external_networks],
 [customer_it_resources],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Acesso remoto a recursos do cliente expressamente condicionado à sua aprovação para assistência técnica; não mero atendimento telefônico.").
sbm_et_signature(e82,alternative_site_authorization,customer,duty_to_act,
 [provide_remote_access_infrastructure_and_permissions],
 [customer_it_resources],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Dever do cliente de disponibilizar estação e permissões à prestadora para tarefa autorizada em unidade alternativa; delimitação pela autorização e tarefa, não prova de concessão efetiva.").
sbm_et_signature(e83,required,customer,duty_to_act,
 [grant_service_desk_access],
 [customer_service_desk],
 [pos(operational_access),pos(restricted_operational_access),pos(possible_access_grant)],
 "Dever do cliente de disponibilizar acesso ao sistema de atendimento às equipes responsáveis pelos chamados: acesso funcional restrito ao sistema e finalidade contratual; não prova conta administrativa.").

% Restrict e80/e81 to their actual approval condition, not the more permissive
% general permission policy (including none). Guard is tied to a distinct
% policy and exact semantic action rather than to a specific agreement.
% This is implemented by the signature policy selected below.

% Tests: scope-specific sensitivity, precedence, and positive evidence.
sbm_v9_integrity :-
    sbm_v8_integrity,
    forall(member(Id,[e77,e78,e79,e80,e81,e82,e83]),
       (once(sbm_et_signature(Id,_,_,_,_,_,Effects,_)),
        memberchk(pos(operational_access),Effects),memberchk(pos(restricted_operational_access),Effects))).
sbm_v9_self_test :-
    sbm_v8_self_test,
    sbm_v8_fixture_class([pos(operational_access),pos(restricted_operational_access),
                          pos(access_sensitive_data)],one_supported_level,
                         [media],_,supported_profile(media,_),_),
    sbm_v8_fixture_class([pos(operational_access),pos(restricted_operational_access),
                          pos(access_sensitive_data),pos(hosts_company_data)],
                         highest_supported_level,[critica],_,supported_profile(critica,_),_),
    sbm_v8_fixture_class([pos(operational_access),pos(restricted_operational_access),
                          pos(privileged_access)],one_supported_level,[alta],_,supported_profile(alta,_),_),
    sbm_test_et_context(access_customer_workstation_remotely_in_passive_mode,
         customer_workstation,provider,permission_to_act,if_accompanied_by_customer_technician,general,Passive),
    sbm_assess(Passive,media,acesso_operacional_restrito,s,_),
    sbm_test_et_context(use_remote_access_from_external_networks,
         customer_it_resources,provider,permission_to_act,subject_to_customer_approval,general,Approved),
    sbm_assess(Approved,media,acesso_operacional_restrito,s,_),
    sbm_test_et_context(use_remote_access_from_external_networks,
         customer_it_resources,provider,permission_to_act,none,general,Unrestricted),
    sbm_assess(Unrestricted,media,acesso_operacional_restrito,u,_),
    sbm_test_et_context(provide_remote_support,customer_san_switches,provider,
         permission_to_act,subject_to_customer_approval,general,Telephone),
    sbm_assess(Telephone,media,acesso_operacional_restrito,u,_).
