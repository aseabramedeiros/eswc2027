% ============================================================================
% KOA | TBox da Ontologia de Contratos de Servico | v1.0
% Data: 2026-12-14
% Fonte ontologica: UFO_Service_Contract_Ontology.pl
% Fundamentacao: UFO-L, UFO-S e Service Contract Ontology (Griffo et al., 2017),
% conforme a formalizacao da ontologia fornecida.
%
% Escopo: 42 classes, 35 especializacoes, 12 correlacoes e 4 composicoes.
% Somente declaracoes ontologicas concretas e regras auxiliares da fonte.
% Excluidos os esquemas livres de metamodelo que funcionariam como fatos
% universais em Prolog, a regra generica de legal_relation_instance/4 que
% admitiria relacoes sem evidencia documental, e os exemplos ilustrativos.
% As declaracoes dynamic abaixo apenas definem a interface para futuras ABoxes;
% nao introduzem individuos, acordos, obrigacoes nem outros fatos.
% Nenhuma referencia a contratos particulares, COVeR, DM ou SBM.
% ============================================================================
:- encoding(utf8).
:- style_check(-discontiguous).

% ---------------------------------------------------------------------------
% TBox concreta: classes, especializacoes, correlacoes e composicoes
% ---------------------------------------------------------------------------

% Nucleo UFO-A / UFO-C
class(agent).
class(relator).
class(moment).
class(social_relator).
class(legal_relator).
subclass_of(social_relator, relator).
subclass_of(legal_relator, social_relator).

% Momentos juridicos e relatores (UFO-L)
class(legal_moment).
class(legal_entitlement).
class(legal_burden_or_lack).
subclass_of(legal_entitlement, legal_moment).
subclass_of(legal_burden_or_lack, legal_moment).
class(simple_legal_relator).
class(complex_legal_relator).
subclass_of(simple_legal_relator, legal_relator).
subclass_of(complex_legal_relator, legal_relator).

% Direitos e deveres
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

% Ausencias de direito e permissoes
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

% Poder e sujeicao
class(power).
class(subjection).
subclass_of(power, legal_entitlement).
subclass_of(subjection, legal_burden_or_lack).

% Incapacidade e imunidade
class(disability).
class(immunity).
subclass_of(disability, legal_burden_or_lack).
subclass_of(immunity, legal_entitlement).

% Relator de liberdade
class(liberty_relator).
subclass_of(liberty_relator, complex_legal_relator).

% Relatores juridicos simples
class(right_duty_relator).
class(noright_permission_relator).
class(power_subjection_relator).
class(disability_immunity_relator).
subclass_of(right_duty_relator, simple_legal_relator).
subclass_of(noright_permission_relator, simple_legal_relator).
subclass_of(power_subjection_relator, simple_legal_relator).
subclass_of(disability_immunity_relator, simple_legal_relator).

% Correlacoes entre momentos juridicos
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

% Relacoes, acordos e contratos de servico (UFO-S)
class(service_relation).
class(service_agreement).
class(legal_service_agreement).
subclass_of(service_agreement, service_relation).
subclass_of(legal_service_agreement, service_agreement).

% Papeis em relacoes de servico
class(service_provider_role).
class(target_customer_role).
class(hired_service_provider_role).
class(service_customer_role).
subclass_of(hired_service_provider_role, service_provider_role).
subclass_of(service_customer_role, target_customer_role).

% Posicoes juridicas das partes
class(hsp_entitlement).
class(hsp_burden_or_lack).
class(sc_entitlement).
class(sc_burden_or_lack).
subclass_of(hsp_entitlement, legal_entitlement).
subclass_of(sc_entitlement, legal_entitlement).
subclass_of(hsp_burden_or_lack, legal_burden_or_lack).
subclass_of(sc_burden_or_lack, legal_burden_or_lack).

% Composicao do acordo juridico de servico
relator_component(legal_service_agreement, hsp_entitlement).
relator_component(legal_service_agreement, hsp_burden_or_lack).
relator_component(legal_service_agreement, sc_entitlement).
relator_component(legal_service_agreement, sc_burden_or_lack).

% Interface da ABox: declaracoes vazias, sem instancias.
:- dynamic instance_of/2.
:- dynamic plays_role/3.
:- dynamic legal_relation_instance/4.
:- dynamic clause_of/2.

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

% Consultas ilustrativas de verificacao (comentarios; nao geram fatos):
% ?- findall(C, class(C), Cs), sort(Cs, U), length(U, 42).
% ?- subclass_of_trans(duty_to_act, legal_moment).
% ?- correlative_class(duty_to_act, right_to_action).
% ?- findall(P, relator_component(legal_service_agreement,P), Ps).
% ?- instance_of(_, _).  % sem ABox carregada: false
% Fim da TBox.

% === ABox: OCS 122/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_122_2025','Contrato_OCS_122_2025.pdf','9ecf24ac9c85dad593bf66647148c6f40552179a80daea96f64ecccbb75510cb',39).
fkm_document_for_contract('doc_ocs_122_2025','contrato_ocs_122_2025').
source_page('doc_ocs_122_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD CONTRATO OCS Nº 122/2025 CONTRATO SAP Nº 4400006387 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, com sede na Alameda Rio Negro, 503 cj. 811 – Alphaville Centro Industrial e Empresarial - Barueri/SP, CEP: 06.454., inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 35.365.411/0001-65, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 057/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 03/04/2025, por intermédio da IP ATI/DESET nº 008/2025, de 25/03/2025, conforme previsão orçamentária sob rubrica n° 3101300005, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1. OBJETO: Prestação de serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de manutenção de hardware para 1').
source_page('doc_ocs_122_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor unitário de R$ 3.027,24 (três mil, vinte e sete reais e vinte e quatro centavos), perfazendo o valor global de até R$ R$ 36.326,88 (trinta e seis mil trezentos e vinte e seis reais e oitenta e oito centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por último. 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 2').
source_page('doc_ocs_122_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: I. advertência; II. multa de até 10% (dez por cento) apurada de acordo com a gravidade da infração, incidente sobre o valor global do contrato, ,0por qualquer descumprimento das demais obrigações previstas neste instrumento; e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 3').
source_page('doc_ocs_122_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD 5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. 5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; 4').
source_page('doc_ocs_122_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; 5').
source_page('doc_ocs_122_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. 8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa- fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 6').
source_page('doc_ocs_122_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD 9. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. Na ausência, por quaisquer motivos, atuará como gestor ou gestora substituto um dos seguintes analistas da ATI/DESET/GINF: Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves; 10. FORO: Cidade do Rio de Janeiro. 11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento. 11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA. Testemunhas: __________________________________ __________________________________ 7').
source_page('doc_ocs_122_2025',8,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET ANEXO 1 - TERMO DE REFERENCIA 1. OBJETO 1.1. Contratagao dos servicos de suporte técnico para a solugao de comutadores SAN, do fabricante “Broadcom”, compreendendo as atividades de manutengao de hardware para todos os componentes da solugao e instalagao/atualizagao de softwares disponibilizados pelo fabricante e de dominio publico, pelo periodo de até 12 (doze) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritérios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 — Datacenter principal do BNDES EDSER\\ - Edificio de Servigos do BNDES Avenida Republica do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro — RJ B. Rio de Janeiro (datacenter alternativo e sala de opera¢ées) DC2 — Datacenter secundario do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 3. COMPONENTES DA SOLUGAO DE COMUTADORES SAN 3.1. Descrigaéo dos componentes que deverao estar contemplados pelo servigo de suporte objeto desta Especificagao Técnica: 3.1.1. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versdo OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES; 3.1.2. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versao OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES; 3.1.3. Cada um dos comutadores SAN descritos anteriormente possui os seguintes médulos em cada um dos siots; Slot Descrigao Cédigo Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',9,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE cpg 5 CP BLADE cps 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48 3.1.4. Cada um dos comutadores SAN descritos anteriormente possui 192 mddulos SFP de 16 Gbps; 4. SERVIGO DE SUPORTE TECNICO E ATUALIZAGAO 4.1. 4.2. 43. 44. 45. 46. O servigo de suporte técnico devera iniciar-se a partir de 25/04/2025, ou da data de assinatura do Contrato, o que ocorrer por ultimo. O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5. 4.2.1. Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto. A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. O servicgo de suporte técnico devera estar disponivel 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobara todos os recursos e procedimentos necessarios para que qualquer componente da solugao afetado retorne ao seu estado normal de operacao. A contratada arcara com todas as despesas com seus técnicos. O servico de suporte técnico envolvera a execugao das seguintes atividades, necessarias para garantir a operagao continua da solugao: 4.6.1. Manutengao preventiva e corretiva dos componentes da solugao; 4.6.2. Atendimento, nas dependéncias do BNDES, para a resolugao de problemas de operagao, configuragaéo de funcionalidades dos Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',10,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 47. 48. 49. 4.10. 4.11. componentes da solucao, reconfiguragao da solugao e otimizagao de configuragées, etc.; 4.6.3. Instalagao ou atualizagao de vers6es ou releases dos componentes da solugao, incluindo seus softwares e firmwares, ja disponibilizados pelo fabricante da solugao e de dominio publico, nas instalagdes do BNDES. 4.6.4. Resolugao de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades dos componentes da solugao; 4.6.5. Resolugdo de problemas relativos ao desempenho dos componentes da solugao; Sempre que solicitado pelo BNDES, a CONTRATADA devera emitir laudo técnico, assinado por responsavel técnico legalmente reconhecido, apontando as causas do problema e as agdes necessarias para a sua solugao. Caso seja necessaria a troca de algum equipamento ou peca defeituosa, devera ser entregue ao BNDES, em carater definitivo, equipamento ou pega em perfeitas condigdes de funcionamento com caracteristicas iguais ou superiores; O equipamento ou pega que vier a substituir um equipamento ou pega do BNDES estaré sob as mesmas condigdes de assisténcia técnica especificada neste documento para o equipamento ou pega que foi substituido; A Contratada sera responsavel pelos servicos de transporte e remessa necessarios, seja na remogdo de equipamentos ou pegas defeituosas ou no envio de equipamentos ou pegas novas para substituicao; Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA devera emitir laudo técnico, se solicitado pelo BNDES, contendo, no minimo: 4.11.1. Numero do chamado; 4.11.2. Data e hora do chamado; 4.11.3. Data e hora do inicio e do término do atendimento; 4.11.4. Identificagao do defeito; 4.11.5. Identificagao univoca do(s) componente(s) onde a CONTRATADA atuou; Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATVDESET/GINF David Silva hat Gerente ATVDESETIGINF a').
source_page('doc_ocs_122_2025',11,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 4.12. 4.13. 4.14. 4.15. 4.16. 4.17. 4.11.6. Relagao detalhada das providéncias adotadas, de forma a ser possivel reproduzir o procedimento. A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos chamados abertos pelo BNDES. Cabera a este profissional supervisionar os tecnicos da CONT RAT ADA responsaveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional sera 0 contato oficialdo BNDES com a CONTRATADA para assuntos relativos aos servigos de suporte técnico. A finalizagao de cada atendimento s6 podera ser efetuada com anuéncia formal do responsavel técnico do BNDES. O servico de suporte técnico esta sujeito aos niveis de servigo especificados no item 5. O servigo de suporte técnico também sera utilizado de forma automatizada nos equipamentos que possuirem recurso de call-home, conforme detalhado nos itens a seguir. Devera ser configurada em conjunto com o BNDES a funcionalidade de acionamento automatico do suporte técnico (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nos subsistemas de armazenamento. Esta atuacao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solucao seja providenciada. Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resposta que garanta os niveis de servigo detalhados no item 5. 5. ACORDO DE NiVEIS DE SERVIGO (ANS) 5.1. 5.2. 5.3. Elaborado por: Os Niveis de Servico consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servico, parametros para os respectivos ajustes e adequacées de pagamento. Os Niveis de Servigo ora estabelecidos serao exigidos para a conclusdo dos servigos e demandas previstos nestas Especificagédes Técnicas para o servigo de suporte técnico. Os Niveis de Servigo para o servigo de suporte técnico e demais demandas apresentam faixas com referéncia a prioridade e ao tempo de resposta do chamado. Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordened’ te Senign ATVOESETIGINE Gerente ATVDESET/GINF — pas').
source_page('doc_ocs_122_2025',12,'if 2D i @) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 5.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sAo apresentados na tabela a seguir: Severidade | Descrigao ae Telefone/web 30 minutos Chamados referentes a falhas na solugao Presencial 1.Critica que resultem em indisponibilidade dos 4 horas servigos no ambiente de produ¢ao. (com disponibilidade 24x7, inclusive em feriados) Telefone/web 2 horas Chamados referentes a falhas na solucdo Presencial 2 Alt que resultem em degradag4o ou risco 12h “Alta eminente dos servicos no ambiente de joras produgao. (com disponibilidade 24x7, inclusive em feriados) Chamados referentes a falhas na solugéo aoarone/web que nao resultem em indisponibilidade ou 3.Média degradacao dos servicos no ambiente de Presencial produgao, mas que resultem em 16 horas degradac&o ou perda do sistema de alta disponibilidade da solugao. (horario comercial) Chamados referentes a pedidos de informagées, implantagdo de ajustes ou Telefone/web novas configuragdes na solucao nao 27 horas relacionados a indisponibilidade ou 4.Baixa degradacao do desempenho do ambiente Presencial de producdo, chamados referentes aos 45 horas ambientes de testes, bem como a agées administrativas ou demais solicitagées sem | (horario comercial) prazo ou penalidade especificada. 5.5. A tabela acima prevé tempo de resposta para atendimento via telefone/web e tempo de resposta para atendimento presencial. Caso o tratamento do incidente s6 seja possivel presencialmente, tais como troca de pegas, o tempo total de atendimento sera sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. 5.6. Considera-se horario comercial aquele compreendido nos dias Uteis entre 8h30 e 17h30, no horario de Brasilia. Desta forma, por exemplo, um chamado de severidade 3, nado dependente de atendimento presencial, Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATVDESET/GINF David Silva hat Gerente ATVDESETIGINF a').
source_page('doc_ocs_122_2025',13,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET aberto as 16h30 de uma segunda-feira, devera ter seu atendimento iniciado até as 10h30 do dia seguinte. 5.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do subitem 5.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente a faixa de prioridade determinada. 5.7.1. A contagem do tempo de resposta de atendimento do chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 5.7.2. A extensao do tempo de resposta de atendimento do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA. 5.7.3. O BNDES também podera alterar o nivel de prioridade do chamado Ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES. 5.8. Na hipdtese do nao atendimento dos prazos estabelecidos no subitem 5.5 destas Especificagdes Técnicas, ou do prazo estabelecido pelo BNDES nas hipdteses previstas no subitem 5.7, acima, referente ao Servigo de Suporte Técnico, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Servigo de Suporte Técnico: Prioridade Ajuste no pagamento do servico de suporte técnico por chamado com nivel de servico nao atendido Reducg&o de 30% (trinta por cento) do pagamento CRITICA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional. Redugaéo de 20% (vinte por cento) do pagamento ALTA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional. Redugéo de 10% (dez por cento) do pagamento MEDIA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional. Redugaéo de 5% (cinco por cento) do pagamento BAIXA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional. 5.9. O somatdrio dos percentuais de desconto relacionados ao servigo de suporte técnico esta limitado a 30% do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',14,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 5.10. maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar na aplicagao da multa prevista no item 9.1.2, que sera aplicada de acordo com a gravidade da _ infracao, considerando os seguintes fatores, individualmente ou em grupo: 5.9.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES; 5.9.2. A CONTRATADA tenha, durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de acao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado. Os descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao dos niveis de servicgo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violacao. 6. PRAZOS E CONDICOES DE RECEBIMENTO DO SERVIGO 6.1. 6.2. 6.3. Apos a assinatura do Contrato, a CONTRATADA devera comprovar, em até 10 (dez) dias corridos: 6.1.1. Os dados de contato e escalation list para acionamento do servico de suporte técnico até, no minimo, o nivel de diregao da CONTRATADA; 6.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e Entregues os itens listados acima, a comissao de recebimento do BNDES verificara a sua conformidade com as especificagdes previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios. Verificado, pela comissao de recebimento do BNDES, o atendimento as condicgdes supracitadas, poderao ser iniciados os pagamentos mensais do servigo de suporte. 7. PROPOSTA DE PREGOS Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',15,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 7.1. 7.2. 7.3. 7A. 7.5. O PARTICIPANTE devera cotar, em valores unitarios, totais e globais, o servigo de suporte técnico e os demais servicos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licengas de uso e opcionais necessarios 4 manutengao da operacao da solugao, de acordo com as exigéncias deste termo de referéncia. Os pregos deverdo ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de referéncia, cabendo a equipe do BNDES, responsavel pela andlise técnica das propostas, a validagdo dos resultados dos calculos apresentados pelo participante. As descrigdes constantes na planilha estéo apresentadas de forma resumida, sendo obrigatoria, portanto, a consulta ao respectivo item das especificagdes técnicas para a correta definigéo dos servigos a serem prestados. O valor global da proposta comercial correspondera ao somatério dos pregos globais dos servigos de suporte técnico para os componentes da solugao por até 47 (quarenta e sete) meses, conforme a planilha de formagao de precos. Os PARTICIPANTES nao poderao alterar a estrutura das planilhas de formagao de precos. 8. PAGAMENTOS 8.1. Serao observados os seguintes procedimentos e prazos relativos ao pagamento do servigo de suporte técnico contratado: 8.1.1. O valor correspondente ao servico de suporte técnico, considerando os possiveis descontos previstos nos itens 5.8 e 5.9, sera pago mensalmente, no més subsequente ao que foi prestado, em até 10 (dez) dias Uteis, apds ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do servigo, sendo o valor do primeiro e do Ultimo més de prestagao do servico cobrado proporcionalmente ao tempo utilizado; 8.1.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestagdo do _ servigo cobrados proporcionalmente ao tempo de prestacao do servi¢o. 8.1.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boochat Coordenador de Servigo ATVDESET/GINF Gerente ATVDESETIGINF').
source_page('doc_ocs_122_2025',16,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, altemativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 8.1.3. A verificagao dos valores da cobranga enviada pela CONTRATADA sera realizada pelo Gestor do CONTRATO. 9. PENALIDADES 9.1. 9.2. 9.3. 9.4. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades: 9.1.1. Adverténcia; 9.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificagées Técnicas; 9.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infracgao, incidente sobre o valor global do CONTRATO, em razao do descumprimento de outras obrigagdes contratuais nao abrangidas pelo subitem 9.1.2 destas Especificagdes Técnicas. 9.1.4. Suspensdo temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infragao. O valor total das multas aplicadas nao podera exceder a 30% (trinta por cento) do valor global do CONTRATO. Em qualquer hipdtese de aplicagao de penalidades seraéo assegurados a CONTRATADA 0 contraditério e a ampla defesa. A aplicagado das sang6ées previstas nado impede a rescisao do CONTRATO por iniciativa do BNDES, nas hipoteses previstas na legislagao e no contrato a ser celebrado. 10. VIGENCIA CONTRATUAL 10.1. Conforme previsto no art. 71 da Lei n° 13.303/2016, a vigéncia do CONTRATO se iniciaraé em 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por ultimo, e se encerrara em até 12 (doze) meses. Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',17,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 10.2. O BNDES podera rescindir de forma antecipada o contrato, sem a cobranga de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedéncia de no minimo 1 (um) més da data de rescisao do contrato. 11.REAJUSTE 11.1. Considerando o prazo de vigéncia do contrato, de até 12 (doze) meses, nao se admite reajuste ou repactuacdo de precos . 12. OBRIGAGOES DA CONTRATADA 12.1. 12.2. 12.3. 124. 12.5. 12.6. 12.7. Fornecer todas as informagdes necessarias para a utilizagao do servico contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). Manter, durante toda a vigéncia do Contrato, o escalation list, para o servigo de suporte, atualizado até o nivel de direcao da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). O preposto devera comparecer ao BNDES para reunides presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). Assumir inteira responsabilidade técnica e administrativa em relagdo ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestagao dos servicos; Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugado e resultados obtidos na prestagao de servigos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados; Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade — Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Apresentar, antes do inicio da prestagéo dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Servigo ATUDESET/GINF Gerente ATVDESETIGINF — [|').
source_page('doc_ocs_122_2025',18,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/DESET 12.8. 12.9. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no subitem anterior; Nao efetuara compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servigo; 12.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fomecido; 12.11. Indicar seus dados de enderego, telefone e enderego de correio eletrénico, mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4); 12.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a execugao do presente objeto. 12.13. Além das obrigagdes usualmente aplicadas a Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informacdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017. Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATVDESET/GINF David Silva hat ou A TUDESETIGINE').
source_page('doc_ocs_122_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD ANEXO II – PROPOSTA 19').
source_page('doc_ocs_122_2025',20,'U, UNiON-asset PROPOSTA tecnica comercial company/union-it').
source_page('doc_ocs_122_2025',21,'Cliente: Banco Nacional de Desenvolvimento Econômico e Social - BNDES Projeto: CRM8930-25 - Suporte técnico para a solução de comutadores SAN marca IBM. Controle de versões da revisão Nome do Versão Revisor Versão Anterior Revisada Motivo da Revisão Data da Revisão Marcio Januario Criação 27/02/2025 Marcio Januario Atualização Vigência 12 meses 11/03/2025 Conteúdo criado exclusivamente para a empresa BNDES. Todos os direitos reservados. Proibida a reprodução, cópia, distribuição, transmissão, exibição, criação de trabalhos derivados deste documento, mesmo que parcialmente sob qualquer meio, incluindo impresso e eletrônico, sem autorização expressa por escrito da 2 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',22,'União de Tecnologia e Serviços Especializados em Gestão e Manutenção de Equipamentos LTDA. SÃO PAULO 01/04/2025 À. B a n co Na cio n a l de De se n vo l vim ento Eco n ô m ico e So c ia l - BN D E S P r e za do Sr . Feli pe Pei xo to Cer q u ei ra R ef . : P ro p o sta pa ra Su p o rt e téc nico co mu ta do re s S AN d a IB M Inicialmente, agradecemos a oportunidade, confiança e preferência em solicitar proposta à Union Asset. Colocamos em nossos projetos métodos de trabalho e experiências, combinadas com as melhores soluções de TI do mundo. Os profissionais Union IT são técnicos altamente especializados, treinados e certificados para a execução de projetos e serviços. Estamos à disposição para fornecer maiores informações comerciais ou técnicas, caso seja necessário. Aguardaremos a sua análise e contato. Atenciosamente, 3 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',23,'Sumário 1. Quem somos..................................................................................................................................................................5 2. Projeto .............................................................................................................................................................................6 2.1. Descrição ........................................................................................................................................................................6 2.2. Objetivos .........................................................................................................................................................................6 2.3. Benefícios .......................................................................................................................................................................6 2.4. Detalhamento da solução ...........................................................................................................................................7 3. Relação de equipamentos...........................................................................................................................................7 4. Escopo dos serviços e local da prestação dos serviços .......................................................................................8 5. Forma de atendimento e níveis de SLA ................................................................................................................. 10 6. Formas de inclusão e exclusão de equipamentos no contrato ........................................................................ 11 7. Premissas e restrições.............................................................................................................................................. 11 8. Matriz de responsabilidade ...................................................................................................................................... 12 9. Condições comerciais............................................................................................................................................... 13 9.1. Preço............................................................................................................................................................................. 13 9.2. Faturamento................................................................................................................................................................ 13 9.3. Reajustes, termos e condições de pagamento .................................................................................................... 14 9.4. Atrasos ......................................................................................................................................................................... 14 9.5. Taxas e impostos....................................................................................................................................................... 15 9.6. Validade da proposta................................................................................................................................................. 15 10. Qualificação da Union IT valor agregado............................................................................................................... 15 11. Parceiros...................................................................................................................................................................... 16 12. Clientes......................................................................................................................................................................... 16 13. Acordo de confidencialidade ................................................................................................................................... 16 14. Aceite da proposta..................................................................................................................................................... 17 4 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',24,'1. Quem somos A UNION ASSET é uma das 04 Unidades do Grupo UNION IT líder em serviços de manutenção, aluguel e gestão de ativos de Data Center, tendo inúmeros casos de sucesso em empresas de grande porte. Nossa forma de atendimento visa sempre entender exatamente a demanda daquele momento, bem como apresentar cenários opcionais de evolução. Nós fornecemos todos os componentes de hardwares e serviços necessários para manter os equipamentos em perfeito funcionamento e disponíveis para os ambientes de sua empresa. Conhecemos com profundidade ambientes de Data Center e gestão de ativos, propondo soluções personalizadas e baseadas em retorno de investimentos ROI/TCO. Podemos começar com um modelo simples e atingir modelos mais estruturados como terceirização completa (como serviços, por exemplo), gerando impacto positivo no fluxo de caixa do escopo sob análise. Oferecemos muito mais que manutenção de hardware e gestão de ativos, porque temos outras verticais de negócios que propiciam uma evolução para diferentes soluções, como por exemplo: modelo automatizado, ágil e digital; refresh tecnológico para atualização do parque de TI ; migrações da infraestrutura para Cloud, serviços de suporte e sustentação. Elaboramos soluções técnicas com os melhores recursos tecnológicos, porém, sempre mantendo a visão financeira de TCO/ROI, possibilitando proteção de investimentos, sejam através de Capex e ou Opex. OS DIFERENCIAIS · Suporte On Line e por telefone 24 horas por dia; · Assistência para configurações e atualizações; · Opções de contratos diferenciados: curto prazo; longo prazo; pré-pago; antecipado; On Demand; · Refurbished: Reparo de hardware no cliente, aproveitando conjuntos de peças do mesmo modelo disponíveis no parque do cliente; · Proporcionar reduções significativas de custos com manutenção de ativos (hardwares); · Efetividade nas trocas de peças; · Spare parts peças guardadas pelo cliente para trocas imediatas; · Atendimento Multi-Vendor Hardwares; · Visitas preventivas e periódicas com vistoria visual; · Sustentabilidade na forma do descarte de peças e componentes com certificados em nome do cliente. Aponte a câmera de seu celular ou clique neste QR Code e assista o nosso vídeo institucional 5 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',25,'2. Projeto 2.1. Descrição Proposta para execução de serviços de suporte técnico para a solução de comutadores SAN, da marca IBM, compreendendo as atividades de manutenção de hardware para todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, pelo período de 12 (doze) meses. 2.2. Objetivos Realizar as seguintes atividades durante o período de contratação; ü Realizar visitas periódicas e preventivas; ü Efetuar trocar de peças nos equipamentos conforme SLA acordado; ü Efetuar atualizações de Bios, Devices Drivers e Firmwares quando necessário. 2.3. Benefícios Com a contratação desses serviços, o Cliente poderá ter acesso: ü Melhores práticas na gestão de TI de ambientes corporativos; ü Controle sistemático da vida útil dos equipamentos e as funcionalidades dos respectivos componentes físicos (discos, memória, processadores, fontes entre outros) e componentes lógicos (firmwares e devices drivers); ü Controle da base equipamentos (servidores, switches, tapes, storages, etc) do parque de equipamentos, possibilitando a proposição de novas tecnologias e ou refresh tecnológico, demonstrando TCO/ROI para o cliente; ü Redução de custos no gerenciamento e manutenção dos equipamentos (parque de equipamentos); ü Reposição de peças de forma imediata, através do estoque de peças spare para os principais modelos de equipamentos; ü Acompanhamento mensal do nível de serviços apresentado. 6 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',26,'2.4. Detalhamento da solução Soluções/ Produtos Recursos IBM modelo SAN384B-2 ü Atendimento 24 horas por dia e 7 dias por semana; ü Cobertura total com troca de peças e mão de obra, sem qualquer custo adicional; ü Atendimento por Analista de Hardware Especializado; ü 4 horas para o 1º atendimento + 6 horas para a solução final 3. Relação de equipamentos Item Produto SLA 01 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM 24x7 do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES. 02 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM 24x7 do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES; 7 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',27,'3.1 Configuração do equipamento · Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48 · Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps; 4. Escopo dos serviços e local da prestação dos serviços Item Etapas Atividades § Startup do projeto 1 Iniciação § Validação do escopo e documentação do projeto; § Conhecimento das expectativas do cliente; § Revisão do escopo e planejamento dos recursos; 2 Planejamento § Elaboração de pré-requisitos necessários e acessos para o cliente; § Follow-up das premissas necessárias; 8 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',28,'§ Atividades: § Realizar abertura de chamados através do Portal Asset; § Planejar atividades de atuação com a área Gestora, visando à resolução de problemas e ou ações preventivas; § Validar a matriz de compatibilidade (hardware, software), antes de aplicar qualquer tipo de correção; § Atualizar firmwares, fixes, patches, bios, devices e drivers, conforme a necessidade de cada hardware e ou sistema operacional; § Atuar com a equipe de Suporte Asset durante a solicitação e abertura do chamado para a realização de diagnóstico e logs; 3 Execução § Validar se o cliente tem realizado o backup dos dados de forma sistemática, antes de efetuar a troca de peças; § Fazer Gestão Técnica (monitoração, controle, ações preventivas) de todos os servidores constantes do contrato de manutenção; § Suporte Remoto & On-Site (Liberação de VPN) § Help Desk 24x7x365 § SLA Ajustável e Customizável § Estoque On-Site § Acompanhamento de Dados Seguro § Cobertura Nacional 24x7x4 § Repair Center § Relatório Mensal de chamados; 4 Controle § Evidências das atividades; § Encerramento do projeto; 5 Encerramento § Pesquisa de satisfação. § Atestado de capacidade técnica; LOCAL DA PRESTAÇÃO DE SERVIÇO A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro RJ 9 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',29,'B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 5. Forma de atendimento e níveis de SLA Para prover um serviço de atendimento de altíssimo nível, a Union Asset (Asset) Cliente@hardware (Asset) disponibilizará para os clientes o acesso ao Portal para Abertura de Incidentes e Requisições de Serviço. O Portal será suportado por uma ferramenta específica de Gerenciamento e Service Desk, totalmente customizada e implementada seguindo as melhores práticas do ITIL®, cobrindo os seguintes processos e funções. Dúvidas CENTRAL DE Pesquisas de Satisfação CENTRAL DE SERVIÇOS Requisições Relatórios SERVIÇOS Dificuldades Ferramentas de Comunicados Gerenciamento Updates Clientes Soluções de Contorno INCIDENTES Resultados = Satisfação! Requirimentos Gerenciamento de Gerenciamento de Gerenciamento de Metas Incidentes Problemas Configuração Realizações Problemas Erros Conhecidos Relatórios BDGC Incidentes Estat. Problemas Estatísticas BDGC Gerenciamento de CROSS Estat. dos Incidentes Análise de Tendência Políticas e Padrões Nível de Serviço Relatórios de Serviço Rel. problemas Relatórios de Auditoria Relatórios de Auditoria Revisão de problemas Diagnósticos Relatórios de Auditoria Acordos Nível Serviço Acordos Operacionais Contratos de Apoio Relatórios de Serviço Catálogo de Serviços Prog. Melh. Contínua Exceções e Auditoria Banco de Dados de Gerência de Configuração (BDGC) 5 4 3 Gerenciamento de Gerenciamento de 2 1 Compras Contratos Reports & Métricas 10 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',30,'Níveis de SLA para Abertura de Chamados Os níveis de SLA para atendimento da presente proposta contemplam: ü Atendimento 24 horas por dia e 7 dias por semana; ü Cobertura total com troca de peças e mão de obra, sem qualquer custo adicional; ü Atendimento por Analista de Hardware Especializado; ü 4 horas para o 1º atendimento + 6 horas para a solução final 6. Formas de inclusão e exclusão de equipamentos no contrato ü Exclusão: O cliente deverá comunicar formalmente à Contratada com o prazo mínimo de 15 dias de antecedência, solicitando a exclusão do equipamento pertencente ao contrato, com pagamento pró-arte die. ü Inclusão: O cliente deverá comunicar formalmente à Contratada a inclusão do equipamento. Ao receber a solicitação de inclusão a Contratada terá um prazo de 48 horas para regularizar o cadastro de equipamentos na base de Manutenção, não sendo contabilizado SLA durante esse período; ü A Contratada, ao assinar o contrato com o Cliente ou receber o aceite desta proposta, realizará previamente um Assessment para validar as condições técnicas atual de cada equipamento, antes de registrá-los na base de dados de Manutenção. Os equipamentos que apresentarem problemas técnicos e ou defeitos não serão incluídos na base e respectivamente no contrato, até a regularização do mesmo, cujo custo de manutenção poderá ser negociado como Per Call. Se o cliente autorizar o conserto Per Call, mediante orçamento, a Contratada realizará o conserto de forma separada. Posteriormente ao conserto, o equipamento será imediatamente incluído no contrato e na base de dados para Manutenção. 7. Premissas e restrições PREMISSAS O cliente deverá providenciar os seguintes pontos: § Comunicação da execução do Projeto a todas as áreas abrangidas e/ou envolvidas pelo mesmo; § Após a aprovação desta Proposta, a Union Asset irá agendar com o Cliente uma visita on-site para aferição das condições dos equipamentos que fazem parte desta proposta de manutenção. § Disponibilizar comunicação via VPN site-to-site para os técnicos e analistas da Contratada acessarem remotamente os servidores e os respectivos softwares; § Disponibilizar acesso físico aos equipamentos e softwares para a realização de diagnóstico e resolução de problemas; § Atividades executadas fora do escopo serão cobradas separadamente; § O contrato poderá ser rescindo a qualquer tempo, por falta de cumprimento do SLA acordado; § Caso o cliente deseje rescindir o contrato de forma unilateral e imotivada, haverá um ônus de 50% do 11 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',31,'saldo remanescente do total da contratação. Esta condição poderá ser validada de comum acordo entre as partes quando da formalização do contrato com o Cliente. § Em caso de necessidade para atendimento fora de horário comercial e/ou final de semana, deverá ser agendado de comum acordo com o cliente o melhor horário de atendimento. RESTRIÇÕES · Os especialistas não atuarão com softwares (aplicações) e ou banco de dados que não fazem parte do escopo de trabalho, não sendo elegíveis, também a SLA; · Os especialistas não atuarão com outros equipamentos (hardwares) que não fazem parte da lista, conforme indicados no item 2.5; · A Union Asset, não desenvolve firmwares, fixes, patches, bios e ou device drivers para hardware e ou softwares, cuja responsabilidade é exclusivamente do fabricante (IBM, Dell, HP, VMWare, Microsoft entre outros) do equipamento. · Será responsabilidade do cliente a realização e atuação dos backups/restores nos respectivos equipamentos (Tape Library, Blade e Switch) indicados nesta Proposta; · Não será realizada análise de performance dos equipamentos em relação aos seus sistemas operacionais, aplicativos, bancos de dados e conectividade (cabos de rede, cabos de fibra), excetuando, situações de critério de hardware (memória, discos, placas), Devices Drivers e Firmwares. · Será de responsabilidade de o cliente prover acesso dos profissionais às dependências do Cliente para atendimento de manutenção dos equipamentos, quando necessitar. · A Union Asset não é responsável em realizar manutenção de equipamentos, por eventuais problemas adversos e ou técnicos de Data Center, como por exemplo, curto-circuito elétrico, incêndios, inundações e ou desabamentos. Nestes casos, as trocas de peças e serviços de atendimentos serão faturados, independente do contrato manutenção em vigência. 8. Matriz de responsabilidade Responsabilidades Contratada Cliente Realizar ronda periódica sempre que necessários nos equipamentos listados no X contrato; Providenciar e disponibilizar a infraestrutura e acessos para a realização das X atividades; Realizar análise e diagnóstico de logs para efetuar, se necessário, a troca de X peças; Informar ao cliente (Gestor) sobre as atividades realizadas e eventuais problemas X e soluções; 12 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',32,'Apresentar relatório de chamados mensais com os atendimentos realizados X (peças trocadas, atualizações). 9. Condições comerciais 9.1. Preço Preço unitário Preço total Produtos/serviços Meses (mensal) (06 meses) 04 (quatro) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do 12 R$ 3.027,24 R$ 36.326,88 fabricante Brocade modelo DCX8510-4 Val or t ot a l R$ 36.326,88 9.2. Faturamento Faturamento Pagamento UNION ASSET Prazo de pagamento, após emissão de ordem de compra 30 dias 13 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',33,'Dados cadastrais UNION ASSET Razão Social União de Tecnologia e Serviços Especializados em Gestão e Manutenção de Equipamentos LTDA CNPJ 35.365.411/0001-65 Endereço Alameda Rio Negro, 503 cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06.454.000 Contato Área de Operações/Financeiro Juliana Macedo financeiro.grupounionit@unionit.com.br Telefones Unidade Alphaville: 11 4552-7522 Unidade Berrini: 11 5105 7080 11 94266 9327 9.3. Reajustes, termos e condições de pagamento Os valores indicados nesta proposta serão reajustados anualmente (ao final do período de 12 meses) de acordo índice de correção IPCA-E (IBGE) ou outro índice que substitua o mesmo, caso haja exclusão IPCA-E. Os valores poderão sofrer alterações, mesmo depois de aceita pelo cliente, em razão da mudança de alíquotas de impostos sobre eles incidentes (direta ou indiretamente) ou pela criação de novos impostos, sempre por determinação da legislação aplicável. 9.4. Atrasos O não cumprimento de obrigações desta proposta pelo CLIENTE, que implique o atraso no cronograma, não exime o CLIENTE do cumprimento das demais obrigações, em especial as financeiras. Atrasos no pagamento por parte do CLIENTE, das faturas emitidas, podem gerar a imediata interrupção do serviço, cabendo ao CLIENTE arcar com todo o ônus decorrente desta interrupção. A falta de pagamento por parte do CLIENTE, no prazo estipulado acima, implicará ainda, nas multas indicadas a seguir que incidirão até a data do efetivo pagamento: Correção monetária com base na evolução do IGPM (FGV), mais juros de mora de 1% (um por cento) ao mês, ambos calculados pro rata; Multa moratória de 2% (dois por cento) sobre o saldo devedor em atraso, até o trigésimo dia da data de 14 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',34,'incidência dos encargos moratórios. 9.5. Taxas e impostos Todos os impostos, taxas e contribuições fiscais, previdenciárias, trabalhistas, que incidam ou venham a incidir sobre os produtos e serviços são de exclusiva responsabilidade da proponente, e deverão estar aqui contemplados. 9.6. Validade da proposta A validade desta proposta é de 30 dias. 10. Qualificação da Union IT valor agregado A UNION IT tem a competência técnica para auxiliar o Cliente no dia a dia, agregando conhecimento e experiência em desenhos e revisão de arquitetura, buscando propor novas soluções, bem como, utilizar a eficiência máxima oferecida pelos produtos instalados. · Profissionais Treinados e Certificados: Todos os profissionais da Union IT trabalham em regime CLT e são constantemente treinados, auditados e certificados no mais alto nível de requerimento dos principais fabricantes de TI, permitindo inovação em nossas propostas de trabalho. · Atuação no mercado de Tecnologia: A Union IT tem atuado no mercado de tecnologia desde 1999, junto a grandes empresas e realizando atividades de Suporte/Administração de Missão Crítica, tendo em vista a disponibilidade, segurança e performance dos ambientes; · Certificações e Especialização: A Union IT tem mais de 64 certificações técnicas consolidadas em todas as tecnologias (Hardware e Softwares) que representamos. · Acesso aos Laboratórios: A Union IT tem acesso direto aos laboratórios dos fabricantes para realizar consultas e ou solicitações de informações técnicas, visando a resolução de problemas. · Referência em clientes: A Union IT atua nos diversos segmentos, e sobretudo, especializado no setor de Finanças, desde a origem em 1999. 15 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',35,'11. Parceiros 12. Clientes 13. Acordo de confidencialidade As partes aqui representadas entendem que informações (impressas, faladas ou armazenadas em meios magnéticos) oriundas desta proposta e dos contratos, documentos (inclusive este) e serviços decorrentes da sua execução, devem ser considerados confidenciais pela parte autora ou reveladora. As partes concordam e se obrigam a manter sigilosas todas as informações classificadas como confidenciais, bem como a comunicar a todos os seus funcionários, sócios, diretores, prepostos, fornecedores, subcontratados, prestadores de serviços e parceiros dos termos deste acordo de confidencialidade. Quando assinado, este documento é a formalização de que as partes autorizam expressamente a divulgação da marca e da solução negociada, somente para efeitos de marketing (referência de caso de sucesso entre outros). 16 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',36,'14. Aceite da proposta Os valores apresentados nesta proposta serão revisados quando do término de sua validade. Para que os serviços aqui mencionados possam ser inicializados, o cliente deverá dar aceitação desta proposta, através da assinatura da mesma e ou emissão do Pedido de Compras, mencionando o respectivo número (da proposta) para, seguido do retorno deste documento a Union All Services (União de Serviços Profissionais de Tecnologia e Informação Ltda), CNPJ no. 18.390.606/0001 -46, em até 30 (trinta) dias após a emissão desta proposta. São Paulo, 01/04/2025. Estamos de acordo com a proposta oferecida: Cliente (carimbo empresa) Union Asset (carimbo empresa) RG: RG: Cargo: Cargo: Testemunhas Nome: Nome: RG: RG: 17 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
source_page('doc_ocs_122_2025',37,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: AT/DESET ANEXO IIl - MATRIZ DE RISCOS Categoria do Descrigao Consequéncia Medidas |Alocagaodo Risco Mitigadoras Risco Risco Atinente| Atraso na execucdo do objeto contratual por Periodo sem Diligénciada | Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execugao servigos de execugao suporte e contratual. aplicagdo de penalidades. Fatos retardadores ou impeditivos da execugao} Periodo sem Planejamento | Contratada do Contrato préprios do risco ordinario da cobertura dos empresarial. atividade empresarial ou da execugao. servicgos de suporte. Atraso na execugao do objeto contratual por Periodo sem Cumprimento BNDES culpa do BNDES coberturados [pelo BNDES das servigos de atividades suporte. necessarias a regular execugao contratual. Fatos retardadores ou impeditivos da execu¢ao|Aumento do custo} Revisao de BNDES do Contrato que nao estejam na sua alea _ ho produto e/ou do prego. ordinaria, tais como fatos do principe, caso servicgo. fortuito ou de for¢a maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. Risco da Alteragaéo de enquadramento tributario, em Aumento ou Planejamento | Contratada Atividade azo do resultado ou de mudanga da atividade| diminuigéo do tributario. Empresarial jempresarial, bem como por erro da Contratada lucro da na avaliagao da hipdtese de incidéncia Contratada. tributaria. Variagao da taxa de cambio [Aumento do custo] Instrumentos | Contratada Ko produto e/oudg __financeiros servico. de protegao cambial (hedge). Elevagao dos custos operacionais parao |Aumento do custo} Reajuste anual | BNDES desenvolvimento da atividade empresarial em do produto e/ou do de prego. geral e para a execugao do objeto em servigo. particular, tais como aumento de prego de insumos, prestadores de servig¢o e mao de obra. Elevacao dos custos operacionais definidos na Planejamento |Contratado linha anterior, quando superior ao indice de reajuste previsto na Clausula de Equilibrio Econémico- Financeiro do Contrato. [Aumento do custo] Ko produto e/ou dq empresarial. servigo. Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATUDESET/GINF David Silva Boechat Gerente ATVDESETIGINF a').
source_page('doc_ocs_122_2025',38,'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/IDESET Riscos Responsabilizagao do BNDES por verbas |Geragao de custos Ressarcimento, | Contratada Trabalhista e {trabalhistas e previdenciarias dos profissionais | trabalhistas e/ou |pela Contratada, Previdenciario da Contratada alocados na execugao do objeto} previdenciarios | ou retengao de contratual. para o BNDES, pagamento e lalém de eventuais} compensacao honordarios com valores a advocaticios, jestadevidos, da multas e verbas quantia sucumbenciais. |despendida pelo BNDES. Risco Responsabilizagaéo do BNDES por Débito ou Ressarcimento, | Contratada Tributario fecolhimento indevido em valor menor ou maior crédito tributario |pela Contratada, e Fiscal (nado | que o necessario, ou ainda de auséncia de ou fiscal (nado ou retengdo de tributario). recolhimento, quando devido, sem que haja tributario). pagamento e culpa do BNDES. compensagao com valores a jlesta devidos, da quantia idespendida pelo BNDES. Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATVDESET/GINF a David Silva Boochat cur ATUDESETIGINE').
source_page('doc_ocs_122_2025',39,'Lista de Assinaturas Sistema SMD / Trâmite: 168794').
source_page_extraction_method('doc_ocs_122_2025',8,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',9,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',10,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',11,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',12,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',13,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',14,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',15,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',16,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',17,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',18,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_122_2025',38,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_122_2025','legal_service_agreement').
instance_of('c122_2025_provider','agent').
instance_of('c122_2025_customer','agent').
contract('contrato_ocs_122_2025').
plays_role('c122_2025_provider','hired_service_provider_role','contrato_ocs_122_2025').
plays_role('c122_2025_customer','service_customer_role','contrato_ocs_122_2025').
contract_metadata('contrato_ocs_122_2025','numero_ocs','122/2025').
contract_metadata_source('contrato_ocs_122_2025','numero_ocs','doc_ocs_122_2025',1).
contract_metadata('contrato_ocs_122_2025','numero_sap','4400006387').
contract_metadata_source('contrato_ocs_122_2025','numero_sap','doc_ocs_122_2025',1).
contract_metadata('contrato_ocs_122_2025','contratado','UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA').
contract_metadata_source('contrato_ocs_122_2025','contratado','doc_ocs_122_2025',1).
contract_metadata('contrato_ocs_122_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_122_2025','contratante','doc_ocs_122_2025',1).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00001','Preambulo','CONTRATO SAP Nº 4400006387').
clause_of('c122_2025_main_00001','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',1,'Preambulo','CONTRATO SAP Nº 4400006387').
contract_source_location('doc_ocs_122_2025',1,pages([1])).
contract_provenance('c122_2025_main_00001','doc_ocs_122_2025',paragraphs([1])).
contract_provenance_page('c122_2025_main_00001','doc_ocs_122_2025',pages([1])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, NA FORMA ABAIXO:').
clause_of('c122_2025_main_00002','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_122_2025',2,pages([1])).
contract_provenance('c122_2025_main_00002','doc_ocs_122_2025',paragraphs([2])).
contract_provenance_page('c122_2025_main_00002','doc_ocs_122_2025',pages([1])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, com sede na Alameda Rio Negro, 503 cj. 811 – Alphaville Centro Industrial e Empresarial - Barueri/SP, CEP: 06.454., inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 35.365.411/0001-65, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 057/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 03/04/2025, por intermédio da IP ATI/DESET nº 008/2025, de 25/03/2025, conforme previsão orçamentária sob rubrica n° 3101300005, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c122_2025_main_00003','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA, com sede na Alameda Rio Negro, 503 cj. 811 – Alphaville Centro Industrial e Empresarial - Barueri/SP, CEP: 06.454., inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 35.365.411/0001-65, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 057/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 03/04/2025, por intermédio da IP ATI/DESET nº 008/2025, de 25/03/2025, conforme previsão orçamentária sob rubrica n° 3101300005, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_122_2025',3,pages([1])).
contract_provenance('c122_2025_main_00003','doc_ocs_122_2025',paragraphs([3])).
contract_provenance_page('c122_2025_main_00003','doc_ocs_122_2025',pages([1])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00004','1. OBJETO','1. OBJETO: Prestação de serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de manutenção de hardware para').
clause_of('c122_2025_main_00004','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',4,'1. OBJETO','1. OBJETO: Prestação de serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de manutenção de hardware para').
contract_source_location('doc_ocs_122_2025',4,pages([1])).
contract_provenance('c122_2025_main_00004','doc_ocs_122_2025',paragraphs([4])).
contract_provenance_page('c122_2025_main_00004','doc_ocs_122_2025',pages([1])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00005','1. OBJETO','todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c122_2025_main_00005','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',5,'1. OBJETO','todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_122_2025',5,pages([2])).
contract_provenance('c122_2025_main_00005','doc_ocs_122_2025',paragraphs([5])).
contract_provenance_page('c122_2025_main_00005','doc_ocs_122_2025',pages([2])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00006','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor unitário de R$ 3.027,24 (três mil, vinte e sete reais e vinte e quatro centavos), perfazendo o valor global de até R$ R$ 36.326,88 (trinta e seis mil trezentos e vinte e seis reais e oitenta e oito centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
clause_of('c122_2025_main_00006','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',6,'2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor unitário de R$ 3.027,24 (três mil, vinte e sete reais e vinte e quatro centavos), perfazendo o valor global de até R$ R$ 36.326,88 (trinta e seis mil trezentos e vinte e seis reais e oitenta e oito centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
contract_source_location('doc_ocs_122_2025',6,pages([2])).
contract_provenance('c122_2025_main_00006','doc_ocs_122_2025',paragraphs([6])).
contract_provenance_page('c122_2025_main_00006','doc_ocs_122_2025',pages([2])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00007','3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por último.').
clause_of('c122_2025_main_00007','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',7,'3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por último.').
contract_source_location('doc_ocs_122_2025',7,pages([2])).
contract_provenance('c122_2025_main_00007','doc_ocs_122_2025',paragraphs([7])).
contract_provenance_page('c122_2025_main_00007','doc_ocs_122_2025',pages([2])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00008','4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c122_2025_main_00008','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',8,'4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_122_2025',8,pages([2])).
contract_provenance('c122_2025_main_00008','doc_ocs_122_2025',paragraphs([8])).
contract_provenance_page('c122_2025_main_00008','doc_ocs_122_2025',pages([2])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00009','4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
clause_of('c122_2025_main_00009','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',9,'4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
contract_source_location('doc_ocs_122_2025',9,pages([2])).
contract_provenance('c122_2025_main_00009','doc_ocs_122_2025',paragraphs([9])).
contract_provenance_page('c122_2025_main_00009','doc_ocs_122_2025',pages([2])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00010','4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c122_2025_main_00010','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',10,'4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_122_2025',10,pages([3])).
contract_provenance('c122_2025_main_00010','doc_ocs_122_2025',paragraphs([10])).
contract_provenance_page('c122_2025_main_00010','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00011','5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
clause_of('c122_2025_main_00011','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',11,'5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
contract_source_location('doc_ocs_122_2025',11,pages([3])).
contract_provenance('c122_2025_main_00011','doc_ocs_122_2025',paragraphs([11])).
contract_provenance_page('c122_2025_main_00011','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00012','5. PENALIDADES','I. advertência;').
clause_of('c122_2025_main_00012','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',12,'5. PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_122_2025',12,pages([3])).
contract_provenance('c122_2025_main_00012','doc_ocs_122_2025',paragraphs([12])).
contract_provenance_page('c122_2025_main_00012','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00013','5. PENALIDADES','II. multa de até 10% (dez por cento) apurada de acordo com a gravidade da infração, incidente sobre o valor global do contrato, ,0por qualquer descumprimento das demais obrigações previstas neste instrumento; e').
clause_of('c122_2025_main_00013','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',13,'5. PENALIDADES','II. multa de até 10% (dez por cento) apurada de acordo com a gravidade da infração, incidente sobre o valor global do contrato, ,0por qualquer descumprimento das demais obrigações previstas neste instrumento; e').
contract_source_location('doc_ocs_122_2025',13,pages([3])).
contract_provenance('c122_2025_main_00013','doc_ocs_122_2025',paragraphs([13])).
contract_provenance_page('c122_2025_main_00013','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00014','5. PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c122_2025_main_00014','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',14,'5. PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_122_2025',14,pages([3])).
contract_provenance('c122_2025_main_00014','doc_ocs_122_2025',paragraphs([14])).
contract_provenance_page('c122_2025_main_00014','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00015','5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c122_2025_main_00015','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',15,'5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_122_2025',15,pages([3])).
contract_provenance('c122_2025_main_00015','doc_ocs_122_2025',paragraphs([15])).
contract_provenance_page('c122_2025_main_00015','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00016','5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c122_2025_main_00016','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',16,'5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_122_2025',16,pages([3])).
contract_provenance('c122_2025_main_00016','doc_ocs_122_2025',paragraphs([16])).
contract_provenance_page('c122_2025_main_00016','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00017','5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
clause_of('c122_2025_main_00017','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',17,'5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
contract_source_location('doc_ocs_122_2025',17,pages([3])).
contract_provenance('c122_2025_main_00017','doc_ocs_122_2025',paragraphs([17])).
contract_provenance_page('c122_2025_main_00017','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00018','5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c122_2025_main_00018','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',18,'5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_122_2025',18,pages([3])).
contract_provenance('c122_2025_main_00018','doc_ocs_122_2025',paragraphs([18])).
contract_provenance_page('c122_2025_main_00018','doc_ocs_122_2025',pages([3])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00019','5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c122_2025_main_00019','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',19,'5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_122_2025',19,pages([4])).
contract_provenance('c122_2025_main_00019','doc_ocs_122_2025',paragraphs([19])).
contract_provenance_page('c122_2025_main_00019','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00020','5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c122_2025_main_00020','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',20,'5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_122_2025',20,pages([4])).
contract_provenance('c122_2025_main_00020','doc_ocs_122_2025',paragraphs([20])).
contract_provenance_page('c122_2025_main_00020','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00021','5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c122_2025_main_00021','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',21,'5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_122_2025',21,pages([4])).
contract_provenance('c122_2025_main_00021','doc_ocs_122_2025',paragraphs([21])).
contract_provenance_page('c122_2025_main_00021','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00022','5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c122_2025_main_00022','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',22,'5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_122_2025',22,pages([4])).
contract_provenance('c122_2025_main_00022','doc_ocs_122_2025',paragraphs([22])).
contract_provenance_page('c122_2025_main_00022','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00023','5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c122_2025_main_00023','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',23,'5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_122_2025',23,pages([4])).
contract_provenance('c122_2025_main_00023','doc_ocs_122_2025',paragraphs([23])).
contract_provenance_page('c122_2025_main_00023','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00024','5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c122_2025_main_00024','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',24,'5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_122_2025',24,pages([4])).
contract_provenance('c122_2025_main_00024','doc_ocs_122_2025',paragraphs([24])).
contract_provenance_page('c122_2025_main_00024','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00025','5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c122_2025_main_00025','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',25,'5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_122_2025',25,pages([4])).
contract_provenance('c122_2025_main_00025','doc_ocs_122_2025',paragraphs([25])).
contract_provenance_page('c122_2025_main_00025','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00026','6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c122_2025_main_00026','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',26,'6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_122_2025',26,pages([4])).
contract_provenance('c122_2025_main_00026','doc_ocs_122_2025',paragraphs([26])).
contract_provenance_page('c122_2025_main_00026','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00027','6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c122_2025_main_00027','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',27,'6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_122_2025',27,pages([4])).
contract_provenance('c122_2025_main_00027','doc_ocs_122_2025',paragraphs([27])).
contract_provenance_page('c122_2025_main_00027','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00028','6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c122_2025_main_00028','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',28,'6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_122_2025',28,pages([4])).
contract_provenance('c122_2025_main_00028','doc_ocs_122_2025',paragraphs([28])).
contract_provenance_page('c122_2025_main_00028','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00029','6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c122_2025_main_00029','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',29,'6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_122_2025',29,pages([4])).
contract_provenance('c122_2025_main_00029','doc_ocs_122_2025',paragraphs([29])).
contract_provenance_page('c122_2025_main_00029','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00030','6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c122_2025_main_00030','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',30,'6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_122_2025',30,pages([4])).
contract_provenance('c122_2025_main_00030','doc_ocs_122_2025',paragraphs([30])).
contract_provenance_page('c122_2025_main_00030','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00031','6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c122_2025_main_00031','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',31,'6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_122_2025',31,pages([4])).
contract_provenance('c122_2025_main_00031','doc_ocs_122_2025',paragraphs([31])).
contract_provenance_page('c122_2025_main_00031','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00032','6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c122_2025_main_00032','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',32,'6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_122_2025',32,pages([4])).
contract_provenance('c122_2025_main_00032','doc_ocs_122_2025',paragraphs([32])).
contract_provenance_page('c122_2025_main_00032','doc_ocs_122_2025',pages([4])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00033','6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c122_2025_main_00033','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',33,'6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_122_2025',33,pages([5])).
contract_provenance('c122_2025_main_00033','doc_ocs_122_2025',paragraphs([33])).
contract_provenance_page('c122_2025_main_00033','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00034','6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c122_2025_main_00034','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',34,'6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_122_2025',34,pages([5])).
contract_provenance('c122_2025_main_00034','doc_ocs_122_2025',paragraphs([34])).
contract_provenance_page('c122_2025_main_00034','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00035','6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c122_2025_main_00035','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',35,'6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_122_2025',35,pages([5])).
contract_provenance('c122_2025_main_00035','doc_ocs_122_2025',paragraphs([35])).
contract_provenance_page('c122_2025_main_00035','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00036','6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c122_2025_main_00036','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',36,'6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_122_2025',36,pages([5])).
contract_provenance('c122_2025_main_00036','doc_ocs_122_2025',paragraphs([36])).
contract_provenance_page('c122_2025_main_00036','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00037','6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
clause_of('c122_2025_main_00037','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',37,'6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
contract_source_location('doc_ocs_122_2025',37,pages([5])).
contract_provenance('c122_2025_main_00037','doc_ocs_122_2025',paragraphs([37])).
contract_provenance_page('c122_2025_main_00037','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00038','6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c122_2025_main_00038','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',38,'6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_122_2025',38,pages([5])).
contract_provenance('c122_2025_main_00038','doc_ocs_122_2025',paragraphs([38])).
contract_provenance_page('c122_2025_main_00038','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00039','6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c122_2025_main_00039','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',39,'6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_122_2025',39,pages([5])).
contract_provenance('c122_2025_main_00039','doc_ocs_122_2025',paragraphs([39])).
contract_provenance_page('c122_2025_main_00039','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00040','7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c122_2025_main_00040','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',40,'7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_122_2025',40,pages([5])).
contract_provenance('c122_2025_main_00040','doc_ocs_122_2025',paragraphs([40])).
contract_provenance_page('c122_2025_main_00040','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00041','7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c122_2025_main_00041','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',41,'7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_122_2025',41,pages([5])).
contract_provenance('c122_2025_main_00041','doc_ocs_122_2025',paragraphs([41])).
contract_provenance_page('c122_2025_main_00041','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00042','7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c122_2025_main_00042','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',42,'7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_122_2025',42,pages([5])).
contract_provenance('c122_2025_main_00042','doc_ocs_122_2025',paragraphs([42])).
contract_provenance_page('c122_2025_main_00042','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00043','7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c122_2025_main_00043','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',43,'7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_122_2025',43,pages([5])).
contract_provenance('c122_2025_main_00043','doc_ocs_122_2025',paragraphs([43])).
contract_provenance_page('c122_2025_main_00043','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00044','7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c122_2025_main_00044','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',44,'7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_source_location('doc_ocs_122_2025',44,pages([5])).
contract_provenance('c122_2025_main_00044','doc_ocs_122_2025',paragraphs([44])).
contract_provenance_page('c122_2025_main_00044','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00045','7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c122_2025_main_00045','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',45,'7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_122_2025',45,pages([5])).
contract_provenance('c122_2025_main_00045','doc_ocs_122_2025',paragraphs([45])).
contract_provenance_page('c122_2025_main_00045','doc_ocs_122_2025',pages([5])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00046','7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c122_2025_main_00046','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',46,'7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_122_2025',46,pages([6])).
contract_provenance('c122_2025_main_00046','doc_ocs_122_2025',paragraphs([46])).
contract_provenance_page('c122_2025_main_00046','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00047','7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c122_2025_main_00047','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',47,'7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_source_location('doc_ocs_122_2025',47,pages([6])).
contract_provenance('c122_2025_main_00047','doc_ocs_122_2025',paragraphs([47])).
contract_provenance_page('c122_2025_main_00047','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00048','7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
clause_of('c122_2025_main_00048','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',48,'7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
contract_source_location('doc_ocs_122_2025',48,pages([6])).
contract_provenance('c122_2025_main_00048','doc_ocs_122_2025',paragraphs([48])).
contract_provenance_page('c122_2025_main_00048','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00049','7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c122_2025_main_00049','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',49,'7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_122_2025',49,pages([6])).
contract_provenance('c122_2025_main_00049','doc_ocs_122_2025',paragraphs([49])).
contract_provenance_page('c122_2025_main_00049','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00050','7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c122_2025_main_00050','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',50,'7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_122_2025',50,pages([6])).
contract_provenance('c122_2025_main_00050','doc_ocs_122_2025',paragraphs([50])).
contract_provenance_page('c122_2025_main_00050','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00051','7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
clause_of('c122_2025_main_00051','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',51,'7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
contract_source_location('doc_ocs_122_2025',51,pages([6])).
contract_provenance('c122_2025_main_00051','doc_ocs_122_2025',paragraphs([51])).
contract_provenance_page('c122_2025_main_00051','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00052','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa- fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c122_2025_main_00052','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',52,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa- fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_122_2025',52,pages([6])).
contract_provenance('c122_2025_main_00052','doc_ocs_122_2025',paragraphs([52])).
contract_provenance_page('c122_2025_main_00052','doc_ocs_122_2025',pages([6])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00053','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. Na ausência, por quaisquer motivos, atuará como gestor ou gestora substituto um dos seguintes analistas da ATI/DESET/GINF: Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
clause_of('c122_2025_main_00053','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',53,'9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. Na ausência, por quaisquer motivos, atuará como gestor ou gestora substituto um dos seguintes analistas da ATI/DESET/GINF: Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
contract_source_location('doc_ocs_122_2025',53,pages([7])).
contract_provenance('c122_2025_main_00053','doc_ocs_122_2025',paragraphs([53])).
contract_provenance_page('c122_2025_main_00053','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00054','10. FORO','10. FORO: Cidade do Rio de Janeiro.').
clause_of('c122_2025_main_00054','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',54,'10. FORO','10. FORO: Cidade do Rio de Janeiro.').
contract_source_location('doc_ocs_122_2025',54,pages([7])).
contract_provenance('c122_2025_main_00054','doc_ocs_122_2025',paragraphs([54])).
contract_provenance_page('c122_2025_main_00054','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00055','11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
clause_of('c122_2025_main_00055','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',55,'11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
contract_source_location('doc_ocs_122_2025',55,pages([7])).
contract_provenance('c122_2025_main_00055','doc_ocs_122_2025',paragraphs([55])).
contract_provenance_page('c122_2025_main_00055','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00056','11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
clause_of('c122_2025_main_00056','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',56,'11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
contract_source_location('doc_ocs_122_2025',56,pages([7])).
contract_provenance('c122_2025_main_00056','doc_ocs_122_2025',paragraphs([56])).
contract_provenance_page('c122_2025_main_00056','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00057','11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c122_2025_main_00057','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',57,'11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_122_2025',57,pages([7])).
contract_provenance('c122_2025_main_00057','doc_ocs_122_2025',paragraphs([57])).
contract_provenance_page('c122_2025_main_00057','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00058','11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c122_2025_main_00058','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',58,'11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_122_2025',58,pages([7])).
contract_provenance('c122_2025_main_00058','doc_ocs_122_2025',paragraphs([58])).
contract_provenance_page('c122_2025_main_00058','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00059','11. DISPOSIÇÕES FINAIS','UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA.').
clause_of('c122_2025_main_00059','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',59,'11. DISPOSIÇÕES FINAIS','UNIÃO DE TECNOLOGIA E SERVIÇOS ESPECIALIZADOS EM GESTÃO E MANUTENÇÃO DE EQUIPAMENTOS LTDA.').
contract_source_location('doc_ocs_122_2025',59,pages([7])).
contract_provenance('c122_2025_main_00059','doc_ocs_122_2025',paragraphs([59])).
contract_provenance_page('c122_2025_main_00059','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00060','11. DISPOSIÇÕES FINAIS','Testemunhas:').
clause_of('c122_2025_main_00060','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',60,'11. DISPOSIÇÕES FINAIS','Testemunhas:').
contract_source_location('doc_ocs_122_2025',60,pages([7])).
contract_provenance('c122_2025_main_00060','doc_ocs_122_2025',paragraphs([60])).
contract_provenance_page('c122_2025_main_00060','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_main_00061','11. DISPOSIÇÕES FINAIS','__________________________________ __________________________________').
clause_of('c122_2025_main_00061','contrato_ocs_122_2025').
contract_source_unit('doc_ocs_122_2025',61,'11. DISPOSIÇÕES FINAIS','__________________________________ __________________________________').
contract_source_location('doc_ocs_122_2025',61,pages([7])).
contract_provenance('c122_2025_main_00061','doc_ocs_122_2025',paragraphs([61])).
contract_provenance_page('c122_2025_main_00061','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_et_00001','Preambulo','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00001','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',1,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',1,'pagina_8').
et_source_location('et_ocs_122_2025',1,pages([8])).
et_specification('et_ocs_122_2025',1,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00001','et_ocs_122_2025',paragraphs([1])).
et_provenance_page('c122_2025_et_00001','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00001','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00002','Preambulo','ANEXO 1 - TERMO DE REFERENCIA').
clause_of('c122_2025_et_00002','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',2,'ANEXO 1 - TERMO DE REFERENCIA').
et_source_item('et_ocs_122_2025',2,'pagina_8').
et_source_location('et_ocs_122_2025',2,pages([8])).
et_specification('et_ocs_122_2025',2,'san_switch_hardware_and_public_software_technical_support','documented_item','ANEXO 1 - TERMO DE REFERENCIA').
et_provenance('c122_2025_et_00002','et_ocs_122_2025',paragraphs([2])).
et_provenance_page('c122_2025_et_00002','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00002','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00003','ET 1','1. OBJETO').
clause_of('c122_2025_et_00003','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',3,'1. OBJETO').
et_source_item('et_ocs_122_2025',3,'1').
et_source_location('et_ocs_122_2025',3,pages([8])).
et_specification('et_ocs_122_2025',3,'san_switch_hardware_and_public_software_technical_support','documented_item','1. OBJETO').
et_provenance('c122_2025_et_00003','et_ocs_122_2025',paragraphs([3])).
et_provenance_page('c122_2025_et_00003','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00003','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00004','ET 1','Contratagao dos servicos de suporte técnico para a solugao de comutadores SAN, do fabricante “Broadcom”, compreendendo as atividades de manutengao de hardware para todos os componentes da solugao e instalagao/atualizagao de softwares disponibilizados pelo fabricante e de dominio publico, pelo periodo de até 12 (doze) meses.').
clause_of('c122_2025_et_00004','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',4,'Contratagao dos servicos de suporte técnico para a solugao de comutadores SAN, do fabricante “Broadcom”, compreendendo as atividades de manutengao de hardware para todos os componentes da solugao e instalagao/atualizagao de softwares disponibilizados pelo fabricante e de dominio publico, pelo periodo de até 12 (doze) meses.').
et_source_item('et_ocs_122_2025',4,'pagina_8').
et_source_location('et_ocs_122_2025',4,pages([8])).
et_specification('et_ocs_122_2025',4,'san_switch_hardware_and_public_software_technical_support','documented_item','Contratagao dos servicos de suporte técnico para a solugao de comutadores SAN, do fabricante “Broadcom”, compreendendo as atividades de manutengao de hardware para todos os componentes da solugao e instalagao/atualizagao de softwares disponibilizados pelo fabricante e de dominio publico, pelo periodo de até 12 (doze) meses.').
et_provenance('c122_2025_et_00004','et_ocs_122_2025',paragraphs([4])).
et_provenance_page('c122_2025_et_00004','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00004','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00005','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c122_2025_et_00005','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',5,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_122_2025',5,'2').
et_source_location('et_ocs_122_2025',5,pages([8])).
et_specification('et_ocs_122_2025',5,'san_switch_hardware_and_public_software_technical_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c122_2025_et_00005','et_ocs_122_2025',paragraphs([5])).
et_provenance_page('c122_2025_et_00005','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00005','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00006','ET 2','Os escritérios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c122_2025_et_00006','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',6,'Os escritérios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_122_2025',6,'pagina_8').
et_source_location('et_ocs_122_2025',6,pages([8])).
et_specification('et_ocs_122_2025',6,'san_switch_hardware_and_public_software_technical_support','documented_item','Os escritérios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_provenance('c122_2025_et_00006','et_ocs_122_2025',paragraphs([6])).
et_provenance_page('c122_2025_et_00006','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00006','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00007','ET 2','A. Rio de Janeiro (datacenter principal e prédio administrativo)').
clause_of('c122_2025_et_00007','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',7,'A. Rio de Janeiro (datacenter principal e prédio administrativo)').
et_source_item('et_ocs_122_2025',7,'pagina_8').
et_source_location('et_ocs_122_2025',7,pages([8])).
et_specification('et_ocs_122_2025',7,'san_switch_hardware_and_public_software_technical_support','documented_item','A. Rio de Janeiro (datacenter principal e prédio administrativo)').
et_provenance('c122_2025_et_00007','et_ocs_122_2025',paragraphs([7])).
et_provenance_page('c122_2025_et_00007','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00007','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00008','ET 2','DC1 — Datacenter principal do BNDES').
clause_of('c122_2025_et_00008','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',8,'DC1 — Datacenter principal do BNDES').
et_source_item('et_ocs_122_2025',8,'pagina_8').
et_source_location('et_ocs_122_2025',8,pages([8])).
et_specification('et_ocs_122_2025',8,'san_switch_hardware_and_public_software_technical_support','documented_item','DC1 — Datacenter principal do BNDES').
et_provenance('c122_2025_et_00008','et_ocs_122_2025',paragraphs([8])).
et_provenance_page('c122_2025_et_00008','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00008','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00009','ET 2','EDSER\\ - Edificio de Servigos do BNDES').
clause_of('c122_2025_et_00009','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',9,'EDSER\\ - Edificio de Servigos do BNDES').
et_source_item('et_ocs_122_2025',9,'pagina_8').
et_source_location('et_ocs_122_2025',9,pages([8])).
et_specification('et_ocs_122_2025',9,'san_switch_hardware_and_public_software_technical_support','documented_item','EDSER\\ - Edificio de Servigos do BNDES').
et_provenance('c122_2025_et_00009','et_ocs_122_2025',paragraphs([9])).
et_provenance_page('c122_2025_et_00009','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00009','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00010','ET 2','Avenida Republica do Chile 100').
clause_of('c122_2025_et_00010','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',10,'Avenida Republica do Chile 100').
et_source_item('et_ocs_122_2025',10,'pagina_8').
et_source_location('et_ocs_122_2025',10,pages([8])).
et_specification('et_ocs_122_2025',10,'san_switch_hardware_and_public_software_technical_support','documented_item','Avenida Republica do Chile 100').
et_provenance('c122_2025_et_00010','et_ocs_122_2025',paragraphs([10])).
et_provenance_page('c122_2025_et_00010','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00010','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00011','ET 2','Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
clause_of('c122_2025_et_00011','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',11,'Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
et_source_item('et_ocs_122_2025',11,'pagina_8').
et_source_location('et_ocs_122_2025',11,pages([8])).
et_specification('et_ocs_122_2025',11,'san_switch_hardware_and_public_software_technical_support','documented_item','Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
et_provenance('c122_2025_et_00011','et_ocs_122_2025',paragraphs([11])).
et_provenance_page('c122_2025_et_00011','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00011','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00012','ET 2','B. Rio de Janeiro (datacenter alternativo e sala de opera¢ées) DC2 — Datacenter secundario do BNDES').
clause_of('c122_2025_et_00012','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',12,'B. Rio de Janeiro (datacenter alternativo e sala de opera¢ées) DC2 — Datacenter secundario do BNDES').
et_source_item('et_ocs_122_2025',12,'pagina_8').
et_source_location('et_ocs_122_2025',12,pages([8])).
et_specification('et_ocs_122_2025',12,'san_switch_hardware_and_public_software_technical_support','documented_item','B. Rio de Janeiro (datacenter alternativo e sala de opera¢ées) DC2 — Datacenter secundario do BNDES').
et_provenance('c122_2025_et_00012','et_ocs_122_2025',paragraphs([12])).
et_provenance_page('c122_2025_et_00012','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00012','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00013','ET 2','Estrada dos Bandeirantes, 10.916').
clause_of('c122_2025_et_00013','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',13,'Estrada dos Bandeirantes, 10.916').
et_source_item('et_ocs_122_2025',13,'pagina_8').
et_source_location('et_ocs_122_2025',13,pages([8])).
et_specification('et_ocs_122_2025',13,'san_switch_hardware_and_public_software_technical_support','documented_item','Estrada dos Bandeirantes, 10.916').
et_provenance('c122_2025_et_00013','et_ocs_122_2025',paragraphs([13])).
et_provenance_page('c122_2025_et_00013','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00013','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00014','ET 2','Vargem Pequena - Rio de Janeiro - RJ').
clause_of('c122_2025_et_00014','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',14,'Vargem Pequena - Rio de Janeiro - RJ').
et_source_item('et_ocs_122_2025',14,'pagina_8').
et_source_location('et_ocs_122_2025',14,pages([8])).
et_specification('et_ocs_122_2025',14,'san_switch_hardware_and_public_software_technical_support','documented_item','Vargem Pequena - Rio de Janeiro - RJ').
et_provenance('c122_2025_et_00014','et_ocs_122_2025',paragraphs([14])).
et_provenance_page('c122_2025_et_00014','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00014','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00015','ET 2','CEP: 22783-111').
clause_of('c122_2025_et_00015','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',15,'CEP: 22783-111').
et_source_item('et_ocs_122_2025',15,'pagina_8').
et_source_location('et_ocs_122_2025',15,pages([8])).
et_specification('et_ocs_122_2025',15,'san_switch_hardware_and_public_software_technical_support','documented_item','CEP: 22783-111').
et_provenance('c122_2025_et_00015','et_ocs_122_2025',paragraphs([15])).
et_provenance_page('c122_2025_et_00015','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00015','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00016','ET 3','3. COMPONENTES DA SOLUGAO DE COMUTADORES SAN').
clause_of('c122_2025_et_00016','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',16,'3. COMPONENTES DA SOLUGAO DE COMUTADORES SAN').
et_source_item('et_ocs_122_2025',16,'3').
et_source_location('et_ocs_122_2025',16,pages([8])).
et_specification('et_ocs_122_2025',16,'san_switch_hardware_and_public_software_technical_support','documented_item','3. COMPONENTES DA SOLUGAO DE COMUTADORES SAN').
et_provenance('c122_2025_et_00016','et_ocs_122_2025',paragraphs([16])).
et_provenance_page('c122_2025_et_00016','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00016','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00017','ET 3.1','3.1. Descrigaéo dos componentes que deverao estar contemplados pelo servigo de suporte objeto desta Especificagao Técnica:').
clause_of('c122_2025_et_00017','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',17,'3.1. Descrigaéo dos componentes que deverao estar contemplados pelo servigo de suporte objeto desta Especificagao Técnica:').
et_source_item('et_ocs_122_2025',17,'3.1').
et_source_location('et_ocs_122_2025',17,pages([8])).
et_specification('et_ocs_122_2025',17,'san_switch_hardware_and_public_software_technical_support','documented_item','3.1. Descrigaéo dos componentes que deverao estar contemplados pelo servigo de suporte objeto desta Especificagao Técnica:').
et_provenance('c122_2025_et_00017','et_ocs_122_2025',paragraphs([17])).
et_provenance_page('c122_2025_et_00017','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00017','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00018','ET 3.1.1','3.1.1. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versdo OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
clause_of('c122_2025_et_00018','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',18,'3.1.1. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versdo OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
et_source_item('et_ocs_122_2025',18,'3.1.1').
et_source_location('et_ocs_122_2025',18,pages([8])).
et_specification('et_ocs_122_2025',18,'san_switch_hardware_and_public_software_technical_support','documented_item','3.1.1. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versdo OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
et_provenance('c122_2025_et_00018','et_ocs_122_2025',paragraphs([18])).
et_provenance_page('c122_2025_et_00018','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00018','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00019','ET 3.1.2','3.1.2. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versao OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
clause_of('c122_2025_et_00019','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',19,'3.1.2. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versao OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
et_source_item('et_ocs_122_2025',19,'3.1.2').
et_source_location('et_ocs_122_2025',19,pages([8])).
et_specification('et_ocs_122_2025',19,'san_switch_hardware_and_public_software_technical_support','documented_item','3.1.2. 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versao OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
et_provenance('c122_2025_et_00019','et_ocs_122_2025',paragraphs([19])).
et_provenance_page('c122_2025_et_00019','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00019','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00020','ET 3.1.3','3.1.3. Cada um dos comutadores SAN descritos anteriormente possui os seguintes médulos em cada um dos siots;').
clause_of('c122_2025_et_00020','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',20,'3.1.3. Cada um dos comutadores SAN descritos anteriormente possui os seguintes médulos em cada um dos siots;').
et_source_item('et_ocs_122_2025',20,'3.1.3').
et_source_location('et_ocs_122_2025',20,pages([8])).
et_specification('et_ocs_122_2025',20,'san_switch_hardware_and_public_software_technical_support','documented_item','3.1.3. Cada um dos comutadores SAN descritos anteriormente possui os seguintes médulos em cada um dos siots;').
et_provenance('c122_2025_et_00020','et_ocs_122_2025',paragraphs([20])).
et_provenance_page('c122_2025_et_00020','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00020','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00021','ET 3.1.3','Slot Descrigao Cédigo').
clause_of('c122_2025_et_00021','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',21,'Slot Descrigao Cédigo').
et_source_item('et_ocs_122_2025',21,'pagina_8').
et_source_location('et_ocs_122_2025',21,pages([8])).
et_specification('et_ocs_122_2025',21,'san_switch_hardware_and_public_software_technical_support','documented_item','Slot Descrigao Cédigo').
et_provenance('c122_2025_et_00021','et_ocs_122_2025',paragraphs([21])).
et_provenance_page('c122_2025_et_00021','et_ocs_122_2025',pages([8])).
et_clause_scope('c122_2025_et_00021','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00022','ET 3.1.3','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00022','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',22,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',22,'pagina_9').
et_source_location('et_ocs_122_2025',22,pages([9])).
et_specification('et_ocs_122_2025',22,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00022','et_ocs_122_2025',paragraphs([22])).
et_provenance_page('c122_2025_et_00022','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00022','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00023','ET 3.1.3','1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE cpg').
clause_of('c122_2025_et_00023','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',23,'1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE cpg').
et_source_item('et_ocs_122_2025',23,'pagina_9').
et_source_location('et_ocs_122_2025',23,pages([9])).
et_specification('et_ocs_122_2025',23,'san_switch_hardware_and_public_software_technical_support','documented_item','1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE cpg').
et_provenance('c122_2025_et_00023','et_ocs_122_2025',paragraphs([23])).
et_provenance_page('c122_2025_et_00023','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00023','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00024','ET 3.1.3','5 CP BLADE cps').
clause_of('c122_2025_et_00024','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',24,'5 CP BLADE cps').
et_source_item('et_ocs_122_2025',24,'pagina_9').
et_source_location('et_ocs_122_2025',24,pages([9])).
et_specification('et_ocs_122_2025',24,'san_switch_hardware_and_public_software_technical_support','documented_item','5 CP BLADE cps').
et_provenance('c122_2025_et_00024','et_ocs_122_2025',paragraphs([24])).
et_provenance_page('c122_2025_et_00024','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00024','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00025','ET 3.1.3','6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
clause_of('c122_2025_et_00025','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',25,'6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
et_source_item('et_ocs_122_2025',25,'pagina_9').
et_source_location('et_ocs_122_2025',25,pages([9])).
et_specification('et_ocs_122_2025',25,'san_switch_hardware_and_public_software_technical_support','documented_item','6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
et_provenance('c122_2025_et_00025','et_ocs_122_2025',paragraphs([25])).
et_provenance_page('c122_2025_et_00025','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00025','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00026','ET 3.1.4','3.1.4. Cada um dos comutadores SAN descritos anteriormente possui 192 mddulos SFP de 16 Gbps;').
clause_of('c122_2025_et_00026','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',26,'3.1.4. Cada um dos comutadores SAN descritos anteriormente possui 192 mddulos SFP de 16 Gbps;').
et_source_item('et_ocs_122_2025',26,'3.1.4').
et_source_location('et_ocs_122_2025',26,pages([9])).
et_specification('et_ocs_122_2025',26,'san_switch_hardware_and_public_software_technical_support','documented_item','3.1.4. Cada um dos comutadores SAN descritos anteriormente possui 192 mddulos SFP de 16 Gbps;').
et_provenance('c122_2025_et_00026','et_ocs_122_2025',paragraphs([26])).
et_provenance_page('c122_2025_et_00026','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00026','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00027','ET 4','4. SERVIGO DE SUPORTE TECNICO E ATUALIZAGAO').
clause_of('c122_2025_et_00027','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',27,'4. SERVIGO DE SUPORTE TECNICO E ATUALIZAGAO').
et_source_item('et_ocs_122_2025',27,'4').
et_source_location('et_ocs_122_2025',27,pages([9])).
et_specification('et_ocs_122_2025',27,'san_switch_hardware_and_public_software_technical_support','documented_item','4. SERVIGO DE SUPORTE TECNICO E ATUALIZAGAO').
et_provenance('c122_2025_et_00027','et_ocs_122_2025',paragraphs([27])).
et_provenance_page('c122_2025_et_00027','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00027','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00028','ET 4','O servigo de suporte técnico devera iniciar-se a partir de 25/04/2025, ou da data de assinatura do Contrato, o que ocorrer por ultimo.').
clause_of('c122_2025_et_00028','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',28,'O servigo de suporte técnico devera iniciar-se a partir de 25/04/2025, ou da data de assinatura do Contrato, o que ocorrer por ultimo.').
et_source_item('et_ocs_122_2025',28,'pagina_9').
et_source_location('et_ocs_122_2025',28,pages([9])).
et_specification('et_ocs_122_2025',28,'san_switch_hardware_and_public_software_technical_support','documented_item','O servigo de suporte técnico devera iniciar-se a partir de 25/04/2025, ou da data de assinatura do Contrato, o que ocorrer por ultimo.').
et_provenance('c122_2025_et_00028','et_ocs_122_2025',paragraphs([28])).
et_provenance_page('c122_2025_et_00028','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00028','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00029','ET 4','O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5.').
clause_of('c122_2025_et_00029','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',29,'O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5.').
et_source_item('et_ocs_122_2025',29,'pagina_9').
et_source_location('et_ocs_122_2025',29,pages([9])).
et_specification('et_ocs_122_2025',29,'san_switch_hardware_and_public_software_technical_support','documented_item','O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5.').
et_provenance('c122_2025_et_00029','et_ocs_122_2025',paragraphs([29])).
et_provenance_page('c122_2025_et_00029','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00029','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00030','ET 4.2.1','4.2.1. Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
clause_of('c122_2025_et_00030','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',30,'4.2.1. Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
et_source_item('et_ocs_122_2025',30,'4.2.1').
et_source_location('et_ocs_122_2025',30,pages([9])).
et_specification('et_ocs_122_2025',30,'san_switch_hardware_and_public_software_technical_support','documented_item','4.2.1. Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
et_provenance('c122_2025_et_00030','et_ocs_122_2025',paragraphs([30])).
et_provenance_page('c122_2025_et_00030','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00030','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00031','ET 4.2.1','A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c122_2025_et_00031','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',31,'A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_item('et_ocs_122_2025',31,'pagina_9').
et_source_location('et_ocs_122_2025',31,pages([9])).
et_specification('et_ocs_122_2025',31,'san_switch_hardware_and_public_software_technical_support','documented_item','A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_provenance('c122_2025_et_00031','et_ocs_122_2025',paragraphs([31])).
et_provenance_page('c122_2025_et_00031','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00031','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00032','ET 4.2.1','O servicgo de suporte técnico devera estar disponivel 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobara').
clause_of('c122_2025_et_00032','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',32,'O servicgo de suporte técnico devera estar disponivel 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobara').
et_source_item('et_ocs_122_2025',32,'pagina_9').
et_source_location('et_ocs_122_2025',32,pages([9])).
et_specification('et_ocs_122_2025',32,'san_switch_hardware_and_public_software_technical_support','documented_item','O servicgo de suporte técnico devera estar disponivel 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobara').
et_provenance('c122_2025_et_00032','et_ocs_122_2025',paragraphs([32])).
et_provenance_page('c122_2025_et_00032','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00032','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00033','ET 4.2.1','todos os recursos e procedimentos necessarios para que qualquer componente da solugao afetado retorne ao seu estado normal de operacao.').
clause_of('c122_2025_et_00033','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',33,'todos os recursos e procedimentos necessarios para que qualquer componente da solugao afetado retorne ao seu estado normal de operacao.').
et_source_item('et_ocs_122_2025',33,'pagina_9').
et_source_location('et_ocs_122_2025',33,pages([9])).
et_specification('et_ocs_122_2025',33,'san_switch_hardware_and_public_software_technical_support','documented_item','todos os recursos e procedimentos necessarios para que qualquer componente da solugao afetado retorne ao seu estado normal de operacao.').
et_provenance('c122_2025_et_00033','et_ocs_122_2025',paragraphs([33])).
et_provenance_page('c122_2025_et_00033','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00033','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00034','ET 4.2.1','A contratada arcara com todas as despesas com seus técnicos.').
clause_of('c122_2025_et_00034','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',34,'A contratada arcara com todas as despesas com seus técnicos.').
et_source_item('et_ocs_122_2025',34,'pagina_9').
et_source_location('et_ocs_122_2025',34,pages([9])).
et_specification('et_ocs_122_2025',34,'san_switch_hardware_and_public_software_technical_support','documented_item','A contratada arcara com todas as despesas com seus técnicos.').
et_provenance('c122_2025_et_00034','et_ocs_122_2025',paragraphs([34])).
et_provenance_page('c122_2025_et_00034','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00034','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00035','ET 4.2.1','O servico de suporte técnico envolvera a execugao das seguintes atividades, necessarias para garantir a operagao continua da solugao:').
clause_of('c122_2025_et_00035','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',35,'O servico de suporte técnico envolvera a execugao das seguintes atividades, necessarias para garantir a operagao continua da solugao:').
et_source_item('et_ocs_122_2025',35,'pagina_9').
et_source_location('et_ocs_122_2025',35,pages([9])).
et_specification('et_ocs_122_2025',35,'san_switch_hardware_and_public_software_technical_support','documented_item','O servico de suporte técnico envolvera a execugao das seguintes atividades, necessarias para garantir a operagao continua da solugao:').
et_provenance('c122_2025_et_00035','et_ocs_122_2025',paragraphs([35])).
et_provenance_page('c122_2025_et_00035','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00035','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00036','ET 4.6.1','4.6.1. Manutengao preventiva e corretiva dos componentes da solugao;').
clause_of('c122_2025_et_00036','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',36,'4.6.1. Manutengao preventiva e corretiva dos componentes da solugao;').
et_source_item('et_ocs_122_2025',36,'4.6.1').
et_source_location('et_ocs_122_2025',36,pages([9])).
et_specification('et_ocs_122_2025',36,'san_switch_hardware_and_public_software_technical_support','documented_item','4.6.1. Manutengao preventiva e corretiva dos componentes da solugao;').
et_provenance('c122_2025_et_00036','et_ocs_122_2025',paragraphs([36])).
et_provenance_page('c122_2025_et_00036','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00036','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00037','ET 4.6.2','4.6.2. Atendimento, nas dependéncias do BNDES, para a resolugao de problemas de operagao, configuragaéo de funcionalidades dos').
clause_of('c122_2025_et_00037','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',37,'4.6.2. Atendimento, nas dependéncias do BNDES, para a resolugao de problemas de operagao, configuragaéo de funcionalidades dos').
et_source_item('et_ocs_122_2025',37,'4.6.2').
et_source_location('et_ocs_122_2025',37,pages([9])).
et_specification('et_ocs_122_2025',37,'san_switch_hardware_and_public_software_technical_support','documented_item','4.6.2. Atendimento, nas dependéncias do BNDES, para a resolugao de problemas de operagao, configuragaéo de funcionalidades dos').
et_provenance('c122_2025_et_00037','et_ocs_122_2025',paragraphs([37])).
et_provenance_page('c122_2025_et_00037','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_et_00037','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00038','ET 4.6.2','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00038','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',38,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',38,'pagina_10').
et_source_location('et_ocs_122_2025',38,pages([10])).
et_specification('et_ocs_122_2025',38,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00038','et_ocs_122_2025',paragraphs([38])).
et_provenance_page('c122_2025_et_00038','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00038','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00039','ET 4.6.2','componentes da solucao, reconfiguragao da solugao e otimizagao de configuragées, etc.;').
clause_of('c122_2025_et_00039','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',39,'componentes da solucao, reconfiguragao da solugao e otimizagao de configuragées, etc.;').
et_source_item('et_ocs_122_2025',39,'pagina_10').
et_source_location('et_ocs_122_2025',39,pages([10])).
et_specification('et_ocs_122_2025',39,'san_switch_hardware_and_public_software_technical_support','documented_item','componentes da solucao, reconfiguragao da solugao e otimizagao de configuragées, etc.;').
et_provenance('c122_2025_et_00039','et_ocs_122_2025',paragraphs([39])).
et_provenance_page('c122_2025_et_00039','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00039','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00040','ET 4.6.3','4.6.3. Instalagao ou atualizagao de vers6es ou releases dos componentes da solugao, incluindo seus softwares e firmwares, ja disponibilizados pelo fabricante da solugao e de dominio publico, nas instalagdes do BNDES.').
clause_of('c122_2025_et_00040','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',40,'4.6.3. Instalagao ou atualizagao de vers6es ou releases dos componentes da solugao, incluindo seus softwares e firmwares, ja disponibilizados pelo fabricante da solugao e de dominio publico, nas instalagdes do BNDES.').
et_source_item('et_ocs_122_2025',40,'4.6.3').
et_source_location('et_ocs_122_2025',40,pages([10])).
et_specification('et_ocs_122_2025',40,'san_switch_hardware_and_public_software_technical_support','documented_item','4.6.3. Instalagao ou atualizagao de vers6es ou releases dos componentes da solugao, incluindo seus softwares e firmwares, ja disponibilizados pelo fabricante da solugao e de dominio publico, nas instalagdes do BNDES.').
et_provenance('c122_2025_et_00040','et_ocs_122_2025',paragraphs([40])).
et_provenance_page('c122_2025_et_00040','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00040','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00041','ET 4.6.4','4.6.4. Resolugao de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades dos componentes da solugao;').
clause_of('c122_2025_et_00041','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',41,'4.6.4. Resolugao de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades dos componentes da solugao;').
et_source_item('et_ocs_122_2025',41,'4.6.4').
et_source_location('et_ocs_122_2025',41,pages([10])).
et_specification('et_ocs_122_2025',41,'san_switch_hardware_and_public_software_technical_support','documented_item','4.6.4. Resolugao de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades dos componentes da solugao;').
et_provenance('c122_2025_et_00041','et_ocs_122_2025',paragraphs([41])).
et_provenance_page('c122_2025_et_00041','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00041','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00042','ET 4.6.5','4.6.5. Resolugdo de problemas relativos ao desempenho dos componentes da solugao;').
clause_of('c122_2025_et_00042','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',42,'4.6.5. Resolugdo de problemas relativos ao desempenho dos componentes da solugao;').
et_source_item('et_ocs_122_2025',42,'4.6.5').
et_source_location('et_ocs_122_2025',42,pages([10])).
et_specification('et_ocs_122_2025',42,'san_switch_hardware_and_public_software_technical_support','documented_item','4.6.5. Resolugdo de problemas relativos ao desempenho dos componentes da solugao;').
et_provenance('c122_2025_et_00042','et_ocs_122_2025',paragraphs([42])).
et_provenance_page('c122_2025_et_00042','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00042','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00043','ET 4.6.5','Sempre que solicitado pelo BNDES, a CONTRATADA devera emitir laudo técnico, assinado por responsavel técnico legalmente reconhecido, apontando as causas do problema e as agdes necessarias para a sua solugao.').
clause_of('c122_2025_et_00043','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',43,'Sempre que solicitado pelo BNDES, a CONTRATADA devera emitir laudo técnico, assinado por responsavel técnico legalmente reconhecido, apontando as causas do problema e as agdes necessarias para a sua solugao.').
et_source_item('et_ocs_122_2025',43,'pagina_10').
et_source_location('et_ocs_122_2025',43,pages([10])).
et_specification('et_ocs_122_2025',43,'san_switch_hardware_and_public_software_technical_support','documented_item','Sempre que solicitado pelo BNDES, a CONTRATADA devera emitir laudo técnico, assinado por responsavel técnico legalmente reconhecido, apontando as causas do problema e as agdes necessarias para a sua solugao.').
et_provenance('c122_2025_et_00043','et_ocs_122_2025',paragraphs([43])).
et_provenance_page('c122_2025_et_00043','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00043','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00044','ET 4.6.5','Caso seja necessaria a troca de algum equipamento ou peca defeituosa, devera ser entregue ao BNDES, em carater definitivo, equipamento ou pega em perfeitas condigdes de funcionamento com caracteristicas iguais ou superiores;').
clause_of('c122_2025_et_00044','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',44,'Caso seja necessaria a troca de algum equipamento ou peca defeituosa, devera ser entregue ao BNDES, em carater definitivo, equipamento ou pega em perfeitas condigdes de funcionamento com caracteristicas iguais ou superiores;').
et_source_item('et_ocs_122_2025',44,'pagina_10').
et_source_location('et_ocs_122_2025',44,pages([10])).
et_specification('et_ocs_122_2025',44,'san_switch_hardware_and_public_software_technical_support','documented_item','Caso seja necessaria a troca de algum equipamento ou peca defeituosa, devera ser entregue ao BNDES, em carater definitivo, equipamento ou pega em perfeitas condigdes de funcionamento com caracteristicas iguais ou superiores;').
et_provenance('c122_2025_et_00044','et_ocs_122_2025',paragraphs([44])).
et_provenance_page('c122_2025_et_00044','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00044','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00045','ET 4.6.5','O equipamento ou pega que vier a substituir um equipamento ou pega do BNDES estaré sob as mesmas condigdes de assisténcia técnica especificada neste documento para o equipamento ou pega que foi substituido;').
clause_of('c122_2025_et_00045','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',45,'O equipamento ou pega que vier a substituir um equipamento ou pega do BNDES estaré sob as mesmas condigdes de assisténcia técnica especificada neste documento para o equipamento ou pega que foi substituido;').
et_source_item('et_ocs_122_2025',45,'pagina_10').
et_source_location('et_ocs_122_2025',45,pages([10])).
et_specification('et_ocs_122_2025',45,'san_switch_hardware_and_public_software_technical_support','documented_item','O equipamento ou pega que vier a substituir um equipamento ou pega do BNDES estaré sob as mesmas condigdes de assisténcia técnica especificada neste documento para o equipamento ou pega que foi substituido;').
et_provenance('c122_2025_et_00045','et_ocs_122_2025',paragraphs([45])).
et_provenance_page('c122_2025_et_00045','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00045','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00046','ET 4.6.5','A Contratada sera responsavel pelos servicos de transporte e remessa necessarios, seja na remogdo de equipamentos ou pegas defeituosas ou no envio de equipamentos ou pegas novas para substituicao;').
clause_of('c122_2025_et_00046','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',46,'A Contratada sera responsavel pelos servicos de transporte e remessa necessarios, seja na remogdo de equipamentos ou pegas defeituosas ou no envio de equipamentos ou pegas novas para substituicao;').
et_source_item('et_ocs_122_2025',46,'pagina_10').
et_source_location('et_ocs_122_2025',46,pages([10])).
et_specification('et_ocs_122_2025',46,'san_switch_hardware_and_public_software_technical_support','documented_item','A Contratada sera responsavel pelos servicos de transporte e remessa necessarios, seja na remogdo de equipamentos ou pegas defeituosas ou no envio de equipamentos ou pegas novas para substituicao;').
et_provenance('c122_2025_et_00046','et_ocs_122_2025',paragraphs([46])).
et_provenance_page('c122_2025_et_00046','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00046','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00047','ET 4.6.5','Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA devera emitir laudo técnico, se solicitado pelo BNDES, contendo, no minimo:').
clause_of('c122_2025_et_00047','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',47,'Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA devera emitir laudo técnico, se solicitado pelo BNDES, contendo, no minimo:').
et_source_item('et_ocs_122_2025',47,'pagina_10').
et_source_location('et_ocs_122_2025',47,pages([10])).
et_specification('et_ocs_122_2025',47,'san_switch_hardware_and_public_software_technical_support','documented_item','Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA devera emitir laudo técnico, se solicitado pelo BNDES, contendo, no minimo:').
et_provenance('c122_2025_et_00047','et_ocs_122_2025',paragraphs([47])).
et_provenance_page('c122_2025_et_00047','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00047','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00048','ET 4.11.1','4.11.1. Numero do chamado;').
clause_of('c122_2025_et_00048','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',48,'4.11.1. Numero do chamado;').
et_source_item('et_ocs_122_2025',48,'4.11.1').
et_source_location('et_ocs_122_2025',48,pages([10])).
et_specification('et_ocs_122_2025',48,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.1. Numero do chamado;').
et_provenance('c122_2025_et_00048','et_ocs_122_2025',paragraphs([48])).
et_provenance_page('c122_2025_et_00048','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00048','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00049','ET 4.11.2','4.11.2. Data e hora do chamado;').
clause_of('c122_2025_et_00049','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',49,'4.11.2. Data e hora do chamado;').
et_source_item('et_ocs_122_2025',49,'4.11.2').
et_source_location('et_ocs_122_2025',49,pages([10])).
et_specification('et_ocs_122_2025',49,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.2. Data e hora do chamado;').
et_provenance('c122_2025_et_00049','et_ocs_122_2025',paragraphs([49])).
et_provenance_page('c122_2025_et_00049','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00049','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00050','ET 4.11.3','4.11.3. Data e hora do inicio e do término do atendimento;').
clause_of('c122_2025_et_00050','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',50,'4.11.3. Data e hora do inicio e do término do atendimento;').
et_source_item('et_ocs_122_2025',50,'4.11.3').
et_source_location('et_ocs_122_2025',50,pages([10])).
et_specification('et_ocs_122_2025',50,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.3. Data e hora do inicio e do término do atendimento;').
et_provenance('c122_2025_et_00050','et_ocs_122_2025',paragraphs([50])).
et_provenance_page('c122_2025_et_00050','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00050','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00051','ET 4.11.4','4.11.4. Identificagao do defeito;').
clause_of('c122_2025_et_00051','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',51,'4.11.4. Identificagao do defeito;').
et_source_item('et_ocs_122_2025',51,'4.11.4').
et_source_location('et_ocs_122_2025',51,pages([10])).
et_specification('et_ocs_122_2025',51,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.4. Identificagao do defeito;').
et_provenance('c122_2025_et_00051','et_ocs_122_2025',paragraphs([51])).
et_provenance_page('c122_2025_et_00051','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00051','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00052','ET 4.11.5','4.11.5. Identificagao univoca do(s) componente(s) onde a CONTRATADA atuou;').
clause_of('c122_2025_et_00052','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',52,'4.11.5. Identificagao univoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_item('et_ocs_122_2025',52,'4.11.5').
et_source_location('et_ocs_122_2025',52,pages([10])).
et_specification('et_ocs_122_2025',52,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.5. Identificagao univoca do(s) componente(s) onde a CONTRATADA atuou;').
et_provenance('c122_2025_et_00052','et_ocs_122_2025',paragraphs([52])).
et_provenance_page('c122_2025_et_00052','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_et_00052','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00053','ET 4.11.5','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00053','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',53,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',53,'pagina_11').
et_source_location('et_ocs_122_2025',53,pages([11])).
et_specification('et_ocs_122_2025',53,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00053','et_ocs_122_2025',paragraphs([53])).
et_provenance_page('c122_2025_et_00053','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00053','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00054','ET 4.11.6','4.11.6. Relagao detalhada das providéncias adotadas, de forma a ser possivel reproduzir o procedimento.').
clause_of('c122_2025_et_00054','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',54,'4.11.6. Relagao detalhada das providéncias adotadas, de forma a ser possivel reproduzir o procedimento.').
et_source_item('et_ocs_122_2025',54,'4.11.6').
et_source_location('et_ocs_122_2025',54,pages([11])).
et_specification('et_ocs_122_2025',54,'san_switch_hardware_and_public_software_technical_support','documented_item','4.11.6. Relagao detalhada das providéncias adotadas, de forma a ser possivel reproduzir o procedimento.').
et_provenance('c122_2025_et_00054','et_ocs_122_2025',paragraphs([54])).
et_provenance_page('c122_2025_et_00054','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00054','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00055','ET 4.11.6','A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos chamados abertos pelo BNDES. Cabera a este profissional supervisionar os tecnicos da CONT RAT ADA responsaveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional sera 0 contato oficialdo BNDES com a CONTRATADA para assuntos relativos aos servigos de suporte técnico.').
clause_of('c122_2025_et_00055','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',55,'A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos chamados abertos pelo BNDES. Cabera a este profissional supervisionar os tecnicos da CONT RAT ADA responsaveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional sera 0 contato oficialdo BNDES com a CONTRATADA para assuntos relativos aos servigos de suporte técnico.').
et_source_item('et_ocs_122_2025',55,'pagina_11').
et_source_location('et_ocs_122_2025',55,pages([11])).
et_specification('et_ocs_122_2025',55,'san_switch_hardware_and_public_software_technical_support','documented_item','A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos chamados abertos pelo BNDES. Cabera a este profissional supervisionar os tecnicos da CONT RAT ADA responsaveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional sera 0 contato oficialdo BNDES com a CONTRATADA para assuntos relativos aos servigos de suporte técnico.').
et_provenance('c122_2025_et_00055','et_ocs_122_2025',paragraphs([55])).
et_provenance_page('c122_2025_et_00055','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00055','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00056','ET 4.11.6','A finalizagao de cada atendimento s6 podera ser efetuada com anuéncia formal do responsavel técnico do BNDES.').
clause_of('c122_2025_et_00056','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',56,'A finalizagao de cada atendimento s6 podera ser efetuada com anuéncia formal do responsavel técnico do BNDES.').
et_source_item('et_ocs_122_2025',56,'pagina_11').
et_source_location('et_ocs_122_2025',56,pages([11])).
et_specification('et_ocs_122_2025',56,'san_switch_hardware_and_public_software_technical_support','documented_item','A finalizagao de cada atendimento s6 podera ser efetuada com anuéncia formal do responsavel técnico do BNDES.').
et_provenance('c122_2025_et_00056','et_ocs_122_2025',paragraphs([56])).
et_provenance_page('c122_2025_et_00056','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00056','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00057','ET 4.11.6','O servico de suporte técnico esta sujeito aos niveis de servigo especificados no item 5.').
clause_of('c122_2025_et_00057','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',57,'O servico de suporte técnico esta sujeito aos niveis de servigo especificados no item 5.').
et_source_item('et_ocs_122_2025',57,'pagina_11').
et_source_location('et_ocs_122_2025',57,pages([11])).
et_specification('et_ocs_122_2025',57,'san_switch_hardware_and_public_software_technical_support','documented_item','O servico de suporte técnico esta sujeito aos niveis de servigo especificados no item 5.').
et_provenance('c122_2025_et_00057','et_ocs_122_2025',paragraphs([57])).
et_provenance_page('c122_2025_et_00057','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00057','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00058','ET 4.11.6','O servigo de suporte técnico também sera utilizado de forma automatizada nos equipamentos que possuirem recurso de call-home, conforme detalhado nos itens a seguir.').
clause_of('c122_2025_et_00058','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',58,'O servigo de suporte técnico também sera utilizado de forma automatizada nos equipamentos que possuirem recurso de call-home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_122_2025',58,'pagina_11').
et_source_location('et_ocs_122_2025',58,pages([11])).
et_specification('et_ocs_122_2025',58,'san_switch_hardware_and_public_software_technical_support','documented_item','O servigo de suporte técnico também sera utilizado de forma automatizada nos equipamentos que possuirem recurso de call-home, conforme detalhado nos itens a seguir.').
et_provenance('c122_2025_et_00058','et_ocs_122_2025',paragraphs([58])).
et_provenance_page('c122_2025_et_00058','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00058','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00059','ET 4.11.6','Devera ser configurada em conjunto com o BNDES a funcionalidade de acionamento automatico do suporte técnico (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nos subsistemas de armazenamento. Esta atuacao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solucao seja providenciada.').
clause_of('c122_2025_et_00059','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',59,'Devera ser configurada em conjunto com o BNDES a funcionalidade de acionamento automatico do suporte técnico (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nos subsistemas de armazenamento. Esta atuacao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solucao seja providenciada.').
et_source_item('et_ocs_122_2025',59,'pagina_11').
et_source_location('et_ocs_122_2025',59,pages([11])).
et_specification('et_ocs_122_2025',59,'san_switch_hardware_and_public_software_technical_support','documented_item','Devera ser configurada em conjunto com o BNDES a funcionalidade de acionamento automatico do suporte técnico (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nos subsistemas de armazenamento. Esta atuacao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solucao seja providenciada.').
et_provenance('c122_2025_et_00059','et_ocs_122_2025',paragraphs([59])).
et_provenance_page('c122_2025_et_00059','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00059','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00060','ET 4.11.6','Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resposta que garanta os niveis de servigo detalhados no item 5.').
clause_of('c122_2025_et_00060','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',60,'Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resposta que garanta os niveis de servigo detalhados no item 5.').
et_source_item('et_ocs_122_2025',60,'pagina_11').
et_source_location('et_ocs_122_2025',60,pages([11])).
et_specification('et_ocs_122_2025',60,'san_switch_hardware_and_public_software_technical_support','documented_item','Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resposta que garanta os niveis de servigo detalhados no item 5.').
et_provenance('c122_2025_et_00060','et_ocs_122_2025',paragraphs([60])).
et_provenance_page('c122_2025_et_00060','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00060','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00061','ET 5','5. ACORDO DE NiVEIS DE SERVIGO (ANS)').
clause_of('c122_2025_et_00061','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',61,'5. ACORDO DE NiVEIS DE SERVIGO (ANS)').
et_source_item('et_ocs_122_2025',61,'5').
et_source_location('et_ocs_122_2025',61,pages([11])).
et_specification('et_ocs_122_2025',61,'san_switch_hardware_and_public_software_technical_support','documented_item','5. ACORDO DE NiVEIS DE SERVIGO (ANS)').
et_provenance('c122_2025_et_00061','et_ocs_122_2025',paragraphs([61])).
et_provenance_page('c122_2025_et_00061','et_ocs_122_2025',pages([11])).
et_clause_scope('c122_2025_et_00061','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00062','ET 5','if 2D i @) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00062','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',62,'if 2D i @) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',62,'pagina_12').
et_source_location('et_ocs_122_2025',62,pages([12])).
et_specification('et_ocs_122_2025',62,'san_switch_hardware_and_public_software_technical_support','documented_item','if 2D i @) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00062','et_ocs_122_2025',paragraphs([62])).
et_provenance_page('c122_2025_et_00062','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00062','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00063','ET 5.4','5.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sAo apresentados na tabela a seguir:').
clause_of('c122_2025_et_00063','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',63,'5.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sAo apresentados na tabela a seguir:').
et_source_item('et_ocs_122_2025',63,'5.4').
et_source_location('et_ocs_122_2025',63,pages([12])).
et_specification('et_ocs_122_2025',63,'san_switch_hardware_and_public_software_technical_support','documented_item','5.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sAo apresentados na tabela a seguir:').
et_provenance('c122_2025_et_00063','et_ocs_122_2025',paragraphs([63])).
et_provenance_page('c122_2025_et_00063','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00063','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00064','ET 5.4','Severidade | Descrigao ae Telefone/web 30 minutos Chamados referentes a falhas na solugao Presencial 1.Critica que resultem em indisponibilidade dos 4 horas servigos no ambiente de produ¢ao. (com disponibilidade 24x7, inclusive em feriados) Telefone/web 2 horas Chamados referentes a falhas na solucdo Presencial 2 Alt que resultem em degradag4o ou risco 12h “Alta eminente dos servicos no ambiente de joras produgao. (com disponibilidade 24x7, inclusive em feriados) Chamados referentes a falhas na solugéo aoarone/web que nao resultem em indisponibilidade ou 3.Média degradacao dos servicos no ambiente de Presencial produgao, mas que resultem em 16 horas degradac&o ou perda do sistema de alta disponibilidade da solugao. (horario comercial) Chamados referentes a pedidos de informagées, implantagdo de ajustes ou Telefone/web novas configuragdes na solucao nao 27 horas relacionados a indisponibilidade ou 4.Baixa degradacao do desempenho do ambiente Presencial de producdo, chamados referentes aos 45 horas ambientes de testes, bem como a agées administrativas ou demais solicitagées sem | (horario comercial) prazo ou penalidade especificada.').
clause_of('c122_2025_et_00064','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',64,'Severidade | Descrigao ae Telefone/web 30 minutos Chamados referentes a falhas na solugao Presencial 1.Critica que resultem em indisponibilidade dos 4 horas servigos no ambiente de produ¢ao. (com disponibilidade 24x7, inclusive em feriados) Telefone/web 2 horas Chamados referentes a falhas na solucdo Presencial 2 Alt que resultem em degradag4o ou risco 12h “Alta eminente dos servicos no ambiente de joras produgao. (com disponibilidade 24x7, inclusive em feriados) Chamados referentes a falhas na solugéo aoarone/web que nao resultem em indisponibilidade ou 3.Média degradacao dos servicos no ambiente de Presencial produgao, mas que resultem em 16 horas degradac&o ou perda do sistema de alta disponibilidade da solugao. (horario comercial) Chamados referentes a pedidos de informagées, implantagdo de ajustes ou Telefone/web novas configuragdes na solucao nao 27 horas relacionados a indisponibilidade ou 4.Baixa degradacao do desempenho do ambiente Presencial de producdo, chamados referentes aos 45 horas ambientes de testes, bem como a agées administrativas ou demais solicitagées sem | (horario comercial) prazo ou penalidade especificada.').
et_source_item('et_ocs_122_2025',64,'pagina_12').
et_source_location('et_ocs_122_2025',64,pages([12])).
et_specification('et_ocs_122_2025',64,'san_switch_hardware_and_public_software_technical_support','documented_item','Severidade | Descrigao ae Telefone/web 30 minutos Chamados referentes a falhas na solugao Presencial 1.Critica que resultem em indisponibilidade dos 4 horas servigos no ambiente de produ¢ao. (com disponibilidade 24x7, inclusive em feriados) Telefone/web 2 horas Chamados referentes a falhas na solucdo Presencial 2 Alt que resultem em degradag4o ou risco 12h “Alta eminente dos servicos no ambiente de joras produgao. (com disponibilidade 24x7, inclusive em feriados) Chamados referentes a falhas na solugéo aoarone/web que nao resultem em indisponibilidade ou 3.Média degradacao dos servicos no ambiente de Presencial produgao, mas que resultem em 16 horas degradac&o ou perda do sistema de alta disponibilidade da solugao. (horario comercial) Chamados referentes a pedidos de informagées, implantagdo de ajustes ou Telefone/web novas configuragdes na solucao nao 27 horas relacionados a indisponibilidade ou 4.Baixa degradacao do desempenho do ambiente Presencial de producdo, chamados referentes aos 45 horas ambientes de testes, bem como a agées administrativas ou demais solicitagées sem | (horario comercial) prazo ou penalidade especificada.').
et_provenance('c122_2025_et_00064','et_ocs_122_2025',paragraphs([64])).
et_provenance_page('c122_2025_et_00064','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00064','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00065','ET 5.5','5.5. A tabela acima prevé tempo de resposta para atendimento via telefone/web e tempo de resposta para atendimento presencial. Caso o tratamento do incidente s6 seja possivel presencialmente, tais como troca de pegas, o tempo total de atendimento sera sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
clause_of('c122_2025_et_00065','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',65,'5.5. A tabela acima prevé tempo de resposta para atendimento via telefone/web e tempo de resposta para atendimento presencial. Caso o tratamento do incidente s6 seja possivel presencialmente, tais como troca de pegas, o tempo total de atendimento sera sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
et_source_item('et_ocs_122_2025',65,'5.5').
et_source_location('et_ocs_122_2025',65,pages([12])).
et_specification('et_ocs_122_2025',65,'san_switch_hardware_and_public_software_technical_support','documented_item','5.5. A tabela acima prevé tempo de resposta para atendimento via telefone/web e tempo de resposta para atendimento presencial. Caso o tratamento do incidente s6 seja possivel presencialmente, tais como troca de pegas, o tempo total de atendimento sera sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
et_provenance('c122_2025_et_00065','et_ocs_122_2025',paragraphs([65])).
et_provenance_page('c122_2025_et_00065','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00065','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00066','ET 5.6','5.6. Considera-se horario comercial aquele compreendido nos dias Uteis entre').
clause_of('c122_2025_et_00066','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',66,'5.6. Considera-se horario comercial aquele compreendido nos dias Uteis entre').
et_source_item('et_ocs_122_2025',66,'5.6').
et_source_location('et_ocs_122_2025',66,pages([12])).
et_specification('et_ocs_122_2025',66,'san_switch_hardware_and_public_software_technical_support','documented_item','5.6. Considera-se horario comercial aquele compreendido nos dias Uteis entre').
et_provenance('c122_2025_et_00066','et_ocs_122_2025',paragraphs([66])).
et_provenance_page('c122_2025_et_00066','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00066','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00067','ET 5.6','8h30 e 17h30, no horario de Brasilia. Desta forma, por exemplo, um chamado de severidade 3, nado dependente de atendimento presencial,').
clause_of('c122_2025_et_00067','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',67,'8h30 e 17h30, no horario de Brasilia. Desta forma, por exemplo, um chamado de severidade 3, nado dependente de atendimento presencial,').
et_source_item('et_ocs_122_2025',67,'pagina_12').
et_source_location('et_ocs_122_2025',67,pages([12])).
et_specification('et_ocs_122_2025',67,'san_switch_hardware_and_public_software_technical_support','documented_item','8h30 e 17h30, no horario de Brasilia. Desta forma, por exemplo, um chamado de severidade 3, nado dependente de atendimento presencial,').
et_provenance('c122_2025_et_00067','et_ocs_122_2025',paragraphs([67])).
et_provenance_page('c122_2025_et_00067','et_ocs_122_2025',pages([12])).
et_clause_scope('c122_2025_et_00067','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00068','ET 5.6','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00068','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',68,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',68,'pagina_13').
et_source_location('et_ocs_122_2025',68,pages([13])).
et_specification('et_ocs_122_2025',68,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00068','et_ocs_122_2025',paragraphs([68])).
et_provenance_page('c122_2025_et_00068','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00068','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00069','ET 5.6','aberto as 16h30 de uma segunda-feira, devera ter seu atendimento iniciado até as 10h30 do dia seguinte.').
clause_of('c122_2025_et_00069','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',69,'aberto as 16h30 de uma segunda-feira, devera ter seu atendimento iniciado até as 10h30 do dia seguinte.').
et_source_item('et_ocs_122_2025',69,'pagina_13').
et_source_location('et_ocs_122_2025',69,pages([13])).
et_specification('et_ocs_122_2025',69,'san_switch_hardware_and_public_software_technical_support','documented_item','aberto as 16h30 de uma segunda-feira, devera ter seu atendimento iniciado até as 10h30 do dia seguinte.').
et_provenance('c122_2025_et_00069','et_ocs_122_2025',paragraphs([69])).
et_provenance_page('c122_2025_et_00069','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00069','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00070','ET 5.7','5.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do subitem 5.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente a faixa de prioridade determinada.').
clause_of('c122_2025_et_00070','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',70,'5.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do subitem 5.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente a faixa de prioridade determinada.').
et_source_item('et_ocs_122_2025',70,'5.7').
et_source_location('et_ocs_122_2025',70,pages([13])).
et_specification('et_ocs_122_2025',70,'san_switch_hardware_and_public_software_technical_support','documented_item','5.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do subitem 5.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente a faixa de prioridade determinada.').
et_provenance('c122_2025_et_00070','et_ocs_122_2025',paragraphs([70])).
et_provenance_page('c122_2025_et_00070','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00070','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00071','ET 5.7.1','5.7.1. A contagem do tempo de resposta de atendimento do chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c122_2025_et_00071','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',71,'5.7.1. A contagem do tempo de resposta de atendimento do chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_122_2025',71,'5.7.1').
et_source_location('et_ocs_122_2025',71,pages([13])).
et_specification('et_ocs_122_2025',71,'san_switch_hardware_and_public_software_technical_support','documented_item','5.7.1. A contagem do tempo de resposta de atendimento do chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c122_2025_et_00071','et_ocs_122_2025',paragraphs([71])).
et_provenance_page('c122_2025_et_00071','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00071','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00072','ET 5.7.2','5.7.2. A extensao do tempo de resposta de atendimento do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
clause_of('c122_2025_et_00072','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',72,'5.7.2. A extensao do tempo de resposta de atendimento do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
et_source_item('et_ocs_122_2025',72,'5.7.2').
et_source_location('et_ocs_122_2025',72,pages([13])).
et_specification('et_ocs_122_2025',72,'san_switch_hardware_and_public_software_technical_support','documented_item','5.7.2. A extensao do tempo de resposta de atendimento do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
et_provenance('c122_2025_et_00072','et_ocs_122_2025',paragraphs([72])).
et_provenance_page('c122_2025_et_00072','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00072','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00073','ET 5.7.3','5.7.3. O BNDES também podera alterar o nivel de prioridade do chamado Ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c122_2025_et_00073','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',73,'5.7.3. O BNDES também podera alterar o nivel de prioridade do chamado Ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_122_2025',73,'5.7.3').
et_source_location('et_ocs_122_2025',73,pages([13])).
et_specification('et_ocs_122_2025',73,'san_switch_hardware_and_public_software_technical_support','documented_item','5.7.3. O BNDES também podera alterar o nivel de prioridade do chamado Ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c122_2025_et_00073','et_ocs_122_2025',paragraphs([73])).
et_provenance_page('c122_2025_et_00073','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00073','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00074','ET 5.8','5.8. Na hipdtese do nao atendimento dos prazos estabelecidos no subitem 5.5 destas Especificagdes Técnicas, ou do prazo estabelecido pelo BNDES nas hipdteses previstas no subitem 5.7, acima, referente ao Servigo de Suporte Técnico, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Servigo de Suporte Técnico:').
clause_of('c122_2025_et_00074','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',74,'5.8. Na hipdtese do nao atendimento dos prazos estabelecidos no subitem 5.5 destas Especificagdes Técnicas, ou do prazo estabelecido pelo BNDES nas hipdteses previstas no subitem 5.7, acima, referente ao Servigo de Suporte Técnico, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Servigo de Suporte Técnico:').
et_source_item('et_ocs_122_2025',74,'5.8').
et_source_location('et_ocs_122_2025',74,pages([13])).
et_specification('et_ocs_122_2025',74,'san_switch_hardware_and_public_software_technical_support','documented_item','5.8. Na hipdtese do nao atendimento dos prazos estabelecidos no subitem 5.5 destas Especificagdes Técnicas, ou do prazo estabelecido pelo BNDES nas hipdteses previstas no subitem 5.7, acima, referente ao Servigo de Suporte Técnico, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Servigo de Suporte Técnico:').
et_provenance('c122_2025_et_00074','et_ocs_122_2025',paragraphs([74])).
et_provenance_page('c122_2025_et_00074','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00074','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00075','ET 5.8','Prioridade Ajuste no pagamento do servico de suporte técnico').
clause_of('c122_2025_et_00075','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',75,'Prioridade Ajuste no pagamento do servico de suporte técnico').
et_source_item('et_ocs_122_2025',75,'pagina_13').
et_source_location('et_ocs_122_2025',75,pages([13])).
et_specification('et_ocs_122_2025',75,'san_switch_hardware_and_public_software_technical_support','documented_item','Prioridade Ajuste no pagamento do servico de suporte técnico').
et_provenance('c122_2025_et_00075','et_ocs_122_2025',paragraphs([75])).
et_provenance_page('c122_2025_et_00075','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00075','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00076','ET 5.8','por chamado com nivel de servico nao atendido').
clause_of('c122_2025_et_00076','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',76,'por chamado com nivel de servico nao atendido').
et_source_item('et_ocs_122_2025',76,'pagina_13').
et_source_location('et_ocs_122_2025',76,pages([13])).
et_specification('et_ocs_122_2025',76,'san_switch_hardware_and_public_software_technical_support','documented_item','por chamado com nivel de servico nao atendido').
et_provenance('c122_2025_et_00076','et_ocs_122_2025',paragraphs([76])).
et_provenance_page('c122_2025_et_00076','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00076','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00077','ET 5.8','Reducg&o de 30% (trinta por cento) do pagamento').
clause_of('c122_2025_et_00077','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',77,'Reducg&o de 30% (trinta por cento) do pagamento').
et_source_item('et_ocs_122_2025',77,'pagina_13').
et_source_location('et_ocs_122_2025',77,pages([13])).
et_specification('et_ocs_122_2025',77,'san_switch_hardware_and_public_software_technical_support','documented_item','Reducg&o de 30% (trinta por cento) do pagamento').
et_provenance('c122_2025_et_00077','et_ocs_122_2025',paragraphs([77])).
et_provenance_page('c122_2025_et_00077','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00077','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00078','ET 5.8','CRITICA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
clause_of('c122_2025_et_00078','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',78,'CRITICA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
et_source_item('et_ocs_122_2025',78,'pagina_13').
et_source_location('et_ocs_122_2025',78,pages([13])).
et_specification('et_ocs_122_2025',78,'san_switch_hardware_and_public_software_technical_support','documented_item','CRITICA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
et_provenance('c122_2025_et_00078','et_ocs_122_2025',paragraphs([78])).
et_provenance_page('c122_2025_et_00078','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00078','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00079','ET 5.8','Redugaéo de 20% (vinte por cento) do pagamento').
clause_of('c122_2025_et_00079','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',79,'Redugaéo de 20% (vinte por cento) do pagamento').
et_source_item('et_ocs_122_2025',79,'pagina_13').
et_source_location('et_ocs_122_2025',79,pages([13])).
et_specification('et_ocs_122_2025',79,'san_switch_hardware_and_public_software_technical_support','documented_item','Redugaéo de 20% (vinte por cento) do pagamento').
et_provenance('c122_2025_et_00079','et_ocs_122_2025',paragraphs([79])).
et_provenance_page('c122_2025_et_00079','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00079','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00080','ET 5.8','ALTA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
clause_of('c122_2025_et_00080','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',80,'ALTA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
et_source_item('et_ocs_122_2025',80,'pagina_13').
et_source_location('et_ocs_122_2025',80,pages([13])).
et_specification('et_ocs_122_2025',80,'san_switch_hardware_and_public_software_technical_support','documented_item','ALTA referente ao valor mensal do servico por hora corrida de atraso ou fragao proporcional.').
et_provenance('c122_2025_et_00080','et_ocs_122_2025',paragraphs([80])).
et_provenance_page('c122_2025_et_00080','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00080','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00081','ET 5.8','Redugéo de 10% (dez por cento) do pagamento').
clause_of('c122_2025_et_00081','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',81,'Redugéo de 10% (dez por cento) do pagamento').
et_source_item('et_ocs_122_2025',81,'pagina_13').
et_source_location('et_ocs_122_2025',81,pages([13])).
et_specification('et_ocs_122_2025',81,'san_switch_hardware_and_public_software_technical_support','documented_item','Redugéo de 10% (dez por cento) do pagamento').
et_provenance('c122_2025_et_00081','et_ocs_122_2025',paragraphs([81])).
et_provenance_page('c122_2025_et_00081','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00081','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00082','ET 5.8','MEDIA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
clause_of('c122_2025_et_00082','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',82,'MEDIA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
et_source_item('et_ocs_122_2025',82,'pagina_13').
et_source_location('et_ocs_122_2025',82,pages([13])).
et_specification('et_ocs_122_2025',82,'san_switch_hardware_and_public_software_technical_support','documented_item','MEDIA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
et_provenance('c122_2025_et_00082','et_ocs_122_2025',paragraphs([82])).
et_provenance_page('c122_2025_et_00082','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00082','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00083','ET 5.8','Redugaéo de 5% (cinco por cento) do pagamento').
clause_of('c122_2025_et_00083','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',83,'Redugaéo de 5% (cinco por cento) do pagamento').
et_source_item('et_ocs_122_2025',83,'pagina_13').
et_source_location('et_ocs_122_2025',83,pages([13])).
et_specification('et_ocs_122_2025',83,'san_switch_hardware_and_public_software_technical_support','documented_item','Redugaéo de 5% (cinco por cento) do pagamento').
et_provenance('c122_2025_et_00083','et_ocs_122_2025',paragraphs([83])).
et_provenance_page('c122_2025_et_00083','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00083','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00084','ET 5.8','BAIXA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
clause_of('c122_2025_et_00084','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',84,'BAIXA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
et_source_item('et_ocs_122_2025',84,'pagina_13').
et_source_location('et_ocs_122_2025',84,pages([13])).
et_specification('et_ocs_122_2025',84,'san_switch_hardware_and_public_software_technical_support','documented_item','BAIXA referente ao valor mensal do servico por dia corrido de atraso ou fragao proporcional.').
et_provenance('c122_2025_et_00084','et_ocs_122_2025',paragraphs([84])).
et_provenance_page('c122_2025_et_00084','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00084','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00085','ET 5.9','5.9. O somatdrio dos percentuais de desconto relacionados ao servigo de suporte técnico esta limitado a 30% do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual').
clause_of('c122_2025_et_00085','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',85,'5.9. O somatdrio dos percentuais de desconto relacionados ao servigo de suporte técnico esta limitado a 30% do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual').
et_source_item('et_ocs_122_2025',85,'5.9').
et_source_location('et_ocs_122_2025',85,pages([13])).
et_specification('et_ocs_122_2025',85,'san_switch_hardware_and_public_software_technical_support','documented_item','5.9. O somatdrio dos percentuais de desconto relacionados ao servigo de suporte técnico esta limitado a 30% do valor mensal da fatura/nota fiscal referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual').
et_provenance('c122_2025_et_00085','et_ocs_122_2025',paragraphs([85])).
et_provenance_page('c122_2025_et_00085','et_ocs_122_2025',pages([13])).
et_clause_scope('c122_2025_et_00085','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00086','ET 5.9','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00086','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',86,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',86,'pagina_14').
et_source_location('et_ocs_122_2025',86,pages([14])).
et_specification('et_ocs_122_2025',86,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00086','et_ocs_122_2025',paragraphs([86])).
et_provenance_page('c122_2025_et_00086','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00086','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00087','ET 5.9','maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar na aplicagao da multa prevista no item 9.1.2, que sera aplicada de acordo com a gravidade da _ infracao, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c122_2025_et_00087','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',87,'maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar na aplicagao da multa prevista no item 9.1.2, que sera aplicada de acordo com a gravidade da _ infracao, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_122_2025',87,'pagina_14').
et_source_location('et_ocs_122_2025',87,pages([14])).
et_specification('et_ocs_122_2025',87,'san_switch_hardware_and_public_software_technical_support','documented_item','maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar na aplicagao da multa prevista no item 9.1.2, que sera aplicada de acordo com a gravidade da _ infracao, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c122_2025_et_00087','et_ocs_122_2025',paragraphs([87])).
et_provenance_page('c122_2025_et_00087','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00087','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00088','ET 5.9.1','5.9.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c122_2025_et_00088','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',88,'5.9.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_122_2025',88,'5.9.1').
et_source_location('et_ocs_122_2025',88,pages([14])).
et_specification('et_ocs_122_2025',88,'san_switch_hardware_and_public_software_technical_support','documented_item','5.9.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c122_2025_et_00088','et_ocs_122_2025',paragraphs([88])).
et_provenance_page('c122_2025_et_00088','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00088','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00089','ET 5.9.2','5.9.2. A CONTRATADA tenha, durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de acao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
clause_of('c122_2025_et_00089','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',89,'5.9.2. A CONTRATADA tenha, durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de acao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
et_source_item('et_ocs_122_2025',89,'5.9.2').
et_source_location('et_ocs_122_2025',89,pages([14])).
et_specification('et_ocs_122_2025',89,'san_switch_hardware_and_public_software_technical_support','documented_item','5.9.2. A CONTRATADA tenha, durante 3 (trés) meses consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de acao, aprovado pelo Gestor do CONTRATO, para ajustes do servigo prestado.').
et_provenance('c122_2025_et_00089','et_ocs_122_2025',paragraphs([89])).
et_provenance_page('c122_2025_et_00089','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00089','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00090','ET 5.9.2','Os descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao dos niveis de servicgo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violacao.').
clause_of('c122_2025_et_00090','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',90,'Os descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao dos niveis de servicgo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violacao.').
et_source_item('et_ocs_122_2025',90,'pagina_14').
et_source_location('et_ocs_122_2025',90,pages([14])).
et_specification('et_ocs_122_2025',90,'san_switch_hardware_and_public_software_technical_support','documented_item','Os descontos poderao ser efetuados na fatura mensal que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao dos niveis de servicgo ou em faturas posteriores, a critério do BNDES, a excegao da cobranga referente a violagao ocorrida no ultimo més de vigéncia do CONTRATO de prestagao do servigo, quando o desconto devera ser aplicado a fatura do més de ocorréncia da violacao.').
et_provenance('c122_2025_et_00090','et_ocs_122_2025',paragraphs([90])).
et_provenance_page('c122_2025_et_00090','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00090','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00091','ET 6','6. PRAZOS E CONDICOES DE RECEBIMENTO DO SERVIGO').
clause_of('c122_2025_et_00091','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',91,'6. PRAZOS E CONDICOES DE RECEBIMENTO DO SERVIGO').
et_source_item('et_ocs_122_2025',91,'6').
et_source_location('et_ocs_122_2025',91,pages([14])).
et_specification('et_ocs_122_2025',91,'san_switch_hardware_and_public_software_technical_support','documented_item','6. PRAZOS E CONDICOES DE RECEBIMENTO DO SERVIGO').
et_provenance('c122_2025_et_00091','et_ocs_122_2025',paragraphs([91])).
et_provenance_page('c122_2025_et_00091','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00091','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00092','ET 6','Apos a assinatura do Contrato, a CONTRATADA devera comprovar, em até 10 (dez) dias corridos:').
clause_of('c122_2025_et_00092','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',92,'Apos a assinatura do Contrato, a CONTRATADA devera comprovar, em até 10 (dez) dias corridos:').
et_source_item('et_ocs_122_2025',92,'pagina_14').
et_source_location('et_ocs_122_2025',92,pages([14])).
et_specification('et_ocs_122_2025',92,'san_switch_hardware_and_public_software_technical_support','documented_item','Apos a assinatura do Contrato, a CONTRATADA devera comprovar, em até 10 (dez) dias corridos:').
et_provenance('c122_2025_et_00092','et_ocs_122_2025',paragraphs([92])).
et_provenance_page('c122_2025_et_00092','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00092','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00093','ET 6.1.1','6.1.1. Os dados de contato e escalation list para acionamento do servico de suporte técnico até, no minimo, o nivel de diregao da CONTRATADA;').
clause_of('c122_2025_et_00093','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',93,'6.1.1. Os dados de contato e escalation list para acionamento do servico de suporte técnico até, no minimo, o nivel de diregao da CONTRATADA;').
et_source_item('et_ocs_122_2025',93,'6.1.1').
et_source_location('et_ocs_122_2025',93,pages([14])).
et_specification('et_ocs_122_2025',93,'san_switch_hardware_and_public_software_technical_support','documented_item','6.1.1. Os dados de contato e escalation list para acionamento do servico de suporte técnico até, no minimo, o nivel de diregao da CONTRATADA;').
et_provenance('c122_2025_et_00093','et_ocs_122_2025',paragraphs([93])).
et_provenance_page('c122_2025_et_00093','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00093','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00094','ET 6.1.2','6.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
clause_of('c122_2025_et_00094','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',94,'6.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_source_item('et_ocs_122_2025',94,'6.1.2').
et_source_location('et_ocs_122_2025',94,pages([14])).
et_specification('et_ocs_122_2025',94,'san_switch_hardware_and_public_software_technical_support','documented_item','6.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_provenance('c122_2025_et_00094','et_ocs_122_2025',paragraphs([94])).
et_provenance_page('c122_2025_et_00094','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00094','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00095','ET 6.1.2','Entregues os itens listados acima, a comissao de recebimento do BNDES verificara a sua conformidade com as especificagdes previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
clause_of('c122_2025_et_00095','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',95,'Entregues os itens listados acima, a comissao de recebimento do BNDES verificara a sua conformidade com as especificagdes previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
et_source_item('et_ocs_122_2025',95,'pagina_14').
et_source_location('et_ocs_122_2025',95,pages([14])).
et_specification('et_ocs_122_2025',95,'san_switch_hardware_and_public_software_technical_support','documented_item','Entregues os itens listados acima, a comissao de recebimento do BNDES verificara a sua conformidade com as especificagdes previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
et_provenance('c122_2025_et_00095','et_ocs_122_2025',paragraphs([95])).
et_provenance_page('c122_2025_et_00095','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00095','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00096','ET 6.1.2','Verificado, pela comissao de recebimento do BNDES, o atendimento as condicgdes supracitadas, poderao ser iniciados os pagamentos mensais do servigo de suporte.').
clause_of('c122_2025_et_00096','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',96,'Verificado, pela comissao de recebimento do BNDES, o atendimento as condicgdes supracitadas, poderao ser iniciados os pagamentos mensais do servigo de suporte.').
et_source_item('et_ocs_122_2025',96,'pagina_14').
et_source_location('et_ocs_122_2025',96,pages([14])).
et_specification('et_ocs_122_2025',96,'san_switch_hardware_and_public_software_technical_support','documented_item','Verificado, pela comissao de recebimento do BNDES, o atendimento as condicgdes supracitadas, poderao ser iniciados os pagamentos mensais do servigo de suporte.').
et_provenance('c122_2025_et_00096','et_ocs_122_2025',paragraphs([96])).
et_provenance_page('c122_2025_et_00096','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00096','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00097','ET 7','7. PROPOSTA DE PREGOS').
clause_of('c122_2025_et_00097','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',97,'7. PROPOSTA DE PREGOS').
et_source_item('et_ocs_122_2025',97,'7').
et_source_location('et_ocs_122_2025',97,pages([14])).
et_specification('et_ocs_122_2025',97,'san_switch_hardware_and_public_software_technical_support','documented_item','7. PROPOSTA DE PREGOS').
et_provenance('c122_2025_et_00097','et_ocs_122_2025',paragraphs([97])).
et_provenance_page('c122_2025_et_00097','et_ocs_122_2025',pages([14])).
et_clause_scope('c122_2025_et_00097','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00098','ET 7','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00098','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',98,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',98,'pagina_15').
et_source_location('et_ocs_122_2025',98,pages([15])).
et_specification('et_ocs_122_2025',98,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00098','et_ocs_122_2025',paragraphs([98])).
et_provenance_page('c122_2025_et_00098','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00098','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00099','ET 7','7A.').
clause_of('c122_2025_et_00099','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',99,'7A.').
et_source_item('et_ocs_122_2025',99,'pagina_15').
et_source_location('et_ocs_122_2025',99,pages([15])).
et_specification('et_ocs_122_2025',99,'san_switch_hardware_and_public_software_technical_support','documented_item','7A.').
et_provenance('c122_2025_et_00099','et_ocs_122_2025',paragraphs([99])).
et_provenance_page('c122_2025_et_00099','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00099','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00100','ET 7','O PARTICIPANTE devera cotar, em valores unitarios, totais e globais, o servigo de suporte técnico e os demais servicos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licengas de uso e opcionais necessarios 4 manutengao da operacao da solugao, de acordo com as exigéncias deste termo de referéncia.').
clause_of('c122_2025_et_00100','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',100,'O PARTICIPANTE devera cotar, em valores unitarios, totais e globais, o servigo de suporte técnico e os demais servicos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licengas de uso e opcionais necessarios 4 manutengao da operacao da solugao, de acordo com as exigéncias deste termo de referéncia.').
et_source_item('et_ocs_122_2025',100,'pagina_15').
et_source_location('et_ocs_122_2025',100,pages([15])).
et_specification('et_ocs_122_2025',100,'san_switch_hardware_and_public_software_technical_support','documented_item','O PARTICIPANTE devera cotar, em valores unitarios, totais e globais, o servigo de suporte técnico e os demais servicos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licengas de uso e opcionais necessarios 4 manutengao da operacao da solugao, de acordo com as exigéncias deste termo de referéncia.').
et_provenance('c122_2025_et_00100','et_ocs_122_2025',paragraphs([100])).
et_provenance_page('c122_2025_et_00100','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00100','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00101','ET 7','Os pregos deverdo ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de referéncia, cabendo a equipe do BNDES, responsavel pela andlise técnica das propostas, a validagdo dos resultados dos calculos apresentados pelo participante.').
clause_of('c122_2025_et_00101','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',101,'Os pregos deverdo ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de referéncia, cabendo a equipe do BNDES, responsavel pela andlise técnica das propostas, a validagdo dos resultados dos calculos apresentados pelo participante.').
et_source_item('et_ocs_122_2025',101,'pagina_15').
et_source_location('et_ocs_122_2025',101,pages([15])).
et_specification('et_ocs_122_2025',101,'san_switch_hardware_and_public_software_technical_support','documented_item','Os pregos deverdo ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de referéncia, cabendo a equipe do BNDES, responsavel pela andlise técnica das propostas, a validagdo dos resultados dos calculos apresentados pelo participante.').
et_provenance('c122_2025_et_00101','et_ocs_122_2025',paragraphs([101])).
et_provenance_page('c122_2025_et_00101','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00101','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00102','ET 7','As descrigdes constantes na planilha estéo apresentadas de forma resumida, sendo obrigatoria, portanto, a consulta ao respectivo item das especificagdes técnicas para a correta definigéo dos servigos a serem prestados.').
clause_of('c122_2025_et_00102','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',102,'As descrigdes constantes na planilha estéo apresentadas de forma resumida, sendo obrigatoria, portanto, a consulta ao respectivo item das especificagdes técnicas para a correta definigéo dos servigos a serem prestados.').
et_source_item('et_ocs_122_2025',102,'pagina_15').
et_source_location('et_ocs_122_2025',102,pages([15])).
et_specification('et_ocs_122_2025',102,'san_switch_hardware_and_public_software_technical_support','documented_item','As descrigdes constantes na planilha estéo apresentadas de forma resumida, sendo obrigatoria, portanto, a consulta ao respectivo item das especificagdes técnicas para a correta definigéo dos servigos a serem prestados.').
et_provenance('c122_2025_et_00102','et_ocs_122_2025',paragraphs([102])).
et_provenance_page('c122_2025_et_00102','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00102','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00103','ET 7','O valor global da proposta comercial correspondera ao somatério dos pregos globais dos servigos de suporte técnico para os componentes da solugao por até 47 (quarenta e sete) meses, conforme a planilha de formagao de precos.').
clause_of('c122_2025_et_00103','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',103,'O valor global da proposta comercial correspondera ao somatério dos pregos globais dos servigos de suporte técnico para os componentes da solugao por até 47 (quarenta e sete) meses, conforme a planilha de formagao de precos.').
et_source_item('et_ocs_122_2025',103,'pagina_15').
et_source_location('et_ocs_122_2025',103,pages([15])).
et_specification('et_ocs_122_2025',103,'san_switch_hardware_and_public_software_technical_support','documented_item','O valor global da proposta comercial correspondera ao somatério dos pregos globais dos servigos de suporte técnico para os componentes da solugao por até 47 (quarenta e sete) meses, conforme a planilha de formagao de precos.').
et_provenance('c122_2025_et_00103','et_ocs_122_2025',paragraphs([103])).
et_provenance_page('c122_2025_et_00103','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00103','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00104','ET 7','Os PARTICIPANTES nao poderao alterar a estrutura das planilhas de formagao de precos.').
clause_of('c122_2025_et_00104','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',104,'Os PARTICIPANTES nao poderao alterar a estrutura das planilhas de formagao de precos.').
et_source_item('et_ocs_122_2025',104,'pagina_15').
et_source_location('et_ocs_122_2025',104,pages([15])).
et_specification('et_ocs_122_2025',104,'san_switch_hardware_and_public_software_technical_support','documented_item','Os PARTICIPANTES nao poderao alterar a estrutura das planilhas de formagao de precos.').
et_provenance('c122_2025_et_00104','et_ocs_122_2025',paragraphs([104])).
et_provenance_page('c122_2025_et_00104','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00104','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00105','ET 8','8. PAGAMENTOS').
clause_of('c122_2025_et_00105','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',105,'8. PAGAMENTOS').
et_source_item('et_ocs_122_2025',105,'8').
et_source_location('et_ocs_122_2025',105,pages([15])).
et_specification('et_ocs_122_2025',105,'san_switch_hardware_and_public_software_technical_support','documented_item','8. PAGAMENTOS').
et_provenance('c122_2025_et_00105','et_ocs_122_2025',paragraphs([105])).
et_provenance_page('c122_2025_et_00105','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00105','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00106','ET 8','Serao observados os seguintes procedimentos e prazos relativos ao pagamento do servigo de suporte técnico contratado:').
clause_of('c122_2025_et_00106','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',106,'Serao observados os seguintes procedimentos e prazos relativos ao pagamento do servigo de suporte técnico contratado:').
et_source_item('et_ocs_122_2025',106,'pagina_15').
et_source_location('et_ocs_122_2025',106,pages([15])).
et_specification('et_ocs_122_2025',106,'san_switch_hardware_and_public_software_technical_support','documented_item','Serao observados os seguintes procedimentos e prazos relativos ao pagamento do servigo de suporte técnico contratado:').
et_provenance('c122_2025_et_00106','et_ocs_122_2025',paragraphs([106])).
et_provenance_page('c122_2025_et_00106','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00106','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00107','ET 8.1.1','8.1.1. O valor correspondente ao servico de suporte técnico, considerando os possiveis descontos previstos nos itens 5.8 e 5.9, sera pago mensalmente, no més subsequente ao que foi prestado, em até 10 (dez) dias Uteis, apds ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do servigo, sendo o valor do primeiro e do Ultimo més de prestagao do servico cobrado proporcionalmente ao tempo utilizado;').
clause_of('c122_2025_et_00107','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',107,'8.1.1. O valor correspondente ao servico de suporte técnico, considerando os possiveis descontos previstos nos itens 5.8 e 5.9, sera pago mensalmente, no més subsequente ao que foi prestado, em até 10 (dez) dias Uteis, apds ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do servigo, sendo o valor do primeiro e do Ultimo més de prestagao do servico cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_122_2025',107,'8.1.1').
et_source_location('et_ocs_122_2025',107,pages([15])).
et_specification('et_ocs_122_2025',107,'san_switch_hardware_and_public_software_technical_support','documented_item','8.1.1. O valor correspondente ao servico de suporte técnico, considerando os possiveis descontos previstos nos itens 5.8 e 5.9, sera pago mensalmente, no més subsequente ao que foi prestado, em até 10 (dez) dias Uteis, apds ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do servigo, sendo o valor do primeiro e do Ultimo més de prestagao do servico cobrado proporcionalmente ao tempo utilizado;').
et_provenance('c122_2025_et_00107','et_ocs_122_2025',paragraphs([107])).
et_provenance_page('c122_2025_et_00107','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00107','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00108','ET 8.1.1.1','8.1.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestagdo do _ servigo cobrados proporcionalmente ao tempo de prestacao do servi¢o.').
clause_of('c122_2025_et_00108','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',108,'8.1.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestagdo do _ servigo cobrados proporcionalmente ao tempo de prestacao do servi¢o.').
et_source_item('et_ocs_122_2025',108,'8.1.1.1').
et_source_location('et_ocs_122_2025',108,pages([15])).
et_specification('et_ocs_122_2025',108,'san_switch_hardware_and_public_software_technical_support','documented_item','8.1.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestagdo do _ servigo cobrados proporcionalmente ao tempo de prestacao do servi¢o.').
et_provenance('c122_2025_et_00108','et_ocs_122_2025',paragraphs([108])).
et_provenance_page('c122_2025_et_00108','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00108','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00109','ET 8.1.2','8.1.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo').
clause_of('c122_2025_et_00109','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',109,'8.1.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo').
et_source_item('et_ocs_122_2025',109,'8.1.2').
et_source_location('et_ocs_122_2025',109,pages([15])).
et_specification('et_ocs_122_2025',109,'san_switch_hardware_and_public_software_technical_support','documented_item','8.1.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo').
et_provenance('c122_2025_et_00109','et_ocs_122_2025',paragraphs([109])).
et_provenance_page('c122_2025_et_00109','et_ocs_122_2025',pages([15])).
et_clause_scope('c122_2025_et_00109','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00110','ET 8.1.2','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00110','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',110,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',110,'pagina_16').
et_source_location('et_ocs_122_2025',110,pages([16])).
et_specification('et_ocs_122_2025',110,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00110','et_ocs_122_2025',paragraphs([110])).
et_provenance_page('c122_2025_et_00110','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00110','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00111','ET 8.1.2','documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, altemativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c122_2025_et_00111','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',111,'documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, altemativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_122_2025',111,'pagina_16').
et_source_location('et_ocs_122_2025',111,pages([16])).
et_specification('et_ocs_122_2025',111,'san_switch_hardware_and_public_software_technical_support','documented_item','documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, altemativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c122_2025_et_00111','et_ocs_122_2025',paragraphs([111])).
et_provenance_page('c122_2025_et_00111','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00111','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00112','ET 8.1.3','8.1.3. A verificagao dos valores da cobranga enviada pela CONTRATADA sera realizada pelo Gestor do CONTRATO.').
clause_of('c122_2025_et_00112','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',112,'8.1.3. A verificagao dos valores da cobranga enviada pela CONTRATADA sera realizada pelo Gestor do CONTRATO.').
et_source_item('et_ocs_122_2025',112,'8.1.3').
et_source_location('et_ocs_122_2025',112,pages([16])).
et_specification('et_ocs_122_2025',112,'san_switch_hardware_and_public_software_technical_support','documented_item','8.1.3. A verificagao dos valores da cobranga enviada pela CONTRATADA sera realizada pelo Gestor do CONTRATO.').
et_provenance('c122_2025_et_00112','et_ocs_122_2025',paragraphs([112])).
et_provenance_page('c122_2025_et_00112','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00112','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00113','ET 9','9. PENALIDADES').
clause_of('c122_2025_et_00113','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',113,'9. PENALIDADES').
et_source_item('et_ocs_122_2025',113,'9').
et_source_location('et_ocs_122_2025',113,pages([16])).
et_specification('et_ocs_122_2025',113,'san_switch_hardware_and_public_software_technical_support','documented_item','9. PENALIDADES').
et_provenance('c122_2025_et_00113','et_ocs_122_2025',paragraphs([113])).
et_provenance_page('c122_2025_et_00113','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00113','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00114','ET 9','Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades:').
clause_of('c122_2025_et_00114','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',114,'Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_122_2025',114,'pagina_16').
et_source_location('et_ocs_122_2025',114,pages([16])).
et_specification('et_ocs_122_2025',114,'san_switch_hardware_and_public_software_technical_support','documented_item','Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_provenance('c122_2025_et_00114','et_ocs_122_2025',paragraphs([114])).
et_provenance_page('c122_2025_et_00114','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00114','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00115','ET 9.1.1','9.1.1. Adverténcia;').
clause_of('c122_2025_et_00115','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',115,'9.1.1. Adverténcia;').
et_source_item('et_ocs_122_2025',115,'9.1.1').
et_source_location('et_ocs_122_2025',115,pages([16])).
et_specification('et_ocs_122_2025',115,'san_switch_hardware_and_public_software_technical_support','documented_item','9.1.1. Adverténcia;').
et_provenance('c122_2025_et_00115','et_ocs_122_2025',paragraphs([115])).
et_provenance_page('c122_2025_et_00115','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00115','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00116','ET 9.1.2','9.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificagées Técnicas;').
clause_of('c122_2025_et_00116','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',116,'9.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificagées Técnicas;').
et_source_item('et_ocs_122_2025',116,'9.1.2').
et_source_location('et_ocs_122_2025',116,pages([16])).
et_specification('et_ocs_122_2025',116,'san_switch_hardware_and_public_software_technical_support','documented_item','9.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificagées Técnicas;').
et_provenance('c122_2025_et_00116','et_ocs_122_2025',paragraphs([116])).
et_provenance_page('c122_2025_et_00116','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00116','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00117','ET 9.1.3','9.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infracgao, incidente sobre o valor global do CONTRATO, em razao do descumprimento de outras obrigagdes contratuais nao abrangidas pelo subitem 9.1.2 destas Especificagdes Técnicas.').
clause_of('c122_2025_et_00117','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',117,'9.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infracgao, incidente sobre o valor global do CONTRATO, em razao do descumprimento de outras obrigagdes contratuais nao abrangidas pelo subitem 9.1.2 destas Especificagdes Técnicas.').
et_source_item('et_ocs_122_2025',117,'9.1.3').
et_source_location('et_ocs_122_2025',117,pages([16])).
et_specification('et_ocs_122_2025',117,'san_switch_hardware_and_public_software_technical_support','documented_item','9.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infracgao, incidente sobre o valor global do CONTRATO, em razao do descumprimento de outras obrigagdes contratuais nao abrangidas pelo subitem 9.1.2 destas Especificagdes Técnicas.').
et_provenance('c122_2025_et_00117','et_ocs_122_2025',paragraphs([117])).
et_provenance_page('c122_2025_et_00117','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00117','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00118','ET 9.1.4','9.1.4. Suspensdo temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infragao.').
clause_of('c122_2025_et_00118','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',118,'9.1.4. Suspensdo temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infragao.').
et_source_item('et_ocs_122_2025',118,'9.1.4').
et_source_location('et_ocs_122_2025',118,pages([16])).
et_specification('et_ocs_122_2025',118,'san_switch_hardware_and_public_software_technical_support','documented_item','9.1.4. Suspensdo temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infragao.').
et_provenance('c122_2025_et_00118','et_ocs_122_2025',paragraphs([118])).
et_provenance_page('c122_2025_et_00118','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00118','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00119','ET 9.1.4','O valor total das multas aplicadas nao podera exceder a 30% (trinta por cento) do valor global do CONTRATO.').
clause_of('c122_2025_et_00119','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',119,'O valor total das multas aplicadas nao podera exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_122_2025',119,'pagina_16').
et_source_location('et_ocs_122_2025',119,pages([16])).
et_specification('et_ocs_122_2025',119,'san_switch_hardware_and_public_software_technical_support','documented_item','O valor total das multas aplicadas nao podera exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_provenance('c122_2025_et_00119','et_ocs_122_2025',paragraphs([119])).
et_provenance_page('c122_2025_et_00119','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00119','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00120','ET 9.1.4','Em qualquer hipdtese de aplicagao de penalidades seraéo assegurados a CONTRATADA 0 contraditério e a ampla defesa.').
clause_of('c122_2025_et_00120','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',120,'Em qualquer hipdtese de aplicagao de penalidades seraéo assegurados a CONTRATADA 0 contraditério e a ampla defesa.').
et_source_item('et_ocs_122_2025',120,'pagina_16').
et_source_location('et_ocs_122_2025',120,pages([16])).
et_specification('et_ocs_122_2025',120,'san_switch_hardware_and_public_software_technical_support','documented_item','Em qualquer hipdtese de aplicagao de penalidades seraéo assegurados a CONTRATADA 0 contraditério e a ampla defesa.').
et_provenance('c122_2025_et_00120','et_ocs_122_2025',paragraphs([120])).
et_provenance_page('c122_2025_et_00120','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00120','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00121','ET 9.1.4','A aplicagado das sang6ées previstas nado impede a rescisao do CONTRATO por iniciativa do BNDES, nas hipoteses previstas na legislagao e no contrato a ser celebrado.').
clause_of('c122_2025_et_00121','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',121,'A aplicagado das sang6ées previstas nado impede a rescisao do CONTRATO por iniciativa do BNDES, nas hipoteses previstas na legislagao e no contrato a ser celebrado.').
et_source_item('et_ocs_122_2025',121,'pagina_16').
et_source_location('et_ocs_122_2025',121,pages([16])).
et_specification('et_ocs_122_2025',121,'san_switch_hardware_and_public_software_technical_support','documented_item','A aplicagado das sang6ées previstas nado impede a rescisao do CONTRATO por iniciativa do BNDES, nas hipoteses previstas na legislagao e no contrato a ser celebrado.').
et_provenance('c122_2025_et_00121','et_ocs_122_2025',paragraphs([121])).
et_provenance_page('c122_2025_et_00121','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00121','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00122','ET 10','10. VIGENCIA CONTRATUAL').
clause_of('c122_2025_et_00122','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',122,'10. VIGENCIA CONTRATUAL').
et_source_item('et_ocs_122_2025',122,'10').
et_source_location('et_ocs_122_2025',122,pages([16])).
et_specification('et_ocs_122_2025',122,'san_switch_hardware_and_public_software_technical_support','documented_item','10. VIGENCIA CONTRATUAL').
et_provenance('c122_2025_et_00122','et_ocs_122_2025',paragraphs([122])).
et_provenance_page('c122_2025_et_00122','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00122','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00123','ET 10.1','10.1. Conforme previsto no art. 71 da Lei n° 13.303/2016, a vigéncia do').
clause_of('c122_2025_et_00123','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',123,'10.1. Conforme previsto no art. 71 da Lei n° 13.303/2016, a vigéncia do').
et_source_item('et_ocs_122_2025',123,'10.1').
et_source_location('et_ocs_122_2025',123,pages([16])).
et_specification('et_ocs_122_2025',123,'san_switch_hardware_and_public_software_technical_support','documented_item','10.1. Conforme previsto no art. 71 da Lei n° 13.303/2016, a vigéncia do').
et_provenance('c122_2025_et_00123','et_ocs_122_2025',paragraphs([123])).
et_provenance_page('c122_2025_et_00123','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00123','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00124','ET 10.1','CONTRATO se iniciaraé em 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por ultimo, e se encerrara em até 12 (doze) meses.').
clause_of('c122_2025_et_00124','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',124,'CONTRATO se iniciaraé em 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por ultimo, e se encerrara em até 12 (doze) meses.').
et_source_item('et_ocs_122_2025',124,'pagina_16').
et_source_location('et_ocs_122_2025',124,pages([16])).
et_specification('et_ocs_122_2025',124,'san_switch_hardware_and_public_software_technical_support','documented_item','CONTRATO se iniciaraé em 25/04/2025 ou a contar da assinatura do Contrato, o que ocorrer por ultimo, e se encerrara em até 12 (doze) meses.').
et_provenance('c122_2025_et_00124','et_ocs_122_2025',paragraphs([124])).
et_provenance_page('c122_2025_et_00124','et_ocs_122_2025',pages([16])).
et_clause_scope('c122_2025_et_00124','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00125','ET 10.1','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00125','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',125,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',125,'pagina_17').
et_source_location('et_ocs_122_2025',125,pages([17])).
et_specification('et_ocs_122_2025',125,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00125','et_ocs_122_2025',paragraphs([125])).
et_provenance_page('c122_2025_et_00125','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00125','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00126','ET 10.1','O BNDES podera rescindir de forma antecipada o contrato, sem a cobranga de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedéncia de no minimo 1 (um) més da data de rescisao do contrato.').
clause_of('c122_2025_et_00126','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',126,'O BNDES podera rescindir de forma antecipada o contrato, sem a cobranga de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedéncia de no minimo 1 (um) més da data de rescisao do contrato.').
et_source_item('et_ocs_122_2025',126,'pagina_17').
et_source_location('et_ocs_122_2025',126,pages([17])).
et_specification('et_ocs_122_2025',126,'san_switch_hardware_and_public_software_technical_support','documented_item','O BNDES podera rescindir de forma antecipada o contrato, sem a cobranga de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedéncia de no minimo 1 (um) més da data de rescisao do contrato.').
et_provenance('c122_2025_et_00126','et_ocs_122_2025',paragraphs([126])).
et_provenance_page('c122_2025_et_00126','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00126','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00127','ET 10.1','11.REAJUSTE').
clause_of('c122_2025_et_00127','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',127,'11.REAJUSTE').
et_source_item('et_ocs_122_2025',127,'pagina_17').
et_source_location('et_ocs_122_2025',127,pages([17])).
et_specification('et_ocs_122_2025',127,'san_switch_hardware_and_public_software_technical_support','documented_item','11.REAJUSTE').
et_provenance('c122_2025_et_00127','et_ocs_122_2025',paragraphs([127])).
et_provenance_page('c122_2025_et_00127','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00127','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00128','ET 10.1','Considerando o prazo de vigéncia do contrato, de até 12 (doze) meses, nao se admite reajuste ou repactuacdo de precos .').
clause_of('c122_2025_et_00128','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',128,'Considerando o prazo de vigéncia do contrato, de até 12 (doze) meses, nao se admite reajuste ou repactuacdo de precos .').
et_source_item('et_ocs_122_2025',128,'pagina_17').
et_source_location('et_ocs_122_2025',128,pages([17])).
et_specification('et_ocs_122_2025',128,'san_switch_hardware_and_public_software_technical_support','documented_item','Considerando o prazo de vigéncia do contrato, de até 12 (doze) meses, nao se admite reajuste ou repactuacdo de precos .').
et_provenance('c122_2025_et_00128','et_ocs_122_2025',paragraphs([128])).
et_provenance_page('c122_2025_et_00128','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00128','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00129','ET 12','12. OBRIGAGOES DA CONTRATADA').
clause_of('c122_2025_et_00129','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',129,'12. OBRIGAGOES DA CONTRATADA').
et_source_item('et_ocs_122_2025',129,'12').
et_source_location('et_ocs_122_2025',129,pages([17])).
et_specification('et_ocs_122_2025',129,'san_switch_hardware_and_public_software_technical_support','documented_item','12. OBRIGAGOES DA CONTRATADA').
et_provenance('c122_2025_et_00129','et_ocs_122_2025',paragraphs([129])).
et_provenance_page('c122_2025_et_00129','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00129','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00130','ET 12','Fornecer todas as informagdes necessarias para a utilizagao do servico contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
clause_of('c122_2025_et_00130','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',130,'Fornecer todas as informagdes necessarias para a utilizagao do servico contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_source_item('et_ocs_122_2025',130,'pagina_17').
et_source_location('et_ocs_122_2025',130,pages([17])).
et_specification('et_ocs_122_2025',130,'san_switch_hardware_and_public_software_technical_support','documented_item','Fornecer todas as informagdes necessarias para a utilizagao do servico contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_provenance('c122_2025_et_00130','et_ocs_122_2025',paragraphs([130])).
et_provenance_page('c122_2025_et_00130','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00130','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00131','ET 12','Manter, durante toda a vigéncia do Contrato, o escalation list, para o servigo de suporte, atualizado até o nivel de direcao da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
clause_of('c122_2025_et_00131','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',131,'Manter, durante toda a vigéncia do Contrato, o escalation list, para o servigo de suporte, atualizado até o nivel de direcao da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_source_item('et_ocs_122_2025',131,'pagina_17').
et_source_location('et_ocs_122_2025',131,pages([17])).
et_specification('et_ocs_122_2025',131,'san_switch_hardware_and_public_software_technical_support','documented_item','Manter, durante toda a vigéncia do Contrato, o escalation list, para o servigo de suporte, atualizado até o nivel de direcao da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_provenance('c122_2025_et_00131','et_ocs_122_2025',paragraphs([131])).
et_provenance_page('c122_2025_et_00131','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00131','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00132','ET 12','Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). O preposto devera comparecer ao BNDES para reunides presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
clause_of('c122_2025_et_00132','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',132,'Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). O preposto devera comparecer ao BNDES para reunides presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_source_item('et_ocs_122_2025',132,'pagina_17').
et_source_location('et_ocs_122_2025',132,pages([17])).
et_specification('et_ocs_122_2025',132,'san_switch_hardware_and_public_software_technical_support','documented_item','Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4). O preposto devera comparecer ao BNDES para reunides presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4).').
et_provenance('c122_2025_et_00132','et_ocs_122_2025',paragraphs([132])).
et_provenance_page('c122_2025_et_00132','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00132','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00133','ET 12','Assumir inteira responsabilidade técnica e administrativa em relagdo ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestagao dos servicos;').
clause_of('c122_2025_et_00133','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',133,'Assumir inteira responsabilidade técnica e administrativa em relagdo ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestagao dos servicos;').
et_source_item('et_ocs_122_2025',133,'pagina_17').
et_source_location('et_ocs_122_2025',133,pages([17])).
et_specification('et_ocs_122_2025',133,'san_switch_hardware_and_public_software_technical_support','documented_item','Assumir inteira responsabilidade técnica e administrativa em relagdo ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestagao dos servicos;').
et_provenance('c122_2025_et_00133','et_ocs_122_2025',paragraphs([133])).
et_provenance_page('c122_2025_et_00133','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00133','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00134','ET 12','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugado e resultados obtidos na prestagao de servigos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
clause_of('c122_2025_et_00134','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',134,'Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugado e resultados obtidos na prestagao de servigos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_source_item('et_ocs_122_2025',134,'pagina_17').
et_source_location('et_ocs_122_2025',134,pages([17])).
et_specification('et_ocs_122_2025',134,'san_switch_hardware_and_public_software_technical_support','documented_item','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugado e resultados obtidos na prestagao de servigos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_provenance('c122_2025_et_00134','et_ocs_122_2025',paragraphs([134])).
et_provenance_page('c122_2025_et_00134','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00134','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00135','ET 12','Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade — Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c122_2025_et_00135','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',135,'Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade — Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_122_2025',135,'pagina_17').
et_source_location('et_ocs_122_2025',135,pages([17])).
et_specification('et_ocs_122_2025',135,'san_switch_hardware_and_public_software_technical_support','documented_item','Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade — Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_provenance('c122_2025_et_00135','et_ocs_122_2025',paragraphs([135])).
et_provenance_page('c122_2025_et_00135','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00135','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00136','ET 12','Apresentar, antes do inicio da prestagéo dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
clause_of('c122_2025_et_00136','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',136,'Apresentar, antes do inicio da prestagéo dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_source_item('et_ocs_122_2025',136,'pagina_17').
et_source_location('et_ocs_122_2025',136,pages([17])).
et_specification('et_ocs_122_2025',136,'san_switch_hardware_and_public_software_technical_support','documented_item','Apresentar, antes do inicio da prestagéo dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_provenance('c122_2025_et_00136','et_ocs_122_2025',paragraphs([136])).
et_provenance_page('c122_2025_et_00136','et_ocs_122_2025',pages([17])).
et_clause_scope('c122_2025_et_00136','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00137','ET 12','i) BNDES Classificagao: Documento Ostensivo').
clause_of('c122_2025_et_00137','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',137,'i) BNDES Classificagao: Documento Ostensivo').
et_source_item('et_ocs_122_2025',137,'pagina_18').
et_source_location('et_ocs_122_2025',137,pages([18])).
et_specification('et_ocs_122_2025',137,'san_switch_hardware_and_public_software_technical_support','documented_item','i) BNDES Classificagao: Documento Ostensivo').
et_provenance('c122_2025_et_00137','et_ocs_122_2025',paragraphs([137])).
et_provenance_page('c122_2025_et_00137','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00137','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00138','ET 12','Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no subitem anterior;').
clause_of('c122_2025_et_00138','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',138,'Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no subitem anterior;').
et_source_item('et_ocs_122_2025',138,'pagina_18').
et_source_location('et_ocs_122_2025',138,pages([18])).
et_specification('et_ocs_122_2025',138,'san_switch_hardware_and_public_software_technical_support','documented_item','Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no subitem anterior;').
et_provenance('c122_2025_et_00138','et_ocs_122_2025',paragraphs([138])).
et_provenance_page('c122_2025_et_00138','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00138','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00139','ET 12','Nao efetuara compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servigo;').
clause_of('c122_2025_et_00139','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',139,'Nao efetuara compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servigo;').
et_source_item('et_ocs_122_2025',139,'pagina_18').
et_source_location('et_ocs_122_2025',139,pages([18])).
et_specification('et_ocs_122_2025',139,'san_switch_hardware_and_public_software_technical_support','documented_item','Nao efetuara compilagao reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por forga do servigo;').
et_provenance('c122_2025_et_00139','et_ocs_122_2025',paragraphs([139])).
et_provenance_page('c122_2025_et_00139','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00139','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00140','ET 12.10','12.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer').
clause_of('c122_2025_et_00140','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',140,'12.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer').
et_source_item('et_ocs_122_2025',140,'12.10').
et_source_location('et_ocs_122_2025',140,pages([18])).
et_specification('et_ocs_122_2025',140,'san_switch_hardware_and_public_software_technical_support','documented_item','12.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer').
et_provenance('c122_2025_et_00140','et_ocs_122_2025',paragraphs([140])).
et_provenance_page('c122_2025_et_00140','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00140','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00141','ET 12.10','tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fomecido;').
clause_of('c122_2025_et_00141','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',141,'tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fomecido;').
et_source_item('et_ocs_122_2025',141,'pagina_18').
et_source_location('et_ocs_122_2025',141,pages([18])).
et_specification('et_ocs_122_2025',141,'san_switch_hardware_and_public_software_technical_support','documented_item','tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fomecido;').
et_provenance('c122_2025_et_00141','et_ocs_122_2025',paragraphs([141])).
et_provenance_page('c122_2025_et_00141','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00141','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00142','ET 12.11','12.11. Indicar seus dados de enderego, telefone e enderego de correio eletrénico,').
clause_of('c122_2025_et_00142','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',142,'12.11. Indicar seus dados de enderego, telefone e enderego de correio eletrénico,').
et_source_item('et_ocs_122_2025',142,'12.11').
et_source_location('et_ocs_122_2025',142,pages([18])).
et_specification('et_ocs_122_2025',142,'san_switch_hardware_and_public_software_technical_support','documented_item','12.11. Indicar seus dados de enderego, telefone e enderego de correio eletrénico,').
et_provenance('c122_2025_et_00142','et_ocs_122_2025',paragraphs([142])).
et_provenance_page('c122_2025_et_00142','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00142','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00143','ET 12.11','mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4);').
clause_of('c122_2025_et_00143','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',143,'mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4);').
et_source_item('et_ocs_122_2025',143,'pagina_18').
et_source_location('et_ocs_122_2025',143,pages([18])).
et_specification('et_ocs_122_2025',143,'san_switch_hardware_and_public_software_technical_support','documented_item','mantendo-os atualizados perante o BNDES durante toda a vigéncia do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 5.4);').
et_provenance('c122_2025_et_00143','et_ocs_122_2025',paragraphs([143])).
et_provenance_page('c122_2025_et_00143','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00143','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00144','ET 12.12','12.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a').
clause_of('c122_2025_et_00144','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',144,'12.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a').
et_source_item('et_ocs_122_2025',144,'12.12').
et_source_location('et_ocs_122_2025',144,pages([18])).
et_specification('et_ocs_122_2025',144,'san_switch_hardware_and_public_software_technical_support','documented_item','12.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pér em risco a').
et_provenance('c122_2025_et_00144','et_ocs_122_2025',paragraphs([144])).
et_provenance_page('c122_2025_et_00144','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00144','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00145','ET 12.12','execugao do presente objeto.').
clause_of('c122_2025_et_00145','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',145,'execugao do presente objeto.').
et_source_item('et_ocs_122_2025',145,'pagina_18').
et_source_location('et_ocs_122_2025',145,pages([18])).
et_specification('et_ocs_122_2025',145,'san_switch_hardware_and_public_software_technical_support','documented_item','execugao do presente objeto.').
et_provenance('c122_2025_et_00145','et_ocs_122_2025',paragraphs([145])).
et_provenance_page('c122_2025_et_00145','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00145','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00146','ET 12.13','12.13. Além das obrigagdes usualmente aplicadas a Contratada, permitir ao Banco').
clause_of('c122_2025_et_00146','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',146,'12.13. Além das obrigagdes usualmente aplicadas a Contratada, permitir ao Banco').
et_source_item('et_ocs_122_2025',146,'12.13').
et_source_location('et_ocs_122_2025',146,pages([18])).
et_specification('et_ocs_122_2025',146,'san_switch_hardware_and_public_software_technical_support','documented_item','12.13. Além das obrigagdes usualmente aplicadas a Contratada, permitir ao Banco').
et_provenance('c122_2025_et_00146','et_ocs_122_2025',paragraphs([146])).
et_provenance_page('c122_2025_et_00146','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00146','general').
contract_clause('contrato_ocs_122_2025','c122_2025_et_00147','ET 12.13','Central do Brasil acesso a termos firmados, documentos e informacdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017.').
clause_of('c122_2025_et_00147','contrato_ocs_122_2025').
et_source_paragraph('et_ocs_122_2025',147,'Central do Brasil acesso a termos firmados, documentos e informacdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017.').
et_source_item('et_ocs_122_2025',147,'pagina_18').
et_source_location('et_ocs_122_2025',147,pages([18])).
et_specification('et_ocs_122_2025',147,'san_switch_hardware_and_public_software_technical_support','documented_item','Central do Brasil acesso a termos firmados, documentos e informacdes atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017.').
et_provenance('c122_2025_et_00147','et_ocs_122_2025',paragraphs([147])).
et_provenance_page('c122_2025_et_00147','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_et_00147','general').
et_document('et_ocs_122_2025','Contrato_OCS_122_2025.pdf','9ecf24ac9c85dad593bf66647148c6f40552179a80daea96f64ecccbb75510cb').
et_document_for_contract('et_ocs_122_2025','contrato_ocs_122_2025').
et_document_pdf_pages('et_ocs_122_2025',[8,9,10,11,12,13,14,15,16,17,18]).
et_document_link('et_ocs_122_2025','contrato_ocs_122_2025','c122_2025_main_00004').
annex_document_status('contrato_ocs_122_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_122_2025',2,'page_19',[19],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD ANEXO II – PROPOSTA 19').
annex_source_unit('doc_ocs_122_2025',2,'page_20',[20],'U, UNiON-asset PROPOSTA tecnica comercial company/union-it').
annex_source_unit('doc_ocs_122_2025',2,'page_21',[21],'Cliente: Banco Nacional de Desenvolvimento Econômico e Social - BNDES Projeto: CRM8930-25 - Suporte técnico para a solução de comutadores SAN marca IBM. Controle de versões da revisão Nome do Versão Revisor Versão Anterior Revisada Motivo da Revisão Data da Revisão Marcio Januario Criação 27/02/2025 Marcio Januario Atualização Vigência 12 meses 11/03/2025 Conteúdo criado exclusivamente para a empresa BNDES. Todos os direitos reservados. Proibida a reprodução, cópia, distribuição, transmissão, exibição, criação de trabalhos derivados deste documento, mesmo que parcialmente sob qualquer meio, incluindo impresso e eletrônico, sem autorização expressa por escrito da 2 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_22',[22],'União de Tecnologia e Serviços Especializados em Gestão e Manutenção de Equipamentos LTDA. SÃO PAULO 01/04/2025 À. B a n co Na cio n a l de De se n vo l vim ento Eco n ô m ico e So c ia l - BN D E S P r e za do Sr . Feli pe Pei xo to Cer q u ei ra R ef . : P ro p o sta pa ra Su p o rt e téc nico co mu ta do re s S AN d a IB M Inicialmente, agradecemos a oportunidade, confiança e preferência em solicitar proposta à Union Asset. Colocamos em nossos projetos métodos de trabalho e experiências, combinadas com as melhores soluções de TI do mundo. Os profissionais Union IT são técnicos altamente especializados, treinados e certificados para a execução de projetos e serviços. Estamos à disposição para fornecer maiores informações comerciais ou técnicas, caso seja necessário. Aguardaremos a sua análise e contato. Atenciosamente, 3 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_23',[23],'Sumário 1. Quem somos..................................................................................................................................................................5 2. Projeto .............................................................................................................................................................................6 2.1. Descrição ........................................................................................................................................................................6 2.2. Objetivos .........................................................................................................................................................................6 2.3. Benefícios .......................................................................................................................................................................6 2.4. Detalhamento da solução ...........................................................................................................................................7 3. Relação de equipamentos...........................................................................................................................................7 4. Escopo dos serviços e local da prestação dos serviços .......................................................................................8 5. Forma de atendimento e níveis de SLA ................................................................................................................. 10 6. Formas de inclusão e exclusão de equipamentos no contrato ........................................................................ 11 7. Premissas e restrições.............................................................................................................................................. 11 8. Matriz de responsabilidade ...................................................................................................................................... 12 9. Condições comerciais............................................................................................................................................... 13 9.1. Preço............................................................................................................................................................................. 13 9.2. Faturamento................................................................................................................................................................ 13 9.3. Reajustes, termos e condições de pagamento .................................................................................................... 14 9.4. Atrasos ......................................................................................................................................................................... 14 9.5. Taxas e impostos....................................................................................................................................................... 15 9.6. Validade da proposta................................................................................................................................................. 15 10. Qualificação da Union IT valor agregado............................................................................................................... 15 11. Parceiros...................................................................................................................................................................... 16 12. Clientes......................................................................................................................................................................... 16 13. Acordo de confidencialidade ................................................................................................................................... 16 14. Aceite da proposta..................................................................................................................................................... 17 4 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_24',[24],'1. Quem somos A UNION ASSET é uma das 04 Unidades do Grupo UNION IT líder em serviços de manutenção, aluguel e gestão de ativos de Data Center, tendo inúmeros casos de sucesso em empresas de grande porte. Nossa forma de atendimento visa sempre entender exatamente a demanda daquele momento, bem como apresentar cenários opcionais de evolução. Nós fornecemos todos os componentes de hardwares e serviços necessários para manter os equipamentos em perfeito funcionamento e disponíveis para os ambientes de sua empresa. Conhecemos com profundidade ambientes de Data Center e gestão de ativos, propondo soluções personalizadas e baseadas em retorno de investimentos ROI/TCO. Podemos começar com um modelo simples e atingir modelos mais estruturados como terceirização completa (como serviços, por exemplo), gerando impacto positivo no fluxo de caixa do escopo sob análise. Oferecemos muito mais que manutenção de hardware e gestão de ativos, porque temos outras verticais de negócios que propiciam uma evolução para diferentes soluções, como por exemplo: modelo automatizado, ágil e digital; refresh tecnológico para atualização do parque de TI ; migrações da infraestrutura para Cloud, serviços de suporte e sustentação. Elaboramos soluções técnicas com os melhores recursos tecnológicos, porém, sempre mantendo a visão financeira de TCO/ROI, possibilitando proteção de investimentos, sejam através de Capex e ou Opex. OS DIFERENCIAIS · Suporte On Line e por telefone 24 horas por dia; · Assistência para configurações e atualizações; · Opções de contratos diferenciados: curto prazo; longo prazo; pré-pago; antecipado; On Demand; · Refurbished: Reparo de hardware no cliente, aproveitando conjuntos de peças do mesmo modelo disponíveis no parque do cliente; · Proporcionar reduções significativas de custos com manutenção de ativos (hardwares); · Efetividade nas trocas de peças; · Spare parts peças guardadas pelo cliente para trocas imediatas; · Atendimento Multi-Vendor Hardwares; · Visitas preventivas e periódicas com vistoria visual; · Sustentabilidade na forma do descarte de peças e componentes com certificados em nome do cliente. Aponte a câmera de seu celular ou clique neste QR Code e assista o nosso vídeo institucional 5 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_25',[25],'2. Projeto 2.1. Descrição Proposta para execução de serviços de suporte técnico para a solução de comutadores SAN, da marca IBM, compreendendo as atividades de manutenção de hardware para todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, pelo período de 12 (doze) meses. 2.2. Objetivos Realizar as seguintes atividades durante o período de contratação; ü Realizar visitas periódicas e preventivas; ü Efetuar trocar de peças nos equipamentos conforme SLA acordado; ü Efetuar atualizações de Bios, Devices Drivers e Firmwares quando necessário. 2.3. Benefícios Com a contratação desses serviços, o Cliente poderá ter acesso: ü Melhores práticas na gestão de TI de ambientes corporativos; ü Controle sistemático da vida útil dos equipamentos e as funcionalidades dos respectivos componentes físicos (discos, memória, processadores, fontes entre outros) e componentes lógicos (firmwares e devices drivers); ü Controle da base equipamentos (servidores, switches, tapes, storages, etc) do parque de equipamentos, possibilitando a proposição de novas tecnologias e ou refresh tecnológico, demonstrando TCO/ROI para o cliente; ü Redução de custos no gerenciamento e manutenção dos equipamentos (parque de equipamentos); ü Reposição de peças de forma imediata, através do estoque de peças spare para os principais modelos de equipamentos; ü Acompanhamento mensal do nível de serviços apresentado. 6 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_26',[26],'2.4. Detalhamento da solução Soluções/ Produtos Recursos IBM modelo SAN384B-2 ü Atendimento 24 horas por dia e 7 dias por semana; ü Cobertura total com troca de peças e mão de obra, sem qualquer custo adicional; ü Atendimento por Analista de Hardware Especializado; ü 4 horas para o 1º atendimento + 6 horas para a solução final 3. Relação de equipamentos Item Produto SLA 01 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM 24x7 do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES. 02 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM 24x7 do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES; 7 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_27',[27],'3.1 Configuração do equipamento · Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48 · Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps; 4. Escopo dos serviços e local da prestação dos serviços Item Etapas Atividades § Startup do projeto 1 Iniciação § Validação do escopo e documentação do projeto; § Conhecimento das expectativas do cliente; § Revisão do escopo e planejamento dos recursos; 2 Planejamento § Elaboração de pré-requisitos necessários e acessos para o cliente; § Follow-up das premissas necessárias; 8 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_28',[28],'§ Atividades: § Realizar abertura de chamados através do Portal Asset; § Planejar atividades de atuação com a área Gestora, visando à resolução de problemas e ou ações preventivas; § Validar a matriz de compatibilidade (hardware, software), antes de aplicar qualquer tipo de correção; § Atualizar firmwares, fixes, patches, bios, devices e drivers, conforme a necessidade de cada hardware e ou sistema operacional; § Atuar com a equipe de Suporte Asset durante a solicitação e abertura do chamado para a realização de diagnóstico e logs; 3 Execução § Validar se o cliente tem realizado o backup dos dados de forma sistemática, antes de efetuar a troca de peças; § Fazer Gestão Técnica (monitoração, controle, ações preventivas) de todos os servidores constantes do contrato de manutenção; § Suporte Remoto & On-Site (Liberação de VPN) § Help Desk 24x7x365 § SLA Ajustável e Customizável § Estoque On-Site § Acompanhamento de Dados Seguro § Cobertura Nacional 24x7x4 § Repair Center § Relatório Mensal de chamados; 4 Controle § Evidências das atividades; § Encerramento do projeto; 5 Encerramento § Pesquisa de satisfação. § Atestado de capacidade técnica; LOCAL DA PRESTAÇÃO DE SERVIÇO A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro RJ 9 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_29',[29],'B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 5. Forma de atendimento e níveis de SLA Para prover um serviço de atendimento de altíssimo nível, a Union Asset (Asset) Cliente@hardware (Asset) disponibilizará para os clientes o acesso ao Portal para Abertura de Incidentes e Requisições de Serviço. O Portal será suportado por uma ferramenta específica de Gerenciamento e Service Desk, totalmente customizada e implementada seguindo as melhores práticas do ITIL®, cobrindo os seguintes processos e funções. Dúvidas CENTRAL DE Pesquisas de Satisfação CENTRAL DE SERVIÇOS Requisições Relatórios SERVIÇOS Dificuldades Ferramentas de Comunicados Gerenciamento Updates Clientes Soluções de Contorno INCIDENTES Resultados = Satisfação! Requirimentos Gerenciamento de Gerenciamento de Gerenciamento de Metas Incidentes Problemas Configuração Realizações Problemas Erros Conhecidos Relatórios BDGC Incidentes Estat. Problemas Estatísticas BDGC Gerenciamento de CROSS Estat. dos Incidentes Análise de Tendência Políticas e Padrões Nível de Serviço Relatórios de Serviço Rel. problemas Relatórios de Auditoria Relatórios de Auditoria Revisão de problemas Diagnósticos Relatórios de Auditoria Acordos Nível Serviço Acordos Operacionais Contratos de Apoio Relatórios de Serviço Catálogo de Serviços Prog. Melh. Contínua Exceções e Auditoria Banco de Dados de Gerência de Configuração (BDGC) 5 4 3 Gerenciamento de Gerenciamento de 2 1 Compras Contratos Reports & Métricas 10 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_30',[30],'Níveis de SLA para Abertura de Chamados Os níveis de SLA para atendimento da presente proposta contemplam: ü Atendimento 24 horas por dia e 7 dias por semana; ü Cobertura total com troca de peças e mão de obra, sem qualquer custo adicional; ü Atendimento por Analista de Hardware Especializado; ü 4 horas para o 1º atendimento + 6 horas para a solução final 6. Formas de inclusão e exclusão de equipamentos no contrato ü Exclusão: O cliente deverá comunicar formalmente à Contratada com o prazo mínimo de 15 dias de antecedência, solicitando a exclusão do equipamento pertencente ao contrato, com pagamento pró-arte die. ü Inclusão: O cliente deverá comunicar formalmente à Contratada a inclusão do equipamento. Ao receber a solicitação de inclusão a Contratada terá um prazo de 48 horas para regularizar o cadastro de equipamentos na base de Manutenção, não sendo contabilizado SLA durante esse período; ü A Contratada, ao assinar o contrato com o Cliente ou receber o aceite desta proposta, realizará previamente um Assessment para validar as condições técnicas atual de cada equipamento, antes de registrá-los na base de dados de Manutenção. Os equipamentos que apresentarem problemas técnicos e ou defeitos não serão incluídos na base e respectivamente no contrato, até a regularização do mesmo, cujo custo de manutenção poderá ser negociado como Per Call. Se o cliente autorizar o conserto Per Call, mediante orçamento, a Contratada realizará o conserto de forma separada. Posteriormente ao conserto, o equipamento será imediatamente incluído no contrato e na base de dados para Manutenção. 7. Premissas e restrições PREMISSAS O cliente deverá providenciar os seguintes pontos: § Comunicação da execução do Projeto a todas as áreas abrangidas e/ou envolvidas pelo mesmo; § Após a aprovação desta Proposta, a Union Asset irá agendar com o Cliente uma visita on-site para aferição das condições dos equipamentos que fazem parte desta proposta de manutenção. § Disponibilizar comunicação via VPN site-to-site para os técnicos e analistas da Contratada acessarem remotamente os servidores e os respectivos softwares; § Disponibilizar acesso físico aos equipamentos e softwares para a realização de diagnóstico e resolução de problemas; § Atividades executadas fora do escopo serão cobradas separadamente; § O contrato poderá ser rescindo a qualquer tempo, por falta de cumprimento do SLA acordado; § Caso o cliente deseje rescindir o contrato de forma unilateral e imotivada, haverá um ônus de 50% do 11 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_31',[31],'saldo remanescente do total da contratação. Esta condição poderá ser validada de comum acordo entre as partes quando da formalização do contrato com o Cliente. § Em caso de necessidade para atendimento fora de horário comercial e/ou final de semana, deverá ser agendado de comum acordo com o cliente o melhor horário de atendimento. RESTRIÇÕES · Os especialistas não atuarão com softwares (aplicações) e ou banco de dados que não fazem parte do escopo de trabalho, não sendo elegíveis, também a SLA; · Os especialistas não atuarão com outros equipamentos (hardwares) que não fazem parte da lista, conforme indicados no item 2.5; · A Union Asset, não desenvolve firmwares, fixes, patches, bios e ou device drivers para hardware e ou softwares, cuja responsabilidade é exclusivamente do fabricante (IBM, Dell, HP, VMWare, Microsoft entre outros) do equipamento. · Será responsabilidade do cliente a realização e atuação dos backups/restores nos respectivos equipamentos (Tape Library, Blade e Switch) indicados nesta Proposta; · Não será realizada análise de performance dos equipamentos em relação aos seus sistemas operacionais, aplicativos, bancos de dados e conectividade (cabos de rede, cabos de fibra), excetuando, situações de critério de hardware (memória, discos, placas), Devices Drivers e Firmwares. · Será de responsabilidade de o cliente prover acesso dos profissionais às dependências do Cliente para atendimento de manutenção dos equipamentos, quando necessitar. · A Union Asset não é responsável em realizar manutenção de equipamentos, por eventuais problemas adversos e ou técnicos de Data Center, como por exemplo, curto-circuito elétrico, incêndios, inundações e ou desabamentos. Nestes casos, as trocas de peças e serviços de atendimentos serão faturados, independente do contrato manutenção em vigência. 8. Matriz de responsabilidade Responsabilidades Contratada Cliente Realizar ronda periódica sempre que necessários nos equipamentos listados no X contrato; Providenciar e disponibilizar a infraestrutura e acessos para a realização das X atividades; Realizar análise e diagnóstico de logs para efetuar, se necessário, a troca de X peças; Informar ao cliente (Gestor) sobre as atividades realizadas e eventuais problemas X e soluções; 12 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_32',[32],'Apresentar relatório de chamados mensais com os atendimentos realizados X (peças trocadas, atualizações). 9. Condições comerciais 9.1. Preço Preço unitário Preço total Produtos/serviços Meses (mensal) (06 meses) 04 (quatro) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do 12 R$ 3.027,24 R$ 36.326,88 fabricante Brocade modelo DCX8510-4 Val or t ot a l R$ 36.326,88 9.2. Faturamento Faturamento Pagamento UNION ASSET Prazo de pagamento, após emissão de ordem de compra 30 dias 13 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_33',[33],'Dados cadastrais UNION ASSET Razão Social União de Tecnologia e Serviços Especializados em Gestão e Manutenção de Equipamentos LTDA CNPJ 35.365.411/0001-65 Endereço Alameda Rio Negro, 503 cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06.454.000 Contato Área de Operações/Financeiro Juliana Macedo financeiro.grupounionit@unionit.com.br Telefones Unidade Alphaville: 11 4552-7522 Unidade Berrini: 11 5105 7080 11 94266 9327 9.3. Reajustes, termos e condições de pagamento Os valores indicados nesta proposta serão reajustados anualmente (ao final do período de 12 meses) de acordo índice de correção IPCA-E (IBGE) ou outro índice que substitua o mesmo, caso haja exclusão IPCA-E. Os valores poderão sofrer alterações, mesmo depois de aceita pelo cliente, em razão da mudança de alíquotas de impostos sobre eles incidentes (direta ou indiretamente) ou pela criação de novos impostos, sempre por determinação da legislação aplicável. 9.4. Atrasos O não cumprimento de obrigações desta proposta pelo CLIENTE, que implique o atraso no cronograma, não exime o CLIENTE do cumprimento das demais obrigações, em especial as financeiras. Atrasos no pagamento por parte do CLIENTE, das faturas emitidas, podem gerar a imediata interrupção do serviço, cabendo ao CLIENTE arcar com todo o ônus decorrente desta interrupção. A falta de pagamento por parte do CLIENTE, no prazo estipulado acima, implicará ainda, nas multas indicadas a seguir que incidirão até a data do efetivo pagamento: Correção monetária com base na evolução do IGPM (FGV), mais juros de mora de 1% (um por cento) ao mês, ambos calculados pro rata; Multa moratória de 2% (dois por cento) sobre o saldo devedor em atraso, até o trigésimo dia da data de 14 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_34',[34],'incidência dos encargos moratórios. 9.5. Taxas e impostos Todos os impostos, taxas e contribuições fiscais, previdenciárias, trabalhistas, que incidam ou venham a incidir sobre os produtos e serviços são de exclusiva responsabilidade da proponente, e deverão estar aqui contemplados. 9.6. Validade da proposta A validade desta proposta é de 30 dias. 10. Qualificação da Union IT valor agregado A UNION IT tem a competência técnica para auxiliar o Cliente no dia a dia, agregando conhecimento e experiência em desenhos e revisão de arquitetura, buscando propor novas soluções, bem como, utilizar a eficiência máxima oferecida pelos produtos instalados. · Profissionais Treinados e Certificados: Todos os profissionais da Union IT trabalham em regime CLT e são constantemente treinados, auditados e certificados no mais alto nível de requerimento dos principais fabricantes de TI, permitindo inovação em nossas propostas de trabalho. · Atuação no mercado de Tecnologia: A Union IT tem atuado no mercado de tecnologia desde 1999, junto a grandes empresas e realizando atividades de Suporte/Administração de Missão Crítica, tendo em vista a disponibilidade, segurança e performance dos ambientes; · Certificações e Especialização: A Union IT tem mais de 64 certificações técnicas consolidadas em todas as tecnologias (Hardware e Softwares) que representamos. · Acesso aos Laboratórios: A Union IT tem acesso direto aos laboratórios dos fabricantes para realizar consultas e ou solicitações de informações técnicas, visando a resolução de problemas. · Referência em clientes: A Union IT atua nos diversos segmentos, e sobretudo, especializado no setor de Finanças, desde a origem em 1999. 15 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_35',[35],'11. Parceiros 12. Clientes 13. Acordo de confidencialidade As partes aqui representadas entendem que informações (impressas, faladas ou armazenadas em meios magnéticos) oriundas desta proposta e dos contratos, documentos (inclusive este) e serviços decorrentes da sua execução, devem ser considerados confidenciais pela parte autora ou reveladora. As partes concordam e se obrigam a manter sigilosas todas as informações classificadas como confidenciais, bem como a comunicar a todos os seus funcionários, sócios, diretores, prepostos, fornecedores, subcontratados, prestadores de serviços e parceiros dos termos deste acordo de confidencialidade. Quando assinado, este documento é a formalização de que as partes autorizam expressamente a divulgação da marca e da solução negociada, somente para efeitos de marketing (referência de caso de sucesso entre outros). 16 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_source_unit('doc_ocs_122_2025',2,'page_36',[36],'14. Aceite da proposta Os valores apresentados nesta proposta serão revisados quando do término de sua validade. Para que os serviços aqui mencionados possam ser inicializados, o cliente deverá dar aceitação desta proposta, através da assinatura da mesma e ou emissão do Pedido de Compras, mencionando o respectivo número (da proposta) para, seguido do retorno deste documento a Union All Services (União de Serviços Profissionais de Tecnologia e Informação Ltda), CNPJ no. 18.390.606/0001 -46, em até 30 (trinta) dias após a emissão desta proposta. São Paulo, 01/04/2025. Estamos de acordo com a proposta oferecida: Cliente (carimbo empresa) Union Asset (carimbo empresa) RG: RG: Cargo: Cargo: Testemunhas Nome: Nome: RG: RG: 17 Union Asset | Alameda Rio Negro, 503 Cj. 811 Alphaville Centro Industrial e Empresarial - Barueri SP 06454.000 I www.unionit.com.br - (11) 5105-7080').
annex_document_status('contrato_ocs_122_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_122_2025',3,'page_37',[37],'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: AT/DESET ANEXO IIl - MATRIZ DE RISCOS Categoria do Descrigao Consequéncia Medidas |Alocagaodo Risco Mitigadoras Risco Risco Atinente| Atraso na execucdo do objeto contratual por Periodo sem Diligénciada | Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execugao servigos de execugao suporte e contratual. aplicagdo de penalidades. Fatos retardadores ou impeditivos da execugao} Periodo sem Planejamento | Contratada do Contrato préprios do risco ordinario da cobertura dos empresarial. atividade empresarial ou da execugao. servicgos de suporte. Atraso na execugao do objeto contratual por Periodo sem Cumprimento BNDES culpa do BNDES coberturados [pelo BNDES das servigos de atividades suporte. necessarias a regular execugao contratual. Fatos retardadores ou impeditivos da execu¢ao|Aumento do custo} Revisao de BNDES do Contrato que nao estejam na sua alea _ ho produto e/ou do prego. ordinaria, tais como fatos do principe, caso servicgo. fortuito ou de for¢a maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. Risco da Alteragaéo de enquadramento tributario, em Aumento ou Planejamento | Contratada Atividade azo do resultado ou de mudanga da atividade| diminuigéo do tributario. Empresarial jempresarial, bem como por erro da Contratada lucro da na avaliagao da hipdtese de incidéncia Contratada. tributaria. Variagao da taxa de cambio [Aumento do custo] Instrumentos | Contratada Ko produto e/oudg __financeiros servico. de protegao cambial (hedge). Elevagao dos custos operacionais parao |Aumento do custo} Reajuste anual | BNDES desenvolvimento da atividade empresarial em do produto e/ou do de prego. geral e para a execugao do objeto em servigo. particular, tais como aumento de prego de insumos, prestadores de servig¢o e mao de obra. Elevacao dos custos operacionais definidos na Planejamento |Contratado linha anterior, quando superior ao indice de reajuste previsto na Clausula de Equilibrio Econémico- Financeiro do Contrato. [Aumento do custo] Ko produto e/ou dq empresarial. servigo. Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATUDESET/GINF David Silva Boechat Gerente ATVDESETIGINF a').
annex_source_unit('doc_ocs_122_2025',3,'page_38',[38],'i) BNDES Classificagao: Documento Ostensivo Unidade Gestora: ATI/IDESET Riscos Responsabilizagao do BNDES por verbas |Geragao de custos Ressarcimento, | Contratada Trabalhista e {trabalhistas e previdenciarias dos profissionais | trabalhistas e/ou |pela Contratada, Previdenciario da Contratada alocados na execugao do objeto} previdenciarios | ou retengao de contratual. para o BNDES, pagamento e lalém de eventuais} compensacao honordarios com valores a advocaticios, jestadevidos, da multas e verbas quantia sucumbenciais. |despendida pelo BNDES. Risco Responsabilizagaéo do BNDES por Débito ou Ressarcimento, | Contratada Tributario fecolhimento indevido em valor menor ou maior crédito tributario |pela Contratada, e Fiscal (nado | que o necessario, ou ainda de auséncia de ou fiscal (nado ou retengdo de tributario). recolhimento, quando devido, sem que haja tributario). pagamento e culpa do BNDES. compensagao com valores a jlesta devidos, da quantia idespendida pelo BNDES. Elaborado por: Revisado por: Eduardo Carneiro da Cunha Coordenador de Servigo ATVDESET/GINF a David Silva Boochat cur ATUDESETIGINE').
document_unit_parent('c122_2025_norm_0001','c122_2025_main_00004').
contract_provenance('c122_2025_norm_0001','doc_ocs_122_2025',paragraphs([4])).
contract_provenance_page('c122_2025_norm_0001','doc_ocs_122_2025',pages([1])).
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0001','1. OBJETO','1. OBJETO: Prestação de serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de manutenção de hardware para').
clause_of('c122_2025_norm_0001','contrato_ocs_122_2025').
contract_legal_relation('c122_2025_norm_0001','duty_to_act','c122_2025_provider','perform_contracted_service','none','general').
contract_action_target('c122_2025_norm_0001','perform_contracted_service','san_switch_hardware_and_public_software_technical_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c122_2025_lm_0001','duty_to_act').
instance_of('c122_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0001','c122_2025_norm_0001').
legal_moment_bearer('c122_2025_lm_0001','c122_2025_provider').
legal_moment_action('c122_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c122_2025_lm_0001','none').
legal_moment_part_of_agreement('c122_2025_lm_0001','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0001','duty_to_act','c122_2025_provider','perform_contracted_service').
document_unit_parent('c122_2025_norm_0002','c122_2025_main_00053').
contract_provenance('c122_2025_norm_0002','doc_ocs_122_2025',paragraphs([53])).
contract_provenance_page('c122_2025_norm_0002','doc_ocs_122_2025',pages([7])).
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0002','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. Na ausência, por quaisquer motivos, atuará como gestor ou gestora substituto um dos seguintes analistas da ATI/DESET/GINF: Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
clause_of('c122_2025_norm_0002','contrato_ocs_122_2025').
contract_legal_relation('c122_2025_norm_0002','right_to_action','c122_2025_customer','audit_contract_execution','none','general').
contract_action_target('c122_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c122_2025_lm_0002','right_to_action').
instance_of('c122_2025_lm_0002','sc_entitlement').
legal_moment_source('c122_2025_lm_0002','c122_2025_norm_0002').
legal_moment_bearer('c122_2025_lm_0002','c122_2025_customer').
legal_moment_action('c122_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c122_2025_lm_0002','none').
legal_moment_part_of_agreement('c122_2025_lm_0002','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0002','right_to_action','c122_2025_customer','audit_contract_execution').
document_unit_parent('c122_2025_norm_0003','c122_2025_main_00004').
document_unit_parent('c122_2025_norm_0003','c122_2025_main_00005').
contract_provenance('c122_2025_norm_0003','doc_ocs_122_2025',paragraphs([4,5])).
contract_provenance_page('c122_2025_norm_0003','doc_ocs_122_2025',pages([1,2])).
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0003','1. OBJETO','1. OBJETO: Prestação de serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de manutenção de hardware para todos os componentes da solução e instalação/atualização de softwares disponibilizados pelo fabricante e de domínio público, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c122_2025_norm_0003','contrato_ocs_122_2025').
contract_legal_relation('c122_2025_norm_0003','duty_to_act','c122_2025_provider','provide_technical_support','none','general').
contract_action_target('c122_2025_norm_0003','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c122_2025_lm_0003','duty_to_act').
instance_of('c122_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0003','c122_2025_norm_0003').
legal_moment_bearer('c122_2025_lm_0003','c122_2025_provider').
legal_moment_action('c122_2025_lm_0003','provide_technical_support').
legal_moment_condition('c122_2025_lm_0003','none').
legal_moment_part_of_agreement('c122_2025_lm_0003','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0003','duty_to_act','c122_2025_provider','provide_technical_support').
document_unit_parent('c122_2025_norm_0004','c122_2025_et_00029').
et_provenance('c122_2025_norm_0004','et_ocs_122_2025',paragraphs([29])).
et_provenance_page('c122_2025_norm_0004','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_norm_0004','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0004','ET 4.2','O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5.').
clause_of('c122_2025_norm_0004','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0004','duty_to_act','c122_2025_provider','provide_technical_support','none','general').
et_action_target('c122_2025_norm_0004','provide_technical_support','customer_it_equipment').
instance_of('c122_2025_lm_0004','duty_to_act').
instance_of('c122_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0004','c122_2025_norm_0004').
legal_moment_bearer('c122_2025_lm_0004','c122_2025_provider').
legal_moment_action('c122_2025_lm_0004','provide_technical_support').
legal_moment_condition('c122_2025_lm_0004','none').
legal_moment_part_of_agreement('c122_2025_lm_0004','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0004','duty_to_act','c122_2025_provider','provide_technical_support').
document_unit_parent('c122_2025_norm_0005','c122_2025_et_00029').
et_provenance('c122_2025_norm_0005','et_ocs_122_2025',paragraphs([29])).
et_provenance_page('c122_2025_norm_0005','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_norm_0005','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0005','ET 4.2','O servico de suporte técnico abrangera todos os hardwares e componentes acessorios, bem como a instalagao e atualizagao de softwares descrita no item 4.6.3, e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 5.').
clause_of('c122_2025_norm_0005','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0005','duty_to_act','c122_2025_provider','perform_on_site_service','none','general').
et_action_target('c122_2025_norm_0005','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c122_2025_lm_0005','duty_to_act').
instance_of('c122_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0005','c122_2025_norm_0005').
legal_moment_bearer('c122_2025_lm_0005','c122_2025_provider').
legal_moment_action('c122_2025_lm_0005','perform_on_site_service').
legal_moment_condition('c122_2025_lm_0005','none').
legal_moment_part_of_agreement('c122_2025_lm_0005','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0005','duty_to_act','c122_2025_provider','perform_on_site_service').
document_unit_parent('c122_2025_norm_0006','c122_2025_et_00030').
et_provenance('c122_2025_norm_0006','et_ocs_122_2025',paragraphs([30])).
et_provenance_page('c122_2025_norm_0006','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_norm_0006','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0006','ET 4.2.1','4.2.1. Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
clause_of('c122_2025_norm_0006','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0006','permission_to_act','c122_2025_provider','provide_remote_support','subject_to_customer_approval','general').
et_action_target('c122_2025_norm_0006','provide_remote_support','customer_san_switches').
action_type('provide_remote_support').
action_label('provide_remote_support','provide remote support').
instance_of('c122_2025_lm_0006','permission_to_act').
instance_of('c122_2025_lm_0006','hsp_entitlement').
legal_moment_source('c122_2025_lm_0006','c122_2025_norm_0006').
legal_moment_bearer('c122_2025_lm_0006','c122_2025_provider').
legal_moment_action('c122_2025_lm_0006','provide_remote_support').
legal_moment_condition('c122_2025_lm_0006','subject_to_customer_approval').
legal_moment_part_of_agreement('c122_2025_lm_0006','contrato_ocs_122_2025').
document_unit_parent('c122_2025_norm_0007','c122_2025_et_00036').
et_provenance('c122_2025_norm_0007','et_ocs_122_2025',paragraphs([36])).
et_provenance_page('c122_2025_norm_0007','et_ocs_122_2025',pages([9])).
et_clause_scope('c122_2025_norm_0007','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0007','ET 4.6.1','4.6.1. Manutengao preventiva e corretiva dos componentes da solugao;').
clause_of('c122_2025_norm_0007','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0007','duty_to_act','c122_2025_provider','maintain_san_switch_components','none','general').
et_action_target('c122_2025_norm_0007','maintain_san_switch_components','customer_san_switches').
action_type('maintain_san_switch_components').
action_label('maintain_san_switch_components','maintain san switch components').
instance_of('c122_2025_lm_0007','duty_to_act').
instance_of('c122_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0007','c122_2025_norm_0007').
legal_moment_bearer('c122_2025_lm_0007','c122_2025_provider').
legal_moment_action('c122_2025_lm_0007','maintain_san_switch_components').
legal_moment_condition('c122_2025_lm_0007','none').
legal_moment_part_of_agreement('c122_2025_lm_0007','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0007','duty_to_act','c122_2025_provider','maintain_san_switch_components').
document_unit_parent('c122_2025_norm_0008','c122_2025_et_00037').
document_unit_parent('c122_2025_norm_0008','c122_2025_et_00039').
et_provenance('c122_2025_norm_0008','et_ocs_122_2025',paragraphs([37,39])).
et_provenance_page('c122_2025_norm_0008','et_ocs_122_2025',pages([9,10])).
et_clause_scope('c122_2025_norm_0008','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0008','ET 4.6.2','4.6.2. Atendimento, nas dependéncias do BNDES, para a resolugao de problemas de operagao, configuragaéo de funcionalidades dos componentes da solucao, reconfiguragao da solugao e otimizagao de configuragées, etc.;').
clause_of('c122_2025_norm_0008','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0008','duty_to_act','c122_2025_provider','resolve_operational_problems_and_reconfigure_san_switches','none','general').
et_action_target('c122_2025_norm_0008','resolve_operational_problems_and_reconfigure_san_switches','customer_san_switches').
action_type('resolve_operational_problems_and_reconfigure_san_switches').
action_label('resolve_operational_problems_and_reconfigure_san_switches','resolve operational problems and reconfigure san switches').
instance_of('c122_2025_lm_0008','duty_to_act').
instance_of('c122_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0008','c122_2025_norm_0008').
legal_moment_bearer('c122_2025_lm_0008','c122_2025_provider').
legal_moment_action('c122_2025_lm_0008','resolve_operational_problems_and_reconfigure_san_switches').
legal_moment_condition('c122_2025_lm_0008','none').
legal_moment_part_of_agreement('c122_2025_lm_0008','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0008','duty_to_act','c122_2025_provider','resolve_operational_problems_and_reconfigure_san_switches').
document_unit_parent('c122_2025_norm_0009','c122_2025_et_00040').
et_provenance('c122_2025_norm_0009','et_ocs_122_2025',paragraphs([40])).
et_provenance_page('c122_2025_norm_0009','et_ocs_122_2025',pages([10])).
et_clause_scope('c122_2025_norm_0009','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0009','ET 4.6.3','4.6.3. Instalagao ou atualizagao de vers6es ou releases dos componentes da solugao, incluindo seus softwares e firmwares, ja disponibilizados pelo fabricante da solugao e de dominio publico, nas instalagdes do BNDES.').
clause_of('c122_2025_norm_0009','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0009','duty_to_act','c122_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c122_2025_norm_0009','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c122_2025_lm_0009','duty_to_act').
instance_of('c122_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0009','c122_2025_norm_0009').
legal_moment_bearer('c122_2025_lm_0009','c122_2025_provider').
legal_moment_action('c122_2025_lm_0009','provide_software_updates_and_support').
legal_moment_condition('c122_2025_lm_0009','none').
legal_moment_part_of_agreement('c122_2025_lm_0009','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0009','duty_to_act','c122_2025_provider','provide_software_updates_and_support').
document_unit_parent('c122_2025_norm_0010','c122_2025_et_00138').
et_provenance('c122_2025_norm_0010','et_ocs_122_2025',paragraphs([138])).
et_provenance_page('c122_2025_norm_0010','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_norm_0010','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0010','ET 12.8','Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no subitem anterior;').
clause_of('c122_2025_norm_0010','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0010','duty_to_act','c122_2025_provider','maintain_confidentiality_under_provider_control','none','general').
et_action_target('c122_2025_norm_0010','maintain_confidentiality_under_provider_control','customer_information').
action_type('maintain_confidentiality_under_provider_control').
action_label('maintain_confidentiality_under_provider_control','maintain confidentiality under provider control').
instance_of('c122_2025_lm_0010','duty_to_act').
instance_of('c122_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0010','c122_2025_norm_0010').
legal_moment_bearer('c122_2025_lm_0010','c122_2025_provider').
legal_moment_action('c122_2025_lm_0010','maintain_confidentiality_under_provider_control').
legal_moment_condition('c122_2025_lm_0010','none').
legal_moment_part_of_agreement('c122_2025_lm_0010','contrato_ocs_122_2025').
legal_relation_instance('c122_2025_norm_0010','duty_to_act','c122_2025_provider','maintain_confidentiality_under_provider_control').
document_unit_parent('c122_2025_norm_0011','c122_2025_et_00140').
et_provenance('c122_2025_norm_0011','et_ocs_122_2025',paragraphs([140])).
et_provenance_page('c122_2025_norm_0011','et_ocs_122_2025',pages([18])).
et_clause_scope('c122_2025_norm_0011','general').
contract_clause('contrato_ocs_122_2025','c122_2025_norm_0011','ET 12.10','12.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer').
clause_of('c122_2025_norm_0011','contrato_ocs_122_2025').
et_legal_relation('c122_2025_norm_0011','duty_to_act','c122_2025_provider','return_customer_documents','at_contract_end_or_customer_request','general').
et_action_target('c122_2025_norm_0011','return_customer_documents','customer_documents').
action_type('return_customer_documents').
action_label('return_customer_documents','return customer documents').
instance_of('c122_2025_lm_0011','duty_to_act').
instance_of('c122_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c122_2025_lm_0011','c122_2025_norm_0011').
legal_moment_bearer('c122_2025_lm_0011','c122_2025_provider').
legal_moment_action('c122_2025_lm_0011','return_customer_documents').
legal_moment_condition('c122_2025_lm_0011','at_contract_end_or_customer_request').
legal_moment_part_of_agreement('c122_2025_lm_0011','contrato_ocs_122_2025').
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_122_2025_001','doc_ocs_122_2025',37,101).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_122_2025_002','doc_ocs_122_2025',37,102).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_122_2025_003','doc_ocs_122_2025',37,103).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_122_2025_004','doc_ocs_122_2025',37,104).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_122_2025_005','doc_ocs_122_2025',37,105).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_006','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_122_2025_006','doc_ocs_122_2025',37,106).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_007','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_122_2025_007','doc_ocs_122_2025',37,107).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_008','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico-Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_122_2025_008','doc_ocs_122_2025',37,108).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_122_2025_009','doc_ocs_122_2025',38,101).
contract_risk_allocation('contrato_ocs_122_2025','risk_122_2025_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_122_2025_010','doc_ocs_122_2025',38,102).
