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
