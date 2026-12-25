% KOA Decision Model DM2 — Ontological Unpacking guided by COVeR (version 3, 2026-12-05)
% Decision Domain: cybersecurity criticality of BNDES contracts.
% Self-contained Prolog; no external ontology or FKM required.
% 1. DM1 preserved in full, including approved human review HR-001, revision 3.
% 2. Source provenance and transformation identification.
% 3. Domain concepts and ontological mappings.
% 4. Decomposed decision conditions, question frames, 20 canonical criticality criteria and service catalogue.
% 5. Selected COVeR vocabulary and source-exact schema axioms.
% 6. Risk schema mechanisms derived from those source axioms.
% 7. Queries and traceability interface.
% No Semantic Bridging is performed; no contract facts, new grading rules,
% default outcomes, or aggregation of criticality are introduced.
% Mappings are interpretative schema-level proposals, not COVeR axioms.
% Load with SWI-Prolog: ?- ['KOA_ontological_unpacking_v3.pl'].
:- encoding(utf8).
:- discontiguous category/1.
:- discontiguous category_label/2.
:- discontiguous category_level/5.
:- discontiguous category_type/2.
:- discontiguous concept/1.
:- discontiguous concept_alias/2.
:- discontiguous concept_definition/2.
:- discontiguous concept_label/2.
:- discontiguous cover_property_domain/2.
:- discontiguous cover_property_range/2.
:- discontiguous decision_rule/2.
:- discontiguous decision_rule_clause/4.
:- discontiguous domain_concept/2.
:- discontiguous domain_risk_pattern/2.
:- discontiguous entity/1.
:- discontiguous entity_label/2.
:- discontiguous entity_type/2.
:- discontiguous evidence/3.
:- discontiguous frame_intent/2.
:- discontiguous frame_question/2.
:- discontiguous frame_target/2.
:- discontiguous ontological_mapping/3.
:- discontiguous ou_definition_mechanism/2.
:- discontiguous ou_criterion_unit/3.
:- discontiguous ou_criterion_perspective/3.
:- discontiguous ou_matrix_unit/2.
:- discontiguous ou_origin/3.
:- discontiguous ou_pattern_perspective/2.
:- discontiguous ou_perspective/2.
:- discontiguous ou_rationale/2.
:- discontiguous ou_unit/4.
:- discontiguous ou_unmapped/2.
:- discontiguous question_frame/1.
:- discontiguous risk_schema_mechanism/3.
:- discontiguous security_dimension/1.

% ====================== 1. DM1 + HR-001 (literal) ======================
% KOA Semantic Requirements (generated) - 2026-11-15T15:46:55.863034Z
% source_id: KOA_user_information_needs_gseg.txt

concept(c_76f266b3ec2e).
concept_label(c_76f266b3ec2e, "Risco Operacional").
concept_definition(c_76f266b3ec2e, "possibilidade de perdas decorrentes de falhas, inadequações ou eventos externos que afetem processos, pessoas, sistemas ou controles internos").
concept_alias(c_76f266b3ec2e, "risco operacional").
evidence(c_76f266b3ec2e, "risco operacional é um conceito mais amplo que se refere à possibilidade de perdas decorrentes de falhas, inadequações ou eventos externos que afetem processos, pessoas, sistemas ou controles internos.", "chunk:0").
evidence(c_76f266b3ec2e, "risco operacional é um conceito mais amplo que se refere à possibilidade de perdas decorrentes de falhas, inadequações ou eventos externos que afetem processos, pessoas, sistemas ou controles internos.", "paragraph 1").

concept(c_f1b32d893b68).
concept_label(c_f1b32d893b68, "Risco à Segurança da Informação").
concept_definition(c_f1b32d893b68, "potencial de violação da integridade, confidencialidade, disponibilidade ou autenticidade da informação de propriedade ou custodiada pelo Sistema BNDES em decorrência da exploração de uma ou mais vulnerabilidades de um ativo de informação ou de um conjunto de tais ativos, por parte de uma ou mais ameaças, com impacto negativo às Empresas do Sistema BNDES").
concept_alias(c_f1b32d893b68, "Risco à Segurança da Informação").
evidence(c_f1b32d893b68, "Definição de Risco à Segurança da Informação: potencial de violação da integridade, confidencialidade, disponibilidade ou autenticidade da informação de propriedade ou custodiada pelo Sistema BNDES em decorrência da exploração de uma ou mais vulnerabilidades de um ativo de informação ou de um conjunto de tais ativos, por parte de uma ou mais ameaças, com impacto negativo às Empresas do Sistema BNDES.", "chunk:0").
evidence(c_f1b32d893b68, "potencial de violação da integridade, confidencialidade, disponibilidade ou autenticidade da informação de propriedade ou custodiada pelo Sistema BNDES em decorrência da exploração de uma ou mais vulnerabilidades de um ativo de informação ou de um conjunto de tais ativos, por parte de uma ou mais ameaças, com impacto negativo às Empresas do Sistema BNDES.", "paragraph 2").

concept(c_11bcb2677b91).
concept_label(c_11bcb2677b91, "Risco Cibernético").
concept_definition(c_11bcb2677b91, "risco à segurança da informação que envolve ativo de tecnologia da informação").
concept_alias(c_11bcb2677b91, "risco cibernético").
evidence(c_11bcb2677b91, "Esta definição inclui o risco cibernético, que é o risco à segurança da informação que envolve ativo de tecnologia da informação.", "chunk:0").
evidence(c_11bcb2677b91, "risco cibernético, que é o risco à segurança da informação que envolve ativo de tecnologia da informação.", "paragraph 2").

category(t_f0e7414262aa).
category_label(t_f0e7414262aa, "A criticidade dos prestadores").
category_type(t_f0e7414262aa, ordinal).
category_level(t_f0e7414262aa, criticidade_baixa, 1, "CRITICIDADE BAIXA", "Suporte sem acesso a ativos críticos").
category_level(t_f0e7414262aa, criticidade_media, 2, "CRITICIDADE MÉDIA", "Acesso operacional limitado").
category_level(t_f0e7414262aa, criticidade_alta, 3, "CRITICIDADE ALTA", "Acesso direto a dados sensíveis ou sistemas críticos").
evidence(t_f0e7414262aa, "A criticidade dos prestadores pode ser graduada da seguinte forma:\nCRITICIDADE BAIXA – Suporte sem acesso a ativos críticos", "chunk:1").
evidence(t_f0e7414262aa, "CRITICIDADE MÉDIA – Acesso operacional limitado", "chunk:1").
evidence(t_f0e7414262aa, "CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos", "chunk:1").
evidence(t_f0e7414262aa, "A criticidade dos prestadores pode ser graduada da seguinte forma:\nCRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais\nExemplos: design gráfico, limpeza, eventos, consultorias conceituais.\n\nCRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível\nExemplos: service desk N1, treinamento, BI sem dados pessoais, consultoria técnica.\n\nCRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").

category(t_040c9c3750ee).
category_label(t_040c9c3750ee, "Critérios de Criticidade Crítica").
category_type(t_040c9c3750ee, nominal).
category_level(t_040c9c3750ee, lvl_hospeda_sistemas_dados, 1, "Hospeda sistemas/dados", "Hospeda sistemas/dados").
category_level(t_040c9c3750ee, lvl_opera_identidade, 2, "Opera identidade, redes ou segurança", "Opera identidade, redes ou segurança").
category_level(t_040c9c3750ee, lvl_detem_chaves, 3, "Detém chaves, logs, backups", "Detém chaves, logs, backups").
category_level(t_040c9c3750ee, lvl_processa_dados_sensiveis, 4, "Processa dados sensíveis em escala", "Processa dados sensíveis em escala").
category_level(t_040c9c3750ee, lvl_impacto_sistemico, 5, "Impacto sistêmico", "Impacto sistêmico").
evidence(t_040c9c3750ee, "Critério Condição\nHospeda sistemas/dados Sim\nOpera identidade, redes ou segurança Sim\nDetém chaves, logs, backups Sim\nProcessa dados sensíveis em escala Sim\nImpacto sistêmico Sim", "chunk:2").

category(t_340ddc8d90e3).
category_label(t_340ddc8d90e3, "Matriz de decisão").
category_type(t_340ddc8d90e3, nominal).
category_level(t_340ddc8d90e3, lvl_critico_dados_sistemas, 1, "CRÍTICO", "Hospeda dados ou sistemas da empresa?").
category_level(t_340ddc8d90e3, lvl_critico_identidade, 2, "CRÍTICO", "Opera identidade, redes, segurança?").
category_level(t_340ddc8d90e3, lvl_alto_dados_pessoais, 3, "ALTO", "Processa dados pessoais/sigilosos?").
category_level(t_340ddc8d90e3, lvl_alto_acesso_privilegiado, 4, "ALTO", "Tem acesso privilegiado?").
category_level(t_340ddc8d90e3, lvl_alto_parar_servico, 5, "ALTO", "Pode parar serviço essencial?").
category_level(t_340ddc8d90e3, lvl_baixo_suporte_administrativo, 6, "BAIXO", "Apenas suporte administrativo?").
evidence(t_340ddc8d90e3, "Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk:2").

question_frame(qf_80bb7a4c46ad).
frame_question(qf_80bb7a4c46ad, "O prestador de serviço terá acesso a informações sensíveis (dados pessoais, informações sigilosas)?").
frame_intent(qf_80bb7a4c46ad, "Assessment of information security access to sensitive information").
frame_target(qf_80bb7a4c46ad, "prestador de serviço").
frame_target(qf_80bb7a4c46ad, "informações sensíveis").
evidence(qf_80bb7a4c46ad, "1. O prestador de serviço terá acesso a informações sensíveis (dados pessoais, informações sigilosas)?", "chunk:2").
evidence(qf_80bb7a4c46ad, "1. O prestador de serviço terá acesso a informações sensíveis (dados pessoais, informações sigilosas)?", "chunk_2").

question_frame(qf_ce12a3404c43).
frame_question(qf_ce12a3404c43, "O serviço a ser prestado suporta algum processo crítico do Banco ou envolve acesso a sistemas principais de TI?").
frame_intent(qf_ce12a3404c43, "Assessment of support to critical bank processes or main IT systems").
frame_target(qf_ce12a3404c43, "serviço").
frame_target(qf_ce12a3404c43, "processo crítico").
frame_target(qf_ce12a3404c43, "sistemas principais de TI").
frame_target(qf_ce12a3404c43, "processo crítico do Banco").
evidence(qf_ce12a3404c43, "2. O serviço a ser prestado suporta algum processo crítico do Banco ou envolve acesso a sistemas principais de TI?", "chunk:2").
evidence(qf_ce12a3404c43, "2. O serviço a ser prestado suporta algum processo crítico do Banco ou envolve acesso a sistemas principais de TI?", "chunk_2").

question_frame(qf_f76bbe3e8446).
frame_question(qf_f76bbe3e8446, "Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?").
frame_intent(qf_f76bbe3e8446, "Assessment of allocated workforce access to IT assets and their criticality").
frame_target(qf_f76bbe3e8446, "colaboradores/mão de obra").
frame_target(qf_f76bbe3e8446, "ativos de TI").
frame_target(qf_f76bbe3e8446, "colaboradores/mão de obra alocada no BNDES").
evidence(qf_f76bbe3e8446, "3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk:2").
evidence(qf_f76bbe3e8446, "3. Haverá colaboradores/mão de obra alocada no BNDES com acesso a ativos de TI do Banco? Os ativos de TI acessados são classificados como críticos para segurança da informação?", "chunk_2").

question_frame(qf_28fd52a53ee1).
frame_question(qf_28fd52a53ee1, "A contratação envolve acesso administrativo a recursos de TI do Banco?").
frame_intent(qf_28fd52a53ee1, "Assessment of administrative access to bank IT resources").
frame_target(qf_28fd52a53ee1, "contratação").
frame_target(qf_28fd52a53ee1, "acesso administrativo").
frame_target(qf_28fd52a53ee1, "recursos de TI").
evidence(qf_28fd52a53ee1, "4. A contratação envolve acesso administrativo a recursos de TI do Banco?", "chunk:2").
evidence(qf_28fd52a53ee1, "4. A contratação envolve acesso administrativo a recursos de TI do Banco?", "chunk_2").

question_frame(qf_3c57c4e46a0a).
frame_question(qf_3c57c4e46a0a, "A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?").
frame_intent(qf_3c57c4e46a0a, "Assessment of physical access to bank installations and critical IT areas").
frame_target(qf_3c57c4e46a0a, "acesso físico").
frame_target(qf_3c57c4e46a0a, "instalações do Banco").
frame_target(qf_3c57c4e46a0a, "áreas com ativos críticos de TI").
evidence(qf_3c57c4e46a0a, "5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk:2").
evidence(qf_3c57c4e46a0a, "5. A contratação envolve o acesso físico de colaboradores a instalações do Banco? Há acesso a áreas com ativos críticos de TI (CPD, Shafts, salas de telecom)?", "chunk_2").

question_frame(qf_0427e2e0197f).
frame_question(qf_0427e2e0197f, "O prestador de serviço pretende subcontratar os serviços?").
frame_intent(qf_0427e2e0197f, "Assessment of subcontracting intent").
frame_target(qf_0427e2e0197f, "prestador de serviço").
frame_target(qf_0427e2e0197f, "subcontratar os serviços").
evidence(qf_0427e2e0197f, "6. O prestador de serviço pretende subcontratar os serviços?", "chunk:2").
evidence(qf_0427e2e0197f, "6. O prestador de serviço pretende subcontratar os serviços?", "chunk_2").

question_frame(qf_ad95c5a983a0).
frame_question(qf_ad95c5a983a0, "Haverá previsão contratual de direito de auditoria por parte do Banco?").
frame_intent(qf_ad95c5a983a0, "Assessment of contractual right to audit").
frame_target(qf_ad95c5a983a0, "previsão contratual").
frame_target(qf_ad95c5a983a0, "direito de auditoria").
evidence(qf_ad95c5a983a0, "7. Haverá previsão contratual de direito de auditoria por parte do Banco?", "chunk:2").
evidence(qf_ad95c5a983a0, "7. Haverá previsão contratual de direito de auditoria por parte do Banco?", "chunk_2").

question_frame(qf_90dcbea1cdcd).
frame_question(qf_90dcbea1cdcd, "Há algum processo formalmente estabelecido para desativação do prestador de serviço e de garantia de exclusão segura de dados?").
frame_intent(qf_90dcbea1cdcd, "Assessment of formal offboarding and secure data deletion processes").
frame_target(qf_90dcbea1cdcd, "processo formalmente estabelecido").
frame_target(qf_90dcbea1cdcd, "desativação").
frame_target(qf_90dcbea1cdcd, "exclusão segura de dados").
frame_target(qf_90dcbea1cdcd, "desativação do prestador de serviço").
evidence(qf_90dcbea1cdcd, "8. Há algum processo formalmente estabelecido para desativação do prestador de serviço e de garantia de exclusão segura de dados?", "chunk:2").
evidence(qf_90dcbea1cdcd, "8. Há algum processo formalmente estabelecido para desativação do prestador de serviço e de garantia de exclusão segura de dados?", "chunk_2").

question_frame(qf_69bda7c1b507).
frame_question(qf_69bda7c1b507, "Haverá previsão de apólice de seguro de responsabilidade civil pelo prestador de serviço para mitigação de riscos para o Banco?").
frame_intent(qf_69bda7c1b507, "Assessment of civil liability insurance policy requirement").
frame_target(qf_69bda7c1b507, "apólice de seguro de responsabilidade civil").
frame_target(qf_69bda7c1b507, "prestador de serviço").
evidence(qf_69bda7c1b507, "9. Haverá previsão de apólice de seguro de responsabilidade civil pelo prestador de serviço para mitigação de riscos para o Banco?", "chunk:2").
evidence(qf_69bda7c1b507, "9. Haverá previsão de apólice de seguro de responsabilidade civil pelo prestador de serviço para mitigação de riscos para o Banco?", "chunk_2").

question_frame(qf_d53afaf9ea29).
frame_question(qf_d53afaf9ea29, "Haverá compartilhamento de dados pessoais da contratante com o prestador de serviço?").
frame_intent(qf_d53afaf9ea29, "Assessment of personal data sharing with the service provider under LGPD").
frame_target(qf_d53afaf9ea29, "compartilhamento de dados pessoais").
frame_target(qf_d53afaf9ea29, "contratante").
frame_target(qf_d53afaf9ea29, "prestador de serviço").
evidence(qf_d53afaf9ea29, "1. Haverá compartilhamento de dados pessoais da contratante com o prestador de serviço?", "chunk:2").
evidence(qf_d53afaf9ea29, "1. Haverá compartilhamento de dados pessoais da contratante com o prestador de serviço?", "chunk_2").

question_frame(qf_f4196e8230c0).
frame_question(qf_f4196e8230c0, "Haverá subcontratação que envolva a transferência de dados pessoais do terceiro para o subcontratado?").
frame_intent(qf_f4196e8230c0, "Assessment of subcontracting involving personal data transfer under LGPD").
frame_target(qf_f4196e8230c0, "subcontratação").
frame_target(qf_f4196e8230c0, "transferência de dados pessoais").
frame_target(qf_f4196e8230c0, "terceiro").
frame_target(qf_f4196e8230c0, "subcontratado").
evidence(qf_f4196e8230c0, "2. Haverá subcontratação que envolva a transferência de dados pessoais do terceiro para o subcontratado?", "chunk:2").
evidence(qf_f4196e8230c0, "2. Haverá subcontratação que envolva a transferência de dados pessoais do terceiro para o subcontratado?", "chunk_2").

relation(r_6ee257014704, "includes", "asserted").
relation_arg(r_6ee257014704, "container", "C_f1b32d893b68").
relation_arg(r_6ee257014704, "contained", "C_11bcb2677b91").
evidence(r_6ee257014704, "Esta definição inclui o risco cibernético, que é o risco à segurança da informação que envolve ativo de tecnologia da informação.", "chunk:0").

entity(e_046be36c94a4).
entity_label(e_046be36c94a4, "Sistema BNDES").
entity_type(e_046be36c94a4, "organization").
evidence(e_046be36c94a4, "Sistema BNDES", "chunk:0").

entity(e_ff06eb41fa36).
entity_label(e_ff06eb41fa36, "BNDES").
entity_type(e_ff06eb41fa36, "organization").
evidence(e_ff06eb41fa36, "BNDES", "chunk:0").
evidence(e_ff06eb41fa36, "governança de riscos do BNDES", "paragraph 1").

entity(e_fca16b6c202d).
entity_label(e_fca16b6c202d, "Banco Central do Brasil").
entity_type(e_fca16b6c202d, "organization").
evidence(e_fca16b6c202d, "Banco Central do Brasil (BACEN)", "chunk:0").
evidence(e_fca16b6c202d, "Banco Central do Brasil (BACEN)", "paragraph 5").

entity(e_621724127de4).
entity_label(e_621724127de4, "Comissão de Valores Mobiliários").
entity_type(e_621724127de4, "organization").
evidence(e_621724127de4, "Comissão de Valores Mobiliários (CVM)", "chunk:0").
evidence(e_621724127de4, "Comissão de Valores Mobiliários (CVM)", "paragraph 5").

constraint(k_621a69ca4472, "precondition").
constraint_expression_json(k_621a69ca4472, "{\"condition\": \"serviço que manipula informação sensível ou que suporta seus sistemas principais\"}").
evidence(k_621a69ca4472, "O BNDES classifica como relevante todo serviço que manipula informação sensível ou que suporta seus sistemas principais - aqueles imprescindíveis para continuidade de processo crítico, ou seja, aquele definido como de recuperação urgente de acordo com a metodologia de gestão de continuidade de negócios.", "chunk:0").

decision_rule(d_ceb39a3f800d, "Classificação de serviço relevante").
decision_rule_clause(d_ceb39a3f800d, 1, "{\"condition\": \"serviço que manipula informação sensível ou que suporta seus sistemas principais\"}", "{\"classification\": \"relevante\"}").
evidence(d_ceb39a3f800d, "O BNDES classifica como relevante todo serviço que manipula informação sensível ou que suporta seus sistemas principais - aqueles imprescindíveis para continuidade de processo crítico, ou seja, aquele definido como de recuperação urgente de acordo com a metodologia de gestão de continuidade de negócios.", "chunk:0").

decision_rule(d_4064245c8243, "CRITICIDADE BAIXA").
decision_rule_clause(d_4064245c8243, 1, "{\"critério_continuidade\": \"Não afeta serviços essenciais\", \"critério_credenciais\": \"Não recebe contas privilegiadas\", \"critério_dados\": \"Apenas dados públicos ou administrativos\", \"critério_infraestrutura\": \"Não hospeda, não opera\", \"critério_sistemas\": \"Nenhum ou somente leitura\"}", "{\"criticidade\": \"CRITICIDADE BAIXA\", \"descricao\": \"Suporte sem acesso a ativos críticos\"}").
evidence(d_4064245c8243, "CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "chunk:1").

decision_rule(d_8d5d17fc6a86, "CRITICIDADE MÉDIA").
decision_rule_clause(d_8d5d17fc6a86, 1, "{\"critério_continuidade\": \"Impacto local e reversível\", \"critério_credenciais\": \"Sem privilégio\", \"critério_dados\": \"Dados internos, mas não sensíveis\", \"critério_infraestrutura\": \"Não hospeda produção\", \"critério_sistemas\": \"Acesso operacional restrito\"}", "{\"criticidade\": \"CRITICIDADE MÉDIA\", \"descricao\": \"Acesso operacional limitado\"}").
evidence(d_8d5d17fc6a86, "CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "chunk:1").

decision_rule(d_a50d9cb74ecc, "CRITICIDADE ALTA").
decision_rule_clause(d_a50d9cb74ecc, 1, "{\"critério_continuidade\": \"Pode interromper serviços críticos\", \"critério_credenciais\": \"Pode receber acessos elevados\", \"critério_dados\": \"Dados pessoais, financeiros, estratégicos\", \"critério_infraestrutura\": \"Opera produção\", \"critério_sistemas\": \"Opera sistemas de negócio\"}", "{\"criticidade\": \"CRITICIDADE ALTA\", \"descricao\": \"Acesso direto a dados sensíveis ou sistemas críticos\"}").
evidence(d_a50d9cb74ecc, "CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "chunk:1").

decision_rule(d_8d7009fa63c2, "Hospeda dados ou sistemas da empresa?").
decision_rule_clause(d_8d7009fa63c2, 1, "{\"condition\": \"Hospeda dados ou sistemas da empresa?\"}", "{\"classification\": \" CRÍTICO\"}").
evidence(d_8d7009fa63c2, "Hospeda dados ou sistemas da empresa? CRÍTICO", "chunk:2").

decision_rule(d_fcaf74b83512, "Opera identidade, redes, segurança?").
decision_rule_clause(d_fcaf74b83512, 1, "{\"condition\": \"Opera identidade, redes, segurança?\"}", "{\"classification\": \" CRÍTICO\"}").
evidence(d_fcaf74b83512, "Opera identidade, redes, segurança? CRÍTICO", "chunk:2").

decision_rule(d_76337ca1e176, "Processa dados pessoais/sigilosos?").
decision_rule_clause(d_76337ca1e176, 1, "{\"condition\": \"Processa dados pessoais/sigilosos?\"}", "{\"classification\": \" ALTO\"}").
evidence(d_76337ca1e176, "Processa dados pessoais/sigilosos? ALTO", "chunk:2").

decision_rule(d_25173198ce02, "Tem acesso privilegiado?").
decision_rule_clause(d_25173198ce02, 1, "{\"condition\": \"Tem acesso privilegiado?\"}", "{\"classification\": \" ALTO\"}").
evidence(d_25173198ce02, "Tem acesso privilegiado? ALTO", "chunk:2").

decision_rule(d_ebb158a1cf34, "Pode parar serviço essencial?").
decision_rule_clause(d_ebb158a1cf34, 1, "{\"condition\": \"Pode parar serviço essencial?\"}", "{\"classification\": \" ALTO\"}").
evidence(d_ebb158a1cf34, "Pode parar serviço essencial? ALTO", "chunk:2").

decision_rule(d_718c1a0cb278, "Apenas suporte administrativo?").
decision_rule_clause(d_718c1a0cb278, 1, "{\"condition\": \"Apenas suporte administrativo?\"}", "{\"classification\": \" BAIXO\"}").
evidence(d_718c1a0cb278, "Apenas suporte administrativo? BAIXO", "chunk:2").

decision_rule(d_1ab55e662364, "Categoria de serviço").
decision_rule_clause(d_1ab55e662364, 1, "{\"Categoria de serviço\": \"Cloud (IaaS, PaaS, SaaS)\"}", "{\"Por que é crítico?\": \"Hospeda dados, sistemas e processos críticos; risco direto à soberania, continuidade e sigilo\"}").
decision_rule_clause(d_1ab55e662364, 2, "{\"Categoria de serviço\": \"Data Center / Colocation\"}", "{\"Por que é crítico?\": \"Custódia física e lógica de ativos de TI\"}").
decision_rule_clause(d_1ab55e662364, 3, "{\"Categoria de serviço\": \"DRaaS / Backup / Storage\"}", "{\"Por que é crítico?\": \"Última linha de defesa contra perda de dados e repositório de arquivos e de máquinas virtuais\"}").
decision_rule_clause(d_1ab55e662364, 4, "{\"Categoria de serviço\": \"Virtualização e Containers\"}", "{\"Por que é crítico?\": \"Comprometimento afeta múltiplos sistemas\"}").
decision_rule_clause(d_1ab55e662364, 5, "{\"Categoria de serviço\": \"Plataformas de identidade (IAM, SSO)\"}", "{\"Por que é crítico?\": \"Controle de acesso institucional\"}").
decision_rule_clause(d_1ab55e662364, 6, "{\"Categoria de serviço\": \"DNS, e-mail corporativo, AD como serviço\"}", "{\"Por que é crítico?\": \"Infraestrutura essencial de confiança\"}").
decision_rule_clause(d_1ab55e662364, 7, "{\"Categoria de serviço\": \"Fábricas de software / sustentação de sistemas\"}", "{\"Por que é crítico?\": \"Código vulnerável = porta de entrada\"}").
decision_rule_clause(d_1ab55e662364, 8, "{\"Categoria de serviço\": \"NOC / SOC / MSSP / CSOC\"}", "{\"Por que é crítico?\": \"Visibilidade e resposta a incidentes\"}").
decision_rule_clause(d_1ab55e662364, 9, "{\"Categoria de serviço\": \"Gestão de servidores, redes, firewalls\"}", "{\"Por que é crítico?\": \"Poder de interrupção e sabotagem\"}").
decision_rule_clause(d_1ab55e662364, 10, "{\"Categoria de serviço\": \"Service desk com acesso remoto\"}", "{\"Por que é crítico?\": \"Alto risco de abuso de credenciais\"}").
decision_rule_clause(d_1ab55e662364, 11, "{\"Categoria de serviço\": \"Administração de banco de dados\"}", "{\"Por que é crítico?\": \"Acesso a dados sensíveis\"}").
decision_rule_clause(d_1ab55e662364, 12, "{\"Categoria de serviço\": \"Pentest / Red Team\"}", "{\"Por que é crítico?\": \"Conhecem suas vulnerabilidades\"}").
decision_rule_clause(d_1ab55e662364, 13, "{\"Categoria de serviço\": \"Gestão de vulnerabilidades\"}", "{\"Por que é crítico?\": \"Sabem “onde atacar”\"}").
decision_rule_clause(d_1ab55e662364, 14, "{\"Categoria de serviço\": \"SOC terceirizado\"}", "{\"Por que é crítico?\": \"Podem ocultar incidentes\"}").
decision_rule_clause(d_1ab55e662364, 15, "{\"Categoria de serviço\": \"MSSP\"}", "{\"Por que é crítico?\": \"Operam controles críticos\"}").
decision_rule_clause(d_1ab55e662364, 16, "{\"Categoria de serviço\": \"Fornecedores de SIEM, EDR, XDR\"}", "{\"Por que é crítico?\": \"Controle da telemetria de segurança\"}").
decision_rule_clause(d_1ab55e662364, 17, "{\"Categoria de serviço\": \"CRM / SAC / contact center\"}", "{\"Por que é crítico?\": \"Engenharia social\"}").
decision_rule_clause(d_1ab55e662364, 18, "{\"Categoria de serviço\": \"BI / Analytics\"}", "{\"Por que é crítico?\": \"Exfiltração silenciosa\"}").
decision_rule_clause(d_1ab55e662364, 19, "{\"Categoria de serviço\": \"Fornecedores de software de terceiros\"}", "{\"Por que é crítico?\": \"Backdoors, dependências\"}").
decision_rule_clause(d_1ab55e662364, 20, "{\"Categoria de serviço\": \"Sistemas de controles de APIs e integrações / gateway de API\"}", "{\"Por que é crítico?\": \"Portas abertas permanentes\"}").
decision_rule_clause(d_1ab55e662364, 21, "{\"Categoria de serviço\": \"Plataformas low-code/no-code\"}", "{\"Por que é crítico?\": \"Superfície invisível de ataque\"}").
decision_rule_clause(d_1ab55e662364, 22, "{\"Categoria de serviço\": \"Controle de acesso físico\"}", "{\"Por que é crítico?\": \"Porta para sabotagem\"}").
decision_rule_clause(d_1ab55e662364, 23, "{\"Categoria de serviço\": \"CFTV / IoT predial\"}", "{\"Por que é crítico?\": \"Pivotagem para rede e exposição de dados pessoais\"}").
decision_rule_clause(d_1ab55e662364, 24, "{\"Categoria de serviço\": \"Automação predial, como elevadores e controles de água, energia e ar-condicionado\"}", "{\"Por que é crítico?\": \"Indisponibilidade sistêmica / sabotagem por acesso a áreas críticas\"}").
decision_rule_clause(d_1ab55e662364, 25, "{\"Categoria de serviço\": \"Provedores de serviço de telecomunicações e de acesso à RSFN\"}", "{\"Por que é crítico?\": \"Riscos de disponibilidade de serviços críticos e interceptação de dados telemáticos\"}").
evidence(d_1ab55e662364, "Podem ser considerados prestadores de serviço críticos para segurança da informação:\nCategoria de serviço Por que é crítico?\nCloud (IaaS, PaaS, SaaS) Hospeda dados, sistemas e processos críticos; risco direto à soberania, continuidade e sigilo\nData Center / Colocation Custódia física e lógica de ativos de TI\nDRaaS / Backup / Storage Última linha de defesa contra perda de dados e repositório de arquivos e de máquinas virtuais\nVirtualização e Containers Comprometimento afeta múltiplos sistemas\nPlataformas de identidade (IAM, SSO) Controle de acesso institucional\nDNS, e-mail corporativo, AD como serviço Infraestrutura essencial de confiança\nFábricas de software / sustentação de sistemas Código vulnerável = porta de entrada\nNOC / SOC / MSSP / CSOC Visibilidade e resposta a incidentes\nGestão de servidores, redes, firewalls Poder de interrupção e sabotagem\nService desk com acesso remoto Alto risco de abuso de credenciais\nAdministração de banco de dados Acesso a dados sensíveis\nPentest / Red Team Conhecem suas vulnerabilidades\nGestão de vulnerabilidades Sabem “onde atacar”\nSOC terceirizado Podem ocultar incidentes\nMSSP Operam controles críticos\nFornecedores de SIEM, EDR, XDR Controle da telemetria de segurança\nCRM / SAC / contact center Engenharia social\nBI / Analytics Exfiltração silenciosa\nFornecedores de software de terceiros Backdoors, dependências\nSistemas de controles de APIs e integrações / gateway de API Portas abertas permanentes\nPlataformas low-code/no-code Superfície invisível de ataque\nControle de acesso físico Porta para sabotagem\nCFTV / IoT predial Pivotagem para rede e exposição de dados pessoais\nAutomação predial, como elevadores e controles de água, energia e ar-condicionado Indisponibilidade sistêmica / sabotagem por acesso a áreas críticas\nProvedores de serviço de telecomunicações e de acesso à RSFN Riscos de disponibilidade de serviços críticos e interceptação de dados telemáticos", "SOURCE_TEXT").

decision_rule(d_8bf9ccdf9870, "CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos").
decision_rule_clause(d_8bf9ccdf9870, 1, "{\"Critério\": \"Dados\"}", "{\"Condição\": \"Apenas dados públicos ou administrativos\"}").
decision_rule_clause(d_8bf9ccdf9870, 2, "{\"Critério\": \"Sistemas\"}", "{\"Condição\": \"Nenhum ou somente leitura\"}").
decision_rule_clause(d_8bf9ccdf9870, 3, "{\"Critério\": \"Infraestrutura\"}", "{\"Condição\": \"Não hospeda, não opera\"}").
decision_rule_clause(d_8bf9ccdf9870, 4, "{\"Critério\": \"Credenciais\"}", "{\"Condição\": \"Não recebe contas privilegiadas\"}").
decision_rule_clause(d_8bf9ccdf9870, 5, "{\"Critério\": \"Continuidade\"}", "{\"Condição\": \"Não afeta serviços essenciais\"}").
evidence(d_8bf9ccdf9870, "CRITICIDADE BAIXA – Suporte sem acesso a ativos críticos\nCritério Condição\nDados Apenas dados públicos ou administrativos\nSistemas Nenhum ou somente leitura\nInfraestrutura Não hospeda, não opera\nCredenciais Não recebe contas privilegiadas\nContinuidade Não afeta serviços essenciais", "SOURCE_TEXT").

decision_rule(d_96547f3b1f1e, "CRITICIDADE MÉDIA – Acesso operacional limitado").
decision_rule_clause(d_96547f3b1f1e, 1, "{\"Critério\": \"Dados\"}", "{\"Condição\": \"Dados internos, mas não sensíveis\"}").
decision_rule_clause(d_96547f3b1f1e, 2, "{\"Critério\": \"Sistemas\"}", "{\"Condição\": \"Acesso operacional restrito\"}").
decision_rule_clause(d_96547f3b1f1e, 3, "{\"Critério\": \"Infraestrutura\"}", "{\"Condição\": \"Não hospeda produção\"}").
decision_rule_clause(d_96547f3b1f1e, 4, "{\"Critério\": \"Credenciais\"}", "{\"Condição\": \"Sem privilégio\"}").
decision_rule_clause(d_96547f3b1f1e, 5, "{\"Critério\": \"Continuidade\"}", "{\"Condição\": \"Impacto local e reversível\"}").
evidence(d_96547f3b1f1e, "CRITICIDADE MÉDIA – Acesso operacional limitado\nCritério Condição\nDados Dados internos, mas não sensíveis\nSistemas Acesso operacional restrito\nInfraestrutura Não hospeda produção\nCredenciais Sem privilégio\nContinuidade Impacto local e reversível", "SOURCE_TEXT").

decision_rule(d_b3c666cd7367, "CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos").
decision_rule_clause(d_b3c666cd7367, 1, "{\"Critério\": \"Dados\"}", "{\"Condição\": \"Dados pessoais, financeiros, estratégicos\"}").
decision_rule_clause(d_b3c666cd7367, 2, "{\"Critério\": \"Sistemas\"}", "{\"Condição\": \"Opera sistemas de negócio\"}").
decision_rule_clause(d_b3c666cd7367, 3, "{\"Critério\": \"Infraestrutura\"}", "{\"Condição\": \"Opera produção\"}").
decision_rule_clause(d_b3c666cd7367, 4, "{\"Critério\": \"Credenciais\"}", "{\"Condição\": \"Pode receber acessos elevados\"}").
decision_rule_clause(d_b3c666cd7367, 5, "{\"Critério\": \"Continuidade\"}", "{\"Condição\": \"Pode interromper serviços críticos\"}").
evidence(d_b3c666cd7367, "CRITICIDADE ALTA – Acesso direto a dados sensíveis ou sistemas críticos\nCritério Condição\nDados Dados pessoais, financeiros, estratégicos\nSistemas Opera sistemas de negócio\nInfraestrutura Opera produção\nCredenciais Pode receber acessos elevados\nContinuidade Pode interromper serviços críticos", "SOURCE_TEXT").

decision_rule(d_c0ce96e1f03e, "Matriz de decisão").
decision_rule_clause(d_c0ce96e1f03e, 1, "{\"Hospeda dados ou sistemas da empresa?\": \"Sim\"}", "{\"criticidade\": \"CRÍTICO\"}").
decision_rule_clause(d_c0ce96e1f03e, 2, "{\"Opera identidade, redes, segurança?\": \"Sim\"}", "{\"criticidade\": \"CRÍTICO\"}").
decision_rule_clause(d_c0ce96e1f03e, 3, "{\"Processa dados pessoais/sigilosos?\": \"Sim\"}", "{\"criticidade\": \"ALTO\"}").
decision_rule_clause(d_c0ce96e1f03e, 4, "{\"Tem acesso privilegiado?\": \"Sim\"}", "{\"criticidade\": \"ALTO\"}").
decision_rule_clause(d_c0ce96e1f03e, 5, "{\"Pode parar serviço essencial?\": \"Sim\"}", "{\"criticidade\": \"ALTO\"}").
decision_rule_clause(d_c0ce96e1f03e, 6, "{\"Apenas suporte administrativo?\": \"Sim\"}", "{\"criticidade\": \"BAIXO\"}").
evidence(d_c0ce96e1f03e, "Matriz de decisão:\nPergunta Sim\nHospeda dados ou sistemas da empresa? CRÍTICO\nOpera identidade, redes, segurança? CRÍTICO\nProcessa dados pessoais/sigilosos? ALTO\nTem acesso privilegiado? ALTO\nPode parar serviço essencial? ALTO\nApenas suporte administrativo? BAIXO", "chunk_2").

% ============================================================================
% HUMAN REVIEW HR-001 - Revision 3 (2026-12-05)
% Criticality scale and level-specific criteria harmonization.
% Consolidated human review of the criticality scale and canonical criteria.
% This section is a human-reviewed refinement, not an LLM extraction.
% Original extracted facts above are preserved unchanged.
% Canonical labels: baixa < media < alta < critica.
% The order is a human-reviewed integration of the two source classifications.
% No closed-world inference, default negation, or aggregation policy is asserted.
% ============================================================================

human_review(hr_001, "Harmonização da escala e dos critérios específicos de criticidade").
human_review_revision(hr_001, 3).
human_review_status(hr_001, approved).
human_review_basis(hr_001, t_f0e7414262aa).
human_review_basis(hr_001, t_040c9c3750ee).
human_review_basis(hr_001, t_340ddc8d90e3).
human_review_basis(hr_001, d_c0ce96e1f03e).
human_review_basis(hr_001, d_8bf9ccdf9870).
human_review_basis(hr_001, d_96547f3b1f1e).
human_review_basis(hr_001, d_b3c666cd7367).

% Four-level canonical domain; ordinals are ordering metadata, not risk scores.
criticality_level(baixa, 1).
criticality_level(media, 2).
criticality_level(alta, 3).
criticality_level(critica, 4).

criticality_level_origin(baixa, t_f0e7414262aa).
criticality_level_origin(media, t_f0e7414262aa).
criticality_level_origin(alta, t_f0e7414262aa).
criticality_level_origin(critica, t_340ddc8d90e3).
criticality_level_origin(critica, t_040c9c3750ee).

% Lexical normalization; source quotations above remain unchanged.
criticality_source_label("CRITICIDADE BAIXA", baixa).
criticality_source_label("CRITICIDADE MÉDIA", media).
criticality_source_label("CRITICIDADE ALTA", alta).
criticality_source_label("BAIXO", baixa).
criticality_source_label("ALTO", alta).
criticality_source_label("CRÍTICO", critica).
criticality_source_label("CRÍTICA", critica).

% Explicit source matrix: a positive answer supports the indicated class.
% These are source-level condition-to-class associations, not contract facts.
criticality_matrix_condition(hospeda_dados_ou_sistemas, critica, d_c0ce96e1f03e, 1).
criticality_matrix_condition(opera_identidade_redes_seguranca, critica, d_c0ce96e1f03e, 2).
criticality_matrix_condition(processa_dados_pessoais_sigilosos, alta, d_c0ce96e1f03e, 3).
criticality_matrix_condition(acesso_privilegiado, alta, d_c0ce96e1f03e, 4).
criticality_matrix_condition(pode_parar_servico_essencial, alta, d_c0ce96e1f03e, 5).
criticality_matrix_condition(apenas_suporte_administrativo, baixa, d_c0ce96e1f03e, 6).

criticality_condition_question(hospeda_dados_ou_sistemas, "Hospeda dados ou sistemas da empresa?").
criticality_condition_question(opera_identidade_redes_seguranca, "Opera identidade, redes, segurança?").
criticality_condition_question(processa_dados_pessoais_sigilosos, "Processa dados pessoais/sigilosos?").
criticality_condition_question(acesso_privilegiado, "Tem acesso privilegiado?").
criticality_condition_question(pode_parar_servico_essencial, "Pode parar serviço essencial?").
criticality_condition_question(apenas_suporte_administrativo, "Apenas suporte administrativo?").

% Canonical level-specific criteria (all four levels, one representation).
% criticality_criterion(Level, CriterionId, ExpectedConditionText).
% criterion IDs denote the entire level-specific condition, not only a
% dimension. Text is verbatim from original extracted clauses or evidence.
% These are descriptive criteria, not rules of sufficiency or contract facts.
% The original matrix remains a separate source-level association structure.
% BAIXA
criticality_criterion(baixa, apenas_dados_publicos_ou_administrativos, "Apenas dados públicos ou administrativos").
criticality_criterion(baixa, sem_acesso_ou_somente_leitura, "Nenhum ou somente leitura").
criticality_criterion(baixa, nao_hospeda_nao_opera, "Não hospeda, não opera").
criticality_criterion(baixa, nao_recebe_contas_privilegiadas, "Não recebe contas privilegiadas").
criticality_criterion(baixa, nao_afeta_servicos_essenciais, "Não afeta serviços essenciais").

% MEDIA
criticality_criterion(media, dados_internos_nao_sensiveis, "Dados internos, mas não sensíveis").
criticality_criterion(media, acesso_operacional_restrito, "Acesso operacional restrito").
criticality_criterion(media, nao_hospeda_producao, "Não hospeda produção").
criticality_criterion(media, sem_privilegio, "Sem privilégio").
criticality_criterion(media, impacto_local_e_reversivel, "Impacto local e reversível").

% ALTA
criticality_criterion(alta, dados_pessoais_financeiros_estrategicos, "Dados pessoais, financeiros, estratégicos").
criticality_criterion(alta, opera_sistemas_de_negocio, "Opera sistemas de negócio").
criticality_criterion(alta, opera_producao, "Opera produção").
criticality_criterion(alta, pode_receber_acessos_elevados, "Pode receber acessos elevados").
criticality_criterion(alta, pode_interromper_servicos_criticos, "Pode interromper serviços críticos").

% CRITICA
criticality_criterion(critica, hospeda_sistemas_dados, "Sim").
criticality_criterion(critica, opera_identidade_redes_seguranca, "Sim").
criticality_criterion(critica, detem_chaves_logs_backups, "Sim").
criticality_criterion(critica, processa_dados_sensiveis_em_escala, "Sim").
criticality_criterion(critica, impacto_sistemico, "Sim").

% Label of the criterion as it appears in the source table (not its ID).
criticality_criterion_label(baixa, apenas_dados_publicos_ou_administrativos, "Dados").
criticality_criterion_label(baixa, sem_acesso_ou_somente_leitura, "Sistemas").
criticality_criterion_label(baixa, nao_hospeda_nao_opera, "Infraestrutura").
criticality_criterion_label(baixa, nao_recebe_contas_privilegiadas, "Credenciais").
criticality_criterion_label(baixa, nao_afeta_servicos_essenciais, "Continuidade").
criticality_criterion_label(media, dados_internos_nao_sensiveis, "Dados").
criticality_criterion_label(media, acesso_operacional_restrito, "Sistemas").
criticality_criterion_label(media, nao_hospeda_producao, "Infraestrutura").
criticality_criterion_label(media, sem_privilegio, "Credenciais").
criticality_criterion_label(media, impacto_local_e_reversivel, "Continuidade").
criticality_criterion_label(alta, dados_pessoais_financeiros_estrategicos, "Dados").
criticality_criterion_label(alta, opera_sistemas_de_negocio, "Sistemas").
criticality_criterion_label(alta, opera_producao, "Infraestrutura").
criticality_criterion_label(alta, pode_receber_acessos_elevados, "Credenciais").
criticality_criterion_label(alta, pode_interromper_servicos_criticos, "Continuidade").
criticality_criterion_label(critica, hospeda_sistemas_dados, "Hospeda sistemas/dados").
criticality_criterion_label(critica, opera_identidade_redes_seguranca, "Opera identidade, redes ou segurança").
criticality_criterion_label(critica, detem_chaves_logs_backups, "Detém chaves, logs, backups").
criticality_criterion_label(critica, processa_dados_sensiveis_em_escala, "Processa dados sensíveis em escala").
criticality_criterion_label(critica, impacto_sistemico, "Impacto sistêmico").

% Exact origin of each canonical criterion: source rule clause or taxonomy item.
% For the critical level, "Sim" comes from the associated evidence quotation,
% not from the fifth argument of category_level/5 (which repeats the label).
criticality_criterion_origin(baixa, apenas_dados_publicos_ou_administrativos, clause(d_8bf9ccdf9870, 1)).
criticality_criterion_origin(baixa, sem_acesso_ou_somente_leitura, clause(d_8bf9ccdf9870, 2)).
criticality_criterion_origin(baixa, nao_hospeda_nao_opera, clause(d_8bf9ccdf9870, 3)).
criticality_criterion_origin(baixa, nao_recebe_contas_privilegiadas, clause(d_8bf9ccdf9870, 4)).
criticality_criterion_origin(baixa, nao_afeta_servicos_essenciais, clause(d_8bf9ccdf9870, 5)).
criticality_criterion_origin(media, dados_internos_nao_sensiveis, clause(d_96547f3b1f1e, 1)).
criticality_criterion_origin(media, acesso_operacional_restrito, clause(d_96547f3b1f1e, 2)).
criticality_criterion_origin(media, nao_hospeda_producao, clause(d_96547f3b1f1e, 3)).
criticality_criterion_origin(media, sem_privilegio, clause(d_96547f3b1f1e, 4)).
criticality_criterion_origin(media, impacto_local_e_reversivel, clause(d_96547f3b1f1e, 5)).
criticality_criterion_origin(alta, dados_pessoais_financeiros_estrategicos, clause(d_b3c666cd7367, 1)).
criticality_criterion_origin(alta, opera_sistemas_de_negocio, clause(d_b3c666cd7367, 2)).
criticality_criterion_origin(alta, opera_producao, clause(d_b3c666cd7367, 3)).
criticality_criterion_origin(alta, pode_receber_acessos_elevados, clause(d_b3c666cd7367, 4)).
criticality_criterion_origin(alta, pode_interromper_servicos_criticos, clause(d_b3c666cd7367, 5)).
criticality_criterion_origin(critica, hospeda_sistemas_dados, level(t_040c9c3750ee, lvl_hospeda_sistemas_dados, 1)).
criticality_criterion_origin(critica, opera_identidade_redes_seguranca, level(t_040c9c3750ee, lvl_opera_identidade, 2)).
criticality_criterion_origin(critica, detem_chaves_logs_backups, level(t_040c9c3750ee, lvl_detem_chaves, 3)).
criticality_criterion_origin(critica, processa_dados_sensiveis_em_escala, level(t_040c9c3750ee, lvl_processa_dados_sensiveis, 4)).
criticality_criterion_origin(critica, impacto_sistemico, level(t_040c9c3750ee, lvl_impacto_sistemico, 5)).

% Resolve source references to the original evidence without copying it.
criticality_criterion_evidence(Level, Criterion, Reference, Quote, Location) :-
    criticality_criterion_origin(Level, Criterion, Reference),
    criticality_criterion_source_element(Reference, Source),
    evidence(Source, Quote, Location).

criticality_criterion_source_element(clause(Rule, _), Rule).
criticality_criterion_source_element(level(Taxonomy, _, _), Taxonomy).

% No rule here computes a final contract classification from multiple matches.
% Conflict handling, sufficiency, and aggregation belong to Semantic Bridging.

% Queries for manual verification (SWI-Prolog):
% ?- criticality_level(Level, Order).
% ?- criticality_criterion(Level, Criterion, Condition).
% ?- criticality_criterion(critica, Criterion, Condition).
% ?- criticality_criterion(Level, Criterion, Condition),
%    criticality_criterion_label(Level, Criterion, Label).
% ?- criticality_criterion_evidence(critica, impacto_sistemico, Ref, Quote, Loc).
% ?- forall(criticality_level(L,_),
%           (findall(C,criticality_criterion(L,C,_),Cs),length(Cs,5))).
% Expected: true. 20 descriptive criteria, five per level.
% ?- forall(criticality_criterion(L,C,_),
%           once(criticality_criterion_origin(L,C,_))).
% Expected: true (source reference for each criterion).
% ?- findall(C,criticality_matrix_condition(C,_,_,_),Cs),length(Cs,6).
% Expected: true (decision matrix unchanged).


% ================================================================
% 2. Proveniencia e identificacao da transformacao
% ================================================================
dm_version(dm2,ontological_unpacking).
dm_revision(dm2,3).
dm_predecessor(dm1,semantic_unpacking).
dm_decision_domain(dm2,"Avaliação da criticidade cibernética de contratações do BNDES").
ou_source(dm1_original,"KOA_semantic_unpacking(3).pl","ee1a2b89d6e61ec87d0f045fdb50bd7a60edc1f163b4e03b0f93d83346e51dbc").
ou_source(dm1_reviewed,"KOA_semantic_unpacking_human_review_v3.pl","a9580c13d0c62cf2aa4237464243d983cfb80c3910c91eb22f319537ca31d564").
ou_source(hr_001_rationale,"KOA_semantic_unpacking_human_review_HR-001_rationale_v3.txt","ae4c8b8c87dc488aa5248f970250dfb04b57a32a4a5cd904fb219ae10c6204f3").
ou_source(cover_reference,"COVeR(2).pl","f14573655ab0a480d4905e9a3647315c6fedf6c139d2e0ddbde9d5905c727567").
ou_source_relation(dm1_reviewed,extends,dm1_original).
ou_source_relation(hr_001_rationale,documents,dm1_reviewed).
ou_transformation(dm2,dm1_reviewed,cover_reference).
ou_review_revision(hr_001,3).
% ou_origin(Id, Source, Reference): references original IDs, clause numbers, or
% exact source line numbers. ou_rationale/2 documents the interpretation.
% Domain mappings are interpretations from DM1; not new axioms of COVeR.
% No contract-level individuals or evidence from FKM are asserted.

% ================================================================
% 3. Conceitos do dominio e decomposicao ontologica
% ================================================================
domain_concept(risco_operacional,"Risco operacional").
ontological_mapping(risco_operacional,'Risk',conceptual_scope).
ou_origin(risco_operacional,dm1_original,element(c_76f266b3ec2e)).
ou_origin(risco_operacional,cover_reference,class('Risk')).
ou_rationale(risco_operacional,"Possibilidade de perdas; Risk é o referencial para interpretar a avaliação, não identidade entre possibilidade e qualidade de risco.").
domain_concept(risco_seguranca_informacao,"Risco à segurança da informação").
ontological_mapping(risco_seguranca_informacao,'Risk',conceptual_scope).
ou_origin(risco_seguranca_informacao,dm1_original,element(c_f1b32d893b68)).
ou_origin(risco_seguranca_informacao,cover_reference,class('Risk')).
ou_rationale(risco_seguranca_informacao,"Domínio de perdas ligado à violação de propriedades da informação. A qualidade Risk e o cenário de perdas são distintos.").
domain_concept(risco_cibernetico,"Risco cibernético").
ontological_mapping(risco_cibernetico,'Risk',conceptual_scope).
ou_origin(risco_cibernetico,dm1_original,element(c_11bcb2677b91)).
ou_origin(risco_cibernetico,cover_reference,class('Risk')).
ou_rationale(risco_cibernetico,"Especialização do escopo de risco à segurança da informação envolvendo ativo de TI; não introduz um valor de risco.").
domain_concept(organizacao,"Organização").
ontological_mapping(organizacao,'Agent',contextual_role).
ou_origin(organizacao,dm1_original,element(e_ff06eb41fa36)).
ou_origin(organizacao,cover_reference,class('Agent')).
ou_rationale(organizacao,"Organização pode atuar como agente, sem fixar papel de risco.").
domain_concept(bndes_avaliador,"BNDES como avaliador").
ontological_mapping(bndes_avaliador,'RiskAssessor',contextual_role).
ou_origin(bndes_avaliador,dm1_original,element(d_ceb39a3f800d)).
ou_origin(bndes_avaliador,cover_reference,class('RiskAssessor')).
ou_rationale(bndes_avaliador,"A classificação é atribuída ao BNDES; o papel é relativo ao contexto da avaliação.").
domain_concept(bndes_sujeito_risco,"BNDES exposto a perdas").
ontological_mapping(bndes_sujeito_risco,'RiskSubject',contextual_role).
ou_origin(bndes_sujeito_risco,dm1_original,element(c_f1b32d893b68)).
ou_origin(bndes_sujeito_risco,cover_reference,class('RiskSubject')).
ou_rationale(bndes_sujeito_risco,"Impacto negativo às empresas do Sistema BNDES, sem presumir evento de perda efetivo.").
domain_concept(prestador_servico,"Prestador de serviço").
ontological_mapping(prestador_servico,'Agent',contextual_role).
ou_origin(prestador_servico,dm1_original,element(qf_80bb7a4c46ad)).
ou_origin(prestador_servico,cover_reference,class('Agent')).
ou_rationale(prestador_servico,"Agente envolvido na prestação; não implica ser ThreatAgent.").
domain_concept(subcontratado,"Subcontratado").
ontological_mapping(subcontratado,'Agent',contextual_role).
ou_origin(subcontratado,dm1_original,element(qf_f4196e8230c0)).
ou_origin(subcontratado,cover_reference,class('Agent')).
ou_rationale(subcontratado,"Agente na cadeia de prestação, sem imputação de ameaça.").
domain_concept(colaborador,"Colaborador alocado").
ontological_mapping(colaborador,'Agent',contextual_role).
ou_origin(colaborador,dm1_original,element(qf_f76bbe3e8446)).
ou_origin(colaborador,cover_reference,class('Agent')).
ou_rationale(colaborador,"Agente com acesso potencial; alocação não constitui ataque.").
domain_concept(ativo_informacao,"Ativo de informação").
ontological_mapping(ativo_informacao,'ObjectAtRisk',contextual_role).
ou_origin(ativo_informacao,dm1_original,element(c_f1b32d893b68)).
ou_origin(ativo_informacao,cover_reference,class('ObjectAtRisk')).
ou_rationale(ativo_informacao,"Ativo de informação exposto a impacto; o papel ObjectAtRisk depende da relação de risco.").
domain_concept(ativo_ti,"Ativo de TI").
ontological_mapping(ativo_ti,'ObjectAtRisk',contextual_role).
ou_origin(ativo_ti,dm1_original,element(c_11bcb2677b91)).
ou_origin(ativo_ti,cover_reference,class('ObjectAtRisk')).
ou_rationale(ativo_ti,"Ativo de TI é o recorte do risco cibernético; papel condicionado ao cenário.").
domain_concept(dados_sensiveis,"Informações sensíveis").
ontological_mapping(dados_sensiveis,'ObjectAtRisk',contextual_role).
ou_origin(dados_sensiveis,dm1_original,element(qf_80bb7a4c46ad)).
ou_origin(dados_sensiveis,cover_reference,class('ObjectAtRisk')).
ou_rationale(dados_sensiveis,"Informação acessada pode ser objeto em risco; acesso não implica perda.").
domain_concept(sistema_principal,"Sistema principal de TI").
ontological_mapping(sistema_principal,'ObjectAtRisk',contextual_role).
ou_origin(sistema_principal,dm1_original,element(qf_ce12a3404c43)).
ou_origin(sistema_principal,cover_reference,class('ObjectAtRisk')).
ou_rationale(sistema_principal,"Sistema imprescindível à continuidade é possível objeto em risco.").
domain_concept(infraestrutura_ti,"Infraestrutura de TI").
ontological_mapping(infraestrutura_ti,'ObjectAtRisk',contextual_role).
ou_origin(infraestrutura_ti,dm1_original,element(qf_3c57c4e46a0a)).
ou_origin(infraestrutura_ti,cover_reference,class('ObjectAtRisk')).
ou_rationale(infraestrutura_ti,"Instalações com ativos críticos podem conter objetos em risco; não presume vulnerabilidade.").
domain_concept(vulnerabilidade_ativo,"Vulnerabilidade de ativo").
ontological_mapping(vulnerabilidade_ativo,'Vulnerability',domain_specialization).
ou_origin(vulnerabilidade_ativo,dm1_original,element(c_f1b32d893b68)).
ou_origin(vulnerabilidade_ativo,cover_reference,class('Vulnerability')).
ou_rationale(vulnerabilidade_ativo,"A definição identifica vulnerabilidades do ativo exploráveis por ameaças.").
domain_concept(fonte_ameaca,"Fonte de ameaça").
ontological_mapping(fonte_ameaca,'ThreatObject',contextual_role).
ou_origin(fonte_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_origin(fonte_ameaca,cover_reference,class('ThreatObject')).
ou_rationale(fonte_ameaca,"Fonte de ameaça somente no contexto de ameaça; não se confunde com fornecedor.").
domain_concept(capacidade_ameaca,"Capacidade de ameaça").
ontological_mapping(capacidade_ameaca,'ThreatCapability',ontological_elaboration).
ou_origin(capacidade_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_origin(capacidade_ameaca,cover_reference,class('ThreatCapability')).
ou_rationale(capacidade_ameaca,"Exploração de vulnerabilidade requer distinguir fonte e capacidade de ameaça no esquema COVeR.").
domain_concept(evento_ameaca,"Evento de ameaça").
ontological_mapping(evento_ameaca,'ThreatEvent',ontological_elaboration).
ou_origin(evento_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_origin(evento_ameaca,cover_reference,class('ThreatEvent')).
ou_rationale(evento_ameaca,"Exploração é representada no esquema como evento potencial, não fato ocorrido.").
domain_concept(ataque_intencional,"Ataque intencional").
ontological_mapping(ataque_intencional,'Attack',conditional_specialization).
ou_origin(ataque_intencional,dm1_original,element(c_f1b32d893b68)).
ou_origin(ataque_intencional,cover_reference,class('Attack')).
ou_rationale(ataque_intencional,"Attack é pertinente somente quando a exploração constitui ação de ameaça; intenção não é presumida.").
domain_concept(situacao_perigosa,"Situação perigosa").
ontological_mapping(situacao_perigosa,'HazardousSituation',ontological_elaboration).
ou_origin(situacao_perigosa,dm1_original,element(c_f1b32d893b68)).
ou_origin(situacao_perigosa,cover_reference,class('HazardousSituation')).
ou_rationale(situacao_perigosa,"Separa condição propiciadora do evento de ameaça.").
domain_concept(evento_perda,"Evento de perda").
ontological_mapping(evento_perda,'LossEvent',ontological_elaboration).
ou_origin(evento_perda,dm1_original,element(c_f1b32d893b68)).
ou_origin(evento_perda,cover_reference,class('LossEvent')).
ou_rationale(evento_perda,"Distingue violação ou impacto negativo potencial do evento que o provoca.").
domain_concept(situacao_perda,"Situação de perda").
ontological_mapping(situacao_perda,'LossSituation',ontological_elaboration).
ou_origin(situacao_perda,dm1_original,element(c_f1b32d893b68)).
ou_origin(situacao_perda,cover_reference,class('LossSituation')).
ou_rationale(situacao_perda,"Distingue resultado adverso do evento de perda.").
domain_concept(objetivo_protecao,"Objetivos de segurança da informação").
ontological_mapping(objetivo_protecao,'Intention',conceptual_scope).
ou_origin(objetivo_protecao,dm1_original,element(c_f1b32d893b68)).
ou_origin(objetivo_protecao,cover_reference,class('Intention')).
ou_rationale(objetivo_protecao,"Integridade, confidencialidade, disponibilidade e autenticidade delimitam o que se procura preservar; Intention apenas quando houver intenção do sujeito.").
domain_concept(avaliacao_risco,"Avaliação de risco").
ontological_mapping(avaliacao_risco,'RiskAssessment',conceptual_scope).
ou_origin(avaliacao_risco,dm1_original,element(d_ceb39a3f800d)).
ou_origin(avaliacao_risco,cover_reference,class('RiskAssessment')).
ou_rationale(avaliacao_risco,"A classificação BNDES integra contexto de avaliação; não é equivalência entre criticidade e RiskAssessment.").
domain_concept(avaliacao_objeto,"Avaliação relativa ao objeto").
ontological_mapping(avaliacao_objeto,'ObjectRiskAssess',ontological_elaboration).
ou_origin(avaliacao_objeto,dm1_original,element(c_f1b32d893b68)).
ou_origin(avaliacao_objeto,cover_reference,class('ObjectRiskAssess')).
ou_rationale(avaliacao_objeto,"Distingue a avaliação de objeto em risco da avaliação da experiência.").
domain_concept(avaliacao_experiencia,"Avaliação relativa à experiência").
ontological_mapping(avaliacao_experiencia,'ExperienceRiskAssess',ontological_elaboration).
ou_origin(avaliacao_experiencia,dm1_original,element(c_f1b32d893b68)).
ou_origin(avaliacao_experiencia,cover_reference,class('ExperienceRiskAssess')).
ou_rationale(avaliacao_experiencia,"Permite representar avaliação de cenários de perda sem afirmar ocorrência.").
domain_concept(experiencia_risco,"Experiência de risco").
ontological_mapping(experiencia_risco,'RiskExperience',ontological_elaboration).
ou_origin(experiencia_risco,dm1_original,element(c_f1b32d893b68)).
ou_origin(experiencia_risco,cover_reference,class('RiskExperience')).
ou_rationale(experiencia_risco,"Referencial de eventos e participantes de risco; não instanciado.").
domain_concept(capacidade_acesso,"Capacidade de acessar recursos").
ontological_mapping(capacidade_acesso,'Capability',contextual_role).
ou_origin(capacidade_acesso,dm1_original,element(qf_28fd52a53ee1)).
ou_origin(capacidade_acesso,cover_reference,class('Capability')).
ou_rationale(capacidade_acesso,"Acesso administrativo indica capacidade possível, não ThreatCapability por si só.").
domain_concept(capacidade_operacao,"Capacidade operacional").
ontological_mapping(capacidade_operacao,'Capability',contextual_role).
ou_origin(capacidade_operacao,dm1_original,element(d_c0ce96e1f03e)).
ou_origin(capacidade_operacao,cover_reference,class('Capability')).
ou_rationale(capacidade_operacao,"Hospedar ou operar recursos é capacidade contextual; não caracteriza ameaça automaticamente.").
domain_concept(acao_prestacao,"Ação de prestação ou tratamento").
ontological_mapping(acao_prestacao,'Action',conditional_specialization).
ou_origin(acao_prestacao,dm1_original,element(qf_ce12a3404c43)).
ou_origin(acao_prestacao,cover_reference,class('Action')).
ou_rationale(acao_prestacao,"Prestação pode envolver ações; contrato, serviço e ação executada são distintos.").
domain_concept(intencao_subcontratar,"Intenção de subcontratar").
ontological_mapping(intencao_subcontratar,'Intention',conditional_specialization).
ou_origin(intencao_subcontratar,dm1_original,element(qf_0427e2e0197f)).
ou_origin(intencao_subcontratar,cover_reference,class('Intention')).
ou_rationale(intencao_subcontratar,"Intenção perguntada, não a subcontratação efetiva.").
domain_concept(evento_interrupcao,"Interrupção de serviço essencial").
ontological_mapping(evento_interrupcao,'LossEvent',conditional_specialization).
ou_origin(evento_interrupcao,dm1_original,element(d_c0ce96e1f03e)).
ou_origin(evento_interrupcao,cover_reference,class('LossEvent')).
ou_rationale(evento_interrupcao,"Quando prejudica o sujeito de risco, interrupção constitui evento de perda; condição é possibilidade.").
domain_concept(likelihood,"Probabilidade ou propensão de cenário").
ontological_mapping(likelihood,'Likelihood',conceptual_scope).
ou_origin(likelihood,dm1_original,element(c_76f266b3ec2e)).
ou_origin(likelihood,cover_reference,class('Likelihood')).
ou_rationale(likelihood,"Possibilidade de perda não fornece probabilidade numérica; separa likelihood da criticidade.").
domain_subconcept(risco_cibernetico,risco_seguranca_informacao).
ou_origin(inclusao_risco_cibernetico,dm1_original,element(r_6ee257014704)).
ou_rationale(inclusao_risco_cibernetico,"Inclusão explícita no DM1; não generaliza automaticamente todo risco à segurança como risco operacional.").
security_dimension(integridade).
ou_origin(integridade,dm1_original,element(c_f1b32d893b68)).
security_dimension(confidencialidade).
ou_origin(confidencialidade,dm1_original,element(c_f1b32d893b68)).
security_dimension(disponibilidade).
ou_origin(disponibilidade,dm1_original,element(c_f1b32d893b68)).
security_dimension(autenticidade).
ou_origin(autenticidade,dm1_original,element(c_f1b32d893b68)).
domain_scope(risco_cibernetico,ativo_ti).
domain_scope(risco_seguranca_informacao,ativo_informacao).

domain_concept(evento_impacto,"Evento de impacto").
ontological_mapping(evento_impacto,'ImpactEvent',contextual_role).
ou_origin(evento_impacto,dm1_original,clause(d_96547f3b1f1e,5)).
ou_origin(evento_impacto,dm1_original,level(t_040c9c3750ee,lvl_impacto_sistemico,5)).
ou_origin(evento_impacto,cover_reference,class('ImpactEvent')).
ou_rationale(evento_impacto,"Impacto local ou sistêmico é objeto de avaliação, sem postular evento real ou perda.").
domain_concept(resultado_impacto,"Situação resultante de impacto").
ontological_mapping(resultado_impacto,'ImpactfulOutcome',contextual_role).
ou_origin(resultado_impacto,dm1_original,clause(d_96547f3b1f1e,5)).
ou_origin(resultado_impacto,dm1_original,level(t_040c9c3750ee,lvl_impacto_sistemico,5)).
ou_origin(resultado_impacto,cover_reference,class('ImpactfulOutcome')).
ou_rationale(resultado_impacto,"Reversibilidade ou alcance do resultado é perspectiva de análise, não conclusão sobre situação real.").

% ================================================================
% 3a. Estrutura intencional e relacional da definicao de risco
% ================================================================
domain_risk_pattern(def_objeto,exposicao(ativo_informacao,vulnerabilidade_ativo)).
ou_origin(def_objeto,dm1_original,element(c_f1b32d893b68)).
ou_rationale(def_objeto,"A vulnerabilidade pertence ao ativo no contexto do risco; não afirma a presença de uma vulnerabilidade em um ativo concreto.").
ou_pattern_perspective(def_objeto,ativo_informacao).
ou_pattern_perspective(def_objeto,vulnerabilidade_ativo).
domain_risk_pattern(def_exploracao,possivel(explora(fonte_ameaca,vulnerabilidade_ativo))).
ou_origin(def_exploracao,dm1_original,element(c_f1b32d893b68)).
ou_rationale(def_exploracao,"Exploração potencial de vulnerabilidade por ameaça, sem pressupor agente intencional.").
ou_pattern_perspective(def_exploracao,fonte_ameaca).
ou_pattern_perspective(def_exploracao,capacidade_ameaca).
ou_pattern_perspective(def_exploracao,evento_ameaca).
ou_pattern_perspective(def_exploracao,vulnerabilidade_ativo).
domain_risk_pattern(def_violacao,possivel(violacao(ativo_informacao,dimensao_seguranca))).
ou_origin(def_violacao,dm1_original,element(c_f1b32d893b68)).
ou_rationale(def_violacao,"Potencial de violação das dimensões explicitadas na definição.").
ou_pattern_perspective(def_violacao,ativo_informacao).
ou_pattern_perspective(def_violacao,evento_perda).
ou_pattern_perspective(def_violacao,objetivo_protecao).
domain_risk_pattern(def_impacto,possivel(impacto_negativo(bndes_sujeito_risco))).
ou_origin(def_impacto,dm1_original,element(c_f1b32d893b68)).
ou_rationale(def_impacto,"Impacto negativo potencial ao Sistema BNDES.").
ou_pattern_perspective(def_impacto,evento_perda).
ou_pattern_perspective(def_impacto,situacao_perda).
ou_pattern_perspective(def_impacto,bndes_sujeito_risco).
domain_risk_pattern(def_contexto_ti,envolve(risco_cibernetico,ativo_ti)).
ou_origin(def_contexto_ti,dm1_original,element(c_11bcb2677b91)).
ou_rationale(def_contexto_ti,"Recorte explícito do risco cibernético.").
ou_pattern_perspective(def_contexto_ti,risco_cibernetico).
ou_pattern_perspective(def_contexto_ti,ativo_ti).
domain_risk_definition(risco_seguranca_informacao,potential_scenario([def_objeto,def_exploracao,def_violacao,def_impacto])).
domain_risk_definition(risco_cibernetico,specialized_scenario(risco_seguranca_informacao,def_contexto_ti)).
ou_origin(risco_cibernetico,dm1_original,element(r_6ee257014704)).

% ================================================================
% 4. Estruturas de avaliacao: unidades semanticas e perspectivas ontologicas
% ================================================================
% ou_unit(Id, SourceElementOrClause, Modality, DomainExpression).
% ou_perspective/2 links unit to an unpacked domain concept, NOT an assertion
% that this role or event is instantiated. Each source expression retains
% its original question/condition modality and original evidence.
% and/or are terms encoding the source structure, not executable goals.
ou_matrix_unit(hospeda_dados_ou_sistemas,matriz_hospeda_dados_ou_sistemas).
ou_origin(matriz_hospeda_dados_ou_sistemas,dm1_reviewed,review(hr_001)).
ou_matrix_unit(opera_identidade_redes_seguranca,matriz_opera_identidade_redes_seguranca).
ou_origin(matriz_opera_identidade_redes_seguranca,dm1_reviewed,review(hr_001)).
ou_matrix_unit(processa_dados_pessoais_sigilosos,matriz_processa_dados_pessoais_sigilosos).
ou_origin(matriz_processa_dados_pessoais_sigilosos,dm1_reviewed,review(hr_001)).
ou_matrix_unit(acesso_privilegiado,matriz_acesso_privilegiado).
ou_origin(matriz_acesso_privilegiado,dm1_reviewed,review(hr_001)).
ou_matrix_unit(pode_parar_servico_essencial,matriz_pode_parar_servico_essencial).
ou_origin(matriz_pode_parar_servico_essencial,dm1_reviewed,review(hr_001)).
ou_matrix_unit(apenas_suporte_administrativo,matriz_apenas_suporte_administrativo).
ou_origin(matriz_apenas_suporte_administrativo,dm1_reviewed,review(hr_001)).
ou_origin(servico_relevante,dm1_original,element(k_621a69ca4472)).
ou_unit(acesso_dados_sensiveis,element(qf_80bb7a4c46ad),question,acesso(prestador_servico,dados_sensiveis)).
ou_origin(acesso_dados_sensiveis,dm1_original,element(qf_80bb7a4c46ad)).
ou_rationale(acesso_dados_sensiveis,"Acesso potencial e objeto da exposição; não afirma incidente.").
ou_perspective(acesso_dados_sensiveis,prestador_servico).
ou_perspective(acesso_dados_sensiveis,dados_sensiveis).
ou_perspective(acesso_dados_sensiveis,capacidade_acesso).
ou_unit(suporte_processo_sistema,element(qf_ce12a3404c43),question,or(suporta(servico,processo_critico),acesso(servico,sistema_principal))).
ou_origin(suporte_processo_sistema,dm1_original,element(qf_ce12a3404c43)).
ou_rationale(suporte_processo_sistema,"Preserva a alternativa suporte a processo ou acesso a sistema.").
ou_perspective(suporte_processo_sistema,acao_prestacao).
ou_perspective(suporte_processo_sistema,sistema_principal).
ou_perspective(suporte_processo_sistema,capacidade_acesso).
ou_perspective(suporte_processo_sistema,bndes_sujeito_risco).
ou_unit(alocacao_acesso,element(qf_f76bbe3e8446),question,and(alocacao(colaborador,bndes),acesso(colaborador,ativo_ti))).
ou_origin(alocacao_acesso,dm1_original,element(qf_f76bbe3e8446)).
ou_rationale(alocacao_acesso,"Distingue alocação do acesso; não presume ameaça.").
ou_perspective(alocacao_acesso,colaborador).
ou_perspective(alocacao_acesso,ativo_ti).
ou_perspective(alocacao_acesso,capacidade_acesso).
ou_unit(criticidade_ativo_acessado,element(qf_f76bbe3e8446),question,critico_para_seguranca(ativo_ti)).
ou_origin(criticidade_ativo_acessado,dm1_original,element(qf_f76bbe3e8446)).
ou_rationale(criticidade_ativo_acessado,"Segunda pergunta do frame; criticidade de ativo não é criticidade do prestador.").
ou_perspective(criticidade_ativo_acessado,ativo_ti).
ou_perspective(criticidade_ativo_acessado,objetivo_protecao).
ou_unit(acesso_administrativo,element(qf_28fd52a53ee1),question,acesso_administrativo(prestador_servico,ativo_ti)).
ou_origin(acesso_administrativo,dm1_original,element(qf_28fd52a53ee1)).
ou_rationale(acesso_administrativo,"Capacidade de acesso, não ataque.").
ou_perspective(acesso_administrativo,prestador_servico).
ou_perspective(acesso_administrativo,capacidade_acesso).
ou_perspective(acesso_administrativo,ativo_ti).
ou_unit(acesso_fisico,element(qf_3c57c4e46a0a),question,acesso_fisico(colaborador,instalacoes_bndes)).
ou_origin(acesso_fisico,dm1_original,element(qf_3c57c4e46a0a)).
ou_rationale(acesso_fisico,"Acesso físico perguntado, distinto de exploração.").
ou_perspective(acesso_fisico,colaborador).
ou_perspective(acesso_fisico,infraestrutura_ti).
ou_perspective(acesso_fisico,capacidade_acesso).
ou_unit(acesso_area_critica,element(qf_3c57c4e46a0a),question,acesso_fisico(colaborador,area_com_ativo_ti_critico)).
ou_origin(acesso_area_critica,dm1_original,element(qf_3c57c4e46a0a)).
ou_rationale(acesso_area_critica,"Segunda pergunta: área com ativo crítico.").
ou_perspective(acesso_area_critica,colaborador).
ou_perspective(acesso_area_critica,infraestrutura_ti).
ou_perspective(acesso_area_critica,ativo_ti).
ou_unit(pretensao_subcontratar,element(qf_0427e2e0197f),question,intencao(prestador_servico,subcontratar(servico))).
ou_origin(pretensao_subcontratar,dm1_original,element(qf_0427e2e0197f)).
ou_rationale(pretensao_subcontratar,"Distingue intenção e execução.").
ou_perspective(pretensao_subcontratar,prestador_servico).
ou_perspective(pretensao_subcontratar,intencao_subcontratar).
ou_perspective(pretensao_subcontratar,subcontratado).
ou_unit(direito_auditoria,element(qf_ad95c5a983a0),question,previsao_contratual(direito_auditoria(bndes))).
ou_origin(direito_auditoria,dm1_original,element(qf_ad95c5a983a0)).
ou_rationale(direito_auditoria,"Direito contratual permanece termo local; não é RiskAssessment nem auditoria realizada.").
ou_perspective(direito_auditoria,bndes_avaliador).
ou_unit(desativacao_exclusao,element(qf_90dcbea1cdcd),question,processo_formal(and(desativacao(prestador_servico),garantia(exclusao_segura(dados))))).
ou_origin(desativacao_exclusao,dm1_original,element(qf_90dcbea1cdcd)).
ou_rationale(desativacao_exclusao,"Processo e garantia de exclusão segura; não afirmar execução nem redução de risco.").
ou_perspective(desativacao_exclusao,acao_prestacao).
ou_perspective(desativacao_exclusao,ativo_informacao).
ou_perspective(desativacao_exclusao,objetivo_protecao).
ou_unit(seguro_responsabilidade,element(qf_69bda7c1b507),question,previsao_contratual(seguro_responsabilidade_civil(prestador_servico))).
ou_origin(seguro_responsabilidade,dm1_original,element(qf_69bda7c1b507)).
ou_rationale(seguro_responsabilidade,"Seguro é instrumento contratual local; não elimina ameaça nem equivale a Risk.").
ou_perspective(seguro_responsabilidade,prestador_servico).
ou_perspective(seguro_responsabilidade,bndes_sujeito_risco).
ou_unit(compartilhamento_dados,element(qf_d53afaf9ea29),question,compartilhamento(dados_pessoais,contratante,prestador_servico)).
ou_origin(compartilhamento_dados,dm1_original,element(qf_d53afaf9ea29)).
ou_rationale(compartilhamento_dados,"Compartilhamento perguntado; não é vazamento.").
ou_perspective(compartilhamento_dados,prestador_servico).
ou_perspective(compartilhamento_dados,ativo_informacao).
ou_unit(subcontratacao_transferencia,element(qf_f4196e8230c0),question,and(subcontratacao(servico),transferencia(dados_pessoais,terceiro,subcontratado))).
ou_origin(subcontratacao_transferencia,dm1_original,element(qf_f4196e8230c0)).
ou_rationale(subcontratacao_transferencia,"Distingue transferência autorizada e evento de perda.").
ou_perspective(subcontratacao_transferencia,subcontratado).
ou_perspective(subcontratacao_transferencia,ativo_informacao).
ou_perspective(subcontratacao_transferencia,acao_prestacao).
ou_unit(matriz_hospeda_dados_ou_sistemas,clause(d_c0ce96e1f03e,1),positive_answer_condition,or(hospeda(prestador_servico,dados),hospeda(prestador_servico,sistemas))).
ou_origin(matriz_hospeda_dados_ou_sistemas,dm1_original,clause(d_c0ce96e1f03e,1)).
ou_rationale(matriz_hospeda_dados_ou_sistemas,"Hospedagem dá contexto a objetos em risco, não presume vulnerabilidade.").
ou_perspective(matriz_hospeda_dados_ou_sistemas,capacidade_operacao).
ou_perspective(matriz_hospeda_dados_ou_sistemas,ativo_informacao).
ou_perspective(matriz_hospeda_dados_ou_sistemas,ativo_ti).
ou_unit(matriz_opera_identidade_redes_seguranca,clause(d_c0ce96e1f03e,2),positive_answer_condition,or(opera(prestador_servico,identidade),opera(prestador_servico,redes),opera(prestador_servico,seguranca))).
ou_origin(matriz_opera_identidade_redes_seguranca,dm1_original,clause(d_c0ce96e1f03e,2)).
ou_rationale(matriz_opera_identidade_redes_seguranca,"Operação de recursos críticos, não ataque.").
ou_perspective(matriz_opera_identidade_redes_seguranca,capacidade_operacao).
ou_perspective(matriz_opera_identidade_redes_seguranca,ativo_ti).
ou_perspective(matriz_opera_identidade_redes_seguranca,objetivo_protecao).
ou_unit(matriz_processa_dados_pessoais_sigilosos,clause(d_c0ce96e1f03e,3),positive_answer_condition,or(processa(prestador_servico,dados_pessoais),processa(prestador_servico,dados_sigilosos))).
ou_origin(matriz_processa_dados_pessoais_sigilosos,dm1_original,clause(d_c0ce96e1f03e,3)).
ou_rationale(matriz_processa_dados_pessoais_sigilosos,"Tratamento de informação, não violação.").
ou_perspective(matriz_processa_dados_pessoais_sigilosos,acao_prestacao).
ou_perspective(matriz_processa_dados_pessoais_sigilosos,ativo_informacao).
ou_perspective(matriz_processa_dados_pessoais_sigilosos,dados_sensiveis).
ou_unit(matriz_acesso_privilegiado,clause(d_c0ce96e1f03e,4),positive_answer_condition,acesso_privilegiado(prestador_servico)).
ou_origin(matriz_acesso_privilegiado,dm1_original,clause(d_c0ce96e1f03e,4)).
ou_rationale(matriz_acesso_privilegiado,"Privilégio é capacidade contextual, não capacidade de ameaça automaticamente.").
ou_perspective(matriz_acesso_privilegiado,capacidade_acesso).
ou_perspective(matriz_acesso_privilegiado,prestador_servico).
ou_unit(matriz_pode_parar_servico_essencial,clause(d_c0ce96e1f03e,5),positive_answer_condition,possivel(interrompe(prestador_servico,servico_essencial))).
ou_origin(matriz_pode_parar_servico_essencial,dm1_original,clause(d_c0ce96e1f03e,5)).
ou_rationale(matriz_pode_parar_servico_essencial,"Modalidade de possibilidade preservada; não afirma interrupção.").
ou_perspective(matriz_pode_parar_servico_essencial,capacidade_operacao).
ou_perspective(matriz_pode_parar_servico_essencial,evento_interrupcao).
ou_perspective(matriz_pode_parar_servico_essencial,bndes_sujeito_risco).
ou_unit(matriz_apenas_suporte_administrativo,clause(d_c0ce96e1f03e,6),positive_answer_condition,somente(suporte_administrativo(prestador_servico))).
ou_origin(matriz_apenas_suporte_administrativo,dm1_original,clause(d_c0ce96e1f03e,6)).
ou_rationale(matriz_apenas_suporte_administrativo,"Restrição de escopo; não demonstra inexistência de risco.").
ou_perspective(matriz_apenas_suporte_administrativo,acao_prestacao).
ou_perspective(matriz_apenas_suporte_administrativo,prestador_servico).
ou_unit(servico_relevante,clause(d_ceb39a3f800d,1),classification_condition,or(manipula(servico,dados_sensiveis),suporta(servico,sistema_principal))).
ou_origin(servico_relevante,dm1_original,clause(d_ceb39a3f800d,1)).
ou_rationale(servico_relevante,"Disjunção de relevância preservada; não se equipara a um nível de criticidade.").
ou_perspective(servico_relevante,acao_prestacao).
ou_perspective(servico_relevante,dados_sensiveis).
ou_perspective(servico_relevante,sistema_principal).
% Canonical catalogue projection of HR-001 revision 3.
% ou_criterion_unit(Level,CriterionId,Unit) is uniform for all four levels.
% ou_unit/4: canonical source reference criterion(Level,CriterionId).
% The expressions are schema descriptors, NOT goals or assertions of instances.
% explicit_negative, possible, only and restricted preserve the source modality.
% data_categories and scope retain textual enumeration, not a sufficiency policy.
% ou_criterion_perspective/3 records how a concept participates in the criterion.
ou_criterion_unit(baixa,apenas_dados_publicos_ou_administrativos,criterio_apenas_dados_publicos_ou_administrativos).
ou_unit(criterio_apenas_dados_publicos_ou_administrativos,criterion(baixa,apenas_dados_publicos_ou_administrativos),criterion_description,only(data_scope(ativo_informacao,one_of([publico,administrativo])))).
ou_origin(criterio_apenas_dados_publicos_ou_administrativos,dm1_reviewed,criterion(baixa,apenas_dados_publicos_ou_administrativos)).
ou_origin(criterio_apenas_dados_publicos_ou_administrativos,dm1_original,clause(d_8bf9ccdf9870,1)).
ou_rationale(criterio_apenas_dados_publicos_ou_administrativos,"Escopo de dados restrito aos públicos ou administrativos. ObjectAtRisk é papel contextual; não se infere dado sensível ou ausência de risco.").
ou_perspective(criterio_apenas_dados_publicos_ou_administrativos,ativo_informacao).
ou_criterion_perspective(criterio_apenas_dados_publicos_ou_administrativos,ativo_informacao,object_under_assessment).

ou_criterion_unit(baixa,sem_acesso_ou_somente_leitura,criterio_sem_acesso_ou_somente_leitura).
ou_unit(criterio_sem_acesso_ou_somente_leitura,criterion(baixa,sem_acesso_ou_somente_leitura),criterion_description,or(no_system_access(ativo_ti),only(access_mode(ativo_ti,leitura)))).
ou_origin(criterio_sem_acesso_ou_somente_leitura,dm1_reviewed,criterion(baixa,sem_acesso_ou_somente_leitura)).
ou_origin(criterio_sem_acesso_ou_somente_leitura,dm1_original,clause(d_8bf9ccdf9870,2)).
ou_rationale(criterio_sem_acesso_ou_somente_leitura,"A dimensão Sistemas admite duas alternativas: nenhum acesso ou somente leitura. Capability é a perspectiva contextual do acesso negado ou limitado, não a afirmação de uma capacidade de ameaça.").
ou_perspective(criterio_sem_acesso_ou_somente_leitura,ativo_ti).
ou_criterion_perspective(criterio_sem_acesso_ou_somente_leitura,ativo_ti,object_under_assessment).
ou_perspective(criterio_sem_acesso_ou_somente_leitura,capacidade_acesso).
ou_criterion_perspective(criterio_sem_acesso_ou_somente_leitura,capacidade_acesso,absent_or_restricted).

ou_criterion_unit(baixa,nao_hospeda_nao_opera,criterio_nao_hospeda_nao_opera).
ou_unit(criterio_nao_hospeda_nao_opera,criterion(baixa,nao_hospeda_nao_opera),criterion_description,and(explicit_negative(hosting(infraestrutura_ti)),explicit_negative(operation(infraestrutura_ti)))).
ou_origin(criterio_nao_hospeda_nao_opera,dm1_reviewed,criterion(baixa,nao_hospeda_nao_opera)).
ou_origin(criterio_nao_hospeda_nao_opera,dm1_original,clause(d_8bf9ccdf9870,3)).
ou_rationale(criterio_nao_hospeda_nao_opera,"A hospedagem e a operação de infraestrutura são explicitamente negadas no critério; não se deduz inexistência de toda capacidade operacional.").
ou_perspective(criterio_nao_hospeda_nao_opera,infraestrutura_ti).
ou_criterion_perspective(criterio_nao_hospeda_nao_opera,infraestrutura_ti,object_under_assessment).
ou_perspective(criterio_nao_hospeda_nao_opera,capacidade_operacao).
ou_criterion_perspective(criterio_nao_hospeda_nao_opera,capacidade_operacao,activities_excluded).

ou_criterion_unit(baixa,nao_recebe_contas_privilegiadas,criterio_nao_recebe_contas_privilegiadas).
ou_unit(criterio_nao_recebe_contas_privilegiadas,criterion(baixa,nao_recebe_contas_privilegiadas),criterion_description,explicit_negative(receives_privileged_accounts(prestador_servico))).
ou_origin(criterio_nao_recebe_contas_privilegiadas,dm1_reviewed,criterion(baixa,nao_recebe_contas_privilegiadas)).
ou_origin(criterio_nao_recebe_contas_privilegiadas,dm1_original,clause(d_8bf9ccdf9870,4)).
ou_rationale(criterio_nao_recebe_contas_privilegiadas,"A condição exclui recebimento de contas privilegiadas; não nega todas as formas de acesso.").
ou_perspective(criterio_nao_recebe_contas_privilegiadas,prestador_servico).
ou_criterion_perspective(criterio_nao_recebe_contas_privilegiadas,prestador_servico,agent_under_assessment).
ou_perspective(criterio_nao_recebe_contas_privilegiadas,capacidade_acesso).
ou_criterion_perspective(criterio_nao_recebe_contas_privilegiadas,capacidade_acesso,privileged_access_excluded).

ou_criterion_unit(baixa,nao_afeta_servicos_essenciais,criterio_nao_afeta_servicos_essenciais).
ou_unit(criterio_nao_afeta_servicos_essenciais,criterion(baixa,nao_afeta_servicos_essenciais),criterion_description,explicit_negative(affects(essential_services))).
ou_origin(criterio_nao_afeta_servicos_essenciais,dm1_reviewed,criterion(baixa,nao_afeta_servicos_essenciais)).
ou_origin(criterio_nao_afeta_servicos_essenciais,dm1_original,clause(d_8bf9ccdf9870,5)).
ou_rationale(criterio_nao_afeta_servicos_essenciais,"Exclui efeito sobre serviços essenciais. ImpactEvent serve de perspectiva de avaliação; não se afirma interrupção nem evento ocorrido.").
ou_perspective(criterio_nao_afeta_servicos_essenciais,bndes_sujeito_risco).
ou_criterion_perspective(criterio_nao_afeta_servicos_essenciais,bndes_sujeito_risco,contextual_subject).
ou_perspective(criterio_nao_afeta_servicos_essenciais,evento_impacto).
ou_criterion_perspective(criterio_nao_afeta_servicos_essenciais,evento_impacto,impact_excluded_for_essential_services).

ou_criterion_unit(media,dados_internos_nao_sensiveis,criterio_dados_internos_nao_sensiveis).
ou_unit(criterio_dados_internos_nao_sensiveis,criterion(media,dados_internos_nao_sensiveis),criterion_description,and(data_scope(ativo_informacao,interno),explicit_negative(data_sensitivity(ativo_informacao,sensivel)))).
ou_origin(criterio_dados_internos_nao_sensiveis,dm1_reviewed,criterion(media,dados_internos_nao_sensiveis)).
ou_origin(criterio_dados_internos_nao_sensiveis,dm1_original,clause(d_96547f3b1f1e,1)).
ou_rationale(criterio_dados_internos_nao_sensiveis,"Dados internos e não sensíveis constituem restrição explícita de escopo, não caracterização positiva de dados sensíveis.").
ou_perspective(criterio_dados_internos_nao_sensiveis,ativo_informacao).
ou_criterion_perspective(criterio_dados_internos_nao_sensiveis,ativo_informacao,object_under_assessment).

ou_criterion_unit(media,acesso_operacional_restrito,criterio_acesso_operacional_restrito).
ou_unit(criterio_acesso_operacional_restrito,criterion(media,acesso_operacional_restrito),criterion_description,restricted(operational_access(ativo_ti))).
ou_origin(criterio_acesso_operacional_restrito,dm1_reviewed,criterion(media,acesso_operacional_restrito)).
ou_origin(criterio_acesso_operacional_restrito,dm1_original,clause(d_96547f3b1f1e,2)).
ou_rationale(criterio_acesso_operacional_restrito,"Capability contextualiza o acesso operacional restrito; não implica acesso irrestrito nem ameaça.").
ou_perspective(criterio_acesso_operacional_restrito,ativo_ti).
ou_criterion_perspective(criterio_acesso_operacional_restrito,ativo_ti,object_under_assessment).
ou_perspective(criterio_acesso_operacional_restrito,capacidade_acesso).
ou_criterion_perspective(criterio_acesso_operacional_restrito,capacidade_acesso,restricted_capability).

ou_criterion_unit(media,nao_hospeda_producao,criterio_nao_hospeda_producao).
ou_unit(criterio_nao_hospeda_producao,criterion(media,nao_hospeda_producao),criterion_description,explicit_negative(hosting(producao))).
ou_origin(criterio_nao_hospeda_producao,dm1_reviewed,criterion(media,nao_hospeda_producao)).
ou_origin(criterio_nao_hospeda_producao,dm1_original,clause(d_96547f3b1f1e,3)).
ou_rationale(criterio_nao_hospeda_producao,"A negação recai sobre hospedagem de produção, sem excluir outras operações ou hospedagens.").
ou_perspective(criterio_nao_hospeda_producao,infraestrutura_ti).
ou_criterion_perspective(criterio_nao_hospeda_producao,infraestrutura_ti,object_under_assessment).
ou_perspective(criterio_nao_hospeda_producao,capacidade_operacao).
ou_criterion_perspective(criterio_nao_hospeda_producao,capacidade_operacao,production_hosting_excluded).

ou_criterion_unit(media,sem_privilegio,criterio_sem_privilegio).
ou_unit(criterio_sem_privilegio,criterion(media,sem_privilegio),criterion_description,explicit_negative(privileged_access(prestador_servico))).
ou_origin(criterio_sem_privilegio,dm1_reviewed,criterion(media,sem_privilegio)).
ou_origin(criterio_sem_privilegio,dm1_original,clause(d_96547f3b1f1e,4)).
ou_rationale(criterio_sem_privilegio,"Ausência de privilégio como condição explícita, não ausência de acesso ou evidência de contrato.").
ou_perspective(criterio_sem_privilegio,prestador_servico).
ou_criterion_perspective(criterio_sem_privilegio,prestador_servico,agent_under_assessment).
ou_perspective(criterio_sem_privilegio,capacidade_acesso).
ou_criterion_perspective(criterio_sem_privilegio,capacidade_acesso,privileged_access_excluded).

ou_criterion_unit(media,impacto_local_e_reversivel,criterio_impacto_local_e_reversivel).
ou_unit(criterio_impacto_local_e_reversivel,criterion(media,impacto_local_e_reversivel),criterion_description,and(impact_scope(local),impact_reversibility(reversivel))).
ou_origin(criterio_impacto_local_e_reversivel,dm1_reviewed,criterion(media,impacto_local_e_reversivel)).
ou_origin(criterio_impacto_local_e_reversivel,dm1_original,clause(d_96547f3b1f1e,5)).
ou_rationale(criterio_impacto_local_e_reversivel,"Localidade e reversibilidade qualificam o impacto descrito. COVeR distingue evento e situação resultante; não se presume evento de perda ocorrido.").
ou_perspective(criterio_impacto_local_e_reversivel,bndes_sujeito_risco).
ou_criterion_perspective(criterio_impacto_local_e_reversivel,bndes_sujeito_risco,contextual_subject).
ou_perspective(criterio_impacto_local_e_reversivel,evento_impacto).
ou_criterion_perspective(criterio_impacto_local_e_reversivel,evento_impacto,impact_scope_under_assessment).
ou_perspective(criterio_impacto_local_e_reversivel,resultado_impacto).
ou_criterion_perspective(criterio_impacto_local_e_reversivel,resultado_impacto,reversibility_under_assessment).

ou_criterion_unit(alta,dados_pessoais_financeiros_estrategicos,criterio_dados_pessoais_financeiros_estrategicos).
ou_unit(criterio_dados_pessoais_financeiros_estrategicos,criterion(alta,dados_pessoais_financeiros_estrategicos),criterion_description,data_categories(ativo_informacao,[pessoal,financeiro,estrategico])).
ou_origin(criterio_dados_pessoais_financeiros_estrategicos,dm1_reviewed,criterion(alta,dados_pessoais_financeiros_estrategicos)).
ou_origin(criterio_dados_pessoais_financeiros_estrategicos,dm1_original,clause(d_b3c666cd7367,1)).
ou_rationale(criterio_dados_pessoais_financeiros_estrategicos,"As categorias de dados são preservadas como categorias enumeradas da fonte, sem impor agregação lógica e sem equiparar automaticamente todas a uma classe de dado sensível.").
ou_perspective(criterio_dados_pessoais_financeiros_estrategicos,ativo_informacao).
ou_criterion_perspective(criterio_dados_pessoais_financeiros_estrategicos,ativo_informacao,object_under_assessment).

ou_criterion_unit(alta,opera_sistemas_de_negocio,criterio_opera_sistemas_de_negocio).
ou_unit(criterio_opera_sistemas_de_negocio,criterion(alta,opera_sistemas_de_negocio),criterion_description,operation(sistemas_de_negocio)).
ou_origin(criterio_opera_sistemas_de_negocio,dm1_reviewed,criterion(alta,opera_sistemas_de_negocio)).
ou_origin(criterio_opera_sistemas_de_negocio,dm1_original,clause(d_b3c666cd7367,2)).
ou_rationale(criterio_opera_sistemas_de_negocio,"Operação de sistemas de negócio é contexto de ação e capacidade operacional; não equivale a evento de ameaça.").
ou_perspective(criterio_opera_sistemas_de_negocio,ativo_ti).
ou_criterion_perspective(criterio_opera_sistemas_de_negocio,ativo_ti,object_under_assessment).
ou_perspective(criterio_opera_sistemas_de_negocio,capacidade_operacao).
ou_criterion_perspective(criterio_opera_sistemas_de_negocio,capacidade_operacao,operational_context).
ou_perspective(criterio_opera_sistemas_de_negocio,acao_prestacao).
ou_criterion_perspective(criterio_opera_sistemas_de_negocio,acao_prestacao,action_context).

ou_criterion_unit(alta,opera_producao,criterio_opera_producao).
ou_unit(criterio_opera_producao,criterion(alta,opera_producao),criterion_description,operation(producao)).
ou_origin(criterio_opera_producao,dm1_reviewed,criterion(alta,opera_producao)).
ou_origin(criterio_opera_producao,dm1_original,clause(d_b3c666cd7367,3)).
ou_rationale(criterio_opera_producao,"Operação de produção contextualiza capacidade e ação no ambiente de TI, sem inferir ameaça ou perda.").
ou_perspective(criterio_opera_producao,infraestrutura_ti).
ou_criterion_perspective(criterio_opera_producao,infraestrutura_ti,object_under_assessment).
ou_perspective(criterio_opera_producao,capacidade_operacao).
ou_criterion_perspective(criterio_opera_producao,capacidade_operacao,operational_context).
ou_perspective(criterio_opera_producao,acao_prestacao).
ou_criterion_perspective(criterio_opera_producao,acao_prestacao,action_context).

ou_criterion_unit(alta,pode_receber_acessos_elevados,criterio_pode_receber_acessos_elevados).
ou_unit(criterio_pode_receber_acessos_elevados,criterion(alta,pode_receber_acessos_elevados),criterion_description,possible(receives_elevated_access(prestador_servico))).
ou_origin(criterio_pode_receber_acessos_elevados,dm1_reviewed,criterion(alta,pode_receber_acessos_elevados)).
ou_origin(criterio_pode_receber_acessos_elevados,dm1_original,clause(d_b3c666cd7367,4)).
ou_rationale(criterio_pode_receber_acessos_elevados,"A modalidade pode é preservada; não implica concessão efetiva de acesso nem ThreatCapability.").
ou_perspective(criterio_pode_receber_acessos_elevados,prestador_servico).
ou_criterion_perspective(criterio_pode_receber_acessos_elevados,prestador_servico,agent_under_assessment).
ou_perspective(criterio_pode_receber_acessos_elevados,capacidade_acesso).
ou_criterion_perspective(criterio_pode_receber_acessos_elevados,capacidade_acesso,possible_elevated_access).

ou_criterion_unit(alta,pode_interromper_servicos_criticos,criterio_pode_interromper_servicos_criticos).
ou_unit(criterio_pode_interromper_servicos_criticos,criterion(alta,pode_interromper_servicos_criticos),criterion_description,possible(interruption(critical_services))).
ou_origin(criterio_pode_interromper_servicos_criticos,dm1_reviewed,criterion(alta,pode_interromper_servicos_criticos)).
ou_origin(criterio_pode_interromper_servicos_criticos,dm1_original,clause(d_b3c666cd7367,5)).
ou_rationale(criterio_pode_interromper_servicos_criticos,"Interrupção potencial de serviços críticos é contextualizada como possível LossEvent quando prejudicial, não como perda ocorrida.").
ou_perspective(criterio_pode_interromper_servicos_criticos,bndes_sujeito_risco).
ou_criterion_perspective(criterio_pode_interromper_servicos_criticos,bndes_sujeito_risco,contextual_subject).
ou_perspective(criterio_pode_interromper_servicos_criticos,evento_interrupcao).
ou_criterion_perspective(criterio_pode_interromper_servicos_criticos,evento_interrupcao,potential_loss_event).

ou_criterion_unit(critica,hospeda_sistemas_dados,criterio_hospeda_sistemas_dados).
ou_unit(criterio_hospeda_sistemas_dados,criterion(critica,hospeda_sistemas_dados),criterion_description,hosting(scope(sistemas_dados))).
ou_origin(criterio_hospeda_sistemas_dados,dm1_reviewed,criterion(critica,hospeda_sistemas_dados)).
ou_origin(criterio_hospeda_sistemas_dados,dm1_original,level(t_040c9c3750ee,lvl_hospeda_sistemas_dados,1)).
ou_rationale(criterio_hospeda_sistemas_dados,"Hospedagem de sistemas/dados é contexto operacional de objetos em risco, sem definir combinação adicional dos itens da fonte.").
ou_perspective(criterio_hospeda_sistemas_dados,capacidade_operacao).
ou_criterion_perspective(criterio_hospeda_sistemas_dados,capacidade_operacao,operational_context).
ou_perspective(criterio_hospeda_sistemas_dados,ativo_ti).
ou_criterion_perspective(criterio_hospeda_sistemas_dados,ativo_ti,object_under_assessment).
ou_perspective(criterio_hospeda_sistemas_dados,ativo_informacao).
ou_criterion_perspective(criterio_hospeda_sistemas_dados,ativo_informacao,object_under_assessment).

ou_criterion_unit(critica,opera_identidade_redes_seguranca,criterio_opera_identidade_redes_seguranca).
ou_unit(criterio_opera_identidade_redes_seguranca,criterion(critica,opera_identidade_redes_seguranca),criterion_description,operation(one_of([identidade,redes,seguranca]))).
ou_origin(criterio_opera_identidade_redes_seguranca,dm1_reviewed,criterion(critica,opera_identidade_redes_seguranca)).
ou_origin(criterio_opera_identidade_redes_seguranca,dm1_original,level(t_040c9c3750ee,lvl_opera_identidade,2)).
ou_rationale(criterio_opera_identidade_redes_seguranca,"A operação de identidade, redes ou segurança contextualiza ações e capacidades; não define o prestador como ameaça.").
ou_perspective(criterio_opera_identidade_redes_seguranca,capacidade_operacao).
ou_criterion_perspective(criterio_opera_identidade_redes_seguranca,capacidade_operacao,operational_context).
ou_perspective(criterio_opera_identidade_redes_seguranca,ativo_ti).
ou_criterion_perspective(criterio_opera_identidade_redes_seguranca,ativo_ti,object_under_assessment).
ou_perspective(criterio_opera_identidade_redes_seguranca,acao_prestacao).
ou_criterion_perspective(criterio_opera_identidade_redes_seguranca,acao_prestacao,action_context).

ou_criterion_unit(critica,detem_chaves_logs_backups,criterio_detem_chaves_logs_backups).
ou_unit(criterio_detem_chaves_logs_backups,criterion(critica,detem_chaves_logs_backups),criterion_description,holds(scope(chaves_logs_backups))).
ou_origin(criterio_detem_chaves_logs_backups,dm1_reviewed,criterion(critica,detem_chaves_logs_backups)).
ou_origin(criterio_detem_chaves_logs_backups,dm1_original,level(t_040c9c3750ee,lvl_detem_chaves,3)).
ou_rationale(criterio_detem_chaves_logs_backups,"Posse ou custódia de chaves, logs e backups contextualiza ativos e possibilidade de acesso, mas não implica uso efetivo ou conta privilegiada.").
ou_perspective(criterio_detem_chaves_logs_backups,ativo_informacao).
ou_criterion_perspective(criterio_detem_chaves_logs_backups,ativo_informacao,object_under_assessment).
ou_perspective(criterio_detem_chaves_logs_backups,prestador_servico).
ou_criterion_perspective(criterio_detem_chaves_logs_backups,prestador_servico,agent_under_assessment).
ou_perspective(criterio_detem_chaves_logs_backups,capacidade_acesso).
ou_criterion_perspective(criterio_detem_chaves_logs_backups,capacidade_acesso,possible_access_context).

ou_criterion_unit(critica,processa_dados_sensiveis_em_escala,criterio_processa_dados_sensiveis_em_escala).
ou_unit(criterio_processa_dados_sensiveis_em_escala,criterion(critica,processa_dados_sensiveis_em_escala),criterion_description,processing(dados_sensiveis,em_escala)).
ou_origin(criterio_processa_dados_sensiveis_em_escala,dm1_reviewed,criterion(critica,processa_dados_sensiveis_em_escala)).
ou_origin(criterio_processa_dados_sensiveis_em_escala,dm1_original,level(t_040c9c3750ee,lvl_processa_dados_sensiveis,4)).
ou_rationale(criterio_processa_dados_sensiveis_em_escala,"Processamento de dados sensíveis em escala preserva a qualificação textual sem criar limiar quantitativo.").
ou_perspective(criterio_processa_dados_sensiveis_em_escala,acao_prestacao).
ou_criterion_perspective(criterio_processa_dados_sensiveis_em_escala,acao_prestacao,action_context).
ou_perspective(criterio_processa_dados_sensiveis_em_escala,dados_sensiveis).
ou_criterion_perspective(criterio_processa_dados_sensiveis_em_escala,dados_sensiveis,object_under_assessment).

ou_criterion_unit(critica,impacto_sistemico,criterio_impacto_sistemico).
ou_unit(criterio_impacto_sistemico,criterion(critica,impacto_sistemico),criterion_description,impact_scope(sistemico)).
ou_origin(criterio_impacto_sistemico,dm1_reviewed,criterion(critica,impacto_sistemico)).
ou_origin(criterio_impacto_sistemico,dm1_original,level(t_040c9c3750ee,lvl_impacto_sistemico,5)).
ou_rationale(criterio_impacto_sistemico,"Impacto sistêmico é descrição da abrangência do impacto. Evento e resultado são distintos na COVeR; perda efetiva não é pressuposta.").
ou_perspective(criterio_impacto_sistemico,evento_impacto).
ou_criterion_perspective(criterio_impacto_sistemico,evento_impacto,impact_scope_under_assessment).
ou_perspective(criterio_impacto_sistemico,resultado_impacto).
ou_criterion_perspective(criterio_impacto_sistemico,resultado_impacto,outcome_scope_under_assessment).
ou_perspective(criterio_impacto_sistemico,bndes_sujeito_risco).
ou_criterion_perspective(criterio_impacto_sistemico,bndes_sujeito_risco,contextual_subject).

ou_unit(servico_01,clause(d_1ab55e662364,1),service_rationale,source_clause(d_1ab55e662364,1)).
ou_origin(servico_01,dm1_original,clause(d_1ab55e662364,1)).
ou_rationale(servico_01,"Hospedagem de ativos, continuidade e sigilo.").
ou_perspective(servico_01,capacidade_operacao).
ou_perspective(servico_01,ativo_informacao).
ou_perspective(servico_01,ativo_ti).
ou_perspective(servico_01,objetivo_protecao).
ou_unit(servico_02,clause(d_1ab55e662364,2),service_rationale,source_clause(d_1ab55e662364,2)).
ou_origin(servico_02,dm1_original,clause(d_1ab55e662364,2)).
ou_rationale(servico_02,"Custódia física e lógica de ativos.").
ou_perspective(servico_02,infraestrutura_ti).
ou_perspective(servico_02,ativo_ti).
ou_unit(servico_03,clause(d_1ab55e662364,3),service_rationale,source_clause(d_1ab55e662364,3)).
ou_origin(servico_03,dm1_original,clause(d_1ab55e662364,3)).
ou_rationale(servico_03,"Defesa contra perda e repositório, sem assumir eficácia.").
ou_perspective(servico_03,ativo_informacao).
ou_perspective(servico_03,objetivo_protecao).
ou_unit(servico_04,clause(d_1ab55e662364,4),service_rationale,source_clause(d_1ab55e662364,4)).
ou_origin(servico_04,dm1_original,clause(d_1ab55e662364,4)).
ou_rationale(servico_04,"Comprometimento potencial de múltiplos sistemas.").
ou_perspective(servico_04,ativo_ti).
ou_perspective(servico_04,evento_perda).
ou_unit(servico_05,clause(d_1ab55e662364,5),service_rationale,source_clause(d_1ab55e662364,5)).
ou_origin(servico_05,dm1_original,clause(d_1ab55e662364,5)).
ou_rationale(servico_05,"Controle de acesso institucional.").
ou_perspective(servico_05,capacidade_acesso).
ou_perspective(servico_05,ativo_ti).
ou_unit(servico_06,clause(d_1ab55e662364,6),service_rationale,source_clause(d_1ab55e662364,6)).
ou_origin(servico_06,dm1_original,clause(d_1ab55e662364,6)).
ou_rationale(servico_06,"Infraestrutura de confiança.").
ou_perspective(servico_06,infraestrutura_ti).
ou_perspective(servico_06,ativo_ti).
ou_unit(servico_07,clause(d_1ab55e662364,7),service_rationale,source_clause(d_1ab55e662364,7)).
ou_origin(servico_07,dm1_original,clause(d_1ab55e662364,7)).
ou_rationale(servico_07,"Código vulnerável e possível entrada.").
ou_perspective(servico_07,vulnerabilidade_ativo).
ou_perspective(servico_07,evento_ameaca).
ou_unit(servico_08,clause(d_1ab55e662364,8),service_rationale,source_clause(d_1ab55e662364,8)).
ou_origin(servico_08,dm1_original,clause(d_1ab55e662364,8)).
ou_rationale(servico_08,"Visibilidade e resposta a incidentes, não incidente ocorrido.").
ou_perspective(servico_08,capacidade_operacao).
ou_perspective(servico_08,evento_ameaca).
ou_unit(servico_09,clause(d_1ab55e662364,9),service_rationale,source_clause(d_1ab55e662364,9)).
ou_origin(servico_09,dm1_original,clause(d_1ab55e662364,9)).
ou_rationale(servico_09,"Possibilidade de interrupção ou sabotagem.").
ou_perspective(servico_09,capacidade_operacao).
ou_perspective(servico_09,evento_interrupcao).
ou_unit(servico_10,clause(d_1ab55e662364,10),service_rationale,source_clause(d_1ab55e662364,10)).
ou_origin(servico_10,dm1_original,clause(d_1ab55e662364,10)).
ou_rationale(servico_10,"Possível abuso de credenciais.").
ou_perspective(servico_10,capacidade_acesso).
ou_perspective(servico_10,evento_ameaca).
ou_unit(servico_11,clause(d_1ab55e662364,11),service_rationale,source_clause(d_1ab55e662364,11)).
ou_origin(servico_11,dm1_original,clause(d_1ab55e662364,11)).
ou_rationale(servico_11,"Acesso a dados sensíveis.").
ou_perspective(servico_11,capacidade_acesso).
ou_perspective(servico_11,dados_sensiveis).
ou_unit(servico_12,clause(d_1ab55e662364,12),service_rationale,source_clause(d_1ab55e662364,12)).
ou_origin(servico_12,dm1_original,clause(d_1ab55e662364,12)).
ou_rationale(servico_12,"Conhecimento de vulnerabilidades, não ameaça por si.").
ou_perspective(servico_12,vulnerabilidade_ativo).
ou_unit(servico_13,clause(d_1ab55e662364,13),service_rationale,source_clause(d_1ab55e662364,13)).
ou_origin(servico_13,dm1_original,clause(d_1ab55e662364,13)).
ou_rationale(servico_13,"Conhecimento de possíveis vetores de ataque.").
ou_perspective(servico_13,vulnerabilidade_ativo).
ou_perspective(servico_13,evento_ameaca).
ou_unit(servico_14,clause(d_1ab55e662364,14),service_rationale,source_clause(d_1ab55e662364,14)).
ou_origin(servico_14,dm1_original,clause(d_1ab55e662364,14)).
ou_rationale(servico_14,"Possibilidade de ocultar incidentes.").
ou_perspective(servico_14,capacidade_operacao).
ou_perspective(servico_14,evento_ameaca).
ou_unit(servico_15,clause(d_1ab55e662364,15),service_rationale,source_clause(d_1ab55e662364,15)).
ou_origin(servico_15,dm1_original,clause(d_1ab55e662364,15)).
ou_rationale(servico_15,"Operação de controles críticos.").
ou_perspective(servico_15,capacidade_operacao).
ou_perspective(servico_15,ativo_ti).
ou_unit(servico_16,clause(d_1ab55e662364,16),service_rationale,source_clause(d_1ab55e662364,16)).
ou_origin(servico_16,dm1_original,clause(d_1ab55e662364,16)).
ou_rationale(servico_16,"Controle da telemetria.").
ou_perspective(servico_16,capacidade_operacao).
ou_perspective(servico_16,ativo_informacao).
ou_unit(servico_17,clause(d_1ab55e662364,17),service_rationale,source_clause(d_1ab55e662364,17)).
ou_origin(servico_17,dm1_original,clause(d_1ab55e662364,17)).
ou_rationale(servico_17,"Engenharia social como ameaça potencial, não identidade do fornecedor.").
ou_perspective(servico_17,evento_ameaca).
ou_perspective(servico_17,ativo_informacao).
ou_unit(servico_18,clause(d_1ab55e662364,18),service_rationale,source_clause(d_1ab55e662364,18)).
ou_origin(servico_18,dm1_original,clause(d_1ab55e662364,18)).
ou_rationale(servico_18,"Exfiltração potencial.").
ou_perspective(servico_18,ativo_informacao).
ou_perspective(servico_18,evento_perda).
ou_unit(servico_19,clause(d_1ab55e662364,19),service_rationale,source_clause(d_1ab55e662364,19)).
ou_origin(servico_19,dm1_original,clause(d_1ab55e662364,19)).
ou_rationale(servico_19,"Backdoors e dependências são vetores possíveis, não fatos.").
ou_perspective(servico_19,vulnerabilidade_ativo).
ou_perspective(servico_19,evento_ameaca).
ou_unit(servico_20,clause(d_1ab55e662364,20),service_rationale,source_clause(d_1ab55e662364,20)).
ou_origin(servico_20,dm1_original,clause(d_1ab55e662364,20)).
ou_rationale(servico_20,"Portas de entrada potenciais.").
ou_perspective(servico_20,ativo_ti).
ou_perspective(servico_20,vulnerabilidade_ativo).
ou_unit(servico_21,clause(d_1ab55e662364,21),service_rationale,source_clause(d_1ab55e662364,21)).
ou_origin(servico_21,dm1_original,clause(d_1ab55e662364,21)).
ou_rationale(servico_21,"Superfície de ataque possível.").
ou_perspective(servico_21,ativo_ti).
ou_perspective(servico_21,evento_ameaca).
ou_unit(servico_22,clause(d_1ab55e662364,22),service_rationale,source_clause(d_1ab55e662364,22)).
ou_origin(servico_22,dm1_original,clause(d_1ab55e662364,22)).
ou_rationale(servico_22,"Acesso físico e sabotagem potencial.").
ou_perspective(servico_22,capacidade_acesso).
ou_perspective(servico_22,evento_ameaca).
ou_unit(servico_23,clause(d_1ab55e662364,23),service_rationale,source_clause(d_1ab55e662364,23)).
ou_origin(servico_23,dm1_original,clause(d_1ab55e662364,23)).
ou_rationale(servico_23,"Pivotagem e exposição potenciais.").
ou_perspective(servico_23,ativo_ti).
ou_perspective(servico_23,ativo_informacao).
ou_perspective(servico_23,evento_ameaca).
ou_unit(servico_24,clause(d_1ab55e662364,24),service_rationale,source_clause(d_1ab55e662364,24)).
ou_origin(servico_24,dm1_original,clause(d_1ab55e662364,24)).
ou_rationale(servico_24,"Indisponibilidade sistêmica ou sabotagem potencial.").
ou_perspective(servico_24,infraestrutura_ti).
ou_perspective(servico_24,evento_interrupcao).
ou_unit(servico_25,clause(d_1ab55e662364,25),service_rationale,source_clause(d_1ab55e662364,25)).
ou_origin(servico_25,dm1_original,clause(d_1ab55e662364,25)).
ou_rationale(servico_25,"Risco de indisponibilidade e interceptação potencial.").
ou_perspective(servico_25,infraestrutura_ti).
ou_perspective(servico_25,evento_interrupcao).
ou_perspective(servico_25,ativo_informacao).
ou_unmapped(contrato,"Instrumento contratual não tem classe específica na COVeR.").
ou_origin(contrato,dm1_original,element(qf_ad95c5a983a0)).
ou_unmapped(direito_auditoria,"Direito contratual não equivale a evento de auditoria.").
ou_origin(direito_auditoria,dm1_original,element(qf_ad95c5a983a0)).
ou_unmapped(seguro_responsabilidade_civil,"Instrumento de seguro não tem classe específica.").
ou_origin(seguro_responsabilidade_civil,dm1_original,element(qf_69bda7c1b507)).
ou_unmapped(bacen,"Regulador no DM1, sem papel de risco estabelecido.").
ou_origin(bacen,dm1_original,element(e_fca16b6c202d)).
ou_unmapped(cvm,"Regulador no DM1, sem papel de risco estabelecido.").
ou_origin(cvm,dm1_original,element(e_621724127de4)).
ou_unmapped(criticidade,"Escala ordinal BNDES preservada; não equivale a Risk, Value ou Likelihood.").
ou_origin(criticidade,dm1_original,element(t_f0e7414262aa)).
ou_unmapped(servico_relevante_categoria,"Relevância é classificação do DM1, não classe COVeR.").
ou_origin(servico_relevante_categoria,dm1_original,element(d_ceb39a3f800d)).
ou_unmapped(lgpd,"Tratamento e transferência de dados são critérios locais; COVeR não define obrigações LGPD.").
ou_origin(lgpd,dm1_original,element(qf_f4196e8230c0)).
ou_origin(matriz_hospeda_dados_ou_sistemas,dm1_original,clause(d_8d7009fa63c2,1)).
ou_origin(matriz_opera_identidade_redes_seguranca,dm1_original,clause(d_fcaf74b83512,1)).
ou_origin(matriz_processa_dados_pessoais_sigilosos,dm1_original,clause(d_76337ca1e176,1)).
ou_origin(matriz_acesso_privilegiado,dm1_original,clause(d_25173198ce02,1)).
ou_origin(matriz_pode_parar_servico_essencial,dm1_original,clause(d_ebb158a1cf34,1)).
ou_origin(matriz_apenas_suporte_administrativo,dm1_original,clause(d_718c1a0cb278,1)).

% ================================================================
% 5. Projecao COVeR: vocabulario, hierarquia e axiomas selecionados
% ================================================================
% Exact source facts from COVeR(2).pl; selection is not a replacement of the full ontology.
% Restrictions and unions retain direction, cardinality, and blank-node IDs.
% Source line links are based on the pinned SHA-256 above.
% No imported gUFO axioms are reconstructed.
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
cover_stereotype('GainEvent','EventType').
cover_stereotype('HazardousSituation','SituationType').
cover_stereotype('ImpactEvent','EventType').
cover_stereotype('ImpactfulOutcome','SituationType').
cover_stereotype('Intention','Category').
cover_stereotype('Likelihood','Category').
cover_stereotype('LossEvent','EventType').
cover_stereotype('LossSituation','SituationType').
cover_stereotype('MentalAspect','Category').
cover_stereotype('Mode','Category').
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
cover_stereotype('Situation','SituationType').
cover_stereotype('Substantial','Category').
cover_stereotype('ThreatAgent','RoleMixin').
cover_stereotype('ThreatCapability','RoleMixin').
cover_stereotype('ThreatEvent','EventType').
cover_stereotype('ThreatObject','RoleMixin').
cover_stereotype('TriggerEvent','EventType').
cover_stereotype('TriggeringLikelihood','Kind').
cover_stereotype('Trope','Category').
cover_stereotype('Value','Kind').
cover_stereotype('ValueAscExAnte','SubKind').
cover_stereotype('ValueAscription','Kind').
cover_stereotype('ValueAssessor','RoleMixin').
cover_stereotype('ValueEnabler','RoleMixin').
cover_stereotype('ValueEvent','EventType').
cover_stereotype('ValueExperience','EventType').
cover_stereotype('ValueObject','RoleMixin').
cover_stereotype('ValueSubject','RoleMixin').
cover_stereotype('Vulnerability','RoleMixin').
cover_ufo_parent('Agent','Object').
cover_ufo_parent('Endurant','Endurant').
cover_ufo_parent('Event','Event').
cover_ufo_parent('HazardousSituation','Situation').
cover_ufo_parent('ImpactfulOutcome','Situation').
cover_ufo_parent('LossSituation','Situation').
cover_ufo_parent('Mode','Aspect').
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
cover_class('GainEvent','Gain Event').
cover_class('HazardousSituation','Hazardous Situation').
cover_class('ImpactEvent','Impact Event').
cover_class('ImpactfulOutcome','Impactful Outcome').
cover_class('Intention','Intention').
cover_class('Likelihood','Likelihood').
cover_class('LossEvent','Loss Event').
cover_class('LossSituation','Loss Situation').
cover_class('MentalAspect','Mental Aspect').
cover_class('Mode','Mode').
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
cover_class('Situation','Situation').
cover_class('Substantial','Substantial').
cover_class('ThreatAgent','Threat Agent').
cover_class('ThreatCapability','Threat Capability').
cover_class('ThreatEvent','Threat Event').
cover_class('ThreatObject','Threat Object').
cover_class('TriggerEvent','Trigger Event').
cover_class('TriggeringLikelihood','Triggering Likelihood').
cover_class('Trope','Trope').
cover_class('Value','Value').
cover_class('ValueAscExAnte','Value Asc. Ex Ante').
cover_class('ValueAscription','Value Ascription').
cover_class('ValueAssessor','Value Assessor').
cover_class('ValueEnabler','Value Enabler').
cover_class('ValueEvent','Value Event').
cover_class('ValueExperience','Value Experience').
cover_class('ValueObject','Value Object').
cover_class('ValueSubject','Value Subject').
cover_class('Vulnerability','Vulnerability').
cover_property('directlyCauses','directly causes').
cover_property('dispositionHasExperienceValueAsc','dispositionHasExperienceValueAsc').
cover_property('experienceRiskAssessHasObjectRiskAssess','experienceRiskAssessHasObjectRiskAssess').
cover_property('experienceRiskAssessHasThreatCapability','experienceRiskAssessHasThreatCapability').
cover_property('experienceValueAscHasObjectValueAsc','experienceValueAscHasObjectValueAsc').
cover_property('hurtByLosEvent','hurt by los event').
cover_property('hurtByLossSituation','hurt by loss situation').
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
cover_direct_subclass('GainEvent','ImpactEvent').
cover_direct_subclass('ImpactEvent','ValueEvent').
cover_direct_subclass('Intention','MentalAspect').
cover_direct_subclass('Likelihood','Quality').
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
cover_direct_subclass('Substantial','Endurant').
cover_direct_subclass('ThreatAgent','Agent').
cover_direct_subclass('ThreatAgent','ThreatObject').
cover_direct_subclass('ThreatCapability','Capability').
cover_direct_subclass('ThreatEvent','RiskEvent').
cover_direct_subclass('ThreatEvent','TriggerEvent').
cover_direct_subclass('ThreatObject','ValueObject').
cover_direct_subclass('TriggerEvent','ValueEvent').
cover_direct_subclass('TriggeringLikelihood','Likelihood').
cover_direct_subclass('Value','Quality').
cover_direct_subclass('ValueAscExAnte','ValueAscription').
cover_direct_subclass('ValueAscription','Relator').
cover_direct_subclass('ValueAssessor','Agent').
cover_direct_subclass('ValueEnabler','Endurant').
cover_direct_subclass('ValueEvent','Event').
cover_direct_subclass('ValueExperience','Event').
cover_direct_subclass('ValueObject','Endurant').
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
cover_equivalent_expression(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb13')).
cover_equivalent_expression(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb40')).
cover_equivalent_expression(local('Substantial'),blank('n271c9a3afc3f4cd1901f402482adc9cbb7')).
cover_equivalent_expression(local('TriggerEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb16')).
cover_equivalent_expression(local('Trope'),blank('n271c9a3afc3f4cd1901f402482adc9cbb22')).
cover_equivalent_expression(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb28')).
cover_equivalent_expression(local('ValueEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb10')).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb1'),[iri('http://purl.org/nemo/gufo#IntrinsicMode'),iri('http://purl.org/nemo/gufo#ExtrinsicMode')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb10'),[local('TriggerEvent'),local('ImpactEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb13'),[local('GainEvent'),local('LossEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb16'),[local('ThreatEvent'),local('OpportunityEvent')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb22'),[local('Mode'),local('Quality')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb28'),[local('ExperienceValueAsc'),local('ObjectValueAsc')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb40'),[local('ExperienceRiskAssess'),local('ObjectRiskAssess')]).
cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb7'),[local('Object'),local('Agent')]).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb100'),iri('http://purl.org/nemo/gufo#inheresIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb103'),iri('http://purl.org/nemo/gufo#mediates')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb106'),iri('http://purl.org/nemo/gufo#participatedIn')).
cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb112'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')).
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
% The dependency closure includes classes needed by complete unions or restrictions.
% Missing independent gUFO axioms are not supplied or reconstructed.
cover_projection_scope('Action',core_or_ancestor).
cover_projection_scope('Agent',core_or_ancestor).
cover_projection_scope('Attack',core_or_ancestor).
cover_projection_scope('Capability',core_or_ancestor).
cover_projection_scope('CausalLikelihood',core_or_ancestor).
cover_projection_scope('Disposition',core_or_ancestor).
cover_projection_scope('Endurant',core_or_ancestor).
cover_projection_scope('Event',core_or_ancestor).
cover_projection_scope('ExperienceRiskAssess',core_or_ancestor).
cover_projection_scope('ExperienceValueAsc',core_or_ancestor).
cover_projection_scope('HazardousSituation',core_or_ancestor).
cover_projection_scope('ImpactEvent',core_or_ancestor).
cover_projection_scope('Intention',core_or_ancestor).
cover_projection_scope('Likelihood',core_or_ancestor).
cover_projection_scope('LossEvent',core_or_ancestor).
cover_projection_scope('LossSituation',core_or_ancestor).
cover_projection_scope('MentalAspect',core_or_ancestor).
cover_projection_scope('Mode',core_or_ancestor).
cover_projection_scope('ObjectAtRisk',core_or_ancestor).
cover_projection_scope('ObjectRiskAssess',core_or_ancestor).
cover_projection_scope('ObjectValueAsc',core_or_ancestor).
cover_projection_scope('Quality',core_or_ancestor).
cover_projection_scope('Relator',core_or_ancestor).
cover_projection_scope('Risk',core_or_ancestor).
cover_projection_scope('RiskAssessment',core_or_ancestor).
cover_projection_scope('RiskAssessor',core_or_ancestor).
cover_projection_scope('RiskEnabler',core_or_ancestor).
cover_projection_scope('RiskEvent',core_or_ancestor).
cover_projection_scope('RiskExperience',core_or_ancestor).
cover_projection_scope('RiskSubject',core_or_ancestor).
cover_projection_scope('Substantial',core_or_ancestor).
cover_projection_scope('ThreatAgent',core_or_ancestor).
cover_projection_scope('ThreatCapability',core_or_ancestor).
cover_projection_scope('ThreatEvent',core_or_ancestor).
cover_projection_scope('ThreatObject',core_or_ancestor).
cover_projection_scope('TriggerEvent',core_or_ancestor).
cover_projection_scope('TriggeringLikelihood',core_or_ancestor).
cover_projection_scope('Trope',core_or_ancestor).
cover_projection_scope('Value',core_or_ancestor).
cover_projection_scope('ValueAscExAnte',core_or_ancestor).
cover_projection_scope('ValueAscription',core_or_ancestor).
cover_projection_scope('ValueAssessor',core_or_ancestor).
cover_projection_scope('ValueEnabler',core_or_ancestor).
cover_projection_scope('ValueEvent',core_or_ancestor).
cover_projection_scope('ValueExperience',core_or_ancestor).
cover_projection_scope('ValueObject',core_or_ancestor).
cover_projection_scope('ValueSubject',core_or_ancestor).
cover_projection_scope('Vulnerability',core_or_ancestor).
cover_projection_scope('GainEvent',expression_dependency).
cover_projection_scope('ImpactfulOutcome',expression_dependency).
cover_projection_scope('Object',expression_dependency).
cover_projection_scope('OpportunityEvent',expression_dependency).
cover_projection_scope('Situation',expression_dependency).

cover_axiom_origin(cover_stereotype('Action','EventType'),cover_reference,line(20)).
cover_axiom_origin(cover_stereotype('Agent','Category'),cover_reference,line(21)).
cover_axiom_origin(cover_stereotype('Attack','EventType'),cover_reference,line(22)).
cover_axiom_origin(cover_stereotype('Capability','RoleMixin'),cover_reference,line(23)).
cover_axiom_origin(cover_stereotype('CausalLikelihood','Kind'),cover_reference,line(24)).
cover_axiom_origin(cover_stereotype('Disposition','Category'),cover_reference,line(25)).
cover_axiom_origin(cover_stereotype('Endurant','Category'),cover_reference,line(26)).
cover_axiom_origin(cover_stereotype('Event','EventType'),cover_reference,line(27)).
cover_axiom_origin(cover_stereotype('ExperienceRiskAssess','SubKind'),cover_reference,line(28)).
cover_axiom_origin(cover_stereotype('ExperienceValueAsc','SubKind'),cover_reference,line(29)).
cover_axiom_origin(cover_stereotype('GainEvent','EventType'),cover_reference,line(31)).
cover_axiom_origin(cover_stereotype('HazardousSituation','SituationType'),cover_reference,line(32)).
cover_axiom_origin(cover_stereotype('ImpactEvent','EventType'),cover_reference,line(33)).
cover_axiom_origin(cover_stereotype('ImpactfulOutcome','SituationType'),cover_reference,line(34)).
cover_axiom_origin(cover_stereotype('Intention','Category'),cover_reference,line(35)).
cover_axiom_origin(cover_stereotype('Likelihood','Category'),cover_reference,line(36)).
cover_axiom_origin(cover_stereotype('LossEvent','EventType'),cover_reference,line(38)).
cover_axiom_origin(cover_stereotype('LossSituation','SituationType'),cover_reference,line(39)).
cover_axiom_origin(cover_stereotype('MentalAspect','Category'),cover_reference,line(40)).
cover_axiom_origin(cover_stereotype('Mode','Category'),cover_reference,line(41)).
cover_axiom_origin(cover_stereotype('Object','Category'),cover_reference,line(43)).
cover_axiom_origin(cover_stereotype('ObjectAtRisk','RoleMixin'),cover_reference,line(44)).
cover_axiom_origin(cover_stereotype('ObjectRiskAssess','SubKind'),cover_reference,line(45)).
cover_axiom_origin(cover_stereotype('ObjectValueAsc','SubKind'),cover_reference,line(46)).
cover_axiom_origin(cover_stereotype('OpportunityEvent','EventType'),cover_reference,line(47)).
cover_axiom_origin(cover_stereotype('Quality','Category'),cover_reference,line(48)).
cover_axiom_origin(cover_stereotype('Relator','Category'),cover_reference,line(49)).
cover_axiom_origin(cover_stereotype('Risk','SubKind'),cover_reference,line(50)).
cover_axiom_origin(cover_stereotype('RiskAssessment','SubKind'),cover_reference,line(51)).
cover_axiom_origin(cover_stereotype('RiskAssessor','RoleMixin'),cover_reference,line(52)).
cover_axiom_origin(cover_stereotype('RiskEnabler','RoleMixin'),cover_reference,line(53)).
cover_axiom_origin(cover_stereotype('RiskEvent','EventType'),cover_reference,line(54)).
cover_axiom_origin(cover_stereotype('RiskExperience','EventType'),cover_reference,line(55)).
cover_axiom_origin(cover_stereotype('RiskSubject','RoleMixin'),cover_reference,line(56)).
cover_axiom_origin(cover_stereotype('Situation','SituationType'),cover_reference,line(58)).
cover_axiom_origin(cover_stereotype('Substantial','Category'),cover_reference,line(59)).
cover_axiom_origin(cover_stereotype('ThreatAgent','RoleMixin'),cover_reference,line(60)).
cover_axiom_origin(cover_stereotype('ThreatCapability','RoleMixin'),cover_reference,line(61)).
cover_axiom_origin(cover_stereotype('ThreatEvent','EventType'),cover_reference,line(62)).
cover_axiom_origin(cover_stereotype('ThreatObject','RoleMixin'),cover_reference,line(63)).
cover_axiom_origin(cover_stereotype('TriggerEvent','EventType'),cover_reference,line(64)).
cover_axiom_origin(cover_stereotype('TriggeringLikelihood','Kind'),cover_reference,line(65)).
cover_axiom_origin(cover_stereotype('Trope','Category'),cover_reference,line(66)).
cover_axiom_origin(cover_stereotype('Value','Kind'),cover_reference,line(68)).
cover_axiom_origin(cover_stereotype('ValueAscExAnte','SubKind'),cover_reference,line(70)).
cover_axiom_origin(cover_stereotype('ValueAscription','Kind'),cover_reference,line(72)).
cover_axiom_origin(cover_stereotype('ValueAssessor','RoleMixin'),cover_reference,line(74)).
cover_axiom_origin(cover_stereotype('ValueEnabler','RoleMixin'),cover_reference,line(75)).
cover_axiom_origin(cover_stereotype('ValueEvent','EventType'),cover_reference,line(76)).
cover_axiom_origin(cover_stereotype('ValueExperience','EventType'),cover_reference,line(77)).
cover_axiom_origin(cover_stereotype('ValueObject','RoleMixin'),cover_reference,line(78)).
cover_axiom_origin(cover_stereotype('ValueSubject','RoleMixin'),cover_reference,line(80)).
cover_axiom_origin(cover_stereotype('Vulnerability','RoleMixin'),cover_reference,line(81)).
cover_axiom_origin(cover_ufo_parent('Agent','Object'),cover_reference,line(82)).
cover_axiom_origin(cover_ufo_parent('Endurant','Endurant'),cover_reference,line(83)).
cover_axiom_origin(cover_ufo_parent('Event','Event'),cover_reference,line(84)).
cover_axiom_origin(cover_ufo_parent('HazardousSituation','Situation'),cover_reference,line(85)).
cover_axiom_origin(cover_ufo_parent('ImpactfulOutcome','Situation'),cover_reference,line(86)).
cover_axiom_origin(cover_ufo_parent('LossSituation','Situation'),cover_reference,line(87)).
cover_axiom_origin(cover_ufo_parent('Mode','Aspect'),cover_reference,line(88)).
cover_axiom_origin(cover_ufo_parent('Quality','Quality'),cover_reference,line(90)).
cover_axiom_origin(cover_ufo_parent('Relator','Relator'),cover_reference,line(91)).
cover_axiom_origin(cover_ufo_parent('Situation','Situation'),cover_reference,line(92)).
cover_axiom_origin(cover_ufo_parent('Substantial','Object'),cover_reference,line(93)).
cover_axiom_origin(cover_ufo_parent('Trope','Aspect'),cover_reference,line(94)).
cover_axiom_origin(cover_ufo_parent('ValueAssessor','FunctionalComplex'),cover_reference,line(95)).
cover_axiom_origin(cover_ufo_parent('ValueEnabler','FunctionalComplex'),cover_reference,line(96)).
cover_axiom_origin(cover_ufo_parent('ValueObject','FunctionalComplex'),cover_reference,line(97)).
cover_axiom_origin(cover_ufo_parent('ValueSubject','FunctionalComplex'),cover_reference,line(98)).
cover_axiom_origin(cover_ufo_parent('Vulnerability','IntrinsicMode'),cover_reference,line(99)).
cover_axiom_origin(cover_class('Action','Action'),cover_reference,line(104)).
cover_axiom_origin(cover_class('Agent','Agent'),cover_reference,line(105)).
cover_axiom_origin(cover_class('Attack','Attack'),cover_reference,line(106)).
cover_axiom_origin(cover_class('Capability','Capability'),cover_reference,line(107)).
cover_axiom_origin(cover_class('CausalLikelihood','Causal Likelihood'),cover_reference,line(108)).
cover_axiom_origin(cover_class('Disposition','Disposition'),cover_reference,line(109)).
cover_axiom_origin(cover_class('Endurant','Endurant'),cover_reference,line(110)).
cover_axiom_origin(cover_class('Event','Event'),cover_reference,line(111)).
cover_axiom_origin(cover_class('ExperienceRiskAssess','Experience Risk Assess.'),cover_reference,line(112)).
cover_axiom_origin(cover_class('ExperienceValueAsc','Experience Value Asc.'),cover_reference,line(113)).
cover_axiom_origin(cover_class('GainEvent','Gain Event'),cover_reference,line(115)).
cover_axiom_origin(cover_class('HazardousSituation','Hazardous Situation'),cover_reference,line(116)).
cover_axiom_origin(cover_class('ImpactEvent','Impact Event'),cover_reference,line(117)).
cover_axiom_origin(cover_class('ImpactfulOutcome','Impactful Outcome'),cover_reference,line(118)).
cover_axiom_origin(cover_class('Intention','Intention'),cover_reference,line(119)).
cover_axiom_origin(cover_class('Likelihood','Likelihood'),cover_reference,line(120)).
cover_axiom_origin(cover_class('LossEvent','Loss Event'),cover_reference,line(122)).
cover_axiom_origin(cover_class('LossSituation','Loss Situation'),cover_reference,line(123)).
cover_axiom_origin(cover_class('MentalAspect','Mental Aspect'),cover_reference,line(124)).
cover_axiom_origin(cover_class('Mode','Mode'),cover_reference,line(125)).
cover_axiom_origin(cover_class('Object','Object'),cover_reference,line(127)).
cover_axiom_origin(cover_class('ObjectAtRisk','Object at Risk'),cover_reference,line(128)).
cover_axiom_origin(cover_class('ObjectRiskAssess','Object Risk Assess.'),cover_reference,line(129)).
cover_axiom_origin(cover_class('ObjectValueAsc','Object Value Asc.'),cover_reference,line(130)).
cover_axiom_origin(cover_class('OpportunityEvent','Opportunity Event'),cover_reference,line(131)).
cover_axiom_origin(cover_class('Quality','Quality'),cover_reference,line(132)).
cover_axiom_origin(cover_class('Relator','Relator'),cover_reference,line(133)).
cover_axiom_origin(cover_class('Risk','Risk'),cover_reference,line(134)).
cover_axiom_origin(cover_class('RiskAssessment','Risk Assessment'),cover_reference,line(135)).
cover_axiom_origin(cover_class('RiskAssessor','Risk Assessor'),cover_reference,line(136)).
cover_axiom_origin(cover_class('RiskEnabler','Risk Enabler'),cover_reference,line(137)).
cover_axiom_origin(cover_class('RiskEvent','Risk Event'),cover_reference,line(138)).
cover_axiom_origin(cover_class('RiskExperience','Risk Experience'),cover_reference,line(139)).
cover_axiom_origin(cover_class('RiskSubject','Risk Subject'),cover_reference,line(140)).
cover_axiom_origin(cover_class('Situation','Situation'),cover_reference,line(142)).
cover_axiom_origin(cover_class('Substantial','Substantial'),cover_reference,line(143)).
cover_axiom_origin(cover_class('ThreatAgent','Threat Agent'),cover_reference,line(144)).
cover_axiom_origin(cover_class('ThreatCapability','Threat Capability'),cover_reference,line(145)).
cover_axiom_origin(cover_class('ThreatEvent','Threat Event'),cover_reference,line(146)).
cover_axiom_origin(cover_class('ThreatObject','Threat Object'),cover_reference,line(147)).
cover_axiom_origin(cover_class('TriggerEvent','Trigger Event'),cover_reference,line(148)).
cover_axiom_origin(cover_class('TriggeringLikelihood','Triggering Likelihood'),cover_reference,line(149)).
cover_axiom_origin(cover_class('Trope','Trope'),cover_reference,line(150)).
cover_axiom_origin(cover_class('Value','Value'),cover_reference,line(152)).
cover_axiom_origin(cover_class('ValueAscExAnte','Value Asc. Ex Ante'),cover_reference,line(154)).
cover_axiom_origin(cover_class('ValueAscription','Value Ascription'),cover_reference,line(156)).
cover_axiom_origin(cover_class('ValueAssessor','Value Assessor'),cover_reference,line(158)).
cover_axiom_origin(cover_class('ValueEnabler','Value Enabler'),cover_reference,line(159)).
cover_axiom_origin(cover_class('ValueEvent','Value Event'),cover_reference,line(160)).
cover_axiom_origin(cover_class('ValueExperience','Value Experience'),cover_reference,line(161)).
cover_axiom_origin(cover_class('ValueObject','Value Object'),cover_reference,line(162)).
cover_axiom_origin(cover_class('ValueSubject','Value Subject'),cover_reference,line(164)).
cover_axiom_origin(cover_class('Vulnerability','Vulnerability'),cover_reference,line(165)).
cover_axiom_origin(cover_property('directlyCauses','directly causes'),cover_reference,line(166)).
cover_axiom_origin(cover_property('dispositionHasExperienceValueAsc','dispositionHasExperienceValueAsc'),cover_reference,line(167)).
cover_axiom_origin(cover_property('experienceRiskAssessHasObjectRiskAssess','experienceRiskAssessHasObjectRiskAssess'),cover_reference,line(168)).
cover_axiom_origin(cover_property('experienceRiskAssessHasThreatCapability','experienceRiskAssessHasThreatCapability'),cover_reference,line(169)).
cover_axiom_origin(cover_property('experienceValueAscHasObjectValueAsc','experienceValueAscHasObjectValueAsc'),cover_reference,line(170)).
cover_axiom_origin(cover_property('hurtByLosEvent','hurt by los event'),cover_reference,line(171)).
cover_axiom_origin(cover_property('hurtByLossSituation','hurt by loss situation'),cover_reference,line(172)).
cover_axiom_origin(cover_property('impacts_1','impacts'),cover_reference,line(174)).
cover_axiom_origin(cover_property('intentionHasExperienceRiskAssess','intentionHasExperienceRiskAssess'),cover_reference,line(175)).
cover_axiom_origin(cover_property('intentionHasExperienceValueAsc','intentionHasExperienceValueAsc'),cover_reference,line(176)).
cover_axiom_origin(cover_property('involves_1','involves'),cover_reference,line(177)).
cover_axiom_origin(cover_property('involves_4','involves'),cover_reference,line(178)).
cover_axiom_origin(cover_property('isPartOfRiskExperience','is part of risk experience'),cover_reference,line(179)).
cover_axiom_origin(cover_property('valueEventHasValueExperience','valueEventHasValueExperience'),cover_reference,line(180)).
cover_axiom_origin(cover_property('vulnerabilityHasExperienceRiskAssess','vulnerabilityHasExperienceRiskAssess'),cover_reference,line(181)).
cover_axiom_origin(cover_direct_subclass('Action','Event'),cover_reference,line(182)).
cover_axiom_origin(cover_direct_subclass('Agent','Substantial'),cover_reference,line(183)).
cover_axiom_origin(cover_direct_subclass('Attack','Action'),cover_reference,line(184)).
cover_axiom_origin(cover_direct_subclass('Attack','ThreatEvent'),cover_reference,line(185)).
cover_axiom_origin(cover_direct_subclass('Capability','Disposition'),cover_reference,line(186)).
cover_axiom_origin(cover_direct_subclass('CausalLikelihood','Likelihood'),cover_reference,line(187)).
cover_axiom_origin(cover_direct_subclass('Disposition','Mode'),cover_reference,line(188)).
cover_axiom_origin(cover_direct_subclass('ExperienceRiskAssess','ExperienceValueAsc'),cover_reference,line(189)).
cover_axiom_origin(cover_direct_subclass('ExperienceRiskAssess','RiskAssessment'),cover_reference,line(190)).
cover_axiom_origin(cover_direct_subclass('ExperienceValueAsc','ValueAscription'),cover_reference,line(191)).
cover_axiom_origin(cover_direct_subclass('GainEvent','ImpactEvent'),cover_reference,line(193)).
cover_axiom_origin(cover_direct_subclass('ImpactEvent','ValueEvent'),cover_reference,line(194)).
cover_axiom_origin(cover_direct_subclass('Intention','MentalAspect'),cover_reference,line(195)).
cover_axiom_origin(cover_direct_subclass('Likelihood','Quality'),cover_reference,line(196)).
cover_axiom_origin(cover_direct_subclass('LossEvent','ImpactEvent'),cover_reference,line(198)).
cover_axiom_origin(cover_direct_subclass('LossEvent','RiskEvent'),cover_reference,line(199)).
cover_axiom_origin(cover_direct_subclass('MentalAspect','Mode'),cover_reference,line(200)).
cover_axiom_origin(cover_direct_subclass('Mode','Trope'),cover_reference,line(201)).
cover_axiom_origin(cover_direct_subclass('Object','Substantial'),cover_reference,line(202)).
cover_axiom_origin(cover_direct_subclass('ObjectAtRisk','ValueObject'),cover_reference,line(203)).
cover_axiom_origin(cover_direct_subclass('ObjectRiskAssess','ObjectValueAsc'),cover_reference,line(204)).
cover_axiom_origin(cover_direct_subclass('ObjectRiskAssess','RiskAssessment'),cover_reference,line(205)).
cover_axiom_origin(cover_direct_subclass('ObjectValueAsc','ValueAscription'),cover_reference,line(206)).
cover_axiom_origin(cover_direct_subclass('OpportunityEvent','TriggerEvent'),cover_reference,line(207)).
cover_axiom_origin(cover_direct_subclass('Quality','Trope'),cover_reference,line(208)).
cover_axiom_origin(cover_direct_subclass('Risk','Value'),cover_reference,line(209)).
cover_axiom_origin(cover_direct_subclass('RiskAssessment','ValueAscExAnte'),cover_reference,line(210)).
cover_axiom_origin(cover_direct_subclass('RiskAssessor','ValueAssessor'),cover_reference,line(211)).
cover_axiom_origin(cover_direct_subclass('RiskEnabler','ValueEnabler'),cover_reference,line(212)).
cover_axiom_origin(cover_direct_subclass('RiskEvent','ValueEvent'),cover_reference,line(213)).
cover_axiom_origin(cover_direct_subclass('RiskExperience','ValueExperience'),cover_reference,line(214)).
cover_axiom_origin(cover_direct_subclass('RiskSubject','ValueSubject'),cover_reference,line(215)).
cover_axiom_origin(cover_direct_subclass('Substantial','Endurant'),cover_reference,line(217)).
cover_axiom_origin(cover_direct_subclass('ThreatAgent','Agent'),cover_reference,line(218)).
cover_axiom_origin(cover_direct_subclass('ThreatAgent','ThreatObject'),cover_reference,line(219)).
cover_axiom_origin(cover_direct_subclass('ThreatCapability','Capability'),cover_reference,line(220)).
cover_axiom_origin(cover_direct_subclass('ThreatEvent','RiskEvent'),cover_reference,line(221)).
cover_axiom_origin(cover_direct_subclass('ThreatEvent','TriggerEvent'),cover_reference,line(222)).
cover_axiom_origin(cover_direct_subclass('ThreatObject','ValueObject'),cover_reference,line(223)).
cover_axiom_origin(cover_direct_subclass('TriggerEvent','ValueEvent'),cover_reference,line(224)).
cover_axiom_origin(cover_direct_subclass('TriggeringLikelihood','Likelihood'),cover_reference,line(225)).
cover_axiom_origin(cover_direct_subclass('Value','Quality'),cover_reference,line(227)).
cover_axiom_origin(cover_direct_subclass('ValueAscExAnte','ValueAscription'),cover_reference,line(229)).
cover_axiom_origin(cover_direct_subclass('ValueAscription','Relator'),cover_reference,line(231)).
cover_axiom_origin(cover_direct_subclass('ValueAssessor','Agent'),cover_reference,line(233)).
cover_axiom_origin(cover_direct_subclass('ValueEnabler','Endurant'),cover_reference,line(234)).
cover_axiom_origin(cover_direct_subclass('ValueEvent','Event'),cover_reference,line(235)).
cover_axiom_origin(cover_direct_subclass('ValueExperience','Event'),cover_reference,line(236)).
cover_axiom_origin(cover_direct_subclass('ValueObject','Endurant'),cover_reference,line(237)).
cover_axiom_origin(cover_direct_subclass('ValueSubject','Agent'),cover_reference,line(239)).
cover_axiom_origin(cover_direct_subclass('Vulnerability','Disposition'),cover_reference,line(240)).
cover_axiom_origin(cover_property_domain('directlyCauses','ValueEvent'),cover_reference,line(241)).
cover_axiom_origin(cover_property_range('directlyCauses','ValueEvent'),cover_reference,line(242)).
cover_axiom_origin(cover_property_domain('dispositionHasExperienceValueAsc','Disposition'),cover_reference,line(243)).
cover_axiom_origin(cover_property_range('dispositionHasExperienceValueAsc','ExperienceValueAsc'),cover_reference,line(244)).
cover_axiom_origin(cover_property_domain('experienceRiskAssessHasObjectRiskAssess','ExperienceRiskAssess'),cover_reference,line(245)).
cover_axiom_origin(cover_property_range('experienceRiskAssessHasObjectRiskAssess','ObjectRiskAssess'),cover_reference,line(246)).
cover_axiom_origin(cover_property_domain('experienceRiskAssessHasThreatCapability','ExperienceRiskAssess'),cover_reference,line(247)).
cover_axiom_origin(cover_property_range('experienceRiskAssessHasThreatCapability','ThreatCapability'),cover_reference,line(248)).
cover_axiom_origin(cover_property_domain('experienceValueAscHasObjectValueAsc','ExperienceValueAsc'),cover_reference,line(249)).
cover_axiom_origin(cover_property_range('experienceValueAscHasObjectValueAsc','ObjectValueAsc'),cover_reference,line(250)).
cover_axiom_origin(cover_property_domain('hurtByLosEvent','Intention'),cover_reference,line(251)).
cover_axiom_origin(cover_property_range('hurtByLosEvent','LossEvent'),cover_reference,line(252)).
cover_axiom_origin(cover_property_domain('hurtByLossSituation','Intention'),cover_reference,line(253)).
cover_axiom_origin(cover_property_range('hurtByLossSituation','LossSituation'),cover_reference,line(254)).
cover_axiom_origin(cover_property_domain('impacts_1','ImpactEvent'),cover_reference,line(257)).
cover_axiom_origin(cover_property_range('impacts_1','Intention'),cover_reference,line(258)).
cover_axiom_origin(cover_property_domain('intentionHasExperienceRiskAssess','Intention'),cover_reference,line(259)).
cover_axiom_origin(cover_property_range('intentionHasExperienceRiskAssess','ExperienceRiskAssess'),cover_reference,line(260)).
cover_axiom_origin(cover_property_domain('intentionHasExperienceValueAsc','Intention'),cover_reference,line(261)).
cover_axiom_origin(cover_property_range('intentionHasExperienceValueAsc','ExperienceValueAsc'),cover_reference,line(262)).
cover_axiom_origin(cover_property_domain('involves_1','ExperienceRiskAssess'),cover_reference,line(263)).
cover_axiom_origin(cover_property_range('involves_1','RiskExperience'),cover_reference,line(264)).
cover_axiom_origin(cover_property_domain('involves_4','ExperienceValueAsc'),cover_reference,line(265)).
cover_axiom_origin(cover_property_range('involves_4','ValueExperience'),cover_reference,line(266)).
cover_axiom_origin(cover_property_domain('isPartOfRiskExperience','RiskEvent'),cover_reference,line(267)).
cover_axiom_origin(cover_property_range('isPartOfRiskExperience','RiskExperience'),cover_reference,line(268)).
cover_axiom_origin(cover_property_domain('valueEventHasValueExperience','ValueEvent'),cover_reference,line(269)).
cover_axiom_origin(cover_property_range('valueEventHasValueExperience','ValueExperience'),cover_reference,line(270)).
cover_axiom_origin(cover_property_domain('vulnerabilityHasExperienceRiskAssess','Vulnerability'),cover_reference,line(271)).
cover_axiom_origin(cover_property_range('vulnerabilityHasExperienceRiskAssess','ExperienceRiskAssess'),cover_reference,line(272)).
cover_axiom_origin(cover_equivalent_expression(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb13')),cover_reference,line(1051)).
cover_axiom_origin(cover_equivalent_expression(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb40')),cover_reference,line(1052)).
cover_axiom_origin(cover_equivalent_expression(local('Substantial'),blank('n271c9a3afc3f4cd1901f402482adc9cbb7')),cover_reference,line(1053)).
cover_axiom_origin(cover_equivalent_expression(local('TriggerEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb16')),cover_reference,line(1054)).
cover_axiom_origin(cover_equivalent_expression(local('Trope'),blank('n271c9a3afc3f4cd1901f402482adc9cbb22')),cover_reference,line(1055)).
cover_axiom_origin(cover_equivalent_expression(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb28')),cover_reference,line(1057)).
cover_axiom_origin(cover_equivalent_expression(local('ValueEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb10')),cover_reference,line(1058)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb1'),[iri('http://purl.org/nemo/gufo#IntrinsicMode'),iri('http://purl.org/nemo/gufo#ExtrinsicMode')]),cover_reference,line(1059)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb10'),[local('TriggerEvent'),local('ImpactEvent')]),cover_reference,line(1060)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb13'),[local('GainEvent'),local('LossEvent')]),cover_reference,line(1061)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb16'),[local('ThreatEvent'),local('OpportunityEvent')]),cover_reference,line(1062)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb22'),[local('Mode'),local('Quality')]),cover_reference,line(1063)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb28'),[local('ExperienceValueAsc'),local('ObjectValueAsc')]),cover_reference,line(1064)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb40'),[local('ExperienceRiskAssess'),local('ObjectRiskAssess')]),cover_reference,line(1066)).
cover_axiom_origin(cover_union(blank('n271c9a3afc3f4cd1901f402482adc9cbb7'),[local('Object'),local('Agent')]),cover_reference,line(1067)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb100'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1068)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb103'),iri('http://purl.org/nemo/gufo#mediates')),cover_reference,line(1069)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb106'),iri('http://purl.org/nemo/gufo#participatedIn')),cover_reference,line(1070)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb112'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')),cover_reference,line(1071)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb44'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1073)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb46'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1074)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb48'),iri('http://purl.org/nemo/gufo#contributedToTrigger')),cover_reference,line(1075)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb51'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1076)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb53'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1077)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb55'),iri('http://purl.org/nemo/gufo#manifestedIn')),cover_reference,line(1078)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb57'),iri('http://purl.org/nemo/gufo#contributedToTrigger')),cover_reference,line(1079)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb60'),iri('http://purl.org/nemo/gufo#historicallyDependsOn')),cover_reference,line(1080)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb63'),iri('http://purl.org/nemo/gufo#broughtAbout')),cover_reference,line(1081)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb66'),iri('http://purl.org/nemo/gufo#participatedIn')),cover_reference,line(1082)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb70'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1083)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb73'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1084)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb77'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1085)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb81'),iri('http://purl.org/nemo/gufo#mediates')),cover_reference,line(1086)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb84'),iri('http://purl.org/nemo/gufo#inheresIn')),cover_reference,line(1087)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb87'),iri('http://purl.org/nemo/gufo#mediates')),cover_reference,line(1088)).
cover_axiom_origin(cover_inverse_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb97'),iri('http://purl.org/nemo/gufo#mediates')),cover_reference,line(1089)).
cover_axiom_origin(cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb19'),[local('Mode'),local('Quality')]),cover_reference,line(1090)).
cover_axiom_origin(cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb25'),[local('ExperienceValueAsc'),local('ObjectValueAsc')]),cover_reference,line(1091)).
cover_axiom_origin(cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb37'),[local('ExperienceRiskAssess'),local('ObjectRiskAssess')]),cover_reference,line(1093)).
cover_axiom_origin(cover_all_disjoint_axiom(blank('n271c9a3afc3f4cd1901f402482adc9cbb4'),[local('Object'),local('Agent')]),cover_reference,line(1094)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb101'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueAscription')),cover_reference,line(1095)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb102'),blank('n271c9a3afc3f4cd1901f402482adc9cbb103'),some_values_from,local('ObjectValueAsc'),none),cover_reference,line(1096)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb104'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueObject')),cover_reference,line(1097)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb105'),blank('n271c9a3afc3f4cd1901f402482adc9cbb106'),some_values_from,local('ValueSubject'),none),cover_reference,line(1098)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb107'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none),cover_reference,line(1099)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb108'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none),cover_reference,line(1100)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb109'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueExperience'),none),cover_reference,line(1101)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb110'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ValueEvent'),none),cover_reference,line(1102)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb111'),blank('n271c9a3afc3f4cd1901f402482adc9cbb112'),some_values_from,local('TriggerEvent'),none),cover_reference,line(1103)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb113'),iri('http://purl.org/nemo/gufo#historicallyDependsOn'),some_values_from,local('ImpactEvent'),none),cover_reference,line(1104)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb116'),iri('http://purl.org/nemo/gufo#broughtAbout'),max_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ImpactfulOutcome')),cover_reference,line(1106)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb43'),blank('n271c9a3afc3f4cd1901f402482adc9cbb44'),some_values_from,local('Intention'),none),cover_reference,line(1107)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb45'),blank('n271c9a3afc3f4cd1901f402482adc9cbb46'),some_values_from,local('Intention'),none),cover_reference,line(1108)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb47'),blank('n271c9a3afc3f4cd1901f402482adc9cbb48'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Situation')),cover_reference,line(1109)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb49'),iri('http://purl.org/nemo/gufo#broughtAbout'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Situation')),cover_reference,line(1110)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb50'),blank('n271c9a3afc3f4cd1901f402482adc9cbb51'),some_values_from,local('Disposition'),none),cover_reference,line(1111)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb52'),blank('n271c9a3afc3f4cd1901f402482adc9cbb53'),some_values_from,local('Disposition'),none),cover_reference,line(1112)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb54'),blank('n271c9a3afc3f4cd1901f402482adc9cbb55'),some_values_from,local('Disposition'),none),cover_reference,line(1113)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb56'),blank('n271c9a3afc3f4cd1901f402482adc9cbb57'),some_values_from,local('HazardousSituation'),none),cover_reference,line(1114)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb58'),iri('http://purl.org/nemo/gufo#contributedToTrigger'),some_values_from,local('ThreatEvent'),none),cover_reference,line(1115)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb59'),blank('n271c9a3afc3f4cd1901f402482adc9cbb60'),some_values_from,local('ThreatEvent'),none),cover_reference,line(1116)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb61'),iri('http://purl.org/nemo/gufo#historicallyDependsOn'),some_values_from,local('LossEvent'),none),cover_reference,line(1117)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb62'),blank('n271c9a3afc3f4cd1901f402482adc9cbb63'),some_values_from,local('LossEvent'),none),cover_reference,line(1118)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb64'),iri('http://purl.org/nemo/gufo#broughtAbout'),max_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('LossSituation')),cover_reference,line(1119)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb65'),blank('n271c9a3afc3f4cd1901f402482adc9cbb66'),some_values_from,local('RiskSubject'),none),cover_reference,line(1120)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb67'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none),cover_reference,line(1121)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb68'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskEvent'),none),cover_reference,line(1122)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb69'),blank('n271c9a3afc3f4cd1901f402482adc9cbb70'),some_values_from,local('Vulnerability'),none),cover_reference,line(1123)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb71'),iri('http://purl.org/nemo/gufo#manifestedIn'),some_values_from,local('RiskEvent'),none),cover_reference,line(1124)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb72'),blank('n271c9a3afc3f4cd1901f402482adc9cbb73'),some_values_from,local('Vulnerability'),none),cover_reference,line(1125)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb74'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('LossEvent'),none),cover_reference,line(1126)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb75'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('ThreatEvent'),none),cover_reference,line(1127)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb76'),blank('n271c9a3afc3f4cd1901f402482adc9cbb77'),some_values_from,local('ThreatCapability'),none),cover_reference,line(1128)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb78'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ThreatObject')),cover_reference,line(1129)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb79'),iri('http://purl.org/nemo/gufo#manifestedIn'),some_values_from,local('ThreatEvent'),none),cover_reference,line(1130)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb80'),blank('n271c9a3afc3f4cd1901f402482adc9cbb81'),some_values_from,local('RiskAssessment'),none),cover_reference,line(1131)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb82'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('RiskAssessor')),cover_reference,line(1132)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb83'),blank('n271c9a3afc3f4cd1901f402482adc9cbb84'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Risk')),cover_reference,line(1133)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb85'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('RiskAssessment')),cover_reference,line(1134)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb86'),blank('n271c9a3afc3f4cd1901f402482adc9cbb87'),some_values_from,local('ObjectRiskAssess'),none),cover_reference,line(1135)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb88'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ObjectAtRisk')),cover_reference,line(1136)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb89'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none),cover_reference,line(1137)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb90'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none),cover_reference,line(1138)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb91'),iri('http://purl.org/nemo/gufo#participatedIn'),some_values_from,local('RiskExperience'),none),cover_reference,line(1139)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb92'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')),cover_reference,line(1140)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb93'),iri('http://purl.org/nemo/gufo#inheresIn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('SituationType')),cover_reference,line(1141)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb94'),iri('http://purl.org/nemo/gufo#externallyDependsOn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')),cover_reference,line(1142)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb95'),iri('http://purl.org/nemo/gufo#externallyDependsOn'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('EventType')),cover_reference,line(1143)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb96'),blank('n271c9a3afc3f4cd1901f402482adc9cbb97'),some_values_from,local('ValueAscription'),none),cover_reference,line(1144)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb98'),iri('http://purl.org/nemo/gufo#mediates'),min_qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('ValueAssessor')),cover_reference,line(1145)).
cover_axiom_origin(cover_owl_restriction(blank('n271c9a3afc3f4cd1901f402482adc9cbb99'),blank('n271c9a3afc3f4cd1901f402482adc9cbb100'),qualified_cardinality,literal('1','http://www.w3.org/2001/XMLSchema#nonNegativeInteger',''),local('Value')),cover_reference,line(1146)).
cover_axiom_origin(cover_anonymous_superclass(local('CausalLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb92')),cover_reference,line(1147)).
cover_axiom_origin(cover_anonymous_superclass(local('CausalLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb95')),cover_reference,line(1148)).
cover_axiom_origin(cover_anonymous_superclass(local('Event'),blank('n271c9a3afc3f4cd1901f402482adc9cbb47')),cover_reference,line(1149)).
cover_axiom_origin(cover_anonymous_superclass(local('Event'),blank('n271c9a3afc3f4cd1901f402482adc9cbb49')),cover_reference,line(1150)).
cover_axiom_origin(cover_anonymous_superclass(local('HazardousSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb58')),cover_reference,line(1151)).
cover_axiom_origin(cover_anonymous_superclass(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb111')),cover_reference,line(1152)).
cover_axiom_origin(cover_anonymous_superclass(local('ImpactEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb116')),cover_reference,line(1153)).
cover_axiom_origin(cover_anonymous_superclass(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb59')),cover_reference,line(1155)).
cover_axiom_origin(cover_anonymous_superclass(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb64')),cover_reference,line(1156)).
cover_axiom_origin(cover_anonymous_superclass(local('LossSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb62')),cover_reference,line(1157)).
cover_axiom_origin(cover_anonymous_superclass(local('Mode'),blank('n271c9a3afc3f4cd1901f402482adc9cbb1')),cover_reference,line(1158)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb72')),cover_reference,line(1159)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb74')),cover_reference,line(1160)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb86')),cover_reference,line(1161)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb91')),cover_reference,line(1162)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectRiskAssess'),blank('n271c9a3afc3f4cd1901f402482adc9cbb88')),cover_reference,line(1163)).
cover_axiom_origin(cover_anonymous_superclass(local('ObjectValueAsc'),blank('n271c9a3afc3f4cd1901f402482adc9cbb104')),cover_reference,line(1164)).
cover_axiom_origin(cover_anonymous_superclass(local('Risk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb85')),cover_reference,line(1165)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb82')),cover_reference,line(1166)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb83')),cover_reference,line(1167)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskAssessor'),blank('n271c9a3afc3f4cd1901f402482adc9cbb80')),cover_reference,line(1168)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb68')),cover_reference,line(1169)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb69')),cover_reference,line(1170)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb90')),cover_reference,line(1171)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskExperience'),blank('n271c9a3afc3f4cd1901f402482adc9cbb65')),cover_reference,line(1172)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb43')),cover_reference,line(1173)).
cover_axiom_origin(cover_anonymous_superclass(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb67')),cover_reference,line(1174)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb78')),cover_reference,line(1175)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb79')),cover_reference,line(1176)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb56')),cover_reference,line(1177)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb61')),cover_reference,line(1178)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb75')),cover_reference,line(1179)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb76')),cover_reference,line(1180)).
cover_axiom_origin(cover_anonymous_superclass(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb89')),cover_reference,line(1181)).
cover_axiom_origin(cover_anonymous_superclass(local('TriggerEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb113')),cover_reference,line(1182)).
cover_axiom_origin(cover_anonymous_superclass(local('TriggeringLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb93')),cover_reference,line(1183)).
cover_axiom_origin(cover_anonymous_superclass(local('TriggeringLikelihood'),blank('n271c9a3afc3f4cd1901f402482adc9cbb94')),cover_reference,line(1184)).
cover_axiom_origin(cover_anonymous_superclass(local('Value'),blank('n271c9a3afc3f4cd1901f402482adc9cbb101')),cover_reference,line(1185)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb98')),cover_reference,line(1186)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueAscription'),blank('n271c9a3afc3f4cd1901f402482adc9cbb99')),cover_reference,line(1187)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueAssessor'),blank('n271c9a3afc3f4cd1901f402482adc9cbb96')),cover_reference,line(1188)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb108')),cover_reference,line(1189)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb110')),cover_reference,line(1190)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueEnabler'),blank('n271c9a3afc3f4cd1901f402482adc9cbb52')),cover_reference,line(1191)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb54')),cover_reference,line(1192)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueExperience'),blank('n271c9a3afc3f4cd1901f402482adc9cbb105')),cover_reference,line(1193)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb102')),cover_reference,line(1194)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb109')),cover_reference,line(1195)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb50')),cover_reference,line(1196)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb107')),cover_reference,line(1197)).
cover_axiom_origin(cover_anonymous_superclass(local('ValueSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb45')),cover_reference,line(1198)).
cover_axiom_origin(cover_anonymous_superclass(local('Vulnerability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb71')),cover_reference,line(1199)).

% ================================================================
% 6. Relacoes ontologicas de referencia e estruturas do risco
% ================================================================
% Schema mechanisms: exact restriction relations, not new causal assertions.
% The schema below exposes the OWL restrictions of the selected source,
% including inverse orientation and original qualifier.
risk_schema_mechanism(risco_inere_avaliacao,'Risk',blank('n271c9a3afc3f4cd1901f402482adc9cbb85')).
ou_origin(risco_inere_avaliacao,cover_reference,restriction(local('Risk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb85'))).
ou_rationale(risco_inere_avaliacao,"Risco como qualidade de uma avaliação, distinto de evento e de classificação ordinal.").
risk_schema_mechanism(avaliacao_medeia_avaliador,'RiskAssessment',blank('n271c9a3afc3f4cd1901f402482adc9cbb82')).
ou_origin(avaliacao_medeia_avaliador,cover_reference,restriction(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb82'))).
ou_rationale(avaliacao_medeia_avaliador,"Avaliação medeia avaliador.").
risk_schema_mechanism(avaliacao_tem_risco,'RiskAssessment',blank('n271c9a3afc3f4cd1901f402482adc9cbb83')).
ou_origin(avaliacao_tem_risco,cover_reference,restriction(local('RiskAssessment'),blank('n271c9a3afc3f4cd1901f402482adc9cbb83'))).
ou_rationale(avaliacao_tem_risco,"Restrição de cardinalidade qualificada da avaliação relativa à qualidade Risk.").
risk_schema_mechanism(avaliacao_objeto_medeia_objeto,'ObjectRiskAssess',blank('n271c9a3afc3f4cd1901f402482adc9cbb88')).
ou_origin(avaliacao_objeto_medeia_objeto,cover_reference,restriction(local('ObjectRiskAssess'),blank('n271c9a3afc3f4cd1901f402482adc9cbb88'))).
ou_rationale(avaliacao_objeto_medeia_objeto,"Avaliação de objeto medeia objeto em risco.").
risk_schema_mechanism(objeto_tem_vulnerabilidade,'ObjectAtRisk',blank('n271c9a3afc3f4cd1901f402482adc9cbb72')).
ou_origin(objeto_tem_vulnerabilidade,cover_reference,restriction(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb72'))).
ou_rationale(objeto_tem_vulnerabilidade,"A restrição inversa de inheresIn liga objeto em risco a Vulnerability.").
risk_schema_mechanism(vulnerabilidade_manifesta_evento,'Vulnerability',blank('n271c9a3afc3f4cd1901f402482adc9cbb71')).
ou_origin(vulnerabilidade_manifesta_evento,cover_reference,restriction(local('Vulnerability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb71'))).
ou_rationale(vulnerabilidade_manifesta_evento,"Vulnerabilidade e manifestação em evento de risco.").
risk_schema_mechanism(ameaca_tem_capacidade,'ThreatObject',blank('n271c9a3afc3f4cd1901f402482adc9cbb76')).
ou_origin(ameaca_tem_capacidade,cover_reference,restriction(local('ThreatObject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb76'))).
ou_rationale(ameaca_tem_capacidade,"Fonte de ameaça com capacidade de ameaça.").
risk_schema_mechanism(capacidade_manifesta_ameaca,'ThreatCapability',blank('n271c9a3afc3f4cd1901f402482adc9cbb79')).
ou_origin(capacidade_manifesta_ameaca,cover_reference,restriction(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb79'))).
ou_rationale(capacidade_manifesta_ameaca,"Capacidade de ameaça manifesta-se em ThreatEvent.").
risk_schema_mechanism(situacao_contribui_ameaca,'HazardousSituation',blank('n271c9a3afc3f4cd1901f402482adc9cbb58')).
ou_origin(situacao_contribui_ameaca,cover_reference,restriction(local('HazardousSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb58'))).
ou_rationale(situacao_contribui_ameaca,"Situação perigosa contribui para disparar evento de ameaça.").
risk_schema_mechanism(ameaca_relaciona_perda,'ThreatEvent',blank('n271c9a3afc3f4cd1901f402482adc9cbb61')).
ou_origin(ameaca_relaciona_perda,cover_reference,restriction(local('ThreatEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb61'))).
ou_rationale(ameaca_relaciona_perda,"Preservar direção de historicallyDependsOn exatamente como no OWL fornecido.").
risk_schema_mechanism(perda_relaciona_ameaca,'LossEvent',blank('n271c9a3afc3f4cd1901f402482adc9cbb59')).
ou_origin(perda_relaciona_ameaca,cover_reference,restriction(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb59'))).
ou_rationale(perda_relaciona_ameaca,"Restrição inversa historicallyDependsOn da perda.").
risk_schema_mechanism(perda_produz_situacao,'LossEvent',blank('n271c9a3afc3f4cd1901f402482adc9cbb64')).
ou_origin(perda_produz_situacao,cover_reference,restriction(local('LossEvent'),blank('n271c9a3afc3f4cd1901f402482adc9cbb64'))).
ou_rationale(perda_produz_situacao,"Cardinalidade máxima qualificada: não afirma existência por esta restrição.").
risk_schema_mechanism(situacao_perda_resultado,'LossSituation',blank('n271c9a3afc3f4cd1901f402482adc9cbb62')).
ou_origin(situacao_perda_resultado,cover_reference,restriction(local('LossSituation'),blank('n271c9a3afc3f4cd1901f402482adc9cbb62'))).
ou_rationale(situacao_perda_resultado,"Restrição inversa de broughtAbout da situação de perda.").
risk_schema_mechanism(sujeito_participa_experiencia,'RiskSubject',blank('n271c9a3afc3f4cd1901f402482adc9cbb67')).
ou_origin(sujeito_participa_experiencia,cover_reference,restriction(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb67'))).
ou_rationale(sujeito_participa_experiencia,"Sujeito participa de experiência de risco.").
risk_schema_mechanism(objeto_participa_perda,'ObjectAtRisk',blank('n271c9a3afc3f4cd1901f402482adc9cbb74')).
ou_origin(objeto_participa_perda,cover_reference,restriction(local('ObjectAtRisk'),blank('n271c9a3afc3f4cd1901f402482adc9cbb74'))).
ou_rationale(objeto_participa_perda,"Objeto participa de evento de perda.").
risk_schema_mechanism(capacidade_inere_fonte,'ThreatCapability',blank('n271c9a3afc3f4cd1901f402482adc9cbb78')).
ou_origin(capacidade_inere_fonte,cover_reference,restriction(local('ThreatCapability'),blank('n271c9a3afc3f4cd1901f402482adc9cbb78'))).
ou_rationale(capacidade_inere_fonte,"Capacidade de ameaça inere em fonte de ameaça.").
risk_schema_mechanism(sujeito_tem_intencao,'RiskSubject',blank('n271c9a3afc3f4cd1901f402482adc9cbb43')).
ou_origin(sujeito_tem_intencao,cover_reference,restriction(local('RiskSubject'),blank('n271c9a3afc3f4cd1901f402482adc9cbb43'))).
ou_rationale(sujeito_tem_intencao,"Intenção do sujeito por restrição inversa de inheresIn.").
ou_definition_mechanism(c_f1b32d893b68,risco_inere_avaliacao).
ou_origin(risco_inere_avaliacao,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,avaliacao_medeia_avaliador).
ou_origin(avaliacao_medeia_avaliador,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,avaliacao_tem_risco).
ou_origin(avaliacao_tem_risco,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,avaliacao_objeto_medeia_objeto).
ou_origin(avaliacao_objeto_medeia_objeto,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,objeto_tem_vulnerabilidade).
ou_origin(objeto_tem_vulnerabilidade,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,vulnerabilidade_manifesta_evento).
ou_origin(vulnerabilidade_manifesta_evento,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,ameaca_tem_capacidade).
ou_origin(ameaca_tem_capacidade,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,capacidade_manifesta_ameaca).
ou_origin(capacidade_manifesta_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,situacao_contribui_ameaca).
ou_origin(situacao_contribui_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,ameaca_relaciona_perda).
ou_origin(ameaca_relaciona_perda,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,perda_relaciona_ameaca).
ou_origin(perda_relaciona_ameaca,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,perda_produz_situacao).
ou_origin(perda_produz_situacao,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,situacao_perda_resultado).
ou_origin(situacao_perda_resultado,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,sujeito_participa_experiencia).
ou_origin(sujeito_participa_experiencia,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,objeto_participa_perda).
ou_origin(objeto_participa_perda,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,capacidade_inere_fonte).
ou_origin(capacidade_inere_fonte,dm1_original,element(c_f1b32d893b68)).
ou_definition_mechanism(c_f1b32d893b68,sujeito_tem_intencao).
ou_origin(sujeito_tem_intencao,dm1_original,element(c_f1b32d893b68)).

% ================================================================
% 7. Interface consultavel, proveniencia e testes
% ================================================================
% These rules only traverse the schema and provenance; they do not execute
% decisions against any artifact, evidence base, or individual contract.
cover_subclass_of(Sub,Super) :-
    cover_class(Sub,_), cover_subclass_path(Sub,Super,[Sub]).
cover_subclass_path(Sub,Super,_) :- cover_direct_subclass(Sub,Super).
cover_subclass_path(Sub,Super,Seen) :-
    cover_direct_subclass(Sub,Mid),
    \+ memberchk(Mid,Seen),
    cover_subclass_path(Mid,Super,[Mid|Seen]).
cover_property_expression(iri(IRI),property(iri(IRI))) :- atom(IRI).
cover_property_expression(blank(Node),inverse_of(Property)) :-
    cover_inverse_axiom(blank(Node),Property).
cover_direct_class_restriction(Class,Node,PropertyExpr,Kind,Value,Qualifier) :-
    cover_anonymous_superclass(Class,Node),
    cover_owl_restriction(Node,Property,Kind,Value,Qualifier),
    cover_property_expression(Property,PropertyExpr).
cover_inherited_restriction(local(Class),local(Ancestor),Node,P,K,V,Q) :-
    cover_subclass_of(Class,Ancestor),
    cover_direct_class_restriction(local(Ancestor),Node,P,K,V,Q).
cover_inherited_restriction(Class,Class,Node,P,K,V,Q) :-
    cover_direct_class_restriction(Class,Node,P,K,V,Q).
risk_schema_expression(Id,Class,Node,Property,Kind,Value,Qualifier) :-
    risk_schema_mechanism(Id,Class,Node),
    cover_direct_class_restriction(local(Class),Node,Property,Kind,Value,Qualifier).

% Unit -> perspectival concept -> exact COVeR class and grounding kind.
ou_unit_mapping(Unit,Concept,Class,Kind) :-
    ou_perspective(Unit,Concept), ontological_mapping(Concept,Class,Kind).
ou_pattern_mapping(Pattern,Concept,Class,Kind) :-
    ou_pattern_perspective(Pattern,Concept), ontological_mapping(Concept,Class,Kind).

% Traversable evidence trace. A quote is inherited only via its DM1 ID;
% clause/level locations remain explicit in ou_origin/3.
ou_source_element(element(Id),Id).
ou_source_element(clause(Id,_),Id).
ou_source_element(level(Id,_,_),Id).
ou_evidence(Id,SourceRef,Quote,Location) :-
    ou_origin(Id,dm1_original,SourceRef),
    ou_source_element(SourceRef,SourceId),
    evidence(SourceId,Quote,Location).
ou_cover_trace(Id,Class,Kind,SourceLine) :-
    ontological_mapping(Id,Class,Kind),
    cover_axiom_origin(cover_class(Class,_),cover_reference,line(SourceLine)).
ou_cover_trace(Unit,Class,Kind,SourceLine) :-
    ou_unit_mapping(Unit,_Concept,Class,Kind),
    cover_axiom_origin(cover_class(Class,_),cover_reference,line(SourceLine)).
ou_cover_trace(Pattern,Class,Kind,SourceLine) :-
    ou_pattern_mapping(Pattern,Concept,Class,Kind),
    ontological_mapping(Concept,Class,Kind),
    cover_axiom_origin(cover_class(Class,_),cover_reference,line(SourceLine)).
ou_mechanism_trace(Id,Class,Node,SourceLine) :-
    risk_schema_mechanism(Id,Class,Node),
    cover_axiom_origin(cover_anonymous_superclass(local(Class),Node),
                       cover_reference,line(SourceLine)).

% The original criticality matrix is reused, not rewritten.
% This returns decision-model metadata (not an assessment of a contract).
ou_matrix_semantics(Condition,Level,Rule,Clause,Unit) :-
    criticality_matrix_condition(Condition,Level,Rule,Clause),
    ou_matrix_unit(Condition,Unit).


% Uniform criterion query interface (all levels, including CRITICA).
% No criterion is assigned to a contract and no evidence matching occurs here.
ou_criterion_description(Level,Criterion,Condition,Expression) :-
    criticality_criterion(Level,Criterion,Condition),
    ou_criterion_unit(Level,Criterion,Unit),
    ou_unit(Unit,criterion(Level,Criterion),criterion_description,Expression).

ou_criterion_mapping(Level,Criterion,Concept,Class,Kind,Use) :-
    criticality_criterion(Level,Criterion,_),
    ou_criterion_unit(Level,Criterion,Unit),
    ou_criterion_perspective(Unit,Concept,Use),
    ou_unit_mapping(Unit,Concept,Class,Kind).

ou_criterion_cover_trace(Level,Criterion,Concept,Class,Kind,Use,SourceLine) :-
    ou_criterion_mapping(Level,Criterion,Concept,Class,Kind,Use),
    cover_axiom_origin(cover_class(Class,_),cover_reference,line(SourceLine)).

% Traverses the exact DM1 source reference, not a generic category match.
ou_criterion_trace(Level,Criterion,Reference,Quote,Location) :-
    ou_criterion_unit(Level,Criterion,Unit),
    ou_origin(Unit,dm1_original,Reference),
    criticality_criterion_evidence(Level,Criterion,Reference,Quote,Location).

ou_criterion_rationale(Level,Criterion,Rationale) :-
    ou_criterion_unit(Level,Criterion,Unit),
    ou_rationale(Unit,Rationale).

% Examples for manual SWI-Prolog validation:
% ?- criticality_level(critica,4).
% ?- ou_matrix_semantics(Condition,critica,Rule,Clause,Unit).
% ?- ou_unit_mapping(matriz_acesso_privilegiado,C,Class,Kind).
% ?- ou_evidence(matriz_hospeda_dados_ou_sistemas,Ref,Quote,Loc).
% ?- ou_cover_trace(matriz_pode_parar_servico_essencial,Class,Kind,Line).
% ?- risk_schema_expression(risco_inere_avaliacao,C,N,P,K,V,Q).
% ?- risk_schema_expression(perda_produz_situacao,C,N,P,K,V,Q).
% ?- ou_mechanism_trace(objeto_tem_vulnerabilidade,C,N,Line).
% ?- domain_risk_definition(risco_seguranca_informacao,Pattern).
% ?- ou_pattern_mapping(def_exploracao,Concept,Class,Kind).
% ?- ou_unmapped(criticidade,Why).
% ?- forall(ontological_mapping(_,C,_),cover_class(C,_)).
% ?- forall(ou_perspective(_,C),domain_concept(C,_)).
% ?- forall(ou_matrix_unit(C,U),(criticality_matrix_condition(C,_,_,_),ou_unit(U,_,_,_))).
% ?- forall(risk_schema_mechanism(I,_,_),once(risk_schema_expression(I,_,_,_,_,_,_))).
% A positive result validates structural presence, not contract classification.

% HR-001 revision 3: canonical criteria and uniform ontological projections.
% ?- criticality_criterion(Level,Criterion,Condition).
% ?- ou_criterion_description(Level,Criterion,Condition,Expression).
% ?- ou_criterion_mapping(critica,Criterion,Concept,Class,Kind,Use).
% ?- ou_criterion_mapping(alta,pode_receber_acessos_elevados,Concept,Class,Kind,Use).
% ?- ou_criterion_trace(critica,impacto_sistemico,Ref,Quote,Loc).
% ?- ou_criterion_cover_trace(media,impacto_local_e_reversivel,C,Class,K,Use,Line).
% ?- ou_criterion_rationale(baixa,nao_hospeda_nao_opera,Why).
% ?- forall(criticality_criterion(L,C,_),
%       (findall(U,ou_criterion_unit(L,C,U),[_]),
%        once(ou_criterion_mapping(L,C,_,_,_,_)),
%        once(ou_criterion_trace(L,C,_,_,_)),
%        once(ou_criterion_cover_trace(L,C,_,_,_,_,_)))).
% Expected: true; each of the twenty criteria has a unique unit and trace.
% ?- forall(criticality_level(L,_),
%       (findall(C,ou_criterion_unit(L,C,_),Cs),length(Cs,5))).
% Expected: true; five per level, including CRITICA.
% ?- findall(C,criticality_matrix_condition(C,_,_,_),Cs),length(Cs,6).
% Expected: true; matrix remains distinct and unmodified.
