% KOA | FKM OCS 046/2021 | 2026-12-14
% Semantic Onboarding + Ontological Unpacking: TBox da Ontologia de Contratos de Servico (UFO_Service_Contract_Ontology.pl).
% ABox: fatos provenientes exclusivamente deste contrato e de seus anexos.
% Revisao de padronizacao ontologica e sintatica; sem novas afirmacoes contratuais.
:- encoding(utf8).
:- style_check(-discontiguous).

% TBox concreta da ontologia fornecida; sem esquemas livres ou exemplos de instancias.
class(agent).
class(relator).
class(moment).
class(social_relator).
class(legal_relator).
subclass_of(social_relator, relator).
subclass_of(legal_relator, social_relator).
class(legal_moment).
class(legal_entitlement).
class(legal_burden_or_lack).
subclass_of(legal_entitlement, legal_moment).
subclass_of(legal_burden_or_lack, legal_moment).
class(simple_legal_relator).
class(complex_legal_relator).
subclass_of(simple_legal_relator, legal_relator).
subclass_of(complex_legal_relator, legal_relator).
class(right).
class(right_to_action).
class(right_to_omission).
class(duty).
class(duty_to_act).
class(duty_to_omit).
subclass_of(right, legal_entitlement).
subclass_of(right_to_action, right).
subclass_of(right_to_omission, right).
subclass_of(duty, legal_burden_or_lack).
subclass_of(duty_to_act, duty).
subclass_of(duty_to_omit, duty).
class(no_right).
class(no_right_to_action).
class(no_right_to_omission).
class(permission).
class(permission_to_act).
class(permission_to_omit).
subclass_of(no_right, legal_burden_or_lack).
subclass_of(no_right_to_action, no_right).
subclass_of(no_right_to_omission, no_right).
subclass_of(permission, legal_entitlement).
subclass_of(permission_to_act, permission).
subclass_of(permission_to_omit, permission).
class(power).
class(subjection).
subclass_of(power, legal_entitlement).
subclass_of(subjection, legal_burden_or_lack).
class(disability).
class(immunity).
subclass_of(disability, legal_burden_or_lack).
subclass_of(immunity, legal_entitlement).
class(liberty_relator).
subclass_of(liberty_relator, complex_legal_relator).
class(right_duty_relator).
class(noright_permission_relator).
class(power_subjection_relator).
class(disability_immunity_relator).
subclass_of(right_duty_relator, simple_legal_relator).
subclass_of(noright_permission_relator, simple_legal_relator).
subclass_of(power_subjection_relator, simple_legal_relator).
subclass_of(disability_immunity_relator, simple_legal_relator).
correlates(right_to_action, duty_to_act).
correlates(duty_to_act, right_to_action).
correlates(right_to_omission, duty_to_omit).
correlates(duty_to_omit, right_to_omission).
correlates(permission_to_act, no_right_to_action).
correlates(no_right_to_action, permission_to_act).
correlates(permission_to_omit, no_right_to_omission).
correlates(no_right_to_omission, permission_to_omit).
correlates(power, subjection).
correlates(subjection, power).
correlates(disability, immunity).
correlates(immunity, disability).
class(service_relation).
class(service_agreement).
class(legal_service_agreement).
subclass_of(service_agreement, service_relation).
subclass_of(legal_service_agreement, service_agreement).
class(service_provider_role).
class(target_customer_role).
class(hired_service_provider_role).
class(service_customer_role).
subclass_of(hired_service_provider_role, service_provider_role).
subclass_of(service_customer_role, target_customer_role).
class(hsp_entitlement).
class(hsp_burden_or_lack).
class(sc_entitlement).
class(sc_burden_or_lack).
subclass_of(hsp_entitlement, legal_entitlement).
subclass_of(sc_entitlement, legal_entitlement).
subclass_of(hsp_burden_or_lack, legal_burden_or_lack).
subclass_of(sc_burden_or_lack, legal_burden_or_lack).
relator_component(legal_service_agreement, hsp_entitlement).
relator_component(legal_service_agreement, hsp_burden_or_lack).
relator_component(legal_service_agreement, sc_entitlement).
relator_component(legal_service_agreement, sc_burden_or_lack).

% Regras auxiliares da ontologia fornecida.
subclass_of_trans(C, P) :-
    subclass_of(C, P).
subclass_of_trans(C, P) :-
    subclass_of(C, X),
    subclass_of_trans(X, P).

is_a(Inst, Classe) :-
    instance_of(Inst, C0),
    (   C0 = Classe
    ;   subclass_of_trans(C0, Classe)
    ).

is_entitlement(Inst) :-
    instance_of(Inst, C),
    subclass_of_trans(C, legal_entitlement).

is_burden_or_lack(Inst) :-
    instance_of(Inst, C),
    subclass_of_trans(C, legal_burden_or_lack).

correlative_class(LMClass, CorrelateClass) :-
    correlates(LMClass, CorrelateClass).

% ===== 2) ABox: instancias e relacoes juridicas do contrato =====
% Registro documental historico deste mesmo contrato: KOA_Contrato_OCS_046_2021_-_Ingram_(Suporte_Notes).pl
% contract_id: contrato_ocs_046_2021

instance_of(contrato_ocs_046_2021, legal_service_agreement).

instance_of(banco_nacional_de_desenvolvimento_economico_e_social_bndes, agent).
instance_of(ingram_micro_brasil_ltda, agent).

plays_role(banco_nacional_de_desenvolvimento_economico_e_social_bndes, service_customer_role, contrato_ocs_046_2021).
plays_role(ingram_micro_brasil_ltda, hired_service_provider_role, contrato_ocs_046_2021).

clause_of(clausula_primeira_objeto, contrato_ocs_046_2021).
clause_of(clausula_segunda_vigencia, contrato_ocs_046_2021).
clause_of(clausula_terceira_local_prazo_condicoes_execucao_objeto, contrato_ocs_046_2021).
clause_of(clausula_quarta_niveis_servico, contrato_ocs_046_2021).
clause_of(clausula_quinta_recebimento_objeto, contrato_ocs_046_2021).
clause_of(clausula_sexta_preco, contrato_ocs_046_2021).
clause_of(clausula_setima_pagamento, contrato_ocs_046_2021).
clause_of(clausula_oitava_equilibrio_economico_financeiro_contrato, contrato_ocs_046_2021).
clause_of(clausula_decima_garantia_contratual, contrato_ocs_046_2021).
clause_of(clausula_decima_sexta_penalidades, contrato_ocs_046_2021).
clause_of(clausula_decima_setima_alterações_contratuais, contrato_ocs_046_2021).
clause_of(clausula_decima_oitava_extinção_contrato, contrato_ocs_046_2021).
clause_of(clausula_decima_nona_disposições_finais, contrato_ocs_046_2021).
clause_of(clausula_vigésima_foro, contrato_ocs_046_2021).
clause_of(clausula_nona_matriz_riscos, contrato_ocs_046_2021).
clause_of(clausula_decima_primeira_obrigacoes_contratada, contrato_ocs_046_2021).
clause_of(clausula_decima_segunda_conduta_etica_contratada_bndes, contrato_ocs_046_2021).
clause_of(clausula_decima_terceira_sigilo_informacoes, contrato_ocs_046_2021).
clause_of(clausula_decima_quarta_obrigacoes_bndes, contrato_ocs_046_2021).
clause_of(clausula_decima_quinta_cessao_contrato_credito_sucessao_subcontratacao, contrato_ocs_046_2021).

legal_relation_instance(clausula_primeira_objeto, duty_to_act, ingram_micro_brasil_ltda, provide_software_update_and_support).
legal_relation_instance(clausula_primeira_objeto, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, receive_software_update_and_support).
legal_relation_instance(clausula_segunda_vigencia, duty_to_act, ingram_micro_brasil_ltda, communicate_intention_not_to_extend).
legal_relation_instance(clausula_segunda_vigencia, subjection, ingram_micro_brasil_ltda, subject_to_penalties_for_refusal).
legal_relation_instance(clausula_segunda_vigencia, duty_to_act, ingram_micro_brasil_ltda, comply_with_penalties_for_refusal).
legal_relation_instance(clausula_segunda_vigencia, right_to_omission, ingram_micro_brasil_ltda, omit_communicating_intention_not_to_extend).
legal_relation_instance(clausula_terceira_local_prazo_condicoes_execucao_objeto, duty_to_act, ingram_micro_brasil_ltda, execute_service).
legal_relation_instance(clausula_terceira_local_prazo_condicoes_execucao_objeto, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, expect_service_execution).
legal_relation_instance(clausula_quarta_niveis_servico, duty_to_act, ingram_micro_brasil_ltda, execute_service_per_bndes_standards).
legal_relation_instance(clausula_quarta_niveis_servico, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, stipulate_service_standards).
legal_relation_instance(clausula_quarta_niveis_servico, subjection, ingram_micro_brasil_ltda, be_subject_to_price_reduction).
legal_relation_instance(clausula_quarta_niveis_servico, duty_to_omit, ingram_micro_brasil_ltda, omit_failure_to_meet_service_levels).
legal_relation_instance(clausula_quinta_recebimento_objeto, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, efetuar_recebimento_objeto).
legal_relation_instance(clausula_quinta_recebimento_objeto, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, efetuar_recebimento_objeto).
legal_relation_instance(clausula_sexta_preco, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, pay_contracted_party).
legal_relation_instance(clausula_sexta_preco, right_to_action, ingram_micro_brasil_ltda, receive_payment).
legal_relation_instance(clausula_sexta_preco, duty_to_act, ingram_micro_brasil_ltda, bear_costs_quantities_error).
legal_relation_instance(clausula_sexta_preco, no_right_to_action, ingram_micro_brasil_ltda, demand_indemnification).
legal_relation_instance(clausula_sexta_preco, subjection, ingram_micro_brasil_ltda, price_reduction).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, make_payment).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, ingram_micro_brasil_ltda, present_fiscal_document).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, ingram_micro_brasil_ltda, send_fiscal_document_electronic_system).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, retain_taxes).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, add_interest).
legal_relation_instance(clausula_setima_pagamento, right_to_action, ingram_micro_brasil_ltda, receive_payment).
legal_relation_instance(clausula_setima_pagamento, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, receive_fiscal_document).
legal_relation_instance(clausula_setima_pagamento, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, receive_fiscal_document_electronic_system).
legal_relation_instance(clausula_setima_pagamento, duty_to_act, ingram_micro_brasil_ltda, correct_fiscal_document).
legal_relation_instance(clausula_setima_pagamento, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, deduct_values).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, request_price_adjustment).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, right_to_action, ingram_micro_brasil_ltda, request_price_readjustment).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, right_to_action, ingram_micro_brasil_ltda, request_price_revision).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, request_price_revision_initiative).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, duty_to_act, ingram_micro_brasil_ltda, solicit_price_readjustment_revision).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, analyze_price_readjustment_revision).
legal_relation_instance(clausula_oitava_equilibrio_economico_financeiro_contrato, duty_to_act, ingram_micro_brasil_ltda, present_information).
legal_relation_instance(clausula_decima_garantia_contratual, duty_to_act, ingram_micro_brasil_ltda, provide_contractual_guarantee).
legal_relation_instance(clausula_decima_garantia_contratual, duty_to_act, ingram_micro_brasil_ltda, complement_or_substitute_guarantee).
legal_relation_instance(clausula_decima_garantia_contratual, duty_to_act, ingram_micro_brasil_ltda, obtain_guarantor_agreement).
legal_relation_instance(clausula_decima_garantia_contratual, subjection, ingram_micro_brasil_ltda, suffer_penalty_for_failure_to_provide_guarantee).
legal_relation_instance(clausula_decima_garantia_contratual, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, extend_guarantee_presentation_deadline).
legal_relation_instance(clausula_decima_garantia_contratual, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, demand_guarantee).
legal_relation_instance(clausula_decima_garantia_contratual, permission_to_omit, banco_nacional_de_desenvolvimento_economico_e_social_bndes, permit_extension_guarantee_presentation).
legal_relation_instance(clausula_decima_sexta_penalidades, subjection, ingram_micro_brasil_ltda, be_subject_to_penalties).
legal_relation_instance(clausula_decima_sexta_penalidades, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, impose_penalties).
legal_relation_instance(clausula_decima_sexta_penalidades, right_to_action, ingram_micro_brasil_ltda, right_to_appeal).
legal_relation_instance(clausula_decima_sexta_penalidades, duty_to_act, ingram_micro_brasil_ltda, opportunity_for_defense).
legal_relation_instance(clausula_decima_setima_alterações_contratuais, subjection, banco_nacional_de_desenvolvimento_economico_e_social_bndes, be_liable_for_damages).
legal_relation_instance(clausula_decima_setima_alterações_contratuais, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, execute_contract_alteration).
legal_relation_instance(clausula_decima_setima_alterações_contratuais, duty_to_omit, banco_nacional_de_desenvolvimento_economico_e_social_bndes, omit_refusal_to_alter).
legal_relation_instance(clausula_decima_setima_alterações_contratuais, permission_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, alter_contract).
legal_relation_instance(clausula_decima_oitava_extinção_contrato, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, notify_other_party).
legal_relation_instance(clausula_decima_oitava_extinção_contrato, right_to_action, ingram_micro_brasil_ltda, defend_oneself).
legal_relation_instance(clausula_decima_oitava_extinção_contrato, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, provide_opportunity_for_defense).
legal_relation_instance(clausula_decima_oitava_extinção_contrato, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, terminate_contract).
legal_relation_instance(clausula_decima_oitava_extinção_contrato, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, suspend_contract_execution).
legal_relation_instance(clausula_decima_nona_disposições_finais, no_right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, waive_rights_due_to_omission).
legal_relation_instance(clausula_decima_nona_disposições_finais, right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, exercise_rights).
legal_relation_instance(clausula_vigésima_foro, power, banco_nacional_de_desenvolvimento_economico_e_social_bndes, select_rio_de_janeiro_court).
legal_relation_instance(clausula_vigésima_foro, no_right_to_action, banco_nacional_de_desenvolvimento_economico_e_social_bndes, sue_in_other_courts).
legal_relation_instance(clausula_nona_matriz_riscos, duty_to_omit, ingram_micro_brasil_ltda, do_not_request_additives_for_allocated_events).
legal_relation_instance(clausula_nona_matriz_riscos, no_right_to_action, ingram_micro_brasil_ltda, request_additives_for_allocated_events).
legal_relation_instance(clausula_nona_matriz_riscos, duty_to_act, ingram_micro_brasil_ltda, respect_clause_of_economic_financial_equilibrium).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, maintain_qualification_requirements).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, report_penalties_impeding_bndes_contracts).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, repair_defective_contract_object).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, repair_damages_to_bndes_or_third_parties).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, pay_taxes_and_fees).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, provide_proof_of_exclusion_from_simples_nacional).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, allow_inspections_and_monitoring).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, obey_bndes_instructions).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, designate_representative).
legal_relation_instance(clausula_decima_primeira_obrigacoes_contratada, duty_to_act, ingram_micro_brasil_ltda, allow_central_bank_access).
legal_relation_instance(clausula_decima_segunda_conduta_etica_contratada_bndes, duty_to_omit, ingram_micro_brasil_ltda, not_offer_undue_advantage).
legal_relation_instance(clausula_decima_segunda_conduta_etica_contratada_bndes, duty_to_omit, ingram_micro_brasil_ltda, not_impede_bndes_employee).
legal_relation_instance(clausula_decima_segunda_conduta_etica_contratada_bndes, duty_to_omit, ingram_micro_brasil_ltda, not_allocate_bndes_relatives).
legal_relation_instance(clausula_decima_segunda_conduta_etica_contratada_bndes, duty_to_act, ingram_micro_brasil_ltda, observe_bndes_ethics_code).
legal_relation_instance(clausula_decima_segunda_conduta_etica_contratada_bndes, duty_to_act, ingram_micro_brasil_ltda, adopt_environmental_practices).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, comply_with_bndes_information_security_policy).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_omit, ingram_micro_brasil_ltda, not_access_confidential_information).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, maintain_confidentiality).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, limit_access_to_information).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, report_security_breaches).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, return_bndes_property).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, present_confidentiality_agreements).
legal_relation_instance(clausula_decima_terceira_sigilo_informacoes, duty_to_act, ingram_micro_brasil_ltda, observe_confidentiality_term).
legal_relation_instance(clausula_decima_quarta_obrigacoes_bndes, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, make_payments_to_contracted_party).
legal_relation_instance(clausula_decima_quarta_obrigacoes_bndes, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, designate_contract_manager).
legal_relation_instance(clausula_decima_quarta_obrigacoes_bndes, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, communicate_in_writing).
legal_relation_instance(clausula_decima_quarta_obrigacoes_bndes, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, provide_ethics_code_copy).
legal_relation_instance(clausula_decima_quarta_obrigacoes_bndes, duty_to_act, banco_nacional_de_desenvolvimento_economico_e_social_bndes, provide_necessary_information).
legal_relation_instance(clausula_decima_quinta_cessao_contrato_credito_sucessao_subcontratacao, disability, ingram_micro_brasil_ltda, cannot_assign_contract).
legal_relation_instance(clausula_decima_quinta_cessao_contrato_credito_sucessao_subcontratacao, disability, ingram_micro_brasil_ltda, cannot_issue_credit_title).
legal_relation_instance(clausula_decima_quinta_cessao_contrato_credito_sucessao_subcontratacao, disability, ingram_micro_brasil_ltda, cannot_subcontract).

% --- Action catalog (local to this contract grounding) ---
action_type(access_terms_and_information).
action_label(access_terms_and_information, 'Access terms and information').
action_type(add_interest).
action_label(add_interest, 'Add interest').
action_type(adopt_environmental_practices).
action_label(adopt_environmental_practices, 'Adopt environmental practices').
action_type(allow_central_bank_access).
action_label(allow_central_bank_access, 'Allow Central Bank access').
action_type(allow_inspections_and_monitoring).
action_label(allow_inspections_and_monitoring, 'Allow inspections').
action_type(alter_contract).
action_label(alter_contract, 'Alter contract').
action_type(analyze_price_readjustment_revision).
action_label(analyze_price_readjustment_revision, 'Analyze price readjustment/revision').
action_type(be_liable_for_damages).
action_label(be_liable_for_damages, 'Be liable for damages').
action_type(be_subject_to_penalties).
action_label(be_subject_to_penalties, 'Be subject to penalties').
action_type(be_subject_to_price_reduction).
action_label(be_subject_to_price_reduction, 'Subject to price reduction').
action_type(bear_costs_quantities_error).
action_label(bear_costs_quantities_error, 'Bear costs of quantities error').
action_type(cannot_assign_contract).
action_label(cannot_assign_contract, 'Cannot assign contract').
action_type(cannot_issue_credit_title).
action_label(cannot_issue_credit_title, 'Cannot issue credit title').
action_type(cannot_subcontract).
action_label(cannot_subcontract, 'Cannot subcontract').
action_type(communicate_in_writing).
action_label(communicate_in_writing, 'Communicate in writing').
action_type(communicate_intention_not_to_extend).
action_label(communicate_intention_not_to_extend, 'Communicate intention not to extend').
action_type(complement_or_substitute_guarantee).
action_label(complement_or_substitute_guarantee, 'Replenish guarantee').
action_type(comply_with_bndes_information_security_policy).
action_label(comply_with_bndes_information_security_policy, 'Comply with BNDES security policy').
action_type(comply_with_penalties_for_refusal).
action_label(comply_with_penalties_for_refusal, 'Comply with penalties for refusal').
action_type(correct_fiscal_document).
action_label(correct_fiscal_document, 'Correct fiscal document').
action_type(deduct_values).
action_label(deduct_values, 'Deduct values').
action_type(defend_oneself).
action_label(defend_oneself, 'Right to defend').
action_type(demand_guarantee).
action_label(demand_guarantee, 'Demand guarantee').
action_type(demand_indemnification).
action_label(demand_indemnification, 'No right to demand indemnification').
action_type(designate_contract_manager).
action_label(designate_contract_manager, 'Designate contract manager').
action_type(designate_representative).
action_label(designate_representative, 'Designate representative').
action_type(do_not_request_additives_for_allocated_events).
action_label(do_not_request_additives_for_allocated_events, 'Do not request additives for allocated events.').
action_type(efetuar_recebimento_objeto).
action_label(efetuar_recebimento_objeto, 'Receive the object').
action_type(ensure_security_compliance_bndes_premises).
action_label(ensure_security_compliance_bndes_premises, 'Ensure security compliance').
action_type(execute_contract_alteration).
action_label(execute_contract_alteration, 'Execute contract alteration').
action_type(execute_service).
action_label(execute_service, 'Execute the service').
action_type(execute_service_per_bndes_standards).
action_label(execute_service_per_bndes_standards, 'Execute service per BNDES standards').
action_type(exercise_rights).
action_label(exercise_rights, 'Exercise rights at any time').
action_type(expect_service_execution).
action_label(expect_service_execution, 'Expect service execution').
action_type(extend_guarantee_presentation_deadline).
action_label(extend_guarantee_presentation_deadline, 'Extend guarantee deadline').
action_type(guarantee_no_copyright_patent_infringement).
action_label(guarantee_no_copyright_patent_infringement, 'Guarantee no infringement').
action_type(impose_penalties).
action_label(impose_penalties, 'Impose penalties').
action_type(inspect_and_monitor_execution).
action_label(inspect_and_monitor_execution, 'Inspect execution').
action_type(limit_access_to_information).
action_label(limit_access_to_information, 'Limit access to information').
action_type(maintain_confidentiality).
action_label(maintain_confidentiality, 'Maintain confidentiality').
action_type(maintain_qualification_requirements).
action_label(maintain_qualification_requirements, 'Maintain qualification requirements').
action_type(make_payment).
action_label(make_payment, 'Make payment').
action_type(make_payments_to_contracted_party).
action_label(make_payments_to_contracted_party, 'Make payments').
action_type(not_access_confidential_information).
action_label(not_access_confidential_information, 'Not access confidential info').
action_type(not_allocate_bndes_relatives).
action_label(not_allocate_bndes_relatives, 'Not allocate BNDES relatives').
action_type(not_impede_bndes_employee).
action_label(not_impede_bndes_employee, 'Not impede BNDES employee').
action_type(not_offer_undue_advantage).
action_label(not_offer_undue_advantage, 'Not offer undue advantage').
action_type(notify_other_party).
action_label(notify_other_party, 'Notify other party').
action_type(obey_bndes_instructions).
action_label(obey_bndes_instructions, 'Obey BNDES instructions').
action_type(observe_bndes_ethics_code).
action_label(observe_bndes_ethics_code, 'Observe BNDES ethics code').
action_type(observe_confidentiality_term).
action_label(observe_confidentiality_term, 'Observe confidentiality term').
action_type(obtain_guarantor_agreement).
action_label(obtain_guarantor_agreement, 'Obtain Guarantor\'s Agreement').
action_type(omit_communicating_intention_not_to_extend).
action_label(omit_communicating_intention_not_to_extend, 'Omit communicating intention not to extend').
action_type(omit_failure_to_meet_service_levels).
action_label(omit_failure_to_meet_service_levels, 'Omit failure to meet service levels').
action_type(omit_refusal_to_alter).
action_label(omit_refusal_to_alter, 'Omit refusal to alter').
action_type(opportunity_for_defense).
action_label(opportunity_for_defense, 'Opportunity for defense').
action_type(pay_contracted_party).
action_label(pay_contracted_party, 'Pay contracted party').
action_type(pay_taxes_and_fees).
action_label(pay_taxes_and_fees, 'Pay taxes and fees').
action_type(permit_extension_guarantee_presentation).
action_label(permit_extension_guarantee_presentation, 'Permit extension of guarantee').
action_type(present_confidentiality_agreements).
action_label(present_confidentiality_agreements, 'Present confidentiality agreements').
action_type(present_fiscal_document).
action_label(present_fiscal_document, 'Present fiscal document').
action_type(present_information).
action_label(present_information, 'Present information').
action_type(price_reduction).
action_label(price_reduction, 'Subject to price reduction').
action_type(provide_contractual_guarantee).
action_label(provide_contractual_guarantee, 'Provide contractual guarantee').
action_type(provide_ethics_code_copy).
action_label(provide_ethics_code_copy, 'Provide ethics code').
action_type(provide_necessary_information).
action_label(provide_necessary_information, 'Provide information').
action_type(provide_opportunity_for_defense).
action_label(provide_opportunity_for_defense, 'Provide opportunity to defend').
action_type(provide_proof_of_exclusion_from_simples_nacional).
action_label(provide_proof_of_exclusion_from_simples_nacional, 'Prove exclusion from Simples Nacional').
action_type(provide_software_update_and_support).
action_label(provide_software_update_and_support, 'Provide software update and support').
action_type(receive_fiscal_document).
action_label(receive_fiscal_document, 'Receive fiscal document').
action_type(receive_fiscal_document_electronic_system).
action_label(receive_fiscal_document_electronic_system, 'Receive fiscal document in electronic system').
action_type(receive_payment).
action_label(receive_payment, 'Receive payment').
action_type(receive_software_update_and_support).
action_label(receive_software_update_and_support, 'Receive software update and support').
action_type(repair_damages_to_bndes_or_third_parties).
action_label(repair_damages_to_bndes_or_third_parties, 'Repair damages to BNDES/third parties').
action_type(repair_defective_contract_object).
action_label(repair_defective_contract_object, 'Repair defective object').
action_type(report_penalties_impeding_bndes_contracts).
action_label(report_penalties_impeding_bndes_contracts, 'Report penalties re BNDES contracts').
action_type(report_security_breaches).
action_label(report_security_breaches, 'Report security breaches').
action_type(request_additives_for_allocated_events).
action_label(request_additives_for_allocated_events, 'Request additives for allocated events.').
action_type(request_price_adjustment).
action_label(request_price_adjustment, 'Request price adjustment').
action_type(request_price_readjustment).
action_label(request_price_readjustment, 'Request price readjustment').
action_type(request_price_revision).
action_label(request_price_revision, 'Request price revision').
action_type(request_price_revision_initiative).
action_label(request_price_revision_initiative, 'Initiate price revision').
action_type(respect_clause_of_economic_financial_equilibrium).
action_label(respect_clause_of_economic_financial_equilibrium, 'Respect economic-financial equilibrium clause.').
action_type(retain_taxes).
action_label(retain_taxes, 'Retain taxes').
action_type(return_bndes_property).
action_label(return_bndes_property, 'Return BNDES property').
action_type(return_resources_terminate_access_end_contract).
action_label(return_resources_terminate_access_end_contract, 'Return resources/terminate access').
action_type(right_to_appeal).
action_label(right_to_appeal, 'Right to appeal').
action_type(select_rio_de_janeiro_court).
action_label(select_rio_de_janeiro_court, 'Select Rio court').
action_type(send_fiscal_document_electronic_system).
action_label(send_fiscal_document_electronic_system, 'Send fiscal document to electronic system').
action_type(solicit_price_readjustment_revision).
action_label(solicit_price_readjustment_revision, 'Solicit price readjustment/revision').
action_type(stipulate_service_standards).
action_label(stipulate_service_standards, 'Stipulate service standards').
action_type(subject_to_penalties_for_refusal).
action_label(subject_to_penalties_for_refusal, 'Subject to penalties for refusal').
action_type(sue_in_other_courts).
action_label(sue_in_other_courts, 'No right to sue elsewhere').
action_type(suffer_penalty_for_failure_to_provide_guarantee).
action_label(suffer_penalty_for_failure_to_provide_guarantee, 'Subject to penalty').
action_type(suspend_contract_execution).
action_label(suspend_contract_execution, 'Suspend contract execution').
action_type(terminate_contract).
action_label(terminate_contract, 'Terminate contract').
action_type(waive_rights_due_to_omission).
action_label(waive_rights_due_to_omission, 'No right to claim waiver').

% ===== 3) ABox: metadados e clausulas do contrato =====
contract(contrato_ocs_046_2021).
contract_metadata(contrato_ocs_046_2021, numero_ocs, '046/2021').
contract_metadata(contrato_ocs_046_2021, numero_sap, '4400004565').
contract_metadata(contrato_ocs_046_2021, tipo_contrato, 'CONTRATO DE PRESTAÇÃO DE SERVIÇO').
contract_metadata(contrato_ocs_046_2021, partes, ['BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES', 'INGRAM MICRO BRASIL LTDA.']).
contract_metadata(contrato_ocs_046_2021, contratante, 'BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata(contrato_ocs_046_2021, contratado, 'INGRAM MICRO BRASIL LTDA.').
contract_metadata(contrato_ocs_046_2021, cnpj_contratante, '33.657.248/0001-89').
contract_metadata(contrato_ocs_046_2021, cnpj_contratado, '01.771.935/0001-34').
contract_metadata(contrato_ocs_046_2021, procedimento_licitatorio, 'Pregão Eletrônico nº 006/2021').
contract_metadata(contrato_ocs_046_2021, data_autorizacao, '12/02/2021').
contract_metadata_raw(contrato_ocs_046_2021, 'IP ATI//DESET', '02/2021', 'trecho_literal').
contract_metadata(contrato_ocs_046_2021, data_ip_ati_degat, '05/02/2021').
contract_metadata(contrato_ocs_046_2021, rubrica_orcamentaria, '3101700021').
contract_metadata(contrato_ocs_046_2021, centro_custo, 'CCTI1').
contract_metadata(contrato_ocs_046_2021, lei_aplicavel, 'Lei nº 13.303/2016').
contract_metadata(contrato_ocs_046_2021, regulamento, 'Regulamento de Formalização, Execução e Fiscalização dos Contratos Administrativos do Sistema BNDES').
contract_clause(contrato_ocs_046_2021, clausula_primeira_objeto, 'CLÁUSULA PRIMEIRA – OBJETO', 'O presente Contrato tem por objeto a contratação do serviço de atualização de software e suporte técnico para os aplicativos HCL Domino e Notes, conforme especificações constantes do Termo de Referência e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_segunda_vigencia, 'CLÁUSULA SEGUNDA – VIGÊNCIA', 'O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo contratual, por períodos sucessivos, até o limite total de 60 (sessenta) meses.  Parágrafo Primeiro Até 90 (noventa) dias antes do término de cada período de vigência contratual, cabe ao CONTRATADO comunicar ao Gestor do Contrato, por escrito, o seu propósito de não prorrogar a vigência por um novo período, sob pena de se presumir a sua anuência em celebrar o aditivo de prorrogação.  Parágrafo Segundo Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_terceira_local_prazo_condicoes_execucao_objeto, 'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO', 'A execução do serviço respeitará as especificações constantes da Proposta apresentada pela CONTRATADA e do Termo de Referência, respectivamente, Anexos II e I deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_quarta_niveis_servico, 'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO', 'O serviço contratado deverá ser executado de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, segundo as metas de nível de serviço descritas no Termo de Referência (Anexo I deste Contrato).  Parágrafo Único O descumprimento de qualquer meta de nível de serviço pactuada acarretará a aplicação de índice de redução do preço previsto no Termo de Referência, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_clause(contrato_ocs_046_2021, clausula_quinta_recebimento_objeto, 'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO', 'O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Termo de Referência (Anexo I deste Contrato).').
contract_clause(contrato_ocs_046_2021, clausula_sexta_preco, 'CLÁUSULA SEXTA – PREÇO', 'O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 831.208,00 (oitocentos e trinta um mil, duzentos e oito reais), conforme Proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento, e a seguinte composição:  Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.  Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.  Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização à CONTRATADA.  Parágrafo Quarto A CONTRATADA deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua Proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua Proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_setima_pagamento, 'CLÁUSULA SÉTIMA – PAGAMENTO', 'O BNDES efetuará o pagamento referente ao objeto deste Contrato, a cada entrega, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.   Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.  Parágrafo Segundo Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.  Parágrafo Terceiro Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar 1 (uma) via do documento fiscal ou equivalente legal ao sistema de captação de notas fiscais eletrônicas do BNDES, ou, quando emitido em papel, ao Protocolo do Edifício de Serviços do BNDES no Rio de Janeiro - EDSERJ, localizado na Avenida República do Chile nº 100, Térreo, Centro, Rio de Janeiro, CEP nº 20.031-917, no período compreendido entre 10h e 18h.  Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato  V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ da CONTRATADA, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente da CONTRATADA, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador dos serviços: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador dos serviços: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; e  XIII. código dos serviços, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento.  Parágrafo Quinto O documento fiscal ou equivalente legal emitido pela CONTRATADA deverá estar em conformidade com a legislação do Município onde a CONTRATADA esteja estabelecido, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos federais, sob pena de devolução do documento e interrupção do prazo para pagamento.  Parágrafo Sexto Caso a CONTRATADA emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pela CONTRATADA, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.  Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que a CONTRATADA é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; e V. comprovante de que a CONTRATADA recolheu para o Regime Geral de Previdência Social, no mês respectivo, sobre o limite máximo do salário-de-contribuição ou em valor inferior, se for o caso.  Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal à CONTRATADA ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.   Parágrafo Nono Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.  Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.  Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível à CONTRATADA, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_clause(contrato_ocs_046_2021, clausula_oitava_equilibrio_economico_financeiro_contrato, 'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.  Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/03/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.  Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:  I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.  Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.   Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.  Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou  II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.  Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.', 'clausula_oitava_equilibrio_economico_financeiro_contrato').
% Fragmento documental incompleto (nao utilizado como fato): contract_clause(contrato_ocs_046_2021, clausula_nona_matriz_riscos, 'CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e a CONTRATADA, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.   Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na
contract_clause(contrato_ocs_046_2021, clausula_decima_garantia_contratual, 'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL A CONTRATADA prestará garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para a sua aceitação estipuladas nos incisos abaixo, no valor de R$ 41.560,40 (quarenta e um mil, quinhentos e sessenta reais e quarenta centavos), correspondente a 5 % (cinco por cento) do valor do presente Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas por este; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a)  O Instrumento de Apólice de Seguro deve prever expressamente: 1. responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas à CONTRATADA; 2. vigência pelo prazo contratual; 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a)  O Instrumento de Fiança deve prever expressamente: 1. renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; 2. vigência pelo prazo contratual; 3. prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento da CONTRATADA - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.  Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pela CONTRATADA durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.  Parágrafo Segundo Em caso de alteração do valor contratual, utilização total ou parcial da garantia pelo BNDES, ou em situações outras que impliquem em perda ou insuficiência da garantia, a CONTRATADA deverá providenciar a complementação ou substituição da garantia prestada no prazo determinado pelo BNDES ou pactuado em aditivo ou em apostilamento, observadas as condições originais para aceitação da garantia estipuladas nesta Cláusula.  Parágrafo Terceiro Nos demais casos de alteração do Contrato, sempre que o mesmo for garantido por fiança bancária ou seguro garantia, a CONTRATADA deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe à CONTRATADA obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.', 'clausula_decima_garantia_contratual').
contract_clause(contrato_ocs_046_2021, clausula_decima_primeira_obrigacoes_contratada, 'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA', 'Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA: I. manter durante a vigência deste Contrato todas as condições de habilitação e qualificação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil – RFB, comprovando ao BNDES, sua exclusão obrigatória do  Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das exceções previstas no artigo 17 da Lei Complementar nº 123/2006; VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; VIII. obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato; IX. designar 1 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;     XI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;  XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; e XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
contract_clause(contrato_ocs_046_2021, clausula_decima_segunda_conduta_etica_contratada_bndes, 'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DA CONTRATADA E DO BNDES', 'A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta em preceitos éticos e, em especial, na sua responsabilidade socioambiental.  Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, a CONTRATADA obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.  Parágrafo Segundo O BNDES recomenda, à CONTRATADA, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.  Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete à CONTRATADA afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.  Parágrafo Quarto A CONTRATADA declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.  Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_clause(contrato_ocs_046_2021, clausula_decima_terceira_sigilo_informacoes, 'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES', 'Cabe à CONTRATADA cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação do serviço: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;  II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no Inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação do serviço objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;  V. apresentar, antes do início da prestação do serviço, Termos de Confidencialidade, conforme modelo anexo a este Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seus representantes legais, anexo a este Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_decima_quarta_obrigacoes_bndes, 'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES', 'Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis, vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos à CONTRATADA, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Bruno Ávila Galvão, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução do serviço, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita à CONTRATADA; IV. fornecer à CONTRATADA, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e Integridade no âmbito das licitações e contratos administrativos, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; V. colocar à disposição da CONTRATADA todas as informações necessárias à perfeita execução do serviço objeto deste Contrato; e VI. comunicar à CONTRATADA, por escrito:  a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_decima_quinta_cessao_contrato_credito_sucessao_subcontratacao, 'CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO', 'É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte da CONTRATADA, de qualquer título de crédito em razão do mesmo.  Parágrafo Primeiro  É vedada a sucessão contratual, salvo nas hipóteses em que a CONTRATADA realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Edital.  Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.  Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_clause(contrato_ocs_046_2021, clausula_decima_sexta_penalidades, 'CLÁUSULA DÉCIMA SEXTA – PENALIDADES', 'Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: I. advertência; II. multa: a) de até 0,1%, (um décimo por cento), por dia de atraso, em razão do descumprimento dos prazos previstos nos itens 3.3 e 3.3.2 das Especificações Técnicas, incidente sobre o valor global do Contrato e limitada a 10% (dez por cento) do valor global do Contrato; b) de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo item 11.1 das Especificações Técnicas; c)  de até 0,1% por hora de atraso em razão do descumprimento do item 11.5 das Especificações Técnicas, incidente sobre o valor global do Contrato e limitada a 10% (dez por cento) do valor global do Contrato; e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.  Parágrafo Primeiro As penalidades indicadas nesta Cláusula somente poderão ser aplicadas após procedimento administrativo, e desde que assegurados o contraditório e a ampla defesa, facultada à CONTRATADA a defesa prévia, no prazo de 10 (dez) dias úteis.  Parágrafo Segundo Contra a decisão de aplicação de penalidade, a CONTRATADA poderá interpor o recurso cabível, na forma e no prazo previstos no Regulamento de Formalização, Execução e Fiscalização de Contratos Administrativos do Sistema BNDES.  Parágrafo Terceiro A imposição de sanção prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.   Parágrafo Quarto A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades e estará limitada a 30% (trinta por cento) do valor global do Contrato. Parágrafo Quinto A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ela devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.  Parágrafo Sexto No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.  Parágrafo Sétimo No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.  Parágrafo Oitavo A sanção prevista no Inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_clause(contrato_ocs_046_2021, clausula_decima_setima_alterações_contratuais, 'CLÁUSULA DÉCIMA SÉTIMA – ALTERAÇÕES CONTRATUAIS', 'O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).  Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.  Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.  Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento e os pequenos ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato, que poderão ser formalizados por meio epistolar.').
contract_clause(contrato_ocs_046_2021, clausula_decima_oitava_extinção_contrato, 'CLÁUSULA DÉCIMA OITAVA – EXTINÇÃO DO CONTRATO', 'O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;  VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução / do falecimento] da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.  Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.  Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_clause(contrato_ocs_046_2021, clausula_decima_nona_disposições_finais, 'CLÁUSULA DÉCIMA NONA – DISPOSIÇÕES FINAIS', 'Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.   Parágrafo Primeiro Integram este Contrato, o Termo de Referência, a Proposta da CONTRATADA, a Matriz de Riscos e os Termos de Confidencialidade, respectivamente, Anexos I, II, III e IV ao presente Instrumento, no que com este não colidir, bem como com as disposições legais aplicáveis, observando-se que, ocorrendo conflitos de interpretação entre as disposições contratuais e de seus anexos, prevalecerá o disposto no Contrato e na legislação em vigor.  Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_clause(contrato_ocs_046_2021, clausula_vigésima_foro, 'CLÁUSULA VIGÉSIMA – FORO', 'É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.  As folhas deste Contrato são conferidas por Lara Godoy F. Rodrigues, advogada do BNDES, apenas para a conferência de sua redação, por autorização do representante legal que o assina.  E, por estarem assim justos e contratados, firmam o presente Instrumento, redigido em 1 (uma) via, juntamente com as testemunhas abaixo.      Reputa-se celebrado o presente Contrato na data em que for registrada a última assinatura dos representantes legais do BNDES.     __________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES      __________________________________________________________________________ INGRAM MICRO BRASIL LTDA.    Testemunhas:   _________________________________ _________________________________ Nome/CPF: Nome/CPF:                        NEIVA MARIA DA SILVA:15784715836NEIVA MARIA DA SILVA:15784715836 2021.03.17 17:55:38 -03\'00\'FRANCISCO AUGUSTO ZANET:01060268876Assinado de forma digital por FRANCISCO AUGUSTO ZANET:01060268876 Dados: 2021.03.17 18:09:30 -03\'00\'ANA PAULA SOEIRO DE BRITTO:09667275760Assinado de forma digital por ANA PAULA SOEIRO DE BRITTO:09667275760 Dados: 2021.03.22 13:00:59 -03\'00\'MARCIO OLIVEIRA DA ROCHA:07635921703Assinado de forma digital por MARCIO OLIVEIRA DA ROCHA:07635921703 Dados: 2021.03.22 13:32:59 -03\'00\'HERILMAR POMPERMAYER FREIRE:00181257785Assinado de forma digital por HERILMAR POMPERMAYER FREIRE:00181257785 Dados: 2021.03.22 16:28:26 -03\'00\'FERNANDO PASSERI LAVRADO:00486757765Assinado de forma digital por FERNANDO PASSERI LAVRADO:00486757765 Dados: 2021.03.23 17:25:58 -03\'00\'').

% ===== END =====


% ========================================================================
% 3) SEMANTIC ONBOARDING — ANEXO I (TERMO DE REFERENCIA / ET), OCS 046/2021
% ABox documental do mesmo contrato; enriquecimento pela ET.
% Scope: physical PDF pages 20–26, matching the printed page numbers.
% Source paragraph IDs identify numbered item segments, not original paragraph numbers.
% ET source text is layout-extracted; each record retains PDF page and item.
% No assertion of actual performance, incidents, privileged access or processing.
% Product/client access is not provider access. Incident severity is not contract criticality.
% Remote service does not establish absence of other access; no such assertion added.
% Tender estimates are distinct from awarded contract price.
:- discontiguous clause_of/2, contract_clause/4, legal_relation_instance/4, action_type/1, action_label/2.
:- discontiguous et_provenance/3, et_provenance_page/3, et_clause_scope/2, et_legal_relation/6, et_action_target/3.
et_document(et_ocs_046_2021,'Contrato OCS 046-2021 Ingram e BNDES - Heril_SUP_ATI.pdf','ddc06238b0e9f4acdf8ccc341ed562a052bee81b58197561d3ae47bd20797599').
et_document_title(et_ocs_046_2021,'ANEXO I – TERMO DE REFERÊNCIA').
et_document_for_contract(et_ocs_046_2021,contrato_ocs_046_2021).
et_document_origin(et_ocs_046_2021,user_supplied_contract_pdf_annex).
et_document_pdf_pages(et_ocs_046_2021,[20,21,22,23,24,25,26]).
et_source_contract_sha256(contrato_ocs_046_2021,'e62763b81f0c63129a17da43f6f18f3da685051c54ab515d32c4679621595421').
et_document_link(et_ocs_046_2021,contrato_ocs_046_2021,clausula_primeira_objeto).
et_document_link(et_ocs_046_2021,contrato_ocs_046_2021,clausula_terceira_local_prazo_condicoes_execucao_objeto).
et_document_link(et_ocs_046_2021,contrato_ocs_046_2021,clausula_quarta_niveis_servico).
et_applicability_basis(contrato_ocs_046_2021,general,'Cláusula primeira referencia expressamente o Termo de Referência como Anexo I; objeto e partes coincidem.').

clause_of(et_ocs046_2021_001,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_001,'ET - item(s) 1.1 (PDF p. 20), 1.2.1 (PDF p. 20)','1.1.                 A presente licitação tem por objeto a prestação do serviço de atualização de\n            software e suporte técnico para o aplicativo HCL Notes e HCL Domino, utilizado nos\n            servidores e clientes da plataforma de colaboração do BNDES, conforme as\n            especificações adiante descritas.\n1.2.1. Contratação do serviço de atualização de software e suporte técnico\n                   considerando os seguintes Part Numbers e quantidades:\n\n       1.          Part Number                          2.          Descrição / Produto                  Quantidad\n                                                                                                           e\n            4.          E0NXRLL             HCL NOTES DOMINO COMPLETE COLLABORATION AU ANNUAL      5.      5000\n                                            SW S&S RNWL\n            6.          E0225LL             HCL DOMINO UTILITY PROCESSOR VU ANNUAL SW S&S          7.       1400\n                                            RNWL').
et_provenance(et_ocs046_2021_001,et_ocs_046_2021,paragraphs([3,5])).
et_provenance_page(et_ocs046_2021_001,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_001,general).
et_legal_relation(et_ocs046_2021_001,duty_to_act,ingram_micro_brasil_ltda,provide_software_update_and_support,none,general).
et_action_target(et_ocs046_2021_001,provide_software_update_and_support,customer_hcl_notes_domino_collaboration_platform).
legal_relation_instance(et_ocs046_2021_001,duty_to_act,ingram_micro_brasil_ltda,provide_software_update_and_support).

clause_of(et_ocs046_2021_002,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_002,'ET - item(s) 2 (PDF p. 20), 2.1 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.1. Acesso aos servidores para todos os tipos de software cliente (incluindo\n                  clientes desktop, web e clientes móveis) utilizados para acessar as funções de\n                  colaboração e mensageria do HCL Domino;').
et_provenance(et_ocs046_2021_002,et_ocs_046_2021,paragraphs([6,7])).
et_provenance_page(et_ocs046_2021_002,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_002,general).
action_type(cover_client_access_to_collaboration_messaging_servers).
action_label(cover_client_access_to_collaboration_messaging_servers,'Cover client access to collaboration messaging servers').
et_legal_relation(et_ocs046_2021_002,duty_to_act,ingram_micro_brasil_ltda,cover_client_access_to_collaboration_messaging_servers,none,general).
et_action_target(et_ocs046_2021_002,cover_client_access_to_collaboration_messaging_servers,hcl_domino_supported_client_types).
legal_relation_instance(et_ocs046_2021_002,duty_to_act,ingram_micro_brasil_ltda,cover_client_access_to_collaboration_messaging_servers).

clause_of(et_ocs046_2021_003,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_003,'ET - item(s) 2 (PDF p. 20), 2.2 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.2. Acesso de usuário ao HCL Notes, HCL iNotes, HCL Notes Traveler e HCL\n                  Domino Designer;').
et_provenance(et_ocs046_2021_003,et_ocs_046_2021,paragraphs([6,8])).
et_provenance_page(et_ocs046_2021_003,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_003,general).
action_type(cover_user_access_to_notes_inotes_traveler_designer).
action_label(cover_user_access_to_notes_inotes_traveler_designer,'Cover user access to notes inotes traveler designer').
et_legal_relation(et_ocs046_2021_003,duty_to_act,ingram_micro_brasil_ltda,cover_user_access_to_notes_inotes_traveler_designer,none,general).
et_action_target(et_ocs046_2021_003,cover_user_access_to_notes_inotes_traveler_designer,hcl_notes_client_applications).
legal_relation_instance(et_ocs046_2021_003,duty_to_act,ingram_micro_brasil_ltda,cover_user_access_to_notes_inotes_traveler_designer).

clause_of(et_ocs046_2021_004,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_004,'ET - item(s) 2 (PDF p. 20), 2.3 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.3. Acesso de usuário para o HCL Sametime, HCL Connections Files and Profiles\n                  e clientes HCL Mobile Connect.').
et_provenance(et_ocs046_2021_004,et_ocs_046_2021,paragraphs([6,9])).
et_provenance_page(et_ocs046_2021_004,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_004,general).
action_type(cover_user_access_to_sametime_connections_mobile_connect).
action_label(cover_user_access_to_sametime_connections_mobile_connect,'Cover user access to sametime connections mobile connect').
et_legal_relation(et_ocs046_2021_004,duty_to_act,ingram_micro_brasil_ltda,cover_user_access_to_sametime_connections_mobile_connect,none,general).
et_action_target(et_ocs046_2021_004,cover_user_access_to_sametime_connections_mobile_connect,hcl_collaboration_client_applications).
legal_relation_instance(et_ocs046_2021_004,duty_to_act,ingram_micro_brasil_ltda,cover_user_access_to_sametime_connections_mobile_connect).

clause_of(et_ocs046_2021_005,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_005,'ET - item(s) 2 (PDF p. 20), 2.4 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.4. Suporte completo a recursos de mensageria, calendário e agendamento,\n                  banco de dados de discussão e recursos de banco de dados de referência;').
et_provenance(et_ocs046_2021_005,et_ocs_046_2021,paragraphs([6,10])).
et_provenance_page(et_ocs046_2021_005,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_005,general).
action_type(support_messaging_calendar_scheduling_and_databases).
action_label(support_messaging_calendar_scheduling_and_databases,'Support messaging calendar scheduling and databases').
et_legal_relation(et_ocs046_2021_005,duty_to_act,ingram_micro_brasil_ltda,support_messaging_calendar_scheduling_and_databases,none,general).
et_action_target(et_ocs046_2021_005,support_messaging_calendar_scheduling_and_databases,hcl_domino_collaboration_features).
legal_relation_instance(et_ocs046_2021_005,duty_to_act,ingram_micro_brasil_ltda,support_messaging_calendar_scheduling_and_databases).

clause_of(et_ocs046_2021_006,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_006,'ET - item(s) 2 (PDF p. 20), 2.5 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.5. Particionamento do HCL Domino;').
et_provenance(et_ocs046_2021_006,et_ocs_046_2021,paragraphs([6,11])).
et_provenance_page(et_ocs046_2021_006,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_006,general).
action_type(cover_domino_partitioning).
action_label(cover_domino_partitioning,'Cover domino partitioning').
et_legal_relation(et_ocs046_2021_006,duty_to_act,ingram_micro_brasil_ltda,cover_domino_partitioning,none,general).
et_action_target(et_ocs046_2021_006,cover_domino_partitioning,hcl_domino_partitioning).
legal_relation_instance(et_ocs046_2021_006,duty_to_act,ingram_micro_brasil_ltda,cover_domino_partitioning).

clause_of(et_ocs046_2021_007,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_007,'ET - item(s) 2 (PDF p. 20), 2.6 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.6. Suporte as aplicações existentes desenvolvidas em Lotuscript;').
et_provenance(et_ocs046_2021_007,et_ocs_046_2021,paragraphs([6,12])).
et_provenance_page(et_ocs046_2021_007,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_007,general).
action_type(support_existing_lotuscript_applications).
action_label(support_existing_lotuscript_applications,'Support existing lotuscript applications').
et_legal_relation(et_ocs046_2021_007,duty_to_act,ingram_micro_brasil_ltda,support_existing_lotuscript_applications,none,general).
et_action_target(et_ocs046_2021_007,support_existing_lotuscript_applications,customer_lotuscript_applications).
legal_relation_instance(et_ocs046_2021_007,duty_to_act,ingram_micro_brasil_ltda,support_existing_lotuscript_applications).

clause_of(et_ocs046_2021_008,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_008,'ET - item(s) 2 (PDF p. 20), 2.7 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.7. Suporte à clusterização do HCL Domino.').
et_provenance(et_ocs046_2021_008,et_ocs_046_2021,paragraphs([6,13])).
et_provenance_page(et_ocs046_2021_008,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_008,general).
action_type(support_domino_clustering).
action_label(support_domino_clustering,'Support domino clustering').
et_legal_relation(et_ocs046_2021_008,duty_to_act,ingram_micro_brasil_ltda,support_domino_clustering,none,general).
et_action_target(et_ocs046_2021_008,support_domino_clustering,hcl_domino_clustering).
legal_relation_instance(et_ocs046_2021_008,duty_to_act,ingram_micro_brasil_ltda,support_domino_clustering).

clause_of(et_ocs046_2021_009,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_009,'ET - item(s) 2 (PDF p. 20), 2.8 (PDF p. 20)','2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:\n2.8. Acesso a servidor de aplicação, incluindo acesso a aplicações que não são\n                  de correio eletrônico, através de um navegador da Web, sem necessitar de\n                  licenças adicionais de cliente, mesmo que a aplicação requeira autenticação.').
et_provenance(et_ocs046_2021_009,et_ocs_046_2021,paragraphs([6,14])).
et_provenance_page(et_ocs046_2021_009,et_ocs_046_2021,pages([20])).
et_clause_scope(et_ocs046_2021_009,general).
action_type(cover_web_application_server_access_without_additional_client_license).
action_label(cover_web_application_server_access_without_additional_client_license,'Cover web application server access without additional client license').
et_legal_relation(et_ocs046_2021_009,duty_to_act,ingram_micro_brasil_ltda,cover_web_application_server_access_without_additional_client_license,none,general).
et_action_target(et_ocs046_2021_009,cover_web_application_server_access_without_additional_client_license,hcl_domino_application_server).
legal_relation_instance(et_ocs046_2021_009,duty_to_act,ingram_micro_brasil_ltda,cover_web_application_server_access_without_additional_client_license).

clause_of(et_ocs046_2021_010,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_010,'ET - item(s) 3.2 (PDF p. 21)','3.2.             Uma vez efetivada a contratação do serviço de suporte, e após ciência\n        desse fato pela HCL através da Contratada, as informações referentes ao suporte\n        contratado pelo BNDES serão atualizadas pela HCL no portal supracitado, já que\n        esta é a fabricante dos softwares cujo suporte constitui objeto da presente\n        contratação.').
et_provenance(et_ocs046_2021_010,et_ocs_046_2021,paragraphs([17])).
et_provenance_page(et_ocs046_2021_010,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_010,general).
action_type(notify_manufacturer_of_customer_support_contract).
action_label(notify_manufacturer_of_customer_support_contract,'Notify manufacturer of customer support contract').
et_legal_relation(et_ocs046_2021_010,duty_to_act,ingram_micro_brasil_ltda,notify_manufacturer_of_customer_support_contract,after_support_contract_effective,general).
et_action_target(et_ocs046_2021_010,notify_manufacturer_of_customer_support_contract,hcl_support_portal).

clause_of(et_ocs046_2021_011,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_011,'ET - item(s) 3.3 (PDF p. 21)','3.3.             A Contratada terá que providenciar junto ao fabricante HCL, em até 10 dias\n        corridos contados a partir da data de assinatura do contrato, a atualização dos\n        serviços associados ao BNDES no site supracitado e a emissão do Certificado de\n        Prova de Titularidade do suporte associado às licenças do BNDES, para ser\n        arquivado junto ao contrato de forma a preservar o investimento e garantir que as\n        condições contratadas permaneçam inalteradas durante a vigência do contrato,\n        mesmo que haja uma alteração unilateral no site do fabricante.').
et_provenance(et_ocs046_2021_011,et_ocs_046_2021,paragraphs([18])).
et_provenance_page(et_ocs046_2021_011,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_011,general).
action_type(arrange_manufacturer_support_portal_update).
action_label(arrange_manufacturer_support_portal_update,'Arrange manufacturer support portal update').
et_legal_relation(et_ocs046_2021_011,duty_to_act,ingram_micro_brasil_ltda,arrange_manufacturer_support_portal_update,within_calendar_days_after_signature(10),general).
et_action_target(et_ocs046_2021_011,arrange_manufacturer_support_portal_update,hcl_support_portal).

clause_of(et_ocs046_2021_012,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_012,'ET - item(s) 3.3 (PDF p. 21)','3.3.             A Contratada terá que providenciar junto ao fabricante HCL, em até 10 dias\n        corridos contados a partir da data de assinatura do contrato, a atualização dos\n        serviços associados ao BNDES no site supracitado e a emissão do Certificado de\n        Prova de Titularidade do suporte associado às licenças do BNDES, para ser\n        arquivado junto ao contrato de forma a preservar o investimento e garantir que as\n        condições contratadas permaneçam inalteradas durante a vigência do contrato,\n        mesmo que haja uma alteração unilateral no site do fabricante.').
et_provenance(et_ocs046_2021_012,et_ocs_046_2021,paragraphs([18])).
et_provenance_page(et_ocs046_2021_012,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_012,general).
action_type(arrange_proof_of_entitlement_certificate).
action_label(arrange_proof_of_entitlement_certificate,'Arrange proof of entitlement certificate').
et_legal_relation(et_ocs046_2021_012,duty_to_act,ingram_micro_brasil_ltda,arrange_proof_of_entitlement_certificate,within_calendar_days_after_signature(10),general).
et_action_target(et_ocs046_2021_012,arrange_proof_of_entitlement_certificate,hcl_support_entitlement).

clause_of(et_ocs046_2021_013,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_013,'ET - item(s) 3.3 (PDF p. 21), 3.3.2 (PDF p. 21)','3.3.             A Contratada terá que providenciar junto ao fabricante HCL, em até 10 dias\n        corridos contados a partir da data de assinatura do contrato, a atualização dos\n        serviços associados ao BNDES no site supracitado e a emissão do Certificado de\n        Prova de Titularidade do suporte associado às licenças do BNDES, para ser\n        arquivado junto ao contrato de forma a preservar o investimento e garantir que as\n        condições contratadas permaneçam inalteradas durante a vigência do contrato,\n        mesmo que haja uma alteração unilateral no site do fabricante.\n3.3.2.       Os documentos supracitados deverão ser enviados ao endereço de correio\n                      eletrônico do gestor do contrato até o prazo informado no item 3.3.').
et_provenance(et_ocs046_2021_013,et_ocs_046_2021,paragraphs([18,20])).
et_provenance_page(et_ocs046_2021_013,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_013,general).
action_type(send_entitlement_documents_to_contract_manager_email).
action_label(send_entitlement_documents_to_contract_manager_email,'Send entitlement documents to contract manager email').
et_legal_relation(et_ocs046_2021_013,duty_to_act,ingram_micro_brasil_ltda,send_entitlement_documents_to_contract_manager_email,within_calendar_days_after_signature(10),general).
et_action_target(et_ocs046_2021_013,send_entitlement_documents_to_contract_manager_email,hcl_support_entitlement).

clause_of(et_ocs046_2021_014,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_014,'ET - item(s) 4.1 (PDF p. 21)','4.1.              A Contratada deverá prestar serviços de atendimento telefônico, que\n        possibilitem a realização de chamadas gratuitas para sua central (serviço de\n        chamada franqueada 0800), para abertura e acompanhamento dos chamados\n        técnicos, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de\n        semana.').
et_provenance(et_ocs046_2021_014,et_ocs_046_2021,paragraphs([22])).
et_provenance_page(et_ocs046_2021_014,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_014,general).
action_type(provide_toll_free_phone_support_24x7).
action_label(provide_toll_free_phone_support_24x7,'Provide toll free phone support 24x7').
et_legal_relation(et_ocs046_2021_014,duty_to_act,ingram_micro_brasil_ltda,provide_toll_free_phone_support_24x7,none,general).
et_action_target(et_ocs046_2021_014,provide_toll_free_phone_support_24x7,technical_support_channels).
legal_relation_instance(et_ocs046_2021_014,duty_to_act,ingram_micro_brasil_ltda,provide_toll_free_phone_support_24x7).

clause_of(et_ocs046_2021_015,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_015,'ET - item(s) 4.1.1 (PDF p. 21)','4.1.1.       O atendimento deverá ser prestado em língua portuguesa em horário\n                      comercial, entendido como o período compreendido entre segunda e sexta-\n                      feira, no horário das 09h às 18h.').
et_provenance(et_ocs046_2021_015,et_ocs_046_2021,paragraphs([23])).
et_provenance_page(et_ocs046_2021_015,et_ocs_046_2021,pages([21])).
et_clause_scope(et_ocs046_2021_015,general).
action_type(provide_portuguese_language_support_during_business_hours).
action_label(provide_portuguese_language_support_during_business_hours,'Provide portuguese language support during business hours').
et_legal_relation(et_ocs046_2021_015,duty_to_act,ingram_micro_brasil_ltda,provide_portuguese_language_support_during_business_hours,none,general).
et_action_target(et_ocs046_2021_015,provide_portuguese_language_support_during_business_hours,technical_support_channels).
legal_relation_instance(et_ocs046_2021_015,duty_to_act,ingram_micro_brasil_ltda,provide_portuguese_language_support_during_business_hours).

clause_of(et_ocs046_2021_016,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_016,'ET - item(s) 4.2 (PDF p. 21), 4.3 (PDF p. 21), continuation (PDF p. 22)','4.2.             Compreende-se que o Acordo de Nível de Serviço é parte integrante do\n        contrato de prestação de serviços e estabelece entre as partes o tempo máximo em\n        que a Contratada deverá iniciar o atendimento do incidente e informar um número de\n        atendimento.\n4.3.              Os chamados abertos serão classificados pelos técnicos do BNDES no ato\n        da abertura e terão as severidades, impactos no ambiente operacional e tempo para\n        início do atendimento por parte da Contratada de acordo com a seguinte tabela:\n\n\n                                                                                    Tempo para início do\n                           Severidade              Impacto no ambiente\n                                                                                       atendimento\n1                           Crítico               até 2 horas corridas\n\n                                  2                       Significativo              até 2 horas úteis\n\n                                  3                            Algum                 até 4 horas úteis\n\n                                  4                           Mínimo                   até 1 dia útil').
et_provenance(et_ocs046_2021_016,et_ocs_046_2021,paragraphs([24,25,26])).
et_provenance_page(et_ocs046_2021_016,et_ocs_046_2021,pages([21,22])).
et_clause_scope(et_ocs046_2021_016,general).
action_type(start_incident_service_within_sla_and_report_ticket_number).
action_label(start_incident_service_within_sla_and_report_ticket_number,'Start incident service within sla and report ticket number').
et_legal_relation(et_ocs046_2021_016,duty_to_act,ingram_micro_brasil_ltda,start_incident_service_within_sla_and_report_ticket_number,if_support_incident_opened,general).
et_action_target(et_ocs046_2021_016,start_incident_service_within_sla_and_report_ticket_number,support_tickets).

clause_of(et_ocs046_2021_017,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_017,'ET - item(s) 4.3 (PDF p. 21), 4.4 (PDF p. 22)','4.3.              Os chamados abertos serão classificados pelos técnicos do BNDES no ato\n        da abertura e terão as severidades, impactos no ambiente operacional e tempo para\n        início do atendimento por parte da Contratada de acordo com a seguinte tabela:\n\n\n                                                                                    Tempo para início do\n                           Severidade              Impacto no ambiente\n                                                                                       atendimento\n4.4.            Os critérios utilizados pela equipe do BNDES para a classificação dos\n        chamados são apresentados na tabela abaixo. A equipe do BNDES poderá, a\n        qualquer momento, alterar a severidade de determinado chamado, vale ressaltar que\n        a Contratada não poderá questionar a classificação realizada pelo BNDES, devendo\n        observar os tempos para início do atendimento anteriormente elencados.\n\n Impacto no                                                        Descrição do impacto\n  ambiente\n\n                    Um serviço de produção está paralisado e não há uma solução alternativa disponível.\n                    Os dados críticos estão com um risco significativo de serem perdidos ou corrompidos;\n    Crítico\n                    houve uma queda substancial nos níveis de serviço; ou as operações de negócio\n                    sofreram uma interrupção severa.\n\n                    Uma funcionalidade importante é severamente prejudicada, mas há uma solução\n Significativo      alternativa disponível. As operações não são interrompidas completamente, mas o\n                    seu desempenho é prejudicado.\n\n                    Envolve a perda parcial das funcionalidades não críticas do software, que ainda\n    Algum\n                    permite a sua utilização.\n\n                    Envolve requisição de informações, melhorias ou esclarecimentos relativos ao\n   Mínimo\n                    software, sem impacto na sua operação.').
et_provenance(et_ocs046_2021_017,et_ocs_046_2021,paragraphs([25,27])).
et_provenance_page(et_ocs046_2021_017,et_ocs_046_2021,pages([21,22])).
et_clause_scope(et_ocs046_2021_017,general).
action_type(classify_support_ticket_at_opening).
action_label(classify_support_ticket_at_opening,'Classify support ticket at opening').
et_legal_relation(et_ocs046_2021_017,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,classify_support_ticket_at_opening,at_ticket_opening,general).
et_action_target(et_ocs046_2021_017,classify_support_ticket_at_opening,support_tickets).

clause_of(et_ocs046_2021_018,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_018,'ET - item(s) 4.4 (PDF p. 22)','4.4.            Os critérios utilizados pela equipe do BNDES para a classificação dos\n        chamados são apresentados na tabela abaixo. A equipe do BNDES poderá, a\n        qualquer momento, alterar a severidade de determinado chamado, vale ressaltar que\n        a Contratada não poderá questionar a classificação realizada pelo BNDES, devendo\n        observar os tempos para início do atendimento anteriormente elencados.\n\n Impacto no                                                        Descrição do impacto\n  ambiente\n\n                    Um serviço de produção está paralisado e não há uma solução alternativa disponível.\n                    Os dados críticos estão com um risco significativo de serem perdidos ou corrompidos;\n    Crítico\n                    houve uma queda substancial nos níveis de serviço; ou as operações de negócio\n                    sofreram uma interrupção severa.\n\n                    Uma funcionalidade importante é severamente prejudicada, mas há uma solução\n Significativo      alternativa disponível. As operações não são interrompidas completamente, mas o\n                    seu desempenho é prejudicado.\n\n                    Envolve a perda parcial das funcionalidades não críticas do software, que ainda\n    Algum\n                    permite a sua utilização.\n\n                    Envolve requisição de informações, melhorias ou esclarecimentos relativos ao\n   Mínimo\n                    software, sem impacto na sua operação.').
et_provenance(et_ocs046_2021_018,et_ocs_046_2021,paragraphs([27])).
et_provenance_page(et_ocs046_2021_018,et_ocs_046_2021,pages([22])).
et_clause_scope(et_ocs046_2021_018,general).
action_type(change_support_ticket_severity).
action_label(change_support_ticket_severity,'Change support ticket severity').
et_legal_relation(et_ocs046_2021_018,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_support_ticket_severity,none,general).
et_action_target(et_ocs046_2021_018,change_support_ticket_severity,support_tickets).
legal_relation_instance(et_ocs046_2021_018,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_support_ticket_severity).

clause_of(et_ocs046_2021_019,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_019,'ET - item(s) 4.4 (PDF p. 22)','4.4.            Os critérios utilizados pela equipe do BNDES para a classificação dos\n        chamados são apresentados na tabela abaixo. A equipe do BNDES poderá, a\n        qualquer momento, alterar a severidade de determinado chamado, vale ressaltar que\n        a Contratada não poderá questionar a classificação realizada pelo BNDES, devendo\n        observar os tempos para início do atendimento anteriormente elencados.\n\n Impacto no                                                        Descrição do impacto\n  ambiente\n\n                    Um serviço de produção está paralisado e não há uma solução alternativa disponível.\n                    Os dados críticos estão com um risco significativo de serem perdidos ou corrompidos;\n    Crítico\n                    houve uma queda substancial nos níveis de serviço; ou as operações de negócio\n                    sofreram uma interrupção severa.\n\n                    Uma funcionalidade importante é severamente prejudicada, mas há uma solução\n Significativo      alternativa disponível. As operações não são interrompidas completamente, mas o\n                    seu desempenho é prejudicado.\n\n                    Envolve a perda parcial das funcionalidades não críticas do software, que ainda\n    Algum\n                    permite a sua utilização.\n\n                    Envolve requisição de informações, melhorias ou esclarecimentos relativos ao\n   Mínimo\n                    software, sem impacto na sua operação.').
et_provenance(et_ocs046_2021_019,et_ocs_046_2021,paragraphs([27])).
et_provenance_page(et_ocs046_2021_019,et_ocs_046_2021,pages([22])).
et_clause_scope(et_ocs046_2021_019,general).
action_type(contest_customer_support_ticket_severity).
action_label(contest_customer_support_ticket_severity,'Contest customer support ticket severity').
et_legal_relation(et_ocs046_2021_019,duty_to_omit,ingram_micro_brasil_ltda,contest_customer_support_ticket_severity,none,general).
et_action_target(et_ocs046_2021_019,contest_customer_support_ticket_severity,support_tickets).
legal_relation_instance(et_ocs046_2021_019,duty_to_omit,ingram_micro_brasil_ltda,contest_customer_support_ticket_severity).

clause_of(et_ocs046_2021_020,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_020,'ET - item(s) 4.3 (PDF p. 21), continuation (PDF p. 22), 4.4 (PDF p. 22)','4.3.              Os chamados abertos serão classificados pelos técnicos do BNDES no ato\n        da abertura e terão as severidades, impactos no ambiente operacional e tempo para\n        início do atendimento por parte da Contratada de acordo com a seguinte tabela:\n\n\n                                                                                    Tempo para início do\n                           Severidade              Impacto no ambiente\n                                                                                       atendimento\n1                           Crítico               até 2 horas corridas\n\n                                  2                       Significativo              até 2 horas úteis\n\n                                  3                            Algum                 até 4 horas úteis\n\n                                  4                           Mínimo                   até 1 dia útil\n4.4.            Os critérios utilizados pela equipe do BNDES para a classificação dos\n        chamados são apresentados na tabela abaixo. A equipe do BNDES poderá, a\n        qualquer momento, alterar a severidade de determinado chamado, vale ressaltar que\n        a Contratada não poderá questionar a classificação realizada pelo BNDES, devendo\n        observar os tempos para início do atendimento anteriormente elencados.\n\n Impacto no                                                        Descrição do impacto\n  ambiente\n\n                    Um serviço de produção está paralisado e não há uma solução alternativa disponível.\n                    Os dados críticos estão com um risco significativo de serem perdidos ou corrompidos;\n    Crítico\n                    houve uma queda substancial nos níveis de serviço; ou as operações de negócio\n                    sofreram uma interrupção severa.\n\n                    Uma funcionalidade importante é severamente prejudicada, mas há uma solução\n Significativo      alternativa disponível. As operações não são interrompidas completamente, mas o\n                    seu desempenho é prejudicado.\n\n                    Envolve a perda parcial das funcionalidades não críticas do software, que ainda\n    Algum\n                    permite a sua utilização.\n\n                    Envolve requisição de informações, melhorias ou esclarecimentos relativos ao\n   Mínimo\n                    software, sem impacto na sua operação.').
et_provenance(et_ocs046_2021_020,et_ocs_046_2021,paragraphs([25,26,27])).
et_provenance_page(et_ocs046_2021_020,et_ocs_046_2021,pages([21,22])).
et_clause_scope(et_ocs046_2021_020,general).
action_type(observe_response_time_for_customer_assigned_ticket_severity).
action_label(observe_response_time_for_customer_assigned_ticket_severity,'Observe response time for customer assigned ticket severity').
et_legal_relation(et_ocs046_2021_020,duty_to_act,ingram_micro_brasil_ltda,observe_response_time_for_customer_assigned_ticket_severity,if_support_incident_opened,general).
et_action_target(et_ocs046_2021_020,observe_response_time_for_customer_assigned_ticket_severity,support_tickets).

clause_of(et_ocs046_2021_021,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_021,'ET - item(s) 5.1 (PDF p. 23)','5.1.            Os serviços de atualização de software e suporte técnico para os aplicativos\n        HCL Domino e HCL Notes serão prestados pela Contratada de forma remota. O\n        atendimento deverá ser acompanhado pela equipe técnica do BNDES.').
et_provenance(et_ocs046_2021_021,et_ocs_046_2021,paragraphs([32])).
et_provenance_page(et_ocs046_2021_021,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_021,general).
action_type(perform_remote_software_update_and_technical_support).
action_label(perform_remote_software_update_and_technical_support,'Perform remote software update and technical support').
et_legal_relation(et_ocs046_2021_021,duty_to_act,ingram_micro_brasil_ltda,perform_remote_software_update_and_technical_support,none,general).
et_action_target(et_ocs046_2021_021,perform_remote_software_update_and_technical_support,customer_hcl_notes_domino_collaboration_platform).
legal_relation_instance(et_ocs046_2021_021,duty_to_act,ingram_micro_brasil_ltda,perform_remote_software_update_and_technical_support).

clause_of(et_ocs046_2021_022,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_022,'ET - item(s) 5.1 (PDF p. 23)','5.1.            Os serviços de atualização de software e suporte técnico para os aplicativos\n        HCL Domino e HCL Notes serão prestados pela Contratada de forma remota. O\n        atendimento deverá ser acompanhado pela equipe técnica do BNDES.').
et_provenance(et_ocs046_2021_022,et_ocs_046_2021,paragraphs([32])).
et_provenance_page(et_ocs046_2021_022,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_022,general).
action_type(accompany_remote_technical_service).
action_label(accompany_remote_technical_service,'Accompany remote technical service').
et_legal_relation(et_ocs046_2021_022,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,accompany_remote_technical_service,none,general).
et_action_target(et_ocs046_2021_022,accompany_remote_technical_service,customer_hcl_notes_domino_collaboration_platform).
legal_relation_instance(et_ocs046_2021_022,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,accompany_remote_technical_service).

clause_of(et_ocs046_2021_023,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_023,'ET - item(s) 6.1 (PDF p. 23), 6.4 (PDF p. 23)','6.1.             O pagamento referente ao serviço de atualização de software e suporte\n        técnico será efetuado mensalmente, mediante o ateste do gestor do Contrato.\n6.4.             O início dos pagamentos mensais, segundo os valores e as condições\n        definidas no Contrato, dar-se-á a partir do mês seguinte da assinatura do Contrato.').
et_provenance(et_ocs046_2021_023,et_ocs_046_2021,paragraphs([34,37])).
et_provenance_page(et_ocs046_2021_023,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_023,general).
action_type(pay_monthly_technical_support).
action_label(pay_monthly_technical_support,'Pay monthly technical support').
et_legal_relation(et_ocs046_2021_023,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_monthly_technical_support,after_contract_manager_acceptance,general).
et_action_target(et_ocs046_2021_023,pay_monthly_technical_support,support_service_payment).

clause_of(et_ocs046_2021_024,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_024,'ET - item(s) 6.3 (PDF p. 23)','6.3.             Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá\n        descontar, do montante expresso no documento fiscal ou equivalente legal, os\n        valores referentes a multas, indenizações apuradas em processo administrativo, bem\n        como qualquer obrigação que decorra do descumprimento da legislação pelo\n        Contratado').
et_provenance(et_ocs046_2021_024,et_ocs_046_2021,paragraphs([36])).
et_provenance_page(et_ocs046_2021_024,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_024,general).
action_type(deduct_fines_indemnities_and_legal_obligations).
action_label(deduct_fines_indemnities_and_legal_obligations,'Deduct fines indemnities and legal obligations').
et_legal_relation(et_ocs046_2021_024,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_fines_indemnities_and_legal_obligations,if_applicable,general).
et_action_target(et_ocs046_2021_024,deduct_fines_indemnities_and_legal_obligations,support_service_payment).

clause_of(et_ocs046_2021_025,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_025,'ET - item(s) 6.5 (PDF p. 23)','6.5.             A data base para o pagamento das faturas mensais será definida pelo\n        BNDES, cobrando-se, no primeiro e no último mês, o valor proporcional ao tempo de\n        serviço efetivamente prestado.').
et_provenance(et_ocs046_2021_025,et_ocs_046_2021,paragraphs([38])).
et_provenance_page(et_ocs046_2021_025,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_025,general).
action_type(define_monthly_invoice_base_date).
action_label(define_monthly_invoice_base_date,'Define monthly invoice base date').
et_legal_relation(et_ocs046_2021_025,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_monthly_invoice_base_date,none,general).
et_action_target(et_ocs046_2021_025,define_monthly_invoice_base_date,support_service_payment).
legal_relation_instance(et_ocs046_2021_025,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_monthly_invoice_base_date).

clause_of(et_ocs046_2021_026,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_026,'ET - item(s) 7.1 (PDF p. 23)','7.1.              Serão vedadas a subcontratação de parcela do objeto e a participação de\n        licitantes organizados sob a forma de Consórcio, considerando o escopo da\n        contratação e a realidade do respectivo mercado fornecedor.').
et_provenance(et_ocs046_2021_026,et_ocs_046_2021,paragraphs([40])).
et_provenance_page(et_ocs046_2021_026,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_026,general).
action_type(subcontract_any_part_of_contracted_object).
action_label(subcontract_any_part_of_contracted_object,'Subcontract any part of contracted object').
et_legal_relation(et_ocs046_2021_026,duty_to_omit,ingram_micro_brasil_ltda,subcontract_any_part_of_contracted_object,none,general).
et_action_target(et_ocs046_2021_026,subcontract_any_part_of_contracted_object,contracted_scope).
legal_relation_instance(et_ocs046_2021_026,duty_to_omit,ingram_micro_brasil_ltda,subcontract_any_part_of_contracted_object).

clause_of(et_ocs046_2021_027,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_027,'ET - item(s) 8.2 (PDF p. 23)','8.2.             Também deverá ser observado que até as datas de início da prestação dos\n        serviços, a atualização dos serviços associados ao BNDES deverá ser atualizada no\n        site da HCL e deverão ser emitidos os Certificados de Prova de Titularidade do\n        suporte associado às licenças do BNDES.').
et_provenance(et_ocs046_2021_027,et_ocs_046_2021,paragraphs([43])).
et_provenance_page(et_ocs046_2021_027,et_ocs_046_2021,pages([23])).
et_clause_scope(et_ocs046_2021_027,general).
action_type(arrange_manufacturer_entitlement_before_service_start).
action_label(arrange_manufacturer_entitlement_before_service_start,'Arrange manufacturer entitlement before service start').
et_legal_relation(et_ocs046_2021_027,duty_to_act,ingram_micro_brasil_ltda,arrange_manufacturer_entitlement_before_service_start,by_service_start,general).
et_action_target(et_ocs046_2021_027,arrange_manufacturer_entitlement_before_service_start,hcl_support_entitlement).

clause_of(et_ocs046_2021_028,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_028,'ET - item(s) 10.1 (PDF p. 24)','10.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 dias\n             úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do\n             BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do\n             contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, §\n             1º da Lei nº 13.303/2016.').
et_provenance(et_ocs046_2021_028,et_ocs_046_2021,paragraphs([50])).
et_provenance_page(et_ocs046_2021_028,et_ocs_046_2021,pages([24])).
et_clause_scope(et_ocs046_2021_028,general).
et_legal_relation(et_ocs046_2021_028,duty_to_act,ingram_micro_brasil_ltda,provide_contractual_guarantee,within_working_days_after_manager_summons(10),general).
et_action_target(et_ocs046_2021_028,provide_contractual_guarantee,contractual_guarantee).

clause_of(et_ocs046_2021_029,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_029,'ET - item(s) 11.1 (PDF p. 24), 11.2 (PDF p. 24)','11.1.             Na hipótese de a Contratada deixar de garantir os níveis de serviço mínimos\n        previstos no item 4.3, por problemas alheios ao BNDES, e se as justificativas\n        apresentadas forem consideradas insuficientes, a critério do Gestor do Contrato,\n        ficará sujeita à aplicação dos seguintes descontos na fatura mensal.\n\n                           Impacto no ambiente                               Percentual de\n                           referente ao nível de                           desconto por hora\n                              serviço violado                                 excedente\n                                   Crítico                                      5,00%\n                                Significativo                                   1,70%\n                                   Algum                                        0,80%\n                                  Mínimo                                        0,20%\n11.2.           Os percentuais de desconto estipulados na tabela acima serão aplicados\n        por hora excedente aos prazos de atendimento estabelecidos no item 4.3, sobre a\n        parcela mensal do serviço.').
et_provenance(et_ocs046_2021_029,et_ocs_046_2021,paragraphs([52,53])).
et_provenance_page(et_ocs046_2021_029,et_ocs_046_2021,pages([24])).
et_clause_scope(et_ocs046_2021_029,general).
action_type(apply_service_level_payment_deductions).
action_label(apply_service_level_payment_deductions,'Apply service level payment deductions').
et_legal_relation(et_ocs046_2021_029,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_service_level_payment_deductions,if_sla_breach_external_to_bndes_and_justifications_insufficient,general).
et_action_target(et_ocs046_2021_029,apply_service_level_payment_deductions,support_service_payment).

clause_of(et_ocs046_2021_030,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_030,'ET - item(s) 12.1 (PDF p. 25), 12.1.1.1 (PDF p. 25), 12.1.1.2 (PDF p. 25), 12.1.1.3 (PDF p. 25), 12.1.1.4 (PDF p. 25), 12.1.1.5 (PDF p. 25)','12.1.           Em caso de descumprimento das exigências expressamente formuladas\n        pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem\n        motivo justificado, a Contratada ou licitante registrado ficará sujeito às seguintes\n        penalidades:\n12.1.1.1. Advertência;\n12.1.1.2. Multa de até 0,1% (um décimo por cento), por dia de atraso, em\n                             razão do descumprimento dos prazos previstos nos itens 3.3 e\n                             3.3.2, incidente sobre o valor global do Contrato e limitada a 10%\n                             (dez por cento) do valor global do Contrato;\n12.1.1.3. Multa de até 10% (dez por cento), apurada de acordo com a\n                             gravidade da infração, incidente sobre o valor global do Contrato,\n                             em razão do descumprimento de outras obrigações contratuais não\n                             abrangidas pelo item 11.1;\n12.1.1.4. Multa 0,1% por hora de atraso em razão do descumprimento do\n                             item 11.5, incidente sobre o valor global do Contrato e limitada a\n                             10% (dez por cento) do valor global do Contrato\n12.1.1.5. Suspensão temporária de participação em licitação e impedimento\n                             de contratar com o BNDES, pelo prazo previsto na legislação,\n                             apurado em razão da natureza e da gravidade da infração\n                             cometida; e').
et_provenance(et_ocs046_2021_030,et_ocs_046_2021,paragraphs([60,61,62,63,64,65])).
et_provenance_page(et_ocs046_2021_030,et_ocs_046_2021,pages([25])).
et_clause_scope(et_ocs046_2021_030,general).
action_type(apply_contractual_penalties).
action_label(apply_contractual_penalties,'Apply contractual penalties').
et_legal_relation(et_ocs046_2021_030,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_contractual_penalties,if_unjustified_contractual_or_legal_noncompliance,general).
et_action_target(et_ocs046_2021_030,apply_contractual_penalties,contractual_penalties).

clause_of(et_ocs046_2021_031,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_031,'ET - item(s) 12.2 (PDF p. 25)','12.2.            O valor da multa poderá ser descontado da Nota Fiscal ou de crédito\n        existente em favor do BNDES em relação à Contratada. Caso o valor da multa seja\n        superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance(et_ocs046_2021_031,et_ocs_046_2021,paragraphs([66])).
et_provenance_page(et_ocs046_2021_031,et_ocs_046_2021,pages([25])).
et_clause_scope(et_ocs046_2021_031,general).
action_type(deduct_fine_from_invoice_or_credit).
action_label(deduct_fine_from_invoice_or_credit,'Deduct fine from invoice or credit').
et_legal_relation(et_ocs046_2021_031,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_fine_from_invoice_or_credit,if_fine_applied,general).
et_action_target(et_ocs046_2021_031,deduct_fine_from_invoice_or_credit,contractual_penalties).

clause_of(et_ocs046_2021_032,contrato_ocs_046_2021).
contract_clause(contrato_ocs_046_2021,et_ocs046_2021_032,'ET - item(s) 12.3 (PDF p. 25)','12.3.           Em qualquer hipótese de aplicação de sanções será assegurado à\n        Contratada o contraditório e a ampla defesa.').
et_provenance(et_ocs046_2021_032,et_ocs_046_2021,paragraphs([67])).
et_provenance_page(et_ocs046_2021_032,et_ocs_046_2021,pages([25])).
et_clause_scope(et_ocs046_2021_032,general).
action_type(exercise_right_to_defense_and_adversarial_proceeding).
action_label(exercise_right_to_defense_and_adversarial_proceeding,'Exercise right to defense and adversarial proceeding').
et_legal_relation(et_ocs046_2021_032,right_to_action,ingram_micro_brasil_ltda,exercise_right_to_defense_and_adversarial_proceeding,if_sanction_applied,general).
et_action_target(et_ocs046_2021_032,exercise_right_to_defense_and_adversarial_proceeding,contractual_penalties).
et_specification(et_ocs046_2021_spec_001,customer_hcl_notes_domino_collaboration_platform,deployment,customer_servers_and_clients,general).
et_provenance(et_ocs046_2021_spec_001,et_ocs_046_2021,paragraphs([3])).
et_provenance_page(et_ocs046_2021_spec_001,et_ocs_046_2021,pages([20])).
et_specification(et_ocs046_2021_spec_002,customer_hcl_notes_domino_collaboration_platform,manufacturer,hcl,general).
et_provenance(et_ocs046_2021_spec_002,et_ocs_046_2021,paragraphs([17])).
et_provenance_page(et_ocs046_2021_spec_002,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_003,hcl_notes_domino_complete_collaboration,licensed_quantity,quantity(5000,licenses,contracted_scope),general).
et_provenance(et_ocs046_2021_spec_003,et_ocs_046_2021,paragraphs([5,72])).
et_provenance_page(et_ocs046_2021_spec_003,et_ocs_046_2021,pages([20,26])).
et_specification(et_ocs046_2021_spec_004,hcl_notes_domino_complete_collaboration,part_number,'E0NXRLL',general).
et_provenance(et_ocs046_2021_spec_004,et_ocs_046_2021,paragraphs([5,72])).
et_provenance_page(et_ocs046_2021_spec_004,et_ocs_046_2021,pages([20,26])).
et_specification(et_ocs046_2021_spec_005,hcl_domino_utility_processor,licensed_quantity,quantity(1400,licenses,contracted_scope),general).
et_provenance(et_ocs046_2021_spec_005,et_ocs_046_2021,paragraphs([5,73])).
et_provenance_page(et_ocs046_2021_spec_005,et_ocs_046_2021,pages([20,26])).
et_specification(et_ocs046_2021_spec_006,hcl_domino_utility_processor,part_number,'E0225LL',general).
et_provenance(et_ocs046_2021_spec_006,et_ocs_046_2021,paragraphs([5,73])).
et_provenance_page(et_ocs046_2021_spec_006,et_ocs_046_2021,pages([20,26])).
et_specification(et_ocs046_2021_spec_007,hcl_support_entitlement,manufacturer_portal_access_method,unique_customer_identifier,general).
et_provenance(et_ocs046_2021_spec_007,et_ocs_046_2021,paragraphs([16])).
et_provenance_page(et_ocs046_2021_spec_007,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_008,hcl_support_entitlement,manufacturer_portal_update_actor,hcl,general).
et_provenance(et_ocs046_2021_spec_008,et_ocs_046_2021,paragraphs([17])).
et_provenance_page(et_ocs046_2021_spec_008,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_009,support_service,start_date,contract_signature_date,general).
et_provenance(et_ocs046_2021_spec_009,et_ocs_046_2021,paragraphs([19])).
et_provenance_page(et_ocs046_2021_spec_009,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_010,technical_support,execution_mode,remote,general).
et_provenance(et_ocs046_2021_spec_010,et_ocs_046_2021,paragraphs([32])).
et_provenance_page(et_ocs046_2021_spec_010,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_011,technical_support,customer_supervision,bndes_technical_team,general).
et_provenance(et_ocs046_2021_spec_011,et_ocs_046_2021,paragraphs([32])).
et_provenance_page(et_ocs046_2021_spec_011,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_012,technical_support_channels,availability,availability(24,7),general).
et_provenance(et_ocs046_2021_spec_012,et_ocs_046_2021,paragraphs([22])).
et_provenance_page(et_ocs046_2021_spec_012,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_013,technical_support_channels,telephone,toll_free_0800,general).
et_provenance(et_ocs046_2021_spec_013,et_ocs_046_2021,paragraphs([22])).
et_provenance_page(et_ocs046_2021_spec_013,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_014,technical_support_channels,portuguese_language_hours,business_hours,general).
et_provenance(et_ocs046_2021_spec_014,et_ocs_046_2021,paragraphs([23])).
et_provenance_page(et_ocs046_2021_spec_014,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_015,support_sla,business_hours,schedule(monday_to_friday,9,18,excluding_holidays),general).
et_provenance(et_ocs046_2021_spec_015,et_ocs_046_2021,paragraphs([28])).
et_provenance_page(et_ocs046_2021_spec_015,et_ocs_046_2021,pages([22])).
et_specification(et_ocs046_2021_spec_016,support_sla,measurement,time_to_start_service_not_resolution,general).
et_provenance(et_ocs046_2021_spec_016,et_ocs_046_2021,paragraphs([24,25])).
et_provenance_page(et_ocs046_2021_spec_016,et_ocs_046_2021,pages([21])).
et_specification(et_ocs046_2021_spec_017,support_sla,excluded_time,scheduled_outages_agreed_at_least_24_hours_in_advance,general).
et_provenance(et_ocs046_2021_spec_017,et_ocs_046_2021,paragraphs([29])).
et_provenance_page(et_ocs046_2021_spec_017,et_ocs_046_2021,pages([22])).
et_specification(et_ocs046_2021_spec_018,support_sla,excluded_time,customer_approved_periods_due_to_bndes_maintenance,general).
et_provenance(et_ocs046_2021_spec_018,et_ocs_046_2021,paragraphs([29])).
et_provenance_page(et_ocs046_2021_spec_018,et_ocs_046_2021,pages([22])).
et_specification(et_ocs046_2021_spec_019,contract,subcontracting,prohibited_any_part,general).
et_provenance(et_ocs046_2021_spec_019,et_ocs_046_2021,paragraphs([40])).
et_provenance_page(et_ocs046_2021_spec_019,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_020,contract,duration,quantity(12,months,initial_duration),general).
et_provenance(et_ocs046_2021_spec_020,et_ocs_046_2021,paragraphs([42])).
et_provenance_page(et_ocs046_2021_spec_020,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_021,contract,maximum_duration,quantity(60,months,including_extensions),general).
et_provenance(et_ocs046_2021_spec_021,et_ocs_046_2021,paragraphs([42])).
et_provenance_page(et_ocs046_2021_spec_021,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_022,contract,rebalancing,revision_or_readjustment,general).
et_provenance(et_ocs046_2021_spec_022,et_ocs_046_2021,paragraphs([45])).
et_provenance_page(et_ocs046_2021_spec_022,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_023,contract,annual_readjustment,after_12_months_from_proposal,general).
et_provenance(et_ocs046_2021_spec_023,et_ocs_046_2021,paragraphs([46,47])).
et_provenance_page(et_ocs046_2021_spec_023,et_ocs_046_2021,pages([23,24])).
et_specification(et_ocs046_2021_spec_024,contract,readjustment_limit,icti_or_successor_index,general).
et_provenance(et_ocs046_2021_spec_024,et_ocs_046_2021,paragraphs([48])).
et_provenance_page(et_ocs046_2021_spec_024,et_ocs_046_2021,pages([24])).
et_specification(et_ocs046_2021_spec_025,contractual_guarantee,amount,percentage(5,global_contract_value),general).
et_provenance(et_ocs046_2021_spec_025,et_ocs_046_2021,paragraphs([50])).
et_provenance_page(et_ocs046_2021_spec_025,et_ocs_046_2021,pages([24])).
et_specification(et_ocs046_2021_spec_026,support_service_payment,frequency,monthly,general).
et_provenance(et_ocs046_2021_spec_026,et_ocs_046_2021,paragraphs([34])).
et_provenance_page(et_ocs046_2021_spec_026,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_027,support_service_payment,first_last_month,pro_rata_service_time,general).
et_provenance(et_ocs046_2021_spec_027,et_ocs_046_2021,paragraphs([38])).
et_provenance_page(et_ocs046_2021_spec_027,et_ocs_046_2021,pages([23])).
et_specification(et_ocs046_2021_spec_028,support_service_payment,deduction_calculation,per_excess_hour_proportional_fraction_per_ticket,general).
et_provenance(et_ocs046_2021_spec_028,et_ocs_046_2021,paragraphs([53,54,55,56])).
et_provenance_page(et_ocs046_2021_spec_028,et_ocs_046_2021,pages([24])).
et_specification(et_ocs046_2021_spec_029,support_service_payment,deduction_period,following_month_except_last_month,general).
et_provenance(et_ocs046_2021_spec_029,et_ocs_046_2021,paragraphs([57])).
et_provenance_page(et_ocs046_2021_spec_029,et_ocs_046_2021,pages([24])).
et_specification(et_ocs046_2021_spec_030,support_service_payment,deduction_limit,percentage(30,monthly_invoice),general).
et_provenance(et_ocs046_2021_spec_030,et_ocs_046_2021,paragraphs([58])).
et_provenance_page(et_ocs046_2021_spec_030,et_ocs_046_2021,pages([25])).
et_specification(et_ocs046_2021_spec_031,contractual_penalties,cumulative_fines_limit,percentage(30,global_contract_value),general).
et_provenance(et_ocs046_2021_spec_031,et_ocs_046_2021,paragraphs([68])).
et_provenance_page(et_ocs046_2021_spec_031,et_ocs_046_2021,pages([25])).
et_specification(et_ocs046_2021_spec_032,contractual_penalties,termination_not_precluded,true,general).
et_provenance(et_ocs046_2021_spec_032,et_ocs_046_2021,paragraphs([69])).
et_provenance_page(et_ocs046_2021_spec_032,et_ocs_046_2021,pages([25])).
et_specification(et_ocs046_2021_spec_033,procurement_estimate,hcl_notes_domino_complete_collaboration,currency(brl,1160050,estimated_maximum),general).
et_provenance(et_ocs046_2021_spec_033,et_ocs_046_2021,paragraphs([71,72])).
et_provenance_page(et_ocs046_2021_spec_033,et_ocs_046_2021,pages([26])).
et_specification(et_ocs046_2021_spec_034,procurement_estimate,hcl_domino_utility_processor,currency(brl,250726,estimated_maximum),general).
et_provenance(et_ocs046_2021_spec_034,et_ocs_046_2021,paragraphs([71,73])).
et_provenance_page(et_ocs046_2021_spec_034,et_ocs_046_2021,pages([26])).
et_specification(et_ocs046_2021_spec_035,procurement_estimate,global,currency(brl,1410776,estimated_maximum),general).
et_provenance(et_ocs046_2021_spec_035,et_ocs_046_2021,paragraphs([71])).
et_provenance_page(et_ocs046_2021_spec_035,et_ocs_046_2021,pages([26])).
et_specification(et_ocs046_2021_spec_036,tender,manufacturer_authorization_declaration,required_from_bidders,general).
et_provenance(et_ocs046_2021_spec_036,et_ocs_046_2021,paragraphs([75])).
et_provenance_page(et_ocs046_2021_spec_036,et_ocs_046_2021,pages([26])).
et_specification(et_ocs046_2021_spec_037,tender,price_proposal_format,tables_in_annex_to_specification,general).
et_provenance(et_ocs046_2021_spec_037,et_ocs_046_2021,paragraphs([76])).
et_provenance_page(et_ocs046_2021_spec_037,et_ocs_046_2021,pages([26])).
et_ticket_sla(et_ocs046_2021_sla_1,contrato_ocs_046_2021,critico,quantity(2,calendar_hours,maximum_response_time),'Serviço de produção paralisado sem alternativa; risco significativo de perda/corrupção de dados críticos; queda substancial de serviço; ou interrupção severa de negócio.').
et_provenance(et_ocs046_2021_sla_1,et_ocs_046_2021,paragraphs([25,26,27])).
et_provenance_page(et_ocs046_2021_sla_1,et_ocs_046_2021,pages([21,22])).
et_specification(et_ocs046_2021_discount_1,support_service_payment,sla_excess_hour_discount,discount(critico,basis_points(500),monthly_service_value),general).
et_provenance(et_ocs046_2021_discount_1,et_ocs_046_2021,paragraphs([52,53,55])).
et_provenance_page(et_ocs046_2021_discount_1,et_ocs_046_2021,pages([24])).
et_ticket_sla(et_ocs046_2021_sla_2,contrato_ocs_046_2021,significativo,quantity(2,working_hours,maximum_response_time),'Funcionalidade importante severamente prejudicada, com alternativa; operações não totalmente interrompidas, mas desempenho prejudicado.').
et_provenance(et_ocs046_2021_sla_2,et_ocs_046_2021,paragraphs([25,26,27])).
et_provenance_page(et_ocs046_2021_sla_2,et_ocs_046_2021,pages([21,22])).
et_specification(et_ocs046_2021_discount_2,support_service_payment,sla_excess_hour_discount,discount(significativo,basis_points(170),monthly_service_value),general).
et_provenance(et_ocs046_2021_discount_2,et_ocs_046_2021,paragraphs([52,53,55])).
et_provenance_page(et_ocs046_2021_discount_2,et_ocs_046_2021,pages([24])).
et_ticket_sla(et_ocs046_2021_sla_3,contrato_ocs_046_2021,algum,quantity(4,working_hours,maximum_response_time),'Perda parcial de funcionalidades não críticas, software ainda utilizável.').
et_provenance(et_ocs046_2021_sla_3,et_ocs_046_2021,paragraphs([25,26,27])).
et_provenance_page(et_ocs046_2021_sla_3,et_ocs_046_2021,pages([21,22])).
et_specification(et_ocs046_2021_discount_3,support_service_payment,sla_excess_hour_discount,discount(algum,basis_points(80),monthly_service_value),general).
et_provenance(et_ocs046_2021_discount_3,et_ocs_046_2021,paragraphs([52,53,55])).
et_provenance_page(et_ocs046_2021_discount_3,et_ocs_046_2021,pages([24])).
et_ticket_sla(et_ocs046_2021_sla_4,contrato_ocs_046_2021,minimo,quantity(1,working_days,maximum_response_time),'Informação, melhoria ou esclarecimento sem impacto na operação.').
et_provenance(et_ocs046_2021_sla_4,et_ocs_046_2021,paragraphs([25,26,27])).
et_provenance_page(et_ocs046_2021_sla_4,et_ocs_046_2021,pages([21,22])).
et_specification(et_ocs046_2021_discount_4,support_service_payment,sla_excess_hour_discount,discount(minimo,basis_points(20),monthly_service_value),general).
et_provenance(et_ocs046_2021_discount_4,et_ocs_046_2021,paragraphs([52,53,55])).
et_provenance_page(et_ocs046_2021_discount_4,et_ocs_046_2021,pages([24])).
et_source_paragraph(et_ocs_046_2021,1,'CONTRATO OCS Nº 046/2021 - BNDES\n                                           ANEXO I – TERMO DE REFERÊNCIA').
et_source_location(et_ocs_046_2021,1,pdf_page(20)).
et_source_item(et_ocs_046_2021,1,'continuation').
et_source_paragraph(et_ocs_046_2021,2,'1. Objeto').
et_source_location(et_ocs_046_2021,2,pdf_page(20)).
et_source_item(et_ocs_046_2021,2,'1').
et_source_paragraph(et_ocs_046_2021,3,'1.1.                 A presente licitação tem por objeto a prestação do serviço de atualização de\n            software e suporte técnico para o aplicativo HCL Notes e HCL Domino, utilizado nos\n            servidores e clientes da plataforma de colaboração do BNDES, conforme as\n            especificações adiante descritas.').
et_source_location(et_ocs_046_2021,3,pdf_page(20)).
et_source_item(et_ocs_046_2021,3,'1.1').
et_source_paragraph(et_ocs_046_2021,4,'1.2.                      O processo licitatório em questão abrangerá:').
et_source_location(et_ocs_046_2021,4,pdf_page(20)).
et_source_item(et_ocs_046_2021,4,'1.2').
et_source_paragraph(et_ocs_046_2021,5,'1.2.1. Contratação do serviço de atualização de software e suporte técnico\n                   considerando os seguintes Part Numbers e quantidades:\n\n       1.          Part Number                          2.          Descrição / Produto                  Quantidad\n                                                                                                           e\n            4.          E0NXRLL             HCL NOTES DOMINO COMPLETE COLLABORATION AU ANNUAL      5.      5000\n                                            SW S&S RNWL\n            6.          E0225LL             HCL DOMINO UTILITY PROCESSOR VU ANNUAL SW S&S          7.       1400\n                                            RNWL').
et_source_location(et_ocs_046_2021,5,pdf_page(20)).
et_source_item(et_ocs_046_2021,5,'1.2.1').
et_source_paragraph(et_ocs_046_2021,6,'2. O serviço de atualização de software e suporte técnico da plataforma de colaboração\n       HCL Domino e HCL Notes deverá contemplar, no mínimo, as funções abaixo\n       relacionadas ou aquelas que venham a substituí-las:').
et_source_location(et_ocs_046_2021,6,pdf_page(20)).
et_source_item(et_ocs_046_2021,6,'2').
et_source_paragraph(et_ocs_046_2021,7,'2.1. Acesso aos servidores para todos os tipos de software cliente (incluindo\n                  clientes desktop, web e clientes móveis) utilizados para acessar as funções de\n                  colaboração e mensageria do HCL Domino;').
et_source_location(et_ocs_046_2021,7,pdf_page(20)).
et_source_item(et_ocs_046_2021,7,'2.1').
et_source_paragraph(et_ocs_046_2021,8,'2.2. Acesso de usuário ao HCL Notes, HCL iNotes, HCL Notes Traveler e HCL\n                  Domino Designer;').
et_source_location(et_ocs_046_2021,8,pdf_page(20)).
et_source_item(et_ocs_046_2021,8,'2.2').
et_source_paragraph(et_ocs_046_2021,9,'2.3. Acesso de usuário para o HCL Sametime, HCL Connections Files and Profiles\n                  e clientes HCL Mobile Connect.').
et_source_location(et_ocs_046_2021,9,pdf_page(20)).
et_source_item(et_ocs_046_2021,9,'2.3').
et_source_paragraph(et_ocs_046_2021,10,'2.4. Suporte completo a recursos de mensageria, calendário e agendamento,\n                  banco de dados de discussão e recursos de banco de dados de referência;').
et_source_location(et_ocs_046_2021,10,pdf_page(20)).
et_source_item(et_ocs_046_2021,10,'2.4').
et_source_paragraph(et_ocs_046_2021,11,'2.5. Particionamento do HCL Domino;').
et_source_location(et_ocs_046_2021,11,pdf_page(20)).
et_source_item(et_ocs_046_2021,11,'2.5').
et_source_paragraph(et_ocs_046_2021,12,'2.6. Suporte as aplicações existentes desenvolvidas em Lotuscript;').
et_source_location(et_ocs_046_2021,12,pdf_page(20)).
et_source_item(et_ocs_046_2021,12,'2.6').
et_source_paragraph(et_ocs_046_2021,13,'2.7. Suporte à clusterização do HCL Domino.').
et_source_location(et_ocs_046_2021,13,pdf_page(20)).
et_source_item(et_ocs_046_2021,13,'2.7').
et_source_paragraph(et_ocs_046_2021,14,'2.8. Acesso a servidor de aplicação, incluindo acesso a aplicações que não são\n                  de correio eletrônico, através de um navegador da Web, sem necessitar de\n                  licenças adicionais de cliente, mesmo que a aplicação requeira autenticação.').
et_source_location(et_ocs_046_2021,14,pdf_page(20)).
et_source_item(et_ocs_046_2021,14,'2.8').
et_source_paragraph(et_ocs_046_2021,15,'3. Providências preliminares ao início da prestação dos serviços pela Contratada').
et_source_location(et_ocs_046_2021,15,pdf_page(21)).
et_source_item(et_ocs_046_2021,15,'3').
et_source_paragraph(et_ocs_046_2021,16,'3.1.              A HCL implementa um procedimento que permite que os documentos de\n        licenciamento e suporte de seus produtos, denominados Certificado de Prova de\n        Titularidade ou Proof of Entitlement Certificates em inglês possam ser obtidos\n        diretamente do portal disponibilizado pela HCL, através de uma identificação única\n        do cliente, que lhe é fornecida no momento em que este adquire um software\n        qualquer da HCL diretamente ou através de um de seus fornecedores.').
et_source_location(et_ocs_046_2021,16,pdf_page(21)).
et_source_item(et_ocs_046_2021,16,'3.1').
et_source_paragraph(et_ocs_046_2021,17,'3.2.             Uma vez efetivada a contratação do serviço de suporte, e após ciência\n        desse fato pela HCL através da Contratada, as informações referentes ao suporte\n        contratado pelo BNDES serão atualizadas pela HCL no portal supracitado, já que\n        esta é a fabricante dos softwares cujo suporte constitui objeto da presente\n        contratação.').
et_source_location(et_ocs_046_2021,17,pdf_page(21)).
et_source_item(et_ocs_046_2021,17,'3.2').
et_source_paragraph(et_ocs_046_2021,18,'3.3.             A Contratada terá que providenciar junto ao fabricante HCL, em até 10 dias\n        corridos contados a partir da data de assinatura do contrato, a atualização dos\n        serviços associados ao BNDES no site supracitado e a emissão do Certificado de\n        Prova de Titularidade do suporte associado às licenças do BNDES, para ser\n        arquivado junto ao contrato de forma a preservar o investimento e garantir que as\n        condições contratadas permaneçam inalteradas durante a vigência do contrato,\n        mesmo que haja uma alteração unilateral no site do fabricante.').
et_source_location(et_ocs_046_2021,18,pdf_page(21)).
et_source_item(et_ocs_046_2021,18,'3.3').
et_source_paragraph(et_ocs_046_2021,19,'3.3.1.       A vigência do serviço de atualização de software e suporte técnico\n                      contratado terá início na data de assinatura do contrato.').
et_source_location(et_ocs_046_2021,19,pdf_page(21)).
et_source_item(et_ocs_046_2021,19,'3.3.1').
et_source_paragraph(et_ocs_046_2021,20,'3.3.2.       Os documentos supracitados deverão ser enviados ao endereço de correio\n                      eletrônico do gestor do contrato até o prazo informado no item 3.3.').
et_source_location(et_ocs_046_2021,20,pdf_page(21)).
et_source_item(et_ocs_046_2021,20,'3.3.2').
et_source_paragraph(et_ocs_046_2021,21,'4. Descrição do serviço de atualização de software e suporte técnico e\n       considerações sobre o Acordo de Níveis de Serviço.').
et_source_location(et_ocs_046_2021,21,pdf_page(21)).
et_source_item(et_ocs_046_2021,21,'4').
et_source_paragraph(et_ocs_046_2021,22,'4.1.              A Contratada deverá prestar serviços de atendimento telefônico, que\n        possibilitem a realização de chamadas gratuitas para sua central (serviço de\n        chamada franqueada 0800), para abertura e acompanhamento dos chamados\n        técnicos, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de\n        semana.').
et_source_location(et_ocs_046_2021,22,pdf_page(21)).
et_source_item(et_ocs_046_2021,22,'4.1').
et_source_paragraph(et_ocs_046_2021,23,'4.1.1.       O atendimento deverá ser prestado em língua portuguesa em horário\n                      comercial, entendido como o período compreendido entre segunda e sexta-\n                      feira, no horário das 09h às 18h.').
et_source_location(et_ocs_046_2021,23,pdf_page(21)).
et_source_item(et_ocs_046_2021,23,'4.1.1').
et_source_paragraph(et_ocs_046_2021,24,'4.2.             Compreende-se que o Acordo de Nível de Serviço é parte integrante do\n        contrato de prestação de serviços e estabelece entre as partes o tempo máximo em\n        que a Contratada deverá iniciar o atendimento do incidente e informar um número de\n        atendimento.').
et_source_location(et_ocs_046_2021,24,pdf_page(21)).
et_source_item(et_ocs_046_2021,24,'4.2').
et_source_paragraph(et_ocs_046_2021,25,'4.3.              Os chamados abertos serão classificados pelos técnicos do BNDES no ato\n        da abertura e terão as severidades, impactos no ambiente operacional e tempo para\n        início do atendimento por parte da Contratada de acordo com a seguinte tabela:\n\n\n                                                                                    Tempo para início do\n                           Severidade              Impacto no ambiente\n                                                                                       atendimento').
et_source_location(et_ocs_046_2021,25,pdf_page(21)).
et_source_item(et_ocs_046_2021,25,'4.3').
et_source_paragraph(et_ocs_046_2021,26,'1                           Crítico               até 2 horas corridas\n\n                                  2                       Significativo              até 2 horas úteis\n\n                                  3                            Algum                 até 4 horas úteis\n\n                                  4                           Mínimo                   até 1 dia útil').
et_source_location(et_ocs_046_2021,26,pdf_page(22)).
et_source_item(et_ocs_046_2021,26,'continuation').
et_source_paragraph(et_ocs_046_2021,27,'4.4.            Os critérios utilizados pela equipe do BNDES para a classificação dos\n        chamados são apresentados na tabela abaixo. A equipe do BNDES poderá, a\n        qualquer momento, alterar a severidade de determinado chamado, vale ressaltar que\n        a Contratada não poderá questionar a classificação realizada pelo BNDES, devendo\n        observar os tempos para início do atendimento anteriormente elencados.\n\n Impacto no                                                        Descrição do impacto\n  ambiente\n\n                    Um serviço de produção está paralisado e não há uma solução alternativa disponível.\n                    Os dados críticos estão com um risco significativo de serem perdidos ou corrompidos;\n    Crítico\n                    houve uma queda substancial nos níveis de serviço; ou as operações de negócio\n                    sofreram uma interrupção severa.\n\n                    Uma funcionalidade importante é severamente prejudicada, mas há uma solução\n Significativo      alternativa disponível. As operações não são interrompidas completamente, mas o\n                    seu desempenho é prejudicado.\n\n                    Envolve a perda parcial das funcionalidades não críticas do software, que ainda\n    Algum\n                    permite a sua utilização.\n\n                    Envolve requisição de informações, melhorias ou esclarecimentos relativos ao\n   Mínimo\n                    software, sem impacto na sua operação.').
et_source_location(et_ocs_046_2021,27,pdf_page(22)).
et_source_item(et_ocs_046_2021,27,'4.4').
et_source_paragraph(et_ocs_046_2021,28,'4.5.           São consideradas horas úteis, as horas compreendidas entre 9h e 18h, de\n        segunda-feira a sexta-feira, exceto feriados.').
et_source_location(et_ocs_046_2021,28,pdf_page(22)).
et_source_item(et_ocs_046_2021,28,'4.5').
et_source_paragraph(et_ocs_046_2021,29,'4.6.             Não serão considerados os tempos das paradas programadas, isto é,\n        paradas previamente acordadas com o BNDES com antecedência mínima de 24\n        horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de\n        interrupções ou degradações no funcionamento dos equipamentos oriundas de\n        manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_source_location(et_ocs_046_2021,29,pdf_page(22)).
et_source_item(et_ocs_046_2021,29,'4.6').
et_source_paragraph(et_ocs_046_2021,30,'4.7.             Na hipótese de descumprimento dos prazos de resposta, definidos no item\n        4.3, a Contratada estará sujeita aos ajustes de pagamento descritos no item11.').
et_source_location(et_ocs_046_2021,30,pdf_page(22)).
et_source_item(et_ocs_046_2021,30,'4.7').
et_source_paragraph(et_ocs_046_2021,31,'5. Local de Execução do Objeto').
et_source_location(et_ocs_046_2021,31,pdf_page(22)).
et_source_item(et_ocs_046_2021,31,'5').
et_source_paragraph(et_ocs_046_2021,32,'5.1.            Os serviços de atualização de software e suporte técnico para os aplicativos\n        HCL Domino e HCL Notes serão prestados pela Contratada de forma remota. O\n        atendimento deverá ser acompanhado pela equipe técnica do BNDES.').
et_source_location(et_ocs_046_2021,32,pdf_page(23)).
et_source_item(et_ocs_046_2021,32,'5.1').
et_source_paragraph(et_ocs_046_2021,33,'6. Condições de pagamento').
et_source_location(et_ocs_046_2021,33,pdf_page(23)).
et_source_item(et_ocs_046_2021,33,'6').
et_source_paragraph(et_ocs_046_2021,34,'6.1.             O pagamento referente ao serviço de atualização de software e suporte\n        técnico será efetuado mensalmente, mediante o ateste do gestor do Contrato.').
et_source_location(et_ocs_046_2021,34,pdf_page(23)).
et_source_item(et_ocs_046_2021,34,'6.1').
et_source_paragraph(et_ocs_046_2021,35,'6.2.             Os pagamentos a serem efetuados em favor do Contratado estarão sujeitos,\n        no que couber, às retenções de tributos, nos termos da legislação tributária e com\n        base nas informações prestadas pelo Contratado.').
et_source_location(et_ocs_046_2021,35,pdf_page(23)).
et_source_item(et_ocs_046_2021,35,'6.2').
et_source_paragraph(et_ocs_046_2021,36,'6.3.             Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá\n        descontar, do montante expresso no documento fiscal ou equivalente legal, os\n        valores referentes a multas, indenizações apuradas em processo administrativo, bem\n        como qualquer obrigação que decorra do descumprimento da legislação pelo\n        Contratado').
et_source_location(et_ocs_046_2021,36,pdf_page(23)).
et_source_item(et_ocs_046_2021,36,'6.3').
et_source_paragraph(et_ocs_046_2021,37,'6.4.             O início dos pagamentos mensais, segundo os valores e as condições\n        definidas no Contrato, dar-se-á a partir do mês seguinte da assinatura do Contrato.').
et_source_location(et_ocs_046_2021,37,pdf_page(23)).
et_source_item(et_ocs_046_2021,37,'6.4').
et_source_paragraph(et_ocs_046_2021,38,'6.5.             A data base para o pagamento das faturas mensais será definida pelo\n        BNDES, cobrando-se, no primeiro e no último mês, o valor proporcional ao tempo de\n        serviço efetivamente prestado.').
et_source_location(et_ocs_046_2021,38,pdf_page(23)).
et_source_item(et_ocs_046_2021,38,'6.5').
et_source_paragraph(et_ocs_046_2021,39,'7. Consorcio e Subcontratação').
et_source_location(et_ocs_046_2021,39,pdf_page(23)).
et_source_item(et_ocs_046_2021,39,'7').
et_source_paragraph(et_ocs_046_2021,40,'7.1.              Serão vedadas a subcontratação de parcela do objeto e a participação de\n        licitantes organizados sob a forma de Consórcio, considerando o escopo da\n        contratação e a realidade do respectivo mercado fornecedor.').
et_source_location(et_ocs_046_2021,40,pdf_page(23)).
et_source_item(et_ocs_046_2021,40,'7.1').
et_source_paragraph(et_ocs_046_2021,41,'8. Prazo de vigência do Contrato decorrente').
et_source_location(et_ocs_046_2021,41,pdf_page(23)).
et_source_item(et_ocs_046_2021,41,'8').
et_source_paragraph(et_ocs_046_2021,42,'8.1.              A vigência do Contrato será de 12 (doze) meses e será permitida a\n        prorrogação da vigência até o prazo máximo de 60 (sessenta) meses, contado a\n        partir da assinatura do contrato.').
et_source_location(et_ocs_046_2021,42,pdf_page(23)).
et_source_item(et_ocs_046_2021,42,'8.1').
et_source_paragraph(et_ocs_046_2021,43,'8.2.             Também deverá ser observado que até as datas de início da prestação dos\n        serviços, a atualização dos serviços associados ao BNDES deverá ser atualizada no\n        site da HCL e deverão ser emitidos os Certificados de Prova de Titularidade do\n        suporte associado às licenças do BNDES.').
et_source_location(et_ocs_046_2021,43,pdf_page(23)).
et_source_item(et_ocs_046_2021,43,'8.2').
et_source_paragraph(et_ocs_046_2021,44,'9. Equilíbrio Econômico Financeiro').
et_source_location(et_ocs_046_2021,44,pdf_page(23)).
et_source_item(et_ocs_046_2021,44,'9').
et_source_paragraph(et_ocs_046_2021,45,'9.1.            O equilíbrio econômico-financeiro do Contrato será mantido, conforme o\n        caso, pela revisão ou pelo reajuste observados os limites e condições constantes da\n        minuta de Contrato aprovada pelo BNDES.').
et_source_location(et_ocs_046_2021,45,pdf_page(23)).
et_source_item(et_ocs_046_2021,45,'9.1').
et_source_paragraph(et_ocs_046_2021,46,'9.2.             O contrato poderá ser reajustado anualmente, como forma de compensação\n        dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data').
et_source_location(et_ocs_046_2021,46,pdf_page(23)).
et_source_item(et_ocs_046_2021,46,'9.2').
et_source_paragraph(et_ocs_046_2021,47,'da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de\n        2001.').
et_source_location(et_ocs_046_2021,47,pdf_page(24)).
et_source_item(et_ocs_046_2021,47,'continuation').
et_source_paragraph(et_ocs_046_2021,48,'9.3.            O reajuste do preço contratado estará limitado ao Índice de Custos de\n        Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica\n        Aplicada - Ipea, ou outro índice que vier a substituí-lo.').
et_source_location(et_ocs_046_2021,48,pdf_page(24)).
et_source_item(et_ocs_046_2021,48,'9.3').
et_source_paragraph(et_ocs_046_2021,49,'10. Garantia contratual').
et_source_location(et_ocs_046_2021,49,pdf_page(24)).
et_source_item(et_ocs_046_2021,49,'10').
et_source_paragraph(et_ocs_046_2021,50,'10.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 dias\n             úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do\n             BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do\n             contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, §\n             1º da Lei nº 13.303/2016.').
et_source_location(et_ocs_046_2021,50,pdf_page(24)).
et_source_item(et_ocs_046_2021,50,'10.1').
et_source_paragraph(et_ocs_046_2021,51,'11. Ajustes de pagamento').
et_source_location(et_ocs_046_2021,51,pdf_page(24)).
et_source_item(et_ocs_046_2021,51,'11').
et_source_paragraph(et_ocs_046_2021,52,'11.1.             Na hipótese de a Contratada deixar de garantir os níveis de serviço mínimos\n        previstos no item 4.3, por problemas alheios ao BNDES, e se as justificativas\n        apresentadas forem consideradas insuficientes, a critério do Gestor do Contrato,\n        ficará sujeita à aplicação dos seguintes descontos na fatura mensal.\n\n                           Impacto no ambiente                               Percentual de\n                           referente ao nível de                           desconto por hora\n                              serviço violado                                 excedente\n                                   Crítico                                      5,00%\n                                Significativo                                   1,70%\n                                   Algum                                        0,80%\n                                  Mínimo                                        0,20%').
et_source_location(et_ocs_046_2021,52,pdf_page(24)).
et_source_item(et_ocs_046_2021,52,'11.1').
et_source_paragraph(et_ocs_046_2021,53,'11.2.           Os percentuais de desconto estipulados na tabela acima serão aplicados\n        por hora excedente aos prazos de atendimento estabelecidos no item 4.3, sobre a\n        parcela mensal do serviço.').
et_source_location(et_ocs_046_2021,53,pdf_page(24)).
et_source_item(et_ocs_046_2021,53,'11.2').
et_source_paragraph(et_ocs_046_2021,54,'11.2.1. Em caso de frações de hora, os descontos estabelecidos na tabela acima\n                serão calculados proporcionalmente.').
et_source_location(et_ocs_046_2021,54,pdf_page(24)).
et_source_item(et_ocs_046_2021,54,'11.2.1').
et_source_paragraph(et_ocs_046_2021,55,'11.2.2. O cálculo da hora excedente é em horas corridas para o nível Crítico e em\n                horas úteis para os níveis Significativo, Algum e Mínimo.').
et_source_location(et_ocs_046_2021,55,pdf_page(24)).
et_source_item(et_ocs_046_2021,55,'11.2.2').
et_source_paragraph(et_ocs_046_2021,56,'11.3.           Os tempos para início do atendimento e, consequentemente, seus\n        descontos serão aplicados de forma independente para cada um dos chamados,\n        ainda que ocorram em intervalos de tempo concomitantes;').
et_source_location(et_ocs_046_2021,56,pdf_page(24)).
et_source_item(et_ocs_046_2021,56,'11.3').
et_source_paragraph(et_ocs_046_2021,57,'11.4.           Os descontos serão efetuados na fatura mensal correspondente à\n        competência imediatamente posterior àquela da ocorrência de violação dos níveis, à\n        exceção da cobrança referente à violação ocorrida no último mês de vigência da\n        prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de\n        ocorrência.').
et_source_location(et_ocs_046_2021,57,pdf_page(24)).
et_source_item(et_ocs_046_2021,57,'11.4').
et_source_paragraph(et_ocs_046_2021,58,'11.5.            Os descontos efetuados na fatura mensal do serviço serão limitados a 30%\n        (trinta por cento) de seu valor. Na hipótese em que a soma dos ajustes de\n        pagamento exceda este limite, além da aplicação de tais ajustes, a Contratada\n        poderá incorrer na penalidade prevista no item 12.').
et_source_location(et_ocs_046_2021,58,pdf_page(25)).
et_source_item(et_ocs_046_2021,58,'11.5').
et_source_paragraph(et_ocs_046_2021,59,'12. Penalidades').
et_source_location(et_ocs_046_2021,59,pdf_page(25)).
et_source_item(et_ocs_046_2021,59,'12').
et_source_paragraph(et_ocs_046_2021,60,'12.1.           Em caso de descumprimento das exigências expressamente formuladas\n        pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem\n        motivo justificado, a Contratada ou licitante registrado ficará sujeito às seguintes\n        penalidades:').
et_source_location(et_ocs_046_2021,60,pdf_page(25)).
et_source_item(et_ocs_046_2021,60,'12.1').
et_source_paragraph(et_ocs_046_2021,61,'12.1.1.1. Advertência;').
et_source_location(et_ocs_046_2021,61,pdf_page(25)).
et_source_item(et_ocs_046_2021,61,'12.1.1.1').
et_source_paragraph(et_ocs_046_2021,62,'12.1.1.2. Multa de até 0,1% (um décimo por cento), por dia de atraso, em\n                             razão do descumprimento dos prazos previstos nos itens 3.3 e\n                             3.3.2, incidente sobre o valor global do Contrato e limitada a 10%\n                             (dez por cento) do valor global do Contrato;').
et_source_location(et_ocs_046_2021,62,pdf_page(25)).
et_source_item(et_ocs_046_2021,62,'12.1.1.2').
et_source_paragraph(et_ocs_046_2021,63,'12.1.1.3. Multa de até 10% (dez por cento), apurada de acordo com a\n                             gravidade da infração, incidente sobre o valor global do Contrato,\n                             em razão do descumprimento de outras obrigações contratuais não\n                             abrangidas pelo item 11.1;').
et_source_location(et_ocs_046_2021,63,pdf_page(25)).
et_source_item(et_ocs_046_2021,63,'12.1.1.3').
et_source_paragraph(et_ocs_046_2021,64,'12.1.1.4. Multa 0,1% por hora de atraso em razão do descumprimento do\n                             item 11.5, incidente sobre o valor global do Contrato e limitada a\n                             10% (dez por cento) do valor global do Contrato').
et_source_location(et_ocs_046_2021,64,pdf_page(25)).
et_source_item(et_ocs_046_2021,64,'12.1.1.4').
et_source_paragraph(et_ocs_046_2021,65,'12.1.1.5. Suspensão temporária de participação em licitação e impedimento\n                             de contratar com o BNDES, pelo prazo previsto na legislação,\n                             apurado em razão da natureza e da gravidade da infração\n                             cometida; e').
et_source_location(et_ocs_046_2021,65,pdf_page(25)).
et_source_item(et_ocs_046_2021,65,'12.1.1.5').
et_source_paragraph(et_ocs_046_2021,66,'12.2.            O valor da multa poderá ser descontado da Nota Fiscal ou de crédito\n        existente em favor do BNDES em relação à Contratada. Caso o valor da multa seja\n        superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_location(et_ocs_046_2021,66,pdf_page(25)).
et_source_item(et_ocs_046_2021,66,'12.2').
et_source_paragraph(et_ocs_046_2021,67,'12.3.           Em qualquer hipótese de aplicação de sanções será assegurado à\n        Contratada o contraditório e a ampla defesa.').
et_source_location(et_ocs_046_2021,67,pdf_page(25)).
et_source_item(et_ocs_046_2021,67,'12.3').
et_source_paragraph(et_ocs_046_2021,68,'12.4.            O somatório das penalidades aplicadas em razão dos itens 12.1.1.2,\n        12.1.1.3 e 12.1.1.4 estará limitado a 30% (trinta por cento) do valor global do\n        Contrato.').
et_source_location(et_ocs_046_2021,68,pdf_page(25)).
et_source_item(et_ocs_046_2021,68,'12.4').
et_source_paragraph(et_ocs_046_2021,69,'12.5.           A aplicação das sanções previstas não impede a rescisão do contrato, nas\n        hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_location(et_ocs_046_2021,69,pdf_page(25)).
et_source_item(et_ocs_046_2021,69,'12.5').
et_source_paragraph(et_ocs_046_2021,70,'13. Valor estimado da contratação').
et_source_location(et_ocs_046_2021,70,pdf_page(25)).
et_source_item(et_ocs_046_2021,70,'13').
et_source_paragraph(et_ocs_046_2021,71,'13.1.           Após pesquisa de mercado realizada pela Unidade Demandante, foram\n             apurados os seguintes valores médios:\n\n                                                                                                               Valor total\n                                                                                                                máximo\n                                                                                          Período de\n                                                                                                            estimado para o\n                                                          Quantidade                     prestação do\n              Item (Part Number)                                                                               período de\n                                                                                            serviço\n                                                                                                             prestação do\n                                                                                                                serviço\n\n           1 - HCL NOTES DOMINO COMPLETE\n          COLLABORATION AU ANNUAL SW S&S                        5.000\n                                                                                          12 meses           1.160.050,00\n                    RNWL (E0NXRLL)                            licenças\n        2 - HCL DOMINO UTILITY PROCESSOR\n        VU ANNUAL SW S&S RNWL (E0225LL)                         1.400\n                                                                                          12 meses            250.726,00\n                                                              licenças\n\n\nValor global estimado                                                                        1.410.776,00').
et_source_location(et_ocs_046_2021,71,pdf_page(26)).
et_source_item(et_ocs_046_2021,71,'13.1').
et_source_paragraph(et_ocs_046_2021,72,'13.2.          Dessa forma, conclui-se que o valor máximo estimado para a contratação do\n           serviço é de até R$ 1.160.050,00 (um milhão, cento e sessenta mil e cinquenta reais)\n           referente a 5.000 (cinco mil) licenças HCL NOTES DOMINO COMPLETE\n           COLLABORATION (Part Number E0NXRLL); e').
et_source_location(et_ocs_046_2021,72,pdf_page(26)).
et_source_item(et_ocs_046_2021,72,'13.2').
et_source_paragraph(et_ocs_046_2021,73,'13.3.          Até R$ 250.726,00 (duzentos e cinquenta mil, setecentos e vinte e seis\n           reais) referente a 1.400 (mil e quatrocentas) licenças HCL DOMINO UTILITY\n           PROCESSOR VU (Part Number E0225LL).').
et_source_location(et_ocs_046_2021,73,pdf_page(26)).
et_source_item(et_ocs_046_2021,73,'13.3').
et_source_paragraph(et_ocs_046_2021,74,'14. Aceitação da proposta de preço').
et_source_location(et_ocs_046_2021,74,pdf_page(26)).
et_source_item(et_ocs_046_2021,74,'14').
et_source_paragraph(et_ocs_046_2021,75,'14.1.            Os Licitantes deverão apresentar declaração própria de que está autorizada\n             pela fabricante a oferecer o serviço de atualização de software e suporte técnico para\n             os aplicativos HCL Domino e HCL Notes.').
et_source_location(et_ocs_046_2021,75,pdf_page(26)).
et_source_item(et_ocs_046_2021,75,'14.1').
et_source_paragraph(et_ocs_046_2021,76,'14.2.           As propostas de preços devem ser apresentadas na forma das tabelas\n             disponíveis no Anexo I a esta Especificação').
et_source_location(et_ocs_046_2021,76,pdf_page(26)).
et_source_item(et_ocs_046_2021,76,'14.2').
% ===== END ET ENRICHMENT =====
