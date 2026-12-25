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

% === ABox: OCS 163/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_163_2025','Contrato_OCS_163_2025.pdf','5c0c3ef891d24d2c78346e2f6e5db1c09dc16d61999181a7fb6948dcbc5ce4d0',26).
fkm_document_for_contract('doc_ocs_163_2025','contrato_ocs_163_2025').
source_page('doc_ocs_163_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET CONTRATO OCS Nº 163/2025 CONTRATO SAP Nº 4400006432 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E 4BEARS INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e 4BEARS INFORMÁTICA LTDA, com sede em SBS Quadra 2, S/N, Bloco E, Salas 301 e 302, Asa Sul, Brasília - DF, CEP 70.070-120 inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.012.019/0001-34, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 068/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 09/05/2025, por intermédio da IP ATI/DESET nº 011/2025, de 06/05/2025, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1. OBJETO: Prestação de serviço de migração de dois equipamentos do tipo Mainframe modelo z14-ZR1 para dois equipamentos do tipo Mainframe modelo z16- A02, sendo um principal e outro em modo Capacity Backup (CBU), nas condições discriminadas no Termo de Referência e na Proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 74.000,00 (setenta e quatro mil reais). Neste valor, estão incluídas 1').
source_page('doc_ocs_163_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura, sem possibilidade de prorrogação. 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: I. advertência; II. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato ; e 2').
source_page('doc_ocs_163_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: 3').
source_page('doc_ocs_163_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; 4').
source_page('doc_ocs_163_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo 5').
source_page('doc_ocs_163_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo; XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; 8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 9. GESTÃO: Fica designado Gestor o Sr. Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço na ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, fica designado como substituto do Gestor o Sr. Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO. 10. FORO: Cidade do Rio de Janeiro. 11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente ANEXOS I, II e III a este instrumento. 11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 6').
source_page('doc_ocs_163_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES 4BEARS INFORMÁTICA LTDA TESTEMUNHAS: _________________________________ ________________________________ 7').
source_page('doc_ocs_163_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO I – ESPECIFICAÇÕES TÉCNICAS DO SERVIÇO DE MIGRAÇÃO (TERMO DE REFERÊNCIA) 1. OBJETO 1.1. Contratação de serviço de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU) 2. DESCRIÇÃO DO AMBIENTE 2.1. O BNDES utiliza dois Mainframes, um no datacenter principal e outro para contingência no datacenter alternativo. 2.2. O Mainframe principal, em operação, é do modelo IBM z14-ZR1-3907 e possui a seguinte configuração: • 1 computador IBM z14 ZR1-N03; • 3 processadores de Uso Geral (CP); • 145 MSUs; • 64 GB de memória; e • 5 partições (LPARes) em operação. 2.3. Os seguintes periféricos estão conectados ao Mainframe principal: • 1 storage Hitachi VSP5200; • 1 fitoteca virtual (VTS) IBM TS7770. 2.4. Os seguintes softwares são utilizados: Software Versão IBM z/OS e componentes 2.5 Enterprise Cobol 6.3 DITTO 1.3 IWS 10.1 ATI/DESET 8 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET Software Versão Software AG Complete 6.8.1 Natural 9.1.2 Adabas 8.5.4 EntireX 9.0.1 Predict 8.2.3 Informatica Power Exchange for Adabas 9.1.0 2.5. As seguintes partições (LPARes) estão em uso: • TESTE1 – Partição de teste 1 • TESTE2 – Partição de teste 2 (Laboratório) • DESENV – Partição de desenvolvimento • HOMOLOG – Partição de homologação • PRODUCAO – Partição de produção 2.6. O Mainframe de contingência é o modelo z14-ZR1-3907-A01, sendo que opera no modo CBU (Capacity Backup). Ele fica localizado em datacenter alternativo, e está conectado aos mesmos tipos de periféricos listados no item 2.3. 2.6.1. As LPARes do Mainframe de contingência são réplicas das do Mainframe principal, feitas através de cópia assíncrona entre os storages do datacenter principal e do datacenter alternativo. 2.7. Os novos Mainframes serão do modelo IBM z16-A02-3932, ambos com capacidade de 142 MSU, sendo que o de contingência será no modo Capacity Backup (CBU), adquiridos para substituir os atuais, cada um com a seguinte configuração: • 3 processadores de Uso Geral (CP); • 128 GB de memória. 3. DESCRIÇÃO DO OBJETO E MODO DE EXECUÇÃO 3.1. O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16). 3.1.1. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. ATI/DESET 9 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 3.1.2. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO. 3.1.3. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção. 3.2. Deverá contemplar, pelo menos, as seguintes atividades: 3.2.1. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes. 3.2.2. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF). 3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16). 3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração. 3.2.5. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16). 3.2.6. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14). 3.3. O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente a todos os periféricos relacionados no item 2.3. 3.3.1. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado. 3.4. Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16). 4. VIGÊNCIA, PRAZO DE EXECUÇÃO E RECEBIMENTO DO OBJETO 4.1. A vigência do contrato será de até seis meses, contados a partir da sua assinatura. 4.2. O serviço deve ser iniciado em até 10 dias corridos após a convocação do BNDES. ATI/DESET 10 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 4.3. Após iniciado, o serviço deverá ser executado em até 30 dias corridos, exceto solicitação em contrário do BNDES. 4.4. Após a migração das cinco partições, ativação bem-sucedida dos novos Mainframes e validação das funcionalidades por parte do BNDES, este emitirá o Termo de Recebimento Definitivo do serviço de migração. 5. LOCAL DA PRESTAÇÃO DE SERVIÇO 5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917. 5.2. A prestação de serviço para o Mainframe de contingência deve ser realizada no datacenter alternativo do BNDES, que atualmente é na Tivit – Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111. 6. PERFIL MÍNIMO DOS PROFISSIONAIS DA CONTRATADA 6.1. A Contratada deverá apresentar, em até 10 dias corridos, a partir da assinatura do contrato, a comprovação da experiência dos profissionais que realizarão as atividades descritas na seção 3, através de apresentação de seus currículos, acompanhados de documentos idôneos comprobatórios do perfil mínimo exigido. 6.1.1. Pelo menos um dos profissionais deve possuir experiência mínima de três anos de suporte ou administração de sistema operacional z/OS. 6.2. O BNDES poderá solicitar, de forma fundamentada e por escrito, ao preposto, a substituição de profissionais da Contratada que não estejam executando os serviços de forma satisfatória, que estejam obstruindo a realização do Contrato, que apresentem conduta inadequada, ou que estejam atentando contra o patrimônio institucional ou material do BNDES. 7. EXIGÊNCIAS PARA A QUALIFICAÇÃO TÉCNICA 7.1. Para comprovação da qualificação técnica, deverá ser apresentado Atestado de Capacidade Técnica, expedido por pessoa jurídica de direito público ou privado, ou outro documento idôneo, que comprove que a referida executou, no Brasil, serviço de suporte ou administração de ambiente de Plataforma Alta (mainframe IBM), modelo ou superior. ATI/DESET 11 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 7.2. A equipe que realizará as atividades deverá possuir ao menos um profissional com experiência mínima de 5 (cinco) anos de suporte ou administração de sistema operacional z/OS. 7.3. Poderá ser realizada diligência perante a pessoa jurídica indicada no atestado, visando obter informações sobre o serviço prestado. 8. CONDIÇÕES DE PAGAMENTO 8.1. O pagamento referente ao serviço de migração será realizado após a emissão do Termo de Recebimento Definitivo. 8.2. O BNDES efetuará o pagamento do objeto do contrato em até 10 (dez) dias úteis, a contar da data de apresentação da nota fiscal. 8.3. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 8.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 8.5. Havendo erro na Nota Fiscal/Fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à Contratada e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES. 9. AJUSTES DE PAGAMENTOS 9.1. Na hipótese de a Contratada atrasar a execução do serviço de migração, ficará sujeita à aplicação de desconto de 2% sobre o valor total do serviço para cada dia corrido de atraso. ATI/DESET 12 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 9.2. Os descontos efetuados no pagamento do serviço serão limitados em 30% de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, além da aplicação de desconto de 30%, a Contratada poderá incorrer nas penalidades previstas no CONTRATO. 10. PENALIDADES 10.1. Em caso de descumprimento parcial ou total do Contrato, a Contratada ficará sujeita às seguintes penalidades, garantida a prévia defesa, sem prejuízo da aplicação do disposto no artigo 83 da Lei nº 13.303/2016: 10.1.1. Advertência; 10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. 11. REAJUSTE 11.1. O contrato a ser firmado, por ter vigência inferior a um ano, não terá reajuste, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 12. DOCUMENTAÇÃO PARA ACEITAÇÃO DAS PROPOSTAS DE PREÇO 12.1. No preço cotado devem estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 12.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com o preço expresso em Reais (R$). ATI/DESET 13 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 13.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no contrato e neste Anexo, por: 13.1.1. No início da prestação dos serviços, a Contratada deverá designar um profissional que atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. 13.1.2. Antes de iniciar a prestação de serviço, o representante da Contratada e os profissionais responsáveis pela execução do serviço devem assinar termo de confidencialidade, conforme anexo. ATI/DESET 14 Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO II – PROPOSTA 15').
source_page('doc_ocs_163_2025',16,'PROPOSTA COMERCIAL ~ BNDES Confidencialidade O presente documento é de natureza proprietária e confidencial. Todos os dados aqui apresentados são fornecidos ao receptor, que concorda em manter todas as informações em sigilo e para uso exclusivo dos funcionários da empresa receptora. O receptor do presente documento concorda em informar aos atuais e futuros funcionários da empresa, que tomem posse ou venham a ter a proposta em mãos, da natureza confidencial deste caderno. O receptor concorda ainda em instruir todos os funcionários sobre a não divulgação de quaisquer informações relativas ao presente documento, exceção feita aos assuntos de conhecimento geral e disponíveis ao uso público. O receptor do documento concorda também que não fará cópias nem permitirá que outros façam cópias de qualquer porção do conteúdo contido neste documento, exceto para uso interno na empresa do próprio receptor.').
source_page('doc_ocs_163_2025',17,'Brasília, 15 de abril de 2025. AO BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL- BNDES A/C - Sr. Felipe Peixoto Cerqueira - ATI/DEGAT/GCON Ref.: E-mail do dia 08/04/2025, do Sr. Felipe Peixoto Cerqueira, Revalidação da Proposta. Prezado Senhor, Inicialmente queremos agradecer a oportunidade de apresentar a presente proposta comercial para Prestação de serviços de migração de dois Mainframes do modelo z14- ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU). As condições apresentadas nessa Proposta fazem parte do Escopo enviado no anexo do e-mail chamado "z16 MIG - Anexo 1 - Especificações Técnicas do Servico Migracao Mainframe" e em conversas tidas com o Senhor Sergio Oddone. Desde já nos colocamos à inteira disposição de todos para qualquer esclarecimento adicional que se faça necessário. Cordialmente, Docume nto assinado digitalm ente ~::-; ..:::''JI ELDER ROCHA PEREIRA VICENTE - Data: 16/ 04/2025 14:42:02-0300 Verifiq ue em https://val idar. iti .gov.br 4BEARS Informática Ltda Elder Rocha Pereira Vicente REPRESENTANTE LEGAL CPF: RG: www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 Edifício Prime Business Convenience, e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',18,'Dados da empresa: RAZÃO SOCIAL: 4BEARS INFORMÁTICA LTDA CNPJ: 06.012.019/0001-34 Site: www.4bears.com.br E-mail: sales@4bears.com.br ENDEREÇO: SBS Quadra 02 Bloco E Lote 15 Salas 301 e 302 - Ed. Prime Business - Asa Sul. CEP 70.070-120, Cidade: Brasília, Estado: DF. Banco: Banco Bradesco (237) Agência: 1382 Conta Corrente: 219.219-5 REPRESENTANTE LEGAL: Elder Rocha Pereira Vicente CARGO: CTO - Chief Technology Officer CPF: RG: Contato: 11 / 011 www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',19,'PROPOSTA COMERCIAL NOME DA EMPRESA: 4Bears Informática Ltda CNPJ: 06.012.019/0001-34 ENDEREÇO: SBS Quadra 02 Bloco E Lote 15 Salas: 301 e 302 - Ed. Prim Business -Asa Sul - Brasília - DF - CEP: 70.070-120. NOME DO CONTATO: Alexey Hora TELEFONE 11- / 11 E-MAIL: @4bears.com.br / sales@4bears.com.br www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',20,'1) O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16): a. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. b. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO. c. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção. 2) Deverá contemplar, pelo menos, as seguintes atividades: a. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes. b. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF). c. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16). d. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração. e. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16). f. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14 ). 3) O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente aos periféricos (1 storage Hitachi VSP5200 e 1 fitoteca virtual (VTS) IBM TS7770) a. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado. 4) Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16). www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',21,'PREÇOS Valor Total Serviço de migração do Mainframe de contingência R$ 37 .000,00 Serviço de migração do Mainframe principal R$ 37 .000,00 Valor Global R$ 74.000,00 Valor global: R$ 74.000,00 (setenta e quatro mil reais) com as seguintes condições: 1) Será feito por apenas 1 (um) profissional da 4BEARS, com experiência comprovada mínima de três anos de suporte ou administração de sistema operacional z/OS. 2) Os serviços serão executados de forma REMOTA. Validade da Proposta : 90 (noventa) dias a partir desta data. A empresa, por intermédio de seu representante legal, para todos os efeitos legais e administrativos, sob as penas da lei, DECLARA: 1) Todos os insumos estão incluídos no preço. 11) Que se responsabiliza pelas transações efetuadas em seu nome, assumindo como firmes e verdadeiras suas propostas e lances, inclusive os atos praticados diretamente ou por seu representante, não cabendo ao BNDES responsabilidade por eventuais danos decorrentes de uso indevido da senha, ainda que por terceiros. www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',22,'Encerramento da Proposta de Preços: AO BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES Ref.: E-mail do dia 06/02/2025, do Sr. Sergio Oddone, Orçamento para atividade de migração dos mainframes do BNDES e E-mail do dia 08/04/2025, do Sr. Felipe Peixoto Cerqueira, Revalidação da Proposta. Prezado Senhor, Mais uma vez, agradecemos a oportunidade de apresentarmos a presente proposta de preços para Prestação de serviços de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU). Pelo presente encerramos a apresentação da nossa proposta de preços para execução do objeto descrito acima. No aguardo do vosso pronunciamento, colocamo-nos a disposição para quaisquer esclarecimentos que se façam necessários. Brasília/DF, 15 de abril de 2025 4BEARS Informática Ltda Elder Rocha Pereira Vicente REPRESENTANTE LEGAL CPF: RG: www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
source_page('doc_ocs_163_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. Exigência de comprovação de qualificação técnica. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET 23 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. ATI/DESET 24 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 25 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_163_2025',26,'Lista de Assinaturas Sistema SMD / Trâmite: 172271').
instance_of('contrato_ocs_163_2025','legal_service_agreement').
instance_of('c163_2025_provider','agent').
instance_of('c163_2025_customer','agent').
contract('contrato_ocs_163_2025').
plays_role('c163_2025_provider','hired_service_provider_role','contrato_ocs_163_2025').
plays_role('c163_2025_customer','service_customer_role','contrato_ocs_163_2025').
contract_metadata('contrato_ocs_163_2025','numero_ocs','163/2025').
contract_metadata_source('contrato_ocs_163_2025','numero_ocs','doc_ocs_163_2025',1).
contract_metadata('contrato_ocs_163_2025','numero_sap','4400006432').
contract_metadata_source('contrato_ocs_163_2025','numero_sap','doc_ocs_163_2025',1).
contract_metadata('contrato_ocs_163_2025','contratado','4BEARS INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_163_2025','contratado','doc_ocs_163_2025',1).
contract_metadata('contrato_ocs_163_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_163_2025','contratante','doc_ocs_163_2025',1).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00001','Preambulo','CONTRATO SAP Nº 4400006432').
clause_of('c163_2025_main_00001','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',1,'Preambulo','CONTRATO SAP Nº 4400006432').
contract_source_location('doc_ocs_163_2025',1,pages([1])).
contract_provenance('c163_2025_main_00001','doc_ocs_163_2025',paragraphs([1])).
contract_provenance_page('c163_2025_main_00001','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E 4BEARS INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c163_2025_main_00002','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E 4BEARS INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_163_2025',2,pages([1])).
contract_provenance('c163_2025_main_00002','doc_ocs_163_2025',paragraphs([2])).
contract_provenance_page('c163_2025_main_00002','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e 4BEARS INFORMÁTICA LTDA, com sede em SBS Quadra 2, S/N, Bloco E, Salas 301 e 302, Asa Sul, Brasília - DF, CEP 70.070-120 inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.012.019/0001-34, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 068/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 09/05/2025, por intermédio da IP ATI/DESET nº 011/2025, de 06/05/2025, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c163_2025_main_00003','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e 4BEARS INFORMÁTICA LTDA, com sede em SBS Quadra 2, S/N, Bloco E, Salas 301 e 302, Asa Sul, Brasília - DF, CEP 70.070-120 inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.012.019/0001-34, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 068/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 09/05/2025, por intermédio da IP ATI/DESET nº 011/2025, de 06/05/2025, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_163_2025',3,pages([1])).
contract_provenance('c163_2025_main_00003','doc_ocs_163_2025',paragraphs([3])).
contract_provenance_page('c163_2025_main_00003','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00004','1. OBJETO','1. OBJETO: Prestação de serviço de migração de dois equipamentos do tipo Mainframe modelo z14-ZR1 para dois equipamentos do tipo Mainframe modelo z16- A02, sendo um principal e outro em modo Capacity Backup (CBU), nas condições discriminadas no Termo de Referência e na Proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c163_2025_main_00004','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',4,'1. OBJETO','1. OBJETO: Prestação de serviço de migração de dois equipamentos do tipo Mainframe modelo z14-ZR1 para dois equipamentos do tipo Mainframe modelo z16- A02, sendo um principal e outro em modo Capacity Backup (CBU), nas condições discriminadas no Termo de Referência e na Proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_163_2025',4,pages([1])).
contract_provenance('c163_2025_main_00004','doc_ocs_163_2025',paragraphs([4])).
contract_provenance_page('c163_2025_main_00004','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00005','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 74.000,00 (setenta e quatro mil reais). Neste valor, estão incluídas').
clause_of('c163_2025_main_00005','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',5,'2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 74.000,00 (setenta e quatro mil reais). Neste valor, estão incluídas').
contract_source_location('doc_ocs_163_2025',5,pages([1])).
contract_provenance('c163_2025_main_00005','doc_ocs_163_2025',paragraphs([5])).
contract_provenance_page('c163_2025_main_00005','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00006','2. PREÇO','todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
clause_of('c163_2025_main_00006','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',6,'2. PREÇO','todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
contract_source_location('doc_ocs_163_2025',6,pages([2])).
contract_provenance('c163_2025_main_00006','doc_ocs_163_2025',paragraphs([6])).
contract_provenance_page('c163_2025_main_00006','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00007','3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura, sem possibilidade de prorrogação.').
clause_of('c163_2025_main_00007','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',7,'3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 6 (seis) meses, a contar da data de sua assinatura, sem possibilidade de prorrogação.').
contract_source_location('doc_ocs_163_2025',7,pages([2])).
contract_provenance('c163_2025_main_00007','doc_ocs_163_2025',paragraphs([7])).
contract_provenance_page('c163_2025_main_00007','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00008','4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c163_2025_main_00008','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',8,'4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_163_2025',8,pages([2])).
contract_provenance('c163_2025_main_00008','doc_ocs_163_2025',paragraphs([8])).
contract_provenance_page('c163_2025_main_00008','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00009','4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
clause_of('c163_2025_main_00009','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',9,'4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
contract_source_location('doc_ocs_163_2025',9,pages([2])).
contract_provenance('c163_2025_main_00009','doc_ocs_163_2025',paragraphs([9])).
contract_provenance_page('c163_2025_main_00009','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00010','4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c163_2025_main_00010','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',10,'4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_163_2025',10,pages([2])).
contract_provenance('c163_2025_main_00010','doc_ocs_163_2025',paragraphs([10])).
contract_provenance_page('c163_2025_main_00010','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00011','5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
clause_of('c163_2025_main_00011','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',11,'5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
contract_source_location('doc_ocs_163_2025',11,pages([2])).
contract_provenance('c163_2025_main_00011','doc_ocs_163_2025',paragraphs([11])).
contract_provenance_page('c163_2025_main_00011','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00012','5. PENALIDADES','I. advertência;').
clause_of('c163_2025_main_00012','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',12,'5. PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_163_2025',12,pages([2])).
contract_provenance('c163_2025_main_00012','doc_ocs_163_2025',paragraphs([12])).
contract_provenance_page('c163_2025_main_00012','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00013','5. PENALIDADES','II. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato ; e').
clause_of('c163_2025_main_00013','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',13,'5. PENALIDADES','II. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato ; e').
contract_source_location('doc_ocs_163_2025',13,pages([2])).
contract_provenance('c163_2025_main_00013','doc_ocs_163_2025',paragraphs([13])).
contract_provenance_page('c163_2025_main_00013','doc_ocs_163_2025',pages([2])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00014','5. PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c163_2025_main_00014','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',14,'5. PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_163_2025',14,pages([3])).
contract_provenance('c163_2025_main_00014','doc_ocs_163_2025',paragraphs([14])).
contract_provenance_page('c163_2025_main_00014','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00015','5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c163_2025_main_00015','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',15,'5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_163_2025',15,pages([3])).
contract_provenance('c163_2025_main_00015','doc_ocs_163_2025',paragraphs([15])).
contract_provenance_page('c163_2025_main_00015','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00016','5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c163_2025_main_00016','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',16,'5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_163_2025',16,pages([3])).
contract_provenance('c163_2025_main_00016','doc_ocs_163_2025',paragraphs([16])).
contract_provenance_page('c163_2025_main_00016','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00017','5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
clause_of('c163_2025_main_00017','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',17,'5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
contract_source_location('doc_ocs_163_2025',17,pages([3])).
contract_provenance('c163_2025_main_00017','doc_ocs_163_2025',paragraphs([17])).
contract_provenance_page('c163_2025_main_00017','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00018','5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c163_2025_main_00018','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',18,'5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_163_2025',18,pages([3])).
contract_provenance('c163_2025_main_00018','doc_ocs_163_2025',paragraphs([18])).
contract_provenance_page('c163_2025_main_00018','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00019','5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c163_2025_main_00019','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',19,'5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_163_2025',19,pages([3])).
contract_provenance('c163_2025_main_00019','doc_ocs_163_2025',paragraphs([19])).
contract_provenance_page('c163_2025_main_00019','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00020','5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c163_2025_main_00020','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',20,'5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_163_2025',20,pages([3])).
contract_provenance('c163_2025_main_00020','doc_ocs_163_2025',paragraphs([20])).
contract_provenance_page('c163_2025_main_00020','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00021','5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c163_2025_main_00021','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',21,'5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_163_2025',21,pages([3])).
contract_provenance('c163_2025_main_00021','doc_ocs_163_2025',paragraphs([21])).
contract_provenance_page('c163_2025_main_00021','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00022','5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c163_2025_main_00022','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',22,'5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_163_2025',22,pages([3])).
contract_provenance('c163_2025_main_00022','doc_ocs_163_2025',paragraphs([22])).
contract_provenance_page('c163_2025_main_00022','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00023','5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c163_2025_main_00023','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',23,'5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_163_2025',23,pages([3])).
contract_provenance('c163_2025_main_00023','doc_ocs_163_2025',paragraphs([23])).
contract_provenance_page('c163_2025_main_00023','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00024','5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c163_2025_main_00024','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',24,'5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_163_2025',24,pages([3])).
contract_provenance('c163_2025_main_00024','doc_ocs_163_2025',paragraphs([24])).
contract_provenance_page('c163_2025_main_00024','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00025','5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c163_2025_main_00025','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',25,'5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_163_2025',25,pages([3])).
contract_provenance('c163_2025_main_00025','doc_ocs_163_2025',paragraphs([25])).
contract_provenance_page('c163_2025_main_00025','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00026','6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c163_2025_main_00026','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',26,'6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_163_2025',26,pages([3])).
contract_provenance('c163_2025_main_00026','doc_ocs_163_2025',paragraphs([26])).
contract_provenance_page('c163_2025_main_00026','doc_ocs_163_2025',pages([3])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00027','6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c163_2025_main_00027','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',27,'6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_163_2025',27,pages([4])).
contract_provenance('c163_2025_main_00027','doc_ocs_163_2025',paragraphs([27])).
contract_provenance_page('c163_2025_main_00027','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00028','6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c163_2025_main_00028','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',28,'6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_163_2025',28,pages([4])).
contract_provenance('c163_2025_main_00028','doc_ocs_163_2025',paragraphs([28])).
contract_provenance_page('c163_2025_main_00028','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00029','6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c163_2025_main_00029','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',29,'6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_163_2025',29,pages([4])).
contract_provenance('c163_2025_main_00029','doc_ocs_163_2025',paragraphs([29])).
contract_provenance_page('c163_2025_main_00029','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00030','6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c163_2025_main_00030','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',30,'6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_163_2025',30,pages([4])).
contract_provenance('c163_2025_main_00030','doc_ocs_163_2025',paragraphs([30])).
contract_provenance_page('c163_2025_main_00030','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00031','6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c163_2025_main_00031','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',31,'6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_163_2025',31,pages([4])).
contract_provenance('c163_2025_main_00031','doc_ocs_163_2025',paragraphs([31])).
contract_provenance_page('c163_2025_main_00031','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00032','6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c163_2025_main_00032','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',32,'6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_163_2025',32,pages([4])).
contract_provenance('c163_2025_main_00032','doc_ocs_163_2025',paragraphs([32])).
contract_provenance_page('c163_2025_main_00032','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00033','6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c163_2025_main_00033','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',33,'6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_163_2025',33,pages([4])).
contract_provenance('c163_2025_main_00033','doc_ocs_163_2025',paragraphs([33])).
contract_provenance_page('c163_2025_main_00033','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00034','6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c163_2025_main_00034','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',34,'6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_163_2025',34,pages([4])).
contract_provenance('c163_2025_main_00034','doc_ocs_163_2025',paragraphs([34])).
contract_provenance_page('c163_2025_main_00034','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00035','6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c163_2025_main_00035','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',35,'6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_163_2025',35,pages([4])).
contract_provenance('c163_2025_main_00035','doc_ocs_163_2025',paragraphs([35])).
contract_provenance_page('c163_2025_main_00035','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00036','6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c163_2025_main_00036','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',36,'6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_163_2025',36,pages([4])).
contract_provenance('c163_2025_main_00036','doc_ocs_163_2025',paragraphs([36])).
contract_provenance_page('c163_2025_main_00036','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00037','6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
clause_of('c163_2025_main_00037','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',37,'6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
contract_source_location('doc_ocs_163_2025',37,pages([4])).
contract_provenance('c163_2025_main_00037','doc_ocs_163_2025',paragraphs([37])).
contract_provenance_page('c163_2025_main_00037','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00038','6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c163_2025_main_00038','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',38,'6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_163_2025',38,pages([4])).
contract_provenance('c163_2025_main_00038','doc_ocs_163_2025',paragraphs([38])).
contract_provenance_page('c163_2025_main_00038','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00039','6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c163_2025_main_00039','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',39,'6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_163_2025',39,pages([4])).
contract_provenance('c163_2025_main_00039','doc_ocs_163_2025',paragraphs([39])).
contract_provenance_page('c163_2025_main_00039','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00040','7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c163_2025_main_00040','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',40,'7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_163_2025',40,pages([4])).
contract_provenance('c163_2025_main_00040','doc_ocs_163_2025',paragraphs([40])).
contract_provenance_page('c163_2025_main_00040','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00041','7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c163_2025_main_00041','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',41,'7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_163_2025',41,pages([4])).
contract_provenance('c163_2025_main_00041','doc_ocs_163_2025',paragraphs([41])).
contract_provenance_page('c163_2025_main_00041','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00042','7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c163_2025_main_00042','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',42,'7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_163_2025',42,pages([4])).
contract_provenance('c163_2025_main_00042','doc_ocs_163_2025',paragraphs([42])).
contract_provenance_page('c163_2025_main_00042','doc_ocs_163_2025',pages([4])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00043','7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c163_2025_main_00043','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',43,'7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_163_2025',43,pages([5])).
contract_provenance('c163_2025_main_00043','doc_ocs_163_2025',paragraphs([43])).
contract_provenance_page('c163_2025_main_00043','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00044','7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c163_2025_main_00044','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',44,'7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_source_location('doc_ocs_163_2025',44,pages([5])).
contract_provenance('c163_2025_main_00044','doc_ocs_163_2025',paragraphs([44])).
contract_provenance_page('c163_2025_main_00044','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00045','7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c163_2025_main_00045','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',45,'7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_163_2025',45,pages([5])).
contract_provenance('c163_2025_main_00045','doc_ocs_163_2025',paragraphs([45])).
contract_provenance_page('c163_2025_main_00045','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00046','7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c163_2025_main_00046','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',46,'7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_163_2025',46,pages([5])).
contract_provenance('c163_2025_main_00046','doc_ocs_163_2025',paragraphs([46])).
contract_provenance_page('c163_2025_main_00046','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00047','7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c163_2025_main_00047','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',47,'7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_source_location('doc_ocs_163_2025',47,pages([5])).
contract_provenance('c163_2025_main_00047','doc_ocs_163_2025',paragraphs([47])).
contract_provenance_page('c163_2025_main_00047','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00048','7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
clause_of('c163_2025_main_00048','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',48,'7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
contract_source_location('doc_ocs_163_2025',48,pages([5])).
contract_provenance('c163_2025_main_00048','doc_ocs_163_2025',paragraphs([48])).
contract_provenance_page('c163_2025_main_00048','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00049','7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c163_2025_main_00049','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',49,'7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_163_2025',49,pages([5])).
contract_provenance('c163_2025_main_00049','doc_ocs_163_2025',paragraphs([49])).
contract_provenance_page('c163_2025_main_00049','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00050','7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c163_2025_main_00050','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',50,'7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_163_2025',50,pages([5])).
contract_provenance('c163_2025_main_00050','doc_ocs_163_2025',paragraphs([50])).
contract_provenance_page('c163_2025_main_00050','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00051','7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
clause_of('c163_2025_main_00051','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',51,'7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
contract_source_location('doc_ocs_163_2025',51,pages([5])).
contract_provenance('c163_2025_main_00051','doc_ocs_163_2025',paragraphs([51])).
contract_provenance_page('c163_2025_main_00051','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00052','7. OBRIGAÇÕES DA CONTRATADA','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
clause_of('c163_2025_main_00052','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',52,'7. OBRIGAÇÕES DA CONTRATADA','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
contract_source_location('doc_ocs_163_2025',52,pages([5])).
contract_provenance('c163_2025_main_00052','doc_ocs_163_2025',paragraphs([52])).
contract_provenance_page('c163_2025_main_00052','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00053','7. OBRIGAÇÕES DA CONTRATADA','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo;').
clause_of('c163_2025_main_00053','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',53,'7. OBRIGAÇÕES DA CONTRATADA','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo;').
contract_source_location('doc_ocs_163_2025',53,pages([6])).
contract_provenance('c163_2025_main_00053','doc_ocs_163_2025',paragraphs([53])).
contract_provenance_page('c163_2025_main_00053','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00054','7. OBRIGAÇÕES DA CONTRATADA','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c163_2025_main_00054','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',54,'7. OBRIGAÇÕES DA CONTRATADA','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_163_2025',54,pages([6])).
contract_provenance('c163_2025_main_00054','doc_ocs_163_2025',paragraphs([54])).
contract_provenance_page('c163_2025_main_00054','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00055','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c163_2025_main_00055','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',55,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_163_2025',55,pages([6])).
contract_provenance('c163_2025_main_00055','doc_ocs_163_2025',paragraphs([55])).
contract_provenance_page('c163_2025_main_00055','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00056','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço na ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, fica designado como substituto do Gestor o Sr. Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO.').
clause_of('c163_2025_main_00056','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',56,'9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço na ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, fica designado como substituto do Gestor o Sr. Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO.').
contract_source_location('doc_ocs_163_2025',56,pages([6])).
contract_provenance('c163_2025_main_00056','doc_ocs_163_2025',paragraphs([56])).
contract_provenance_page('c163_2025_main_00056','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00057','10. FORO','10. FORO: Cidade do Rio de Janeiro.').
clause_of('c163_2025_main_00057','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',57,'10. FORO','10. FORO: Cidade do Rio de Janeiro.').
contract_source_location('doc_ocs_163_2025',57,pages([6])).
contract_provenance('c163_2025_main_00057','doc_ocs_163_2025',paragraphs([57])).
contract_provenance_page('c163_2025_main_00057','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00058','11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente ANEXOS I, II e III a este instrumento.').
clause_of('c163_2025_main_00058','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',58,'11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente ANEXOS I, II e III a este instrumento.').
contract_source_location('doc_ocs_163_2025',58,pages([6])).
contract_provenance('c163_2025_main_00058','doc_ocs_163_2025',paragraphs([58])).
contract_provenance_page('c163_2025_main_00058','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00059','11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
clause_of('c163_2025_main_00059','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',59,'11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
contract_source_location('doc_ocs_163_2025',59,pages([6])).
contract_provenance('c163_2025_main_00059','doc_ocs_163_2025',paragraphs([59])).
contract_provenance_page('c163_2025_main_00059','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00060','11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c163_2025_main_00060','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',60,'11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_163_2025',60,pages([7])).
contract_provenance('c163_2025_main_00060','doc_ocs_163_2025',paragraphs([60])).
contract_provenance_page('c163_2025_main_00060','doc_ocs_163_2025',pages([7])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00061','11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c163_2025_main_00061','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',61,'11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_163_2025',61,pages([7])).
contract_provenance('c163_2025_main_00061','doc_ocs_163_2025',paragraphs([61])).
contract_provenance_page('c163_2025_main_00061','doc_ocs_163_2025',pages([7])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00062','11. DISPOSIÇÕES FINAIS','4BEARS INFORMÁTICA LTDA').
clause_of('c163_2025_main_00062','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',62,'11. DISPOSIÇÕES FINAIS','4BEARS INFORMÁTICA LTDA').
contract_source_location('doc_ocs_163_2025',62,pages([7])).
contract_provenance('c163_2025_main_00062','doc_ocs_163_2025',paragraphs([62])).
contract_provenance_page('c163_2025_main_00062','doc_ocs_163_2025',pages([7])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00063','11. DISPOSIÇÕES FINAIS','TESTEMUNHAS:').
clause_of('c163_2025_main_00063','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',63,'11. DISPOSIÇÕES FINAIS','TESTEMUNHAS:').
contract_source_location('doc_ocs_163_2025',63,pages([7])).
contract_provenance('c163_2025_main_00063','doc_ocs_163_2025',paragraphs([63])).
contract_provenance_page('c163_2025_main_00063','doc_ocs_163_2025',pages([7])).
contract_clause('contrato_ocs_163_2025','c163_2025_main_00064','11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________').
clause_of('c163_2025_main_00064','contrato_ocs_163_2025').
contract_source_unit('doc_ocs_163_2025',64,'11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________').
contract_source_location('doc_ocs_163_2025',64,pages([7])).
contract_provenance('c163_2025_main_00064','doc_ocs_163_2025',paragraphs([64])).
contract_provenance_page('c163_2025_main_00064','doc_ocs_163_2025',pages([7])).
contract_clause('contrato_ocs_163_2025','c163_2025_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS DO SERVIÇO DE MIGRAÇÃO (TERMO DE REFERÊNCIA)').
clause_of('c163_2025_et_00001','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS DO SERVIÇO DE MIGRAÇÃO (TERMO DE REFERÊNCIA)').
et_source_item('et_ocs_163_2025',1,'pagina_8').
et_source_location('et_ocs_163_2025',1,pages([8])).
et_specification('et_ocs_163_2025',1,'mainframe_partition_migration','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS DO SERVIÇO DE MIGRAÇÃO (TERMO DE REFERÊNCIA)').
et_provenance('c163_2025_et_00001','et_ocs_163_2025',paragraphs([1])).
et_provenance_page('c163_2025_et_00001','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00001','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00002','ET 1','1. OBJETO').
clause_of('c163_2025_et_00002','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',2,'1. OBJETO').
et_source_item('et_ocs_163_2025',2,'1').
et_source_location('et_ocs_163_2025',2,pages([8])).
et_specification('et_ocs_163_2025',2,'mainframe_partition_migration','documented_item','1. OBJETO').
et_provenance('c163_2025_et_00002','et_ocs_163_2025',paragraphs([2])).
et_provenance_page('c163_2025_et_00002','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00002','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00003','ET 1.1','1.1. Contratação de serviço de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU)').
clause_of('c163_2025_et_00003','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',3,'1.1. Contratação de serviço de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU)').
et_source_item('et_ocs_163_2025',3,'1.1').
et_source_location('et_ocs_163_2025',3,pages([8])).
et_specification('et_ocs_163_2025',3,'mainframe_partition_migration','documented_item','1.1. Contratação de serviço de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU)').
et_provenance('c163_2025_et_00003','et_ocs_163_2025',paragraphs([3])).
et_provenance_page('c163_2025_et_00003','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00003','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00004','ET 2','2. DESCRIÇÃO DO AMBIENTE').
clause_of('c163_2025_et_00004','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',4,'2. DESCRIÇÃO DO AMBIENTE').
et_source_item('et_ocs_163_2025',4,'2').
et_source_location('et_ocs_163_2025',4,pages([8])).
et_specification('et_ocs_163_2025',4,'mainframe_partition_migration','documented_item','2. DESCRIÇÃO DO AMBIENTE').
et_provenance('c163_2025_et_00004','et_ocs_163_2025',paragraphs([4])).
et_provenance_page('c163_2025_et_00004','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00004','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00005','ET 2.1','2.1. O BNDES utiliza dois Mainframes, um no datacenter principal e outro para contingência no datacenter alternativo.').
clause_of('c163_2025_et_00005','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',5,'2.1. O BNDES utiliza dois Mainframes, um no datacenter principal e outro para contingência no datacenter alternativo.').
et_source_item('et_ocs_163_2025',5,'2.1').
et_source_location('et_ocs_163_2025',5,pages([8])).
et_specification('et_ocs_163_2025',5,'mainframe_partition_migration','documented_item','2.1. O BNDES utiliza dois Mainframes, um no datacenter principal e outro para contingência no datacenter alternativo.').
et_provenance('c163_2025_et_00005','et_ocs_163_2025',paragraphs([5])).
et_provenance_page('c163_2025_et_00005','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00005','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00006','ET 2.2','2.2. O Mainframe principal, em operação, é do modelo IBM z14-ZR1-3907 e possui a seguinte configuração: • 1 computador IBM z14 ZR1-N03; • 3 processadores de Uso Geral (CP); • 145 MSUs; • 64 GB de memória; e • 5 partições (LPARes) em operação.').
clause_of('c163_2025_et_00006','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',6,'2.2. O Mainframe principal, em operação, é do modelo IBM z14-ZR1-3907 e possui a seguinte configuração: • 1 computador IBM z14 ZR1-N03; • 3 processadores de Uso Geral (CP); • 145 MSUs; • 64 GB de memória; e • 5 partições (LPARes) em operação.').
et_source_item('et_ocs_163_2025',6,'2.2').
et_source_location('et_ocs_163_2025',6,pages([8])).
et_specification('et_ocs_163_2025',6,'mainframe_partition_migration','documented_item','2.2. O Mainframe principal, em operação, é do modelo IBM z14-ZR1-3907 e possui a seguinte configuração: • 1 computador IBM z14 ZR1-N03; • 3 processadores de Uso Geral (CP); • 145 MSUs; • 64 GB de memória; e • 5 partições (LPARes) em operação.').
et_provenance('c163_2025_et_00006','et_ocs_163_2025',paragraphs([6])).
et_provenance_page('c163_2025_et_00006','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00006','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00007','ET 2.3','2.3. Os seguintes periféricos estão conectados ao Mainframe principal: • 1 storage Hitachi VSP5200; • 1 fitoteca virtual (VTS) IBM TS7770.').
clause_of('c163_2025_et_00007','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',7,'2.3. Os seguintes periféricos estão conectados ao Mainframe principal: • 1 storage Hitachi VSP5200; • 1 fitoteca virtual (VTS) IBM TS7770.').
et_source_item('et_ocs_163_2025',7,'2.3').
et_source_location('et_ocs_163_2025',7,pages([8])).
et_specification('et_ocs_163_2025',7,'mainframe_partition_migration','documented_item','2.3. Os seguintes periféricos estão conectados ao Mainframe principal: • 1 storage Hitachi VSP5200; • 1 fitoteca virtual (VTS) IBM TS7770.').
et_provenance('c163_2025_et_00007','et_ocs_163_2025',paragraphs([7])).
et_provenance_page('c163_2025_et_00007','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00007','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00008','ET 2.4','2.4. Os seguintes softwares são utilizados: Software Versão IBM z/OS e componentes 2.5 Enterprise Cobol 6.3 DITTO 1.3 IWS 10.1 ATI/DESET 8').
clause_of('c163_2025_et_00008','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',8,'2.4. Os seguintes softwares são utilizados: Software Versão IBM z/OS e componentes 2.5 Enterprise Cobol 6.3 DITTO 1.3 IWS 10.1 ATI/DESET 8').
et_source_item('et_ocs_163_2025',8,'2.4').
et_source_location('et_ocs_163_2025',8,pages([8])).
et_specification('et_ocs_163_2025',8,'mainframe_partition_migration','documented_item','2.4. Os seguintes softwares são utilizados: Software Versão IBM z/OS e componentes 2.5 Enterprise Cobol 6.3 DITTO 1.3 IWS 10.1 ATI/DESET 8').
et_provenance('c163_2025_et_00008','et_ocs_163_2025',paragraphs([8])).
et_provenance_page('c163_2025_et_00008','et_ocs_163_2025',pages([8])).
et_clause_scope('c163_2025_et_00008','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00009','ET 2.4','Software Versão Software AG Complete 6.8.1 Natural 9.1.2 Adabas 8.5.4 EntireX 9.0.1 Predict 8.2.3 Informatica Power Exchange for Adabas 9.1.0').
clause_of('c163_2025_et_00009','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',9,'Software Versão Software AG Complete 6.8.1 Natural 9.1.2 Adabas 8.5.4 EntireX 9.0.1 Predict 8.2.3 Informatica Power Exchange for Adabas 9.1.0').
et_source_item('et_ocs_163_2025',9,'pagina_9').
et_source_location('et_ocs_163_2025',9,pages([9])).
et_specification('et_ocs_163_2025',9,'mainframe_partition_migration','documented_item','Software Versão Software AG Complete 6.8.1 Natural 9.1.2 Adabas 8.5.4 EntireX 9.0.1 Predict 8.2.3 Informatica Power Exchange for Adabas 9.1.0').
et_provenance('c163_2025_et_00009','et_ocs_163_2025',paragraphs([9])).
et_provenance_page('c163_2025_et_00009','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00009','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00010','ET 2.5','2.5. As seguintes partições (LPARes) estão em uso: • TESTE1 – Partição de teste 1 • TESTE2 – Partição de teste 2 (Laboratório) • DESENV – Partição de desenvolvimento • HOMOLOG – Partição de homologação • PRODUCAO – Partição de produção').
clause_of('c163_2025_et_00010','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',10,'2.5. As seguintes partições (LPARes) estão em uso: • TESTE1 – Partição de teste 1 • TESTE2 – Partição de teste 2 (Laboratório) • DESENV – Partição de desenvolvimento • HOMOLOG – Partição de homologação • PRODUCAO – Partição de produção').
et_source_item('et_ocs_163_2025',10,'2.5').
et_source_location('et_ocs_163_2025',10,pages([9])).
et_specification('et_ocs_163_2025',10,'mainframe_partition_migration','documented_item','2.5. As seguintes partições (LPARes) estão em uso: • TESTE1 – Partição de teste 1 • TESTE2 – Partição de teste 2 (Laboratório) • DESENV – Partição de desenvolvimento • HOMOLOG – Partição de homologação • PRODUCAO – Partição de produção').
et_provenance('c163_2025_et_00010','et_ocs_163_2025',paragraphs([10])).
et_provenance_page('c163_2025_et_00010','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00010','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00011','ET 2.6','2.6. O Mainframe de contingência é o modelo z14-ZR1-3907-A01, sendo que opera no modo CBU (Capacity Backup). Ele fica localizado em datacenter alternativo, e está conectado aos mesmos tipos de periféricos listados no item 2.3.').
clause_of('c163_2025_et_00011','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',11,'2.6. O Mainframe de contingência é o modelo z14-ZR1-3907-A01, sendo que opera no modo CBU (Capacity Backup). Ele fica localizado em datacenter alternativo, e está conectado aos mesmos tipos de periféricos listados no item 2.3.').
et_source_item('et_ocs_163_2025',11,'2.6').
et_source_location('et_ocs_163_2025',11,pages([9])).
et_specification('et_ocs_163_2025',11,'mainframe_partition_migration','documented_item','2.6. O Mainframe de contingência é o modelo z14-ZR1-3907-A01, sendo que opera no modo CBU (Capacity Backup). Ele fica localizado em datacenter alternativo, e está conectado aos mesmos tipos de periféricos listados no item 2.3.').
et_provenance('c163_2025_et_00011','et_ocs_163_2025',paragraphs([11])).
et_provenance_page('c163_2025_et_00011','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00011','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00012','ET 2.6.1','2.6.1. As LPARes do Mainframe de contingência são réplicas das do Mainframe principal, feitas através de cópia assíncrona entre os storages do datacenter principal e do datacenter alternativo.').
clause_of('c163_2025_et_00012','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',12,'2.6.1. As LPARes do Mainframe de contingência são réplicas das do Mainframe principal, feitas através de cópia assíncrona entre os storages do datacenter principal e do datacenter alternativo.').
et_source_item('et_ocs_163_2025',12,'2.6.1').
et_source_location('et_ocs_163_2025',12,pages([9])).
et_specification('et_ocs_163_2025',12,'mainframe_partition_migration','documented_item','2.6.1. As LPARes do Mainframe de contingência são réplicas das do Mainframe principal, feitas através de cópia assíncrona entre os storages do datacenter principal e do datacenter alternativo.').
et_provenance('c163_2025_et_00012','et_ocs_163_2025',paragraphs([12])).
et_provenance_page('c163_2025_et_00012','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00012','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00013','ET 2.7','2.7. Os novos Mainframes serão do modelo IBM z16-A02-3932, ambos com capacidade de 142 MSU, sendo que o de contingência será no modo Capacity Backup (CBU), adquiridos para substituir os atuais, cada um com a seguinte configuração: • 3 processadores de Uso Geral (CP); • 128 GB de memória.').
clause_of('c163_2025_et_00013','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',13,'2.7. Os novos Mainframes serão do modelo IBM z16-A02-3932, ambos com capacidade de 142 MSU, sendo que o de contingência será no modo Capacity Backup (CBU), adquiridos para substituir os atuais, cada um com a seguinte configuração: • 3 processadores de Uso Geral (CP); • 128 GB de memória.').
et_source_item('et_ocs_163_2025',13,'2.7').
et_source_location('et_ocs_163_2025',13,pages([9])).
et_specification('et_ocs_163_2025',13,'mainframe_partition_migration','documented_item','2.7. Os novos Mainframes serão do modelo IBM z16-A02-3932, ambos com capacidade de 142 MSU, sendo que o de contingência será no modo Capacity Backup (CBU), adquiridos para substituir os atuais, cada um com a seguinte configuração: • 3 processadores de Uso Geral (CP); • 128 GB de memória.').
et_provenance('c163_2025_et_00013','et_ocs_163_2025',paragraphs([13])).
et_provenance_page('c163_2025_et_00013','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00013','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00014','ET 3','3. DESCRIÇÃO DO OBJETO E MODO DE EXECUÇÃO').
clause_of('c163_2025_et_00014','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',14,'3. DESCRIÇÃO DO OBJETO E MODO DE EXECUÇÃO').
et_source_item('et_ocs_163_2025',14,'3').
et_source_location('et_ocs_163_2025',14,pages([9])).
et_specification('et_ocs_163_2025',14,'mainframe_partition_migration','documented_item','3. DESCRIÇÃO DO OBJETO E MODO DE EXECUÇÃO').
et_provenance('c163_2025_et_00014','et_ocs_163_2025',paragraphs([14])).
et_provenance_page('c163_2025_et_00014','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00014','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00015','ET 3.1','3.1. O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16).').
clause_of('c163_2025_et_00015','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',15,'3.1. O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16).').
et_source_item('et_ocs_163_2025',15,'3.1').
et_source_location('et_ocs_163_2025',15,pages([9])).
et_specification('et_ocs_163_2025',15,'mainframe_partition_migration','documented_item','3.1. O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16).').
et_provenance('c163_2025_et_00015','et_ocs_163_2025',paragraphs([15])).
et_provenance_page('c163_2025_et_00015','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00015','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00016','ET 3.1.1','3.1.1. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. ATI/DESET 9').
clause_of('c163_2025_et_00016','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',16,'3.1.1. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. ATI/DESET 9').
et_source_item('et_ocs_163_2025',16,'3.1.1').
et_source_location('et_ocs_163_2025',16,pages([9])).
et_specification('et_ocs_163_2025',16,'mainframe_partition_migration','documented_item','3.1.1. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. ATI/DESET 9').
et_provenance('c163_2025_et_00016','et_ocs_163_2025',paragraphs([16])).
et_provenance_page('c163_2025_et_00016','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_et_00016','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00017','ET 3.1.2','3.1.2. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO.').
clause_of('c163_2025_et_00017','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',17,'3.1.2. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO.').
et_source_item('et_ocs_163_2025',17,'3.1.2').
et_source_location('et_ocs_163_2025',17,pages([10])).
et_specification('et_ocs_163_2025',17,'mainframe_partition_migration','documented_item','3.1.2. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO.').
et_provenance('c163_2025_et_00017','et_ocs_163_2025',paragraphs([17])).
et_provenance_page('c163_2025_et_00017','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00017','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00018','ET 3.1.3','3.1.3. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção.').
clause_of('c163_2025_et_00018','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',18,'3.1.3. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção.').
et_source_item('et_ocs_163_2025',18,'3.1.3').
et_source_location('et_ocs_163_2025',18,pages([10])).
et_specification('et_ocs_163_2025',18,'mainframe_partition_migration','documented_item','3.1.3. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção.').
et_provenance('c163_2025_et_00018','et_ocs_163_2025',paragraphs([18])).
et_provenance_page('c163_2025_et_00018','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00018','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00019','ET 3.2','3.2. Deverá contemplar, pelo menos, as seguintes atividades:').
clause_of('c163_2025_et_00019','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',19,'3.2. Deverá contemplar, pelo menos, as seguintes atividades:').
et_source_item('et_ocs_163_2025',19,'3.2').
et_source_location('et_ocs_163_2025',19,pages([10])).
et_specification('et_ocs_163_2025',19,'mainframe_partition_migration','documented_item','3.2. Deverá contemplar, pelo menos, as seguintes atividades:').
et_provenance('c163_2025_et_00019','et_ocs_163_2025',paragraphs([19])).
et_provenance_page('c163_2025_et_00019','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00019','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00020','ET 3.2.1','3.2.1. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes.').
clause_of('c163_2025_et_00020','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',20,'3.2.1. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes.').
et_source_item('et_ocs_163_2025',20,'3.2.1').
et_source_location('et_ocs_163_2025',20,pages([10])).
et_specification('et_ocs_163_2025',20,'mainframe_partition_migration','documented_item','3.2.1. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes.').
et_provenance('c163_2025_et_00020','et_ocs_163_2025',paragraphs([20])).
et_provenance_page('c163_2025_et_00020','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00020','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00021','ET 3.2.2','3.2.2. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF).').
clause_of('c163_2025_et_00021','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',21,'3.2.2. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF).').
et_source_item('et_ocs_163_2025',21,'3.2.2').
et_source_location('et_ocs_163_2025',21,pages([10])).
et_specification('et_ocs_163_2025',21,'mainframe_partition_migration','documented_item','3.2.2. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF).').
et_provenance('c163_2025_et_00021','et_ocs_163_2025',paragraphs([21])).
et_provenance_page('c163_2025_et_00021','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00021','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00022','ET 3.2.3','3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16).').
clause_of('c163_2025_et_00022','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',22,'3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16).').
et_source_item('et_ocs_163_2025',22,'3.2.3').
et_source_location('et_ocs_163_2025',22,pages([10])).
et_specification('et_ocs_163_2025',22,'mainframe_partition_migration','documented_item','3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16).').
et_provenance('c163_2025_et_00022','et_ocs_163_2025',paragraphs([22])).
et_provenance_page('c163_2025_et_00022','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00022','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00023','ET 3.2.4','3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração.').
clause_of('c163_2025_et_00023','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',23,'3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração.').
et_source_item('et_ocs_163_2025',23,'3.2.4').
et_source_location('et_ocs_163_2025',23,pages([10])).
et_specification('et_ocs_163_2025',23,'mainframe_partition_migration','documented_item','3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração.').
et_provenance('c163_2025_et_00023','et_ocs_163_2025',paragraphs([23])).
et_provenance_page('c163_2025_et_00023','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00023','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00024','ET 3.2.5','3.2.5. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16).').
clause_of('c163_2025_et_00024','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',24,'3.2.5. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16).').
et_source_item('et_ocs_163_2025',24,'3.2.5').
et_source_location('et_ocs_163_2025',24,pages([10])).
et_specification('et_ocs_163_2025',24,'mainframe_partition_migration','documented_item','3.2.5. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16).').
et_provenance('c163_2025_et_00024','et_ocs_163_2025',paragraphs([24])).
et_provenance_page('c163_2025_et_00024','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00024','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00025','ET 3.2.6','3.2.6. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14).').
clause_of('c163_2025_et_00025','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',25,'3.2.6. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14).').
et_source_item('et_ocs_163_2025',25,'3.2.6').
et_source_location('et_ocs_163_2025',25,pages([10])).
et_specification('et_ocs_163_2025',25,'mainframe_partition_migration','documented_item','3.2.6. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14).').
et_provenance('c163_2025_et_00025','et_ocs_163_2025',paragraphs([25])).
et_provenance_page('c163_2025_et_00025','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00025','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00026','ET 3.3','3.3. O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente a todos os periféricos relacionados no item 2.3.').
clause_of('c163_2025_et_00026','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',26,'3.3. O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente a todos os periféricos relacionados no item 2.3.').
et_source_item('et_ocs_163_2025',26,'3.3').
et_source_location('et_ocs_163_2025',26,pages([10])).
et_specification('et_ocs_163_2025',26,'mainframe_partition_migration','documented_item','3.3. O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente a todos os periféricos relacionados no item 2.3.').
et_provenance('c163_2025_et_00026','et_ocs_163_2025',paragraphs([26])).
et_provenance_page('c163_2025_et_00026','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00026','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00027','ET 3.3.1','3.3.1. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado.').
clause_of('c163_2025_et_00027','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',27,'3.3.1. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado.').
et_source_item('et_ocs_163_2025',27,'3.3.1').
et_source_location('et_ocs_163_2025',27,pages([10])).
et_specification('et_ocs_163_2025',27,'mainframe_partition_migration','documented_item','3.3.1. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado.').
et_provenance('c163_2025_et_00027','et_ocs_163_2025',paragraphs([27])).
et_provenance_page('c163_2025_et_00027','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00027','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00028','ET 3.4','3.4. Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16).').
clause_of('c163_2025_et_00028','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',28,'3.4. Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16).').
et_source_item('et_ocs_163_2025',28,'3.4').
et_source_location('et_ocs_163_2025',28,pages([10])).
et_specification('et_ocs_163_2025',28,'mainframe_partition_migration','documented_item','3.4. Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16).').
et_provenance('c163_2025_et_00028','et_ocs_163_2025',paragraphs([28])).
et_provenance_page('c163_2025_et_00028','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00028','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00029','ET 4','4. VIGÊNCIA, PRAZO DE EXECUÇÃO E RECEBIMENTO DO OBJETO').
clause_of('c163_2025_et_00029','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',29,'4. VIGÊNCIA, PRAZO DE EXECUÇÃO E RECEBIMENTO DO OBJETO').
et_source_item('et_ocs_163_2025',29,'4').
et_source_location('et_ocs_163_2025',29,pages([10])).
et_specification('et_ocs_163_2025',29,'mainframe_partition_migration','documented_item','4. VIGÊNCIA, PRAZO DE EXECUÇÃO E RECEBIMENTO DO OBJETO').
et_provenance('c163_2025_et_00029','et_ocs_163_2025',paragraphs([29])).
et_provenance_page('c163_2025_et_00029','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00029','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00030','ET 4.1','4.1. A vigência do contrato será de até seis meses, contados a partir da sua assinatura.').
clause_of('c163_2025_et_00030','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',30,'4.1. A vigência do contrato será de até seis meses, contados a partir da sua assinatura.').
et_source_item('et_ocs_163_2025',30,'4.1').
et_source_location('et_ocs_163_2025',30,pages([10])).
et_specification('et_ocs_163_2025',30,'mainframe_partition_migration','documented_item','4.1. A vigência do contrato será de até seis meses, contados a partir da sua assinatura.').
et_provenance('c163_2025_et_00030','et_ocs_163_2025',paragraphs([30])).
et_provenance_page('c163_2025_et_00030','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00030','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00031','ET 4.2','4.2. O serviço deve ser iniciado em até 10 dias corridos após a convocação do BNDES. ATI/DESET 10').
clause_of('c163_2025_et_00031','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',31,'4.2. O serviço deve ser iniciado em até 10 dias corridos após a convocação do BNDES. ATI/DESET 10').
et_source_item('et_ocs_163_2025',31,'4.2').
et_source_location('et_ocs_163_2025',31,pages([10])).
et_specification('et_ocs_163_2025',31,'mainframe_partition_migration','documented_item','4.2. O serviço deve ser iniciado em até 10 dias corridos após a convocação do BNDES. ATI/DESET 10').
et_provenance('c163_2025_et_00031','et_ocs_163_2025',paragraphs([31])).
et_provenance_page('c163_2025_et_00031','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_et_00031','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00032','ET 4.3','4.3. Após iniciado, o serviço deverá ser executado em até 30 dias corridos, exceto solicitação em contrário do BNDES.').
clause_of('c163_2025_et_00032','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',32,'4.3. Após iniciado, o serviço deverá ser executado em até 30 dias corridos, exceto solicitação em contrário do BNDES.').
et_source_item('et_ocs_163_2025',32,'4.3').
et_source_location('et_ocs_163_2025',32,pages([11])).
et_specification('et_ocs_163_2025',32,'mainframe_partition_migration','documented_item','4.3. Após iniciado, o serviço deverá ser executado em até 30 dias corridos, exceto solicitação em contrário do BNDES.').
et_provenance('c163_2025_et_00032','et_ocs_163_2025',paragraphs([32])).
et_provenance_page('c163_2025_et_00032','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00032','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00033','ET 4.4','4.4. Após a migração das cinco partições, ativação bem-sucedida dos novos Mainframes e validação das funcionalidades por parte do BNDES, este emitirá o Termo de Recebimento Definitivo do serviço de migração.').
clause_of('c163_2025_et_00033','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',33,'4.4. Após a migração das cinco partições, ativação bem-sucedida dos novos Mainframes e validação das funcionalidades por parte do BNDES, este emitirá o Termo de Recebimento Definitivo do serviço de migração.').
et_source_item('et_ocs_163_2025',33,'4.4').
et_source_location('et_ocs_163_2025',33,pages([11])).
et_specification('et_ocs_163_2025',33,'mainframe_partition_migration','documented_item','4.4. Após a migração das cinco partições, ativação bem-sucedida dos novos Mainframes e validação das funcionalidades por parte do BNDES, este emitirá o Termo de Recebimento Definitivo do serviço de migração.').
et_provenance('c163_2025_et_00033','et_ocs_163_2025',paragraphs([33])).
et_provenance_page('c163_2025_et_00033','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00033','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00034','ET 5','5. LOCAL DA PRESTAÇÃO DE SERVIÇO').
clause_of('c163_2025_et_00034','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',34,'5. LOCAL DA PRESTAÇÃO DE SERVIÇO').
et_source_item('et_ocs_163_2025',34,'5').
et_source_location('et_ocs_163_2025',34,pages([11])).
et_specification('et_ocs_163_2025',34,'mainframe_partition_migration','documented_item','5. LOCAL DA PRESTAÇÃO DE SERVIÇO').
et_provenance('c163_2025_et_00034','et_ocs_163_2025',paragraphs([34])).
et_provenance_page('c163_2025_et_00034','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00034','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00035','ET 5.1','5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917.').
clause_of('c163_2025_et_00035','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',35,'5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917.').
et_source_item('et_ocs_163_2025',35,'5.1').
et_source_location('et_ocs_163_2025',35,pages([11])).
et_specification('et_ocs_163_2025',35,'mainframe_partition_migration','documented_item','5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917.').
et_provenance('c163_2025_et_00035','et_ocs_163_2025',paragraphs([35])).
et_provenance_page('c163_2025_et_00035','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00035','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00036','ET 5.2','5.2. A prestação de serviço para o Mainframe de contingência deve ser realizada no datacenter alternativo do BNDES, que atualmente é na Tivit – Estr. dos Bandeirantes,').
clause_of('c163_2025_et_00036','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',36,'5.2. A prestação de serviço para o Mainframe de contingência deve ser realizada no datacenter alternativo do BNDES, que atualmente é na Tivit – Estr. dos Bandeirantes,').
et_source_item('et_ocs_163_2025',36,'5.2').
et_source_location('et_ocs_163_2025',36,pages([11])).
et_specification('et_ocs_163_2025',36,'mainframe_partition_migration','documented_item','5.2. A prestação de serviço para o Mainframe de contingência deve ser realizada no datacenter alternativo do BNDES, que atualmente é na Tivit – Estr. dos Bandeirantes,').
et_provenance('c163_2025_et_00036','et_ocs_163_2025',paragraphs([36])).
et_provenance_page('c163_2025_et_00036','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00036','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00037','ET 10.916','10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
clause_of('c163_2025_et_00037','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',37,'10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_source_item('et_ocs_163_2025',37,'10.916').
et_source_location('et_ocs_163_2025',37,pages([11])).
et_specification('et_ocs_163_2025',37,'mainframe_partition_migration','documented_item','10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_provenance('c163_2025_et_00037','et_ocs_163_2025',paragraphs([37])).
et_provenance_page('c163_2025_et_00037','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00037','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00038','ET 6','6. PERFIL MÍNIMO DOS PROFISSIONAIS DA CONTRATADA').
clause_of('c163_2025_et_00038','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',38,'6. PERFIL MÍNIMO DOS PROFISSIONAIS DA CONTRATADA').
et_source_item('et_ocs_163_2025',38,'6').
et_source_location('et_ocs_163_2025',38,pages([11])).
et_specification('et_ocs_163_2025',38,'mainframe_partition_migration','documented_item','6. PERFIL MÍNIMO DOS PROFISSIONAIS DA CONTRATADA').
et_provenance('c163_2025_et_00038','et_ocs_163_2025',paragraphs([38])).
et_provenance_page('c163_2025_et_00038','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00038','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00039','ET 6.1','6.1. A Contratada deverá apresentar, em até 10 dias corridos, a partir da assinatura do contrato, a comprovação da experiência dos profissionais que realizarão as atividades descritas na seção 3, através de apresentação de seus currículos, acompanhados de documentos idôneos comprobatórios do perfil mínimo exigido.').
clause_of('c163_2025_et_00039','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',39,'6.1. A Contratada deverá apresentar, em até 10 dias corridos, a partir da assinatura do contrato, a comprovação da experiência dos profissionais que realizarão as atividades descritas na seção 3, através de apresentação de seus currículos, acompanhados de documentos idôneos comprobatórios do perfil mínimo exigido.').
et_source_item('et_ocs_163_2025',39,'6.1').
et_source_location('et_ocs_163_2025',39,pages([11])).
et_specification('et_ocs_163_2025',39,'mainframe_partition_migration','documented_item','6.1. A Contratada deverá apresentar, em até 10 dias corridos, a partir da assinatura do contrato, a comprovação da experiência dos profissionais que realizarão as atividades descritas na seção 3, através de apresentação de seus currículos, acompanhados de documentos idôneos comprobatórios do perfil mínimo exigido.').
et_provenance('c163_2025_et_00039','et_ocs_163_2025',paragraphs([39])).
et_provenance_page('c163_2025_et_00039','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00039','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00040','ET 6.1.1','6.1.1. Pelo menos um dos profissionais deve possuir experiência mínima de três anos de suporte ou administração de sistema operacional z/OS.').
clause_of('c163_2025_et_00040','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',40,'6.1.1. Pelo menos um dos profissionais deve possuir experiência mínima de três anos de suporte ou administração de sistema operacional z/OS.').
et_source_item('et_ocs_163_2025',40,'6.1.1').
et_source_location('et_ocs_163_2025',40,pages([11])).
et_specification('et_ocs_163_2025',40,'mainframe_partition_migration','documented_item','6.1.1. Pelo menos um dos profissionais deve possuir experiência mínima de três anos de suporte ou administração de sistema operacional z/OS.').
et_provenance('c163_2025_et_00040','et_ocs_163_2025',paragraphs([40])).
et_provenance_page('c163_2025_et_00040','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00040','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00041','ET 6.2','6.2. O BNDES poderá solicitar, de forma fundamentada e por escrito, ao preposto, a substituição de profissionais da Contratada que não estejam executando os serviços de forma satisfatória, que estejam obstruindo a realização do Contrato, que apresentem conduta inadequada, ou que estejam atentando contra o patrimônio institucional ou material do BNDES.').
clause_of('c163_2025_et_00041','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',41,'6.2. O BNDES poderá solicitar, de forma fundamentada e por escrito, ao preposto, a substituição de profissionais da Contratada que não estejam executando os serviços de forma satisfatória, que estejam obstruindo a realização do Contrato, que apresentem conduta inadequada, ou que estejam atentando contra o patrimônio institucional ou material do BNDES.').
et_source_item('et_ocs_163_2025',41,'6.2').
et_source_location('et_ocs_163_2025',41,pages([11])).
et_specification('et_ocs_163_2025',41,'mainframe_partition_migration','documented_item','6.2. O BNDES poderá solicitar, de forma fundamentada e por escrito, ao preposto, a substituição de profissionais da Contratada que não estejam executando os serviços de forma satisfatória, que estejam obstruindo a realização do Contrato, que apresentem conduta inadequada, ou que estejam atentando contra o patrimônio institucional ou material do BNDES.').
et_provenance('c163_2025_et_00041','et_ocs_163_2025',paragraphs([41])).
et_provenance_page('c163_2025_et_00041','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00041','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00042','ET 7','7. EXIGÊNCIAS PARA A QUALIFICAÇÃO TÉCNICA').
clause_of('c163_2025_et_00042','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',42,'7. EXIGÊNCIAS PARA A QUALIFICAÇÃO TÉCNICA').
et_source_item('et_ocs_163_2025',42,'7').
et_source_location('et_ocs_163_2025',42,pages([11])).
et_specification('et_ocs_163_2025',42,'mainframe_partition_migration','documented_item','7. EXIGÊNCIAS PARA A QUALIFICAÇÃO TÉCNICA').
et_provenance('c163_2025_et_00042','et_ocs_163_2025',paragraphs([42])).
et_provenance_page('c163_2025_et_00042','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00042','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00043','ET 7.1','7.1. Para comprovação da qualificação técnica, deverá ser apresentado Atestado de Capacidade Técnica, expedido por pessoa jurídica de direito público ou privado, ou outro documento idôneo, que comprove que a referida executou, no Brasil, serviço de suporte ou administração de ambiente de Plataforma Alta (mainframe IBM), modelo ou superior. ATI/DESET 11').
clause_of('c163_2025_et_00043','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',43,'7.1. Para comprovação da qualificação técnica, deverá ser apresentado Atestado de Capacidade Técnica, expedido por pessoa jurídica de direito público ou privado, ou outro documento idôneo, que comprove que a referida executou, no Brasil, serviço de suporte ou administração de ambiente de Plataforma Alta (mainframe IBM), modelo ou superior. ATI/DESET 11').
et_source_item('et_ocs_163_2025',43,'7.1').
et_source_location('et_ocs_163_2025',43,pages([11])).
et_specification('et_ocs_163_2025',43,'mainframe_partition_migration','documented_item','7.1. Para comprovação da qualificação técnica, deverá ser apresentado Atestado de Capacidade Técnica, expedido por pessoa jurídica de direito público ou privado, ou outro documento idôneo, que comprove que a referida executou, no Brasil, serviço de suporte ou administração de ambiente de Plataforma Alta (mainframe IBM), modelo ou superior. ATI/DESET 11').
et_provenance('c163_2025_et_00043','et_ocs_163_2025',paragraphs([43])).
et_provenance_page('c163_2025_et_00043','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_et_00043','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00044','ET 7.2','7.2. A equipe que realizará as atividades deverá possuir ao menos um profissional com experiência mínima de 5 (cinco) anos de suporte ou administração de sistema operacional z/OS.').
clause_of('c163_2025_et_00044','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',44,'7.2. A equipe que realizará as atividades deverá possuir ao menos um profissional com experiência mínima de 5 (cinco) anos de suporte ou administração de sistema operacional z/OS.').
et_source_item('et_ocs_163_2025',44,'7.2').
et_source_location('et_ocs_163_2025',44,pages([12])).
et_specification('et_ocs_163_2025',44,'mainframe_partition_migration','documented_item','7.2. A equipe que realizará as atividades deverá possuir ao menos um profissional com experiência mínima de 5 (cinco) anos de suporte ou administração de sistema operacional z/OS.').
et_provenance('c163_2025_et_00044','et_ocs_163_2025',paragraphs([44])).
et_provenance_page('c163_2025_et_00044','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00044','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00045','ET 7.3','7.3. Poderá ser realizada diligência perante a pessoa jurídica indicada no atestado, visando obter informações sobre o serviço prestado.').
clause_of('c163_2025_et_00045','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',45,'7.3. Poderá ser realizada diligência perante a pessoa jurídica indicada no atestado, visando obter informações sobre o serviço prestado.').
et_source_item('et_ocs_163_2025',45,'7.3').
et_source_location('et_ocs_163_2025',45,pages([12])).
et_specification('et_ocs_163_2025',45,'mainframe_partition_migration','documented_item','7.3. Poderá ser realizada diligência perante a pessoa jurídica indicada no atestado, visando obter informações sobre o serviço prestado.').
et_provenance('c163_2025_et_00045','et_ocs_163_2025',paragraphs([45])).
et_provenance_page('c163_2025_et_00045','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00045','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00046','ET 8','8. CONDIÇÕES DE PAGAMENTO').
clause_of('c163_2025_et_00046','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',46,'8. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_163_2025',46,'8').
et_source_location('et_ocs_163_2025',46,pages([12])).
et_specification('et_ocs_163_2025',46,'mainframe_partition_migration','documented_item','8. CONDIÇÕES DE PAGAMENTO').
et_provenance('c163_2025_et_00046','et_ocs_163_2025',paragraphs([46])).
et_provenance_page('c163_2025_et_00046','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00046','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00047','ET 8.1','8.1. O pagamento referente ao serviço de migração será realizado após a emissão do Termo de Recebimento Definitivo.').
clause_of('c163_2025_et_00047','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',47,'8.1. O pagamento referente ao serviço de migração será realizado após a emissão do Termo de Recebimento Definitivo.').
et_source_item('et_ocs_163_2025',47,'8.1').
et_source_location('et_ocs_163_2025',47,pages([12])).
et_specification('et_ocs_163_2025',47,'mainframe_partition_migration','documented_item','8.1. O pagamento referente ao serviço de migração será realizado após a emissão do Termo de Recebimento Definitivo.').
et_provenance('c163_2025_et_00047','et_ocs_163_2025',paragraphs([47])).
et_provenance_page('c163_2025_et_00047','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00047','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00048','ET 8.2','8.2. O BNDES efetuará o pagamento do objeto do contrato em até 10 (dez) dias úteis, a contar da data de apresentação da nota fiscal.').
clause_of('c163_2025_et_00048','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',48,'8.2. O BNDES efetuará o pagamento do objeto do contrato em até 10 (dez) dias úteis, a contar da data de apresentação da nota fiscal.').
et_source_item('et_ocs_163_2025',48,'8.2').
et_source_location('et_ocs_163_2025',48,pages([12])).
et_specification('et_ocs_163_2025',48,'mainframe_partition_migration','documented_item','8.2. O BNDES efetuará o pagamento do objeto do contrato em até 10 (dez) dias úteis, a contar da data de apresentação da nota fiscal.').
et_provenance('c163_2025_et_00048','et_ocs_163_2025',paragraphs([48])).
et_provenance_page('c163_2025_et_00048','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00048','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00049','ET 8.3','8.3. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of('c163_2025_et_00049','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',49,'8.3. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_163_2025',49,'8.3').
et_source_location('et_ocs_163_2025',49,pages([12])).
et_specification('et_ocs_163_2025',49,'mainframe_partition_migration','documented_item','8.3. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_provenance('c163_2025_et_00049','et_ocs_163_2025',paragraphs([49])).
et_provenance_page('c163_2025_et_00049','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00049','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00050','ET 8.4','8.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c163_2025_et_00050','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',50,'8.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_163_2025',50,'8.4').
et_source_location('et_ocs_163_2025',50,pages([12])).
et_specification('et_ocs_163_2025',50,'mainframe_partition_migration','documented_item','8.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c163_2025_et_00050','et_ocs_163_2025',paragraphs([50])).
et_provenance_page('c163_2025_et_00050','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00050','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00051','ET 8.5','8.5. Havendo erro na Nota Fiscal/Fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à Contratada e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
clause_of('c163_2025_et_00051','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',51,'8.5. Havendo erro na Nota Fiscal/Fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à Contratada e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
et_source_item('et_ocs_163_2025',51,'8.5').
et_source_location('et_ocs_163_2025',51,pages([12])).
et_specification('et_ocs_163_2025',51,'mainframe_partition_migration','documented_item','8.5. Havendo erro na Nota Fiscal/Fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à Contratada e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
et_provenance('c163_2025_et_00051','et_ocs_163_2025',paragraphs([51])).
et_provenance_page('c163_2025_et_00051','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00051','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00052','ET 9','9. AJUSTES DE PAGAMENTOS').
clause_of('c163_2025_et_00052','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',52,'9. AJUSTES DE PAGAMENTOS').
et_source_item('et_ocs_163_2025',52,'9').
et_source_location('et_ocs_163_2025',52,pages([12])).
et_specification('et_ocs_163_2025',52,'mainframe_partition_migration','documented_item','9. AJUSTES DE PAGAMENTOS').
et_provenance('c163_2025_et_00052','et_ocs_163_2025',paragraphs([52])).
et_provenance_page('c163_2025_et_00052','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00052','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00053','ET 9.1','9.1. Na hipótese de a Contratada atrasar a execução do serviço de migração, ficará sujeita à aplicação de desconto de 2% sobre o valor total do serviço para cada dia corrido de atraso. ATI/DESET 12').
clause_of('c163_2025_et_00053','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',53,'9.1. Na hipótese de a Contratada atrasar a execução do serviço de migração, ficará sujeita à aplicação de desconto de 2% sobre o valor total do serviço para cada dia corrido de atraso. ATI/DESET 12').
et_source_item('et_ocs_163_2025',53,'9.1').
et_source_location('et_ocs_163_2025',53,pages([12])).
et_specification('et_ocs_163_2025',53,'mainframe_partition_migration','documented_item','9.1. Na hipótese de a Contratada atrasar a execução do serviço de migração, ficará sujeita à aplicação de desconto de 2% sobre o valor total do serviço para cada dia corrido de atraso. ATI/DESET 12').
et_provenance('c163_2025_et_00053','et_ocs_163_2025',paragraphs([53])).
et_provenance_page('c163_2025_et_00053','et_ocs_163_2025',pages([12])).
et_clause_scope('c163_2025_et_00053','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00054','ET 9.2','9.2. Os descontos efetuados no pagamento do serviço serão limitados em 30% de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, além da aplicação de desconto de 30%, a Contratada poderá incorrer nas penalidades previstas no CONTRATO.').
clause_of('c163_2025_et_00054','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',54,'9.2. Os descontos efetuados no pagamento do serviço serão limitados em 30% de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, além da aplicação de desconto de 30%, a Contratada poderá incorrer nas penalidades previstas no CONTRATO.').
et_source_item('et_ocs_163_2025',54,'9.2').
et_source_location('et_ocs_163_2025',54,pages([13])).
et_specification('et_ocs_163_2025',54,'mainframe_partition_migration','documented_item','9.2. Os descontos efetuados no pagamento do serviço serão limitados em 30% de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, além da aplicação de desconto de 30%, a Contratada poderá incorrer nas penalidades previstas no CONTRATO.').
et_provenance('c163_2025_et_00054','et_ocs_163_2025',paragraphs([54])).
et_provenance_page('c163_2025_et_00054','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00054','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00055','ET 10','10. PENALIDADES').
clause_of('c163_2025_et_00055','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',55,'10. PENALIDADES').
et_source_item('et_ocs_163_2025',55,'10').
et_source_location('et_ocs_163_2025',55,pages([13])).
et_specification('et_ocs_163_2025',55,'mainframe_partition_migration','documented_item','10. PENALIDADES').
et_provenance('c163_2025_et_00055','et_ocs_163_2025',paragraphs([55])).
et_provenance_page('c163_2025_et_00055','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00055','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00056','ET 10.1','10.1. Em caso de descumprimento parcial ou total do Contrato, a Contratada ficará sujeita às seguintes penalidades, garantida a prévia defesa, sem prejuízo da aplicação do disposto no artigo 83 da Lei nº 13.303/2016:').
clause_of('c163_2025_et_00056','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',56,'10.1. Em caso de descumprimento parcial ou total do Contrato, a Contratada ficará sujeita às seguintes penalidades, garantida a prévia defesa, sem prejuízo da aplicação do disposto no artigo 83 da Lei nº 13.303/2016:').
et_source_item('et_ocs_163_2025',56,'10.1').
et_source_location('et_ocs_163_2025',56,pages([13])).
et_specification('et_ocs_163_2025',56,'mainframe_partition_migration','documented_item','10.1. Em caso de descumprimento parcial ou total do Contrato, a Contratada ficará sujeita às seguintes penalidades, garantida a prévia defesa, sem prejuízo da aplicação do disposto no artigo 83 da Lei nº 13.303/2016:').
et_provenance('c163_2025_et_00056','et_ocs_163_2025',paragraphs([56])).
et_provenance_page('c163_2025_et_00056','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00056','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00057','ET 10.1.1','10.1.1. Advertência;').
clause_of('c163_2025_et_00057','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',57,'10.1.1. Advertência;').
et_source_item('et_ocs_163_2025',57,'10.1.1').
et_source_location('et_ocs_163_2025',57,pages([13])).
et_specification('et_ocs_163_2025',57,'mainframe_partition_migration','documented_item','10.1.1. Advertência;').
et_provenance('c163_2025_et_00057','et_ocs_163_2025',paragraphs([57])).
et_provenance_page('c163_2025_et_00057','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00057','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00058','ET 10.1.2','10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of('c163_2025_et_00058','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',58,'10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_163_2025',58,'10.1.2').
et_source_location('et_ocs_163_2025',58,pages([13])).
et_specification('et_ocs_163_2025',58,'mainframe_partition_migration','documented_item','10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_provenance('c163_2025_et_00058','et_ocs_163_2025',paragraphs([58])).
et_provenance_page('c163_2025_et_00058','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00058','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00059','ET 10.1.3','10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c163_2025_et_00059','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',59,'10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_163_2025',59,'10.1.3').
et_source_location('et_ocs_163_2025',59,pages([13])).
et_specification('et_ocs_163_2025',59,'mainframe_partition_migration','documented_item','10.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c163_2025_et_00059','et_ocs_163_2025',paragraphs([59])).
et_provenance_page('c163_2025_et_00059','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00059','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00060','ET 11','11. REAJUSTE').
clause_of('c163_2025_et_00060','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',60,'11. REAJUSTE').
et_source_item('et_ocs_163_2025',60,'11').
et_source_location('et_ocs_163_2025',60,pages([13])).
et_specification('et_ocs_163_2025',60,'mainframe_partition_migration','documented_item','11. REAJUSTE').
et_provenance('c163_2025_et_00060','et_ocs_163_2025',paragraphs([60])).
et_provenance_page('c163_2025_et_00060','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00060','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00061','ET 11.1','11.1. O contrato a ser firmado, por ter vigência inferior a um ano, não terá reajuste, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
clause_of('c163_2025_et_00061','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',61,'11.1. O contrato a ser firmado, por ter vigência inferior a um ano, não terá reajuste, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_163_2025',61,'11.1').
et_source_location('et_ocs_163_2025',61,pages([13])).
et_specification('et_ocs_163_2025',61,'mainframe_partition_migration','documented_item','11.1. O contrato a ser firmado, por ter vigência inferior a um ano, não terá reajuste, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_provenance('c163_2025_et_00061','et_ocs_163_2025',paragraphs([61])).
et_provenance_page('c163_2025_et_00061','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00061','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00062','ET 12','12. DOCUMENTAÇÃO PARA ACEITAÇÃO DAS PROPOSTAS DE PREÇO').
clause_of('c163_2025_et_00062','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',62,'12. DOCUMENTAÇÃO PARA ACEITAÇÃO DAS PROPOSTAS DE PREÇO').
et_source_item('et_ocs_163_2025',62,'12').
et_source_location('et_ocs_163_2025',62,pages([13])).
et_specification('et_ocs_163_2025',62,'mainframe_partition_migration','documented_item','12. DOCUMENTAÇÃO PARA ACEITAÇÃO DAS PROPOSTAS DE PREÇO').
et_provenance('c163_2025_et_00062','et_ocs_163_2025',paragraphs([62])).
et_provenance_page('c163_2025_et_00062','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00062','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00063','ET 12.1','12.1. No preço cotado devem estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of('c163_2025_et_00063','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',63,'12.1. No preço cotado devem estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_163_2025',63,'12.1').
et_source_location('et_ocs_163_2025',63,pages([13])).
et_specification('et_ocs_163_2025',63,'mainframe_partition_migration','documented_item','12.1. No preço cotado devem estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_provenance('c163_2025_et_00063','et_ocs_163_2025',paragraphs([63])).
et_provenance_page('c163_2025_et_00063','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00063','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00064','ET 12.2','12.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com o preço expresso em Reais (R$). ATI/DESET 13').
clause_of('c163_2025_et_00064','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',64,'12.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com o preço expresso em Reais (R$). ATI/DESET 13').
et_source_item('et_ocs_163_2025',64,'12.2').
et_source_location('et_ocs_163_2025',64,pages([13])).
et_specification('et_ocs_163_2025',64,'mainframe_partition_migration','documented_item','12.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com o preço expresso em Reais (R$). ATI/DESET 13').
et_provenance('c163_2025_et_00064','et_ocs_163_2025',paragraphs([64])).
et_provenance_page('c163_2025_et_00064','et_ocs_163_2025',pages([13])).
et_clause_scope('c163_2025_et_00064','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00065','ET 13','13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c163_2025_et_00065','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',65,'13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_163_2025',65,'13').
et_source_location('et_ocs_163_2025',65,pages([14])).
et_specification('et_ocs_163_2025',65,'mainframe_partition_migration','documented_item','13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c163_2025_et_00065','et_ocs_163_2025',paragraphs([65])).
et_provenance_page('c163_2025_et_00065','et_ocs_163_2025',pages([14])).
et_clause_scope('c163_2025_et_00065','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00066','ET 13.1','13.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no contrato e neste Anexo, por:').
clause_of('c163_2025_et_00066','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',66,'13.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no contrato e neste Anexo, por:').
et_source_item('et_ocs_163_2025',66,'13.1').
et_source_location('et_ocs_163_2025',66,pages([14])).
et_specification('et_ocs_163_2025',66,'mainframe_partition_migration','documented_item','13.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no contrato e neste Anexo, por:').
et_provenance('c163_2025_et_00066','et_ocs_163_2025',paragraphs([66])).
et_provenance_page('c163_2025_et_00066','et_ocs_163_2025',pages([14])).
et_clause_scope('c163_2025_et_00066','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00067','ET 13.1.1','13.1.1. No início da prestação dos serviços, a Contratada deverá designar um profissional que atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c163_2025_et_00067','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',67,'13.1.1. No início da prestação dos serviços, a Contratada deverá designar um profissional que atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_source_item('et_ocs_163_2025',67,'13.1.1').
et_source_location('et_ocs_163_2025',67,pages([14])).
et_specification('et_ocs_163_2025',67,'mainframe_partition_migration','documented_item','13.1.1. No início da prestação dos serviços, a Contratada deverá designar um profissional que atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_provenance('c163_2025_et_00067','et_ocs_163_2025',paragraphs([67])).
et_provenance_page('c163_2025_et_00067','et_ocs_163_2025',pages([14])).
et_clause_scope('c163_2025_et_00067','general').
contract_clause('contrato_ocs_163_2025','c163_2025_et_00068','ET 13.1.2','13.1.2. Antes de iniciar a prestação de serviço, o representante da Contratada e os profissionais responsáveis pela execução do serviço devem assinar termo de confidencialidade, conforme anexo. ATI/DESET 14').
clause_of('c163_2025_et_00068','contrato_ocs_163_2025').
et_source_paragraph('et_ocs_163_2025',68,'13.1.2. Antes de iniciar a prestação de serviço, o representante da Contratada e os profissionais responsáveis pela execução do serviço devem assinar termo de confidencialidade, conforme anexo. ATI/DESET 14').
et_source_item('et_ocs_163_2025',68,'13.1.2').
et_source_location('et_ocs_163_2025',68,pages([14])).
et_specification('et_ocs_163_2025',68,'mainframe_partition_migration','documented_item','13.1.2. Antes de iniciar a prestação de serviço, o representante da Contratada e os profissionais responsáveis pela execução do serviço devem assinar termo de confidencialidade, conforme anexo. ATI/DESET 14').
et_provenance('c163_2025_et_00068','et_ocs_163_2025',paragraphs([68])).
et_provenance_page('c163_2025_et_00068','et_ocs_163_2025',pages([14])).
et_clause_scope('c163_2025_et_00068','general').
et_document('et_ocs_163_2025','Contrato_OCS_163_2025.pdf','5c0c3ef891d24d2c78346e2f6e5db1c09dc16d61999181a7fb6948dcbc5ce4d0').
et_document_for_contract('et_ocs_163_2025','contrato_ocs_163_2025').
et_document_pdf_pages('et_ocs_163_2025',[8,9,10,11,12,13,14]).
et_document_link('et_ocs_163_2025','contrato_ocs_163_2025','c163_2025_main_00004').
annex_document_status('contrato_ocs_163_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_163_2025',2,'page_15',[15],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO II – PROPOSTA 15').
annex_source_unit('doc_ocs_163_2025',2,'page_16',[16],'PROPOSTA COMERCIAL ~ BNDES Confidencialidade O presente documento é de natureza proprietária e confidencial. Todos os dados aqui apresentados são fornecidos ao receptor, que concorda em manter todas as informações em sigilo e para uso exclusivo dos funcionários da empresa receptora. O receptor do presente documento concorda em informar aos atuais e futuros funcionários da empresa, que tomem posse ou venham a ter a proposta em mãos, da natureza confidencial deste caderno. O receptor concorda ainda em instruir todos os funcionários sobre a não divulgação de quaisquer informações relativas ao presente documento, exceção feita aos assuntos de conhecimento geral e disponíveis ao uso público. O receptor do documento concorda também que não fará cópias nem permitirá que outros façam cópias de qualquer porção do conteúdo contido neste documento, exceto para uso interno na empresa do próprio receptor.').
annex_source_unit('doc_ocs_163_2025',2,'page_17',[17],'Brasília, 15 de abril de 2025. AO BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL- BNDES A/C - Sr. Felipe Peixoto Cerqueira - ATI/DEGAT/GCON Ref.: E-mail do dia 08/04/2025, do Sr. Felipe Peixoto Cerqueira, Revalidação da Proposta. Prezado Senhor, Inicialmente queremos agradecer a oportunidade de apresentar a presente proposta comercial para Prestação de serviços de migração de dois Mainframes do modelo z14- ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU). As condições apresentadas nessa Proposta fazem parte do Escopo enviado no anexo do e-mail chamado "z16 MIG - Anexo 1 - Especificações Técnicas do Servico Migracao Mainframe" e em conversas tidas com o Senhor Sergio Oddone. Desde já nos colocamos à inteira disposição de todos para qualquer esclarecimento adicional que se faça necessário. Cordialmente, Docume nto assinado digitalm ente ~::-; ..:::''JI ELDER ROCHA PEREIRA VICENTE - Data: 16/ 04/2025 14:42:02-0300 Verifiq ue em https://val idar. iti .gov.br 4BEARS Informática Ltda Elder Rocha Pereira Vicente REPRESENTANTE LEGAL CPF: RG: www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 Edifício Prime Business Convenience, e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_source_unit('doc_ocs_163_2025',2,'page_18',[18],'Dados da empresa: RAZÃO SOCIAL: 4BEARS INFORMÁTICA LTDA CNPJ: 06.012.019/0001-34 Site: www.4bears.com.br E-mail: sales@4bears.com.br ENDEREÇO: SBS Quadra 02 Bloco E Lote 15 Salas 301 e 302 - Ed. Prime Business - Asa Sul. CEP 70.070-120, Cidade: Brasília, Estado: DF. Banco: Banco Bradesco (237) Agência: 1382 Conta Corrente: 219.219-5 REPRESENTANTE LEGAL: Elder Rocha Pereira Vicente CARGO: CTO - Chief Technology Officer CPF: RG: Contato: 11 / 011 www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_source_unit('doc_ocs_163_2025',2,'page_19',[19],'PROPOSTA COMERCIAL NOME DA EMPRESA: 4Bears Informática Ltda CNPJ: 06.012.019/0001-34 ENDEREÇO: SBS Quadra 02 Bloco E Lote 15 Salas: 301 e 302 - Ed. Prim Business -Asa Sul - Brasília - DF - CEP: 70.070-120. NOME DO CONTATO: Alexey Hora TELEFONE 11- / 11 E-MAIL: @4bears.com.br / sales@4bears.com.br www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_source_unit('doc_ocs_163_2025',2,'page_20',[20],'1) O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16): a. O Mainframe de Contingência deverá ser migrado integralmente antes do Mainframe Principal, de forma a testar e validar os procedimentos. b. As partições não produtivas do Mainframe de Principal deverão ser migradas antes da partição PRODUCAO. c. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção. 2) Deverá contemplar, pelo menos, as seguintes atividades: a. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes. b. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF). c. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16). d. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração. e. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16). f. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14 ). 3) O processo será iniciado depois que os novos Mainframe z16 estiverem conectados fisicamente aos periféricos (1 storage Hitachi VSP5200 e 1 fitoteca virtual (VTS) IBM TS7770) a. Nesse momento, ambos os Mainframes, atuais e novos, estarão ligados aos mesmos periféricos. Por isso, o número de conexões será limitado. 4) Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16). www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_source_unit('doc_ocs_163_2025',2,'page_21',[21],'PREÇOS Valor Total Serviço de migração do Mainframe de contingência R$ 37 .000,00 Serviço de migração do Mainframe principal R$ 37 .000,00 Valor Global R$ 74.000,00 Valor global: R$ 74.000,00 (setenta e quatro mil reais) com as seguintes condições: 1) Será feito por apenas 1 (um) profissional da 4BEARS, com experiência comprovada mínima de três anos de suporte ou administração de sistema operacional z/OS. 2) Os serviços serão executados de forma REMOTA. Validade da Proposta : 90 (noventa) dias a partir desta data. A empresa, por intermédio de seu representante legal, para todos os efeitos legais e administrativos, sob as penas da lei, DECLARA: 1) Todos os insumos estão incluídos no preço. 11) Que se responsabiliza pelas transações efetuadas em seu nome, assumindo como firmes e verdadeiras suas propostas e lances, inclusive os atos praticados diretamente ou por seu representante, não cabendo ao BNDES responsabilidade por eventuais danos decorrentes de uso indevido da senha, ainda que por terceiros. www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_source_unit('doc_ocs_163_2025',2,'page_22',[22],'Encerramento da Proposta de Preços: AO BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES Ref.: E-mail do dia 06/02/2025, do Sr. Sergio Oddone, Orçamento para atividade de migração dos mainframes do BNDES e E-mail do dia 08/04/2025, do Sr. Felipe Peixoto Cerqueira, Revalidação da Proposta. Prezado Senhor, Mais uma vez, agradecemos a oportunidade de apresentarmos a presente proposta de preços para Prestação de serviços de migração de dois Mainframes do modelo z14-ZR1 para dois Mainframes do modelo z16-A02, sendo um principal e outro em modo Capacity Backup (CBU). Pelo presente encerramos a apresentação da nossa proposta de preços para execução do objeto descrito acima. No aguardo do vosso pronunciamento, colocamo-nos a disposição para quaisquer esclarecimentos que se façam necessários. Brasília/DF, 15 de abril de 2025 4BEARS Informática Ltda Elder Rocha Pereira Vicente REPRESENTANTE LEGAL CPF: RG: www.4bears.com.br 0 Tamboré - SP Alameda Rio Negro, 503 Sala 2316 A 0 Brasília - DF SBS Quadra 2 Bloco E lote 15 e +55 11 2844 2299 23a andar Alphaville Barueri SP Cep 06454-000 e +55 61 332 10415 Edifício Prime Business Convenience, Salas 301 e 302 CEP 70.070-120 - Brasília - DF').
annex_document_status('contrato_ocs_163_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_163_2025',3,'page_23',[23],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. Exigência de comprovação de qualificação técnica. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET 23 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_163_2025',3,'page_24',[24],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. ATI/DESET 24 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_163_2025',3,'page_25',[25],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 25 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_163_2025',3,'page_26',[26],'Lista de Assinaturas Sistema SMD / Trâmite: 172271').
document_unit_parent('c163_2025_norm_0001','c163_2025_main_00004').
contract_provenance('c163_2025_norm_0001','doc_ocs_163_2025',paragraphs([4])).
contract_provenance_page('c163_2025_norm_0001','doc_ocs_163_2025',pages([1])).
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0001','1. OBJETO','1. OBJETO: Prestação de serviço de migração de dois equipamentos do tipo Mainframe modelo z14-ZR1 para dois equipamentos do tipo Mainframe modelo z16- A02, sendo um principal e outro em modo Capacity Backup (CBU), nas condições discriminadas no Termo de Referência e na Proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c163_2025_norm_0001','contrato_ocs_163_2025').
contract_legal_relation('c163_2025_norm_0001','duty_to_act','c163_2025_provider','perform_contracted_service','none','general').
contract_action_target('c163_2025_norm_0001','perform_contracted_service','mainframe_partition_migration').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c163_2025_lm_0001','duty_to_act').
instance_of('c163_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0001','c163_2025_norm_0001').
legal_moment_bearer('c163_2025_lm_0001','c163_2025_provider').
legal_moment_action('c163_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c163_2025_lm_0001','none').
legal_moment_part_of_agreement('c163_2025_lm_0001','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0001','duty_to_act','c163_2025_provider','perform_contracted_service').
document_unit_parent('c163_2025_norm_0002','c163_2025_main_00056').
contract_provenance('c163_2025_norm_0002','doc_ocs_163_2025',paragraphs([56])).
contract_provenance_page('c163_2025_norm_0002','doc_ocs_163_2025',pages([6])).
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0002','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Sr. Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço na ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, fica designado como substituto do Gestor o Sr. Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO.').
clause_of('c163_2025_norm_0002','contrato_ocs_163_2025').
contract_legal_relation('c163_2025_norm_0002','right_to_action','c163_2025_customer','audit_contract_execution','none','general').
contract_action_target('c163_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c163_2025_lm_0002','right_to_action').
instance_of('c163_2025_lm_0002','sc_entitlement').
legal_moment_source('c163_2025_lm_0002','c163_2025_norm_0002').
legal_moment_bearer('c163_2025_lm_0002','c163_2025_customer').
legal_moment_action('c163_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c163_2025_lm_0002','none').
legal_moment_part_of_agreement('c163_2025_lm_0002','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0002','right_to_action','c163_2025_customer','audit_contract_execution').
document_unit_parent('c163_2025_norm_0003','c163_2025_main_00050').
contract_provenance('c163_2025_norm_0003','doc_ocs_163_2025',paragraphs([50])).
contract_provenance_page('c163_2025_norm_0003','doc_ocs_163_2025',pages([5])).
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0003','7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c163_2025_norm_0003','contrato_ocs_163_2025').
contract_legal_relation('c163_2025_norm_0003','duty_to_act','c163_2025_provider','maintain_confidentiality_of_customer_information','if_access_to_confidential_information','general').
contract_action_target('c163_2025_norm_0003','maintain_confidentiality_of_customer_information','customer_confidential_information').
action_type('maintain_confidentiality_of_customer_information').
action_label('maintain_confidentiality_of_customer_information','maintain confidentiality of customer information').
instance_of('c163_2025_lm_0003','duty_to_act').
instance_of('c163_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0003','c163_2025_norm_0003').
legal_moment_bearer('c163_2025_lm_0003','c163_2025_provider').
legal_moment_action('c163_2025_lm_0003','maintain_confidentiality_of_customer_information').
legal_moment_condition('c163_2025_lm_0003','if_access_to_confidential_information').
legal_moment_part_of_agreement('c163_2025_lm_0003','contrato_ocs_163_2025').
document_unit_parent('c163_2025_norm_0004','c163_2025_et_00015').
et_provenance('c163_2025_norm_0004','et_ocs_163_2025',paragraphs([15])).
et_provenance_page('c163_2025_norm_0004','et_ocs_163_2025',pages([9])).
et_clause_scope('c163_2025_norm_0004','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0004','ET 3.1','3.1. O serviço consiste na configuração e transferência das 5 partições dos Mainframes atuais (z14), listadas no item 2.5 para os novos Mainframes (z16).').
clause_of('c163_2025_norm_0004','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0004','duty_to_act','c163_2025_provider','migrate_mainframe_partitions','none','general').
et_action_target('c163_2025_norm_0004','migrate_mainframe_partitions','customer_mainframe_partitions').
action_type('migrate_mainframe_partitions').
action_label('migrate_mainframe_partitions','migrate mainframe partitions').
instance_of('c163_2025_lm_0004','duty_to_act').
instance_of('c163_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0004','c163_2025_norm_0004').
legal_moment_bearer('c163_2025_lm_0004','c163_2025_provider').
legal_moment_action('c163_2025_lm_0004','migrate_mainframe_partitions').
legal_moment_condition('c163_2025_lm_0004','none').
legal_moment_part_of_agreement('c163_2025_lm_0004','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0004','duty_to_act','c163_2025_provider','migrate_mainframe_partitions').
document_unit_parent('c163_2025_norm_0005','c163_2025_et_00020').
et_provenance('c163_2025_norm_0005','et_ocs_163_2025',paragraphs([20])).
et_provenance_page('c163_2025_norm_0005','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0005','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0005','ET 3.2.1','3.2.1. Configuração das 5 partições (LPARes) na HMC dos novos Mainframes.').
clause_of('c163_2025_norm_0005','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0005','duty_to_act','c163_2025_provider','configure_hmc_partitions','none','general').
et_action_target('c163_2025_norm_0005','configure_hmc_partitions','customer_mainframe_partitions').
action_type('configure_hmc_partitions').
action_label('configure_hmc_partitions','configure hmc partitions').
instance_of('c163_2025_lm_0005','duty_to_act').
instance_of('c163_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0005','c163_2025_norm_0005').
legal_moment_bearer('c163_2025_lm_0005','c163_2025_provider').
legal_moment_action('c163_2025_lm_0005','configure_hmc_partitions').
legal_moment_condition('c163_2025_lm_0005','none').
legal_moment_part_of_agreement('c163_2025_lm_0005','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0005','duty_to_act','c163_2025_provider','configure_hmc_partitions').
document_unit_parent('c163_2025_norm_0006','c163_2025_et_00021').
et_provenance('c163_2025_norm_0006','et_ocs_163_2025',paragraphs([21])).
et_provenance_page('c163_2025_norm_0006','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0006','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0006','ET 3.2.2','3.2.2. Alteração e geração de novas versões dos arquivos de configuração de hardware (IOCDS) e lógica (IODF).').
clause_of('c163_2025_norm_0006','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0006','duty_to_act','c163_2025_provider','alter_hardware_and_logical_configuration_files','none','general').
et_action_target('c163_2025_norm_0006','alter_hardware_and_logical_configuration_files','customer_mainframe_configuration_files').
action_type('alter_hardware_and_logical_configuration_files').
action_label('alter_hardware_and_logical_configuration_files','alter hardware and logical configuration files').
instance_of('c163_2025_lm_0006','duty_to_act').
instance_of('c163_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0006','c163_2025_norm_0006').
legal_moment_bearer('c163_2025_lm_0006','c163_2025_provider').
legal_moment_action('c163_2025_lm_0006','alter_hardware_and_logical_configuration_files').
legal_moment_condition('c163_2025_lm_0006','none').
legal_moment_part_of_agreement('c163_2025_lm_0006','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0006','duty_to_act','c163_2025_provider','alter_hardware_and_logical_configuration_files').
document_unit_parent('c163_2025_norm_0007','c163_2025_et_00022').
et_provenance('c163_2025_norm_0007','et_ocs_163_2025',paragraphs([22])).
et_provenance_page('c163_2025_norm_0007','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0007','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0007','ET 3.2.3','3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16).').
clause_of('c163_2025_norm_0007','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0007','duty_to_act','c163_2025_provider','deactivate_and_activate_mainframe_partitions','none','general').
et_action_target('c163_2025_norm_0007','deactivate_and_activate_mainframe_partitions','customer_mainframe_partitions').
action_type('deactivate_and_activate_mainframe_partitions').
action_label('deactivate_and_activate_mainframe_partitions','deactivate and activate mainframe partitions').
instance_of('c163_2025_lm_0007','duty_to_act').
instance_of('c163_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0007','c163_2025_norm_0007').
legal_moment_bearer('c163_2025_lm_0007','c163_2025_provider').
legal_moment_action('c163_2025_lm_0007','deactivate_and_activate_mainframe_partitions').
legal_moment_condition('c163_2025_lm_0007','none').
legal_moment_part_of_agreement('c163_2025_lm_0007','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0007','duty_to_act','c163_2025_provider','deactivate_and_activate_mainframe_partitions').
document_unit_parent('c163_2025_norm_0008','c163_2025_et_00023').
et_provenance('c163_2025_norm_0008','et_ocs_163_2025',paragraphs([23])).
et_provenance_page('c163_2025_norm_0008','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0008','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0008','ET 3.2.4','3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração.').
clause_of('c163_2025_norm_0008','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0008','duty_to_act','c163_2025_provider','monitor_migrated_production_environment','none','general').
et_action_target('c163_2025_norm_0008','monitor_migrated_production_environment','customer_production_environment').
action_type('monitor_migrated_production_environment').
action_label('monitor_migrated_production_environment','monitor migrated production environment').
instance_of('c163_2025_lm_0008','duty_to_act').
instance_of('c163_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0008','c163_2025_norm_0008').
legal_moment_bearer('c163_2025_lm_0008','c163_2025_provider').
legal_moment_action('c163_2025_lm_0008','monitor_migrated_production_environment').
legal_moment_condition('c163_2025_lm_0008','none').
legal_moment_part_of_agreement('c163_2025_lm_0008','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0008','duty_to_act','c163_2025_provider','monitor_migrated_production_environment').
document_unit_parent('c163_2025_norm_0009','c163_2025_et_00024').
et_provenance('c163_2025_norm_0009','et_ocs_163_2025',paragraphs([24])).
et_provenance_page('c163_2025_norm_0009','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0009','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0009','ET 3.2.5','3.2.5. Verificação do correto funcionamento de todas as portas Ethernet e FICON dos novos Mainframes (z16).').
clause_of('c163_2025_norm_0009','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0009','duty_to_act','c163_2025_provider','verify_mainframe_ports','none','general').
et_action_target('c163_2025_norm_0009','verify_mainframe_ports','customer_mainframe_ports').
action_type('verify_mainframe_ports').
action_label('verify_mainframe_ports','verify mainframe ports').
instance_of('c163_2025_lm_0009','duty_to_act').
instance_of('c163_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0009','c163_2025_norm_0009').
legal_moment_bearer('c163_2025_lm_0009','c163_2025_provider').
legal_moment_action('c163_2025_lm_0009','verify_mainframe_ports').
legal_moment_condition('c163_2025_lm_0009','none').
legal_moment_part_of_agreement('c163_2025_lm_0009','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0009','duty_to_act','c163_2025_provider','verify_mainframe_ports').
document_unit_parent('c163_2025_norm_0010','c163_2025_et_00025').
et_provenance('c163_2025_norm_0010','et_ocs_163_2025',paragraphs([25])).
et_provenance_page('c163_2025_norm_0010','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0010','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0010','ET 3.2.6','3.2.6. Caso seja identificado algum problema que impeça a correta operação das partições nos novos Mainframes (z16), as partições deverão ser retornadas para os Mainframes antigos (z14).').
clause_of('c163_2025_norm_0010','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0010','duty_to_act','c163_2025_provider','rollback_mainframe_partitions','if_migrated_partitions_cannot_operate_correctly','general').
et_action_target('c163_2025_norm_0010','rollback_mainframe_partitions','customer_mainframe_partitions').
action_type('rollback_mainframe_partitions').
action_label('rollback_mainframe_partitions','rollback mainframe partitions').
instance_of('c163_2025_lm_0010','duty_to_act').
instance_of('c163_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0010','c163_2025_norm_0010').
legal_moment_bearer('c163_2025_lm_0010','c163_2025_provider').
legal_moment_action('c163_2025_lm_0010','rollback_mainframe_partitions').
legal_moment_condition('c163_2025_lm_0010','if_migrated_partitions_cannot_operate_correctly').
legal_moment_part_of_agreement('c163_2025_lm_0010','contrato_ocs_163_2025').
document_unit_parent('c163_2025_norm_0011','c163_2025_et_00010').
document_unit_parent('c163_2025_norm_0011','c163_2025_et_00018').
document_unit_parent('c163_2025_norm_0011','c163_2025_et_00022').
document_unit_parent('c163_2025_norm_0011','c163_2025_et_00023').
et_provenance('c163_2025_norm_0011','et_ocs_163_2025',paragraphs([10,18,22,23])).
et_provenance_page('c163_2025_norm_0011','et_ocs_163_2025',pages([9,10])).
et_clause_scope('c163_2025_norm_0011','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0011','ET 2.5 / ET 3.1.3 / ET 3.2.3 / ET 3.2.4','2.5. As seguintes partições (LPARes) estão em uso: • TESTE1 – Partição de teste 1 • TESTE2 – Partição de teste 2 (Laboratório) • DESENV – Partição de desenvolvimento • HOMOLOG – Partição de homologação • PRODUCAO – Partição de produção 3.1.3. A partição PRODUCAO do Mainframe Principal deverá ser migrada em horário fora do expediente, podendo, a critério do BNDES, ser executada durante o final de semana para evitar impacto com os sistemas em produção. 3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16). 3.2.4. Acompanhamento do ambiente de produção por pelo menos 2 dias úteis após a sua migração.').
clause_of('c163_2025_norm_0011','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0011','duty_to_act','c163_2025_provider','operate_production_environment','none','general').
et_action_target('c163_2025_norm_0011','operate_production_environment','customer_production_environment').
action_type('operate_production_environment').
action_label('operate_production_environment','operate production environment').
instance_of('c163_2025_lm_0011','duty_to_act').
instance_of('c163_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0011','c163_2025_norm_0011').
legal_moment_bearer('c163_2025_lm_0011','c163_2025_provider').
legal_moment_action('c163_2025_lm_0011','operate_production_environment').
legal_moment_condition('c163_2025_lm_0011','none').
legal_moment_part_of_agreement('c163_2025_lm_0011','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0011','duty_to_act','c163_2025_provider','operate_production_environment').
document_unit_parent('c163_2025_norm_0012','c163_2025_et_00022').
document_unit_parent('c163_2025_norm_0012','c163_2025_et_00035').
document_unit_parent('c163_2025_norm_0012','c163_2025_et_00036').
document_unit_parent('c163_2025_norm_0012','c163_2025_et_00039').
et_provenance('c163_2025_norm_0012','et_ocs_163_2025',paragraphs([22,35,36,39])).
et_provenance_page('c163_2025_norm_0012','et_ocs_163_2025',pages([10,11])).
et_clause_scope('c163_2025_norm_0012','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0012','ET 3.2.3 / ET 5.1 / ET 5.2 / ET 6.1','3.2.3. Desativação das partições nos Mainframes atuais (z14) e ativação (IPL) nos novos Mainframes (z16). 5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917. 5.2. A prestação de serviço para o Mainframe de contingência deve ser realizada no datacenter alternativo do BNDES, que atualmente é na Tivit – Estr. dos Bandeirantes, 6.1. A Contratada deverá apresentar, em até 10 dias corridos, a partir da assinatura do contrato, a comprovação da experiência dos profissionais que realizarão as atividades descritas na seção 3, através de apresentação de seus currículos, acompanhados de documentos idôneos comprobatórios do perfil mínimo exigido.').
clause_of('c163_2025_norm_0012','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0012','duty_to_act','c163_2025_provider','allocate_staff_with_it_asset_access_at_bank','none','general').
et_action_target('c163_2025_norm_0012','allocate_staff_with_it_asset_access_at_bank','customer_it_assets').
action_type('allocate_staff_with_it_asset_access_at_bank').
action_label('allocate_staff_with_it_asset_access_at_bank','allocate staff with it asset access at bank').
instance_of('c163_2025_lm_0012','duty_to_act').
instance_of('c163_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0012','c163_2025_norm_0012').
legal_moment_bearer('c163_2025_lm_0012','c163_2025_provider').
legal_moment_action('c163_2025_lm_0012','allocate_staff_with_it_asset_access_at_bank').
legal_moment_condition('c163_2025_lm_0012','none').
legal_moment_part_of_agreement('c163_2025_lm_0012','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0012','duty_to_act','c163_2025_provider','allocate_staff_with_it_asset_access_at_bank').
document_unit_parent('c163_2025_norm_0013','c163_2025_et_00035').
et_provenance('c163_2025_norm_0013','et_ocs_163_2025',paragraphs([35])).
et_provenance_page('c163_2025_norm_0013','et_ocs_163_2025',pages([11])).
et_clause_scope('c163_2025_norm_0013','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0013','ET 5.1','5.1. A prestação de serviço para o Mainframe principal deve ser realizada no datacenter principal do BNDES, situado na Avenida República do Chile nº 100 – Centro – Rio de Janeiro – RJ, CEP 20031-917.').
clause_of('c163_2025_norm_0013','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0013','duty_to_act','c163_2025_provider','perform_on_site_service','none','general').
et_action_target('c163_2025_norm_0013','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c163_2025_lm_0013','duty_to_act').
instance_of('c163_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c163_2025_lm_0013','c163_2025_norm_0013').
legal_moment_bearer('c163_2025_lm_0013','c163_2025_provider').
legal_moment_action('c163_2025_lm_0013','perform_on_site_service').
legal_moment_condition('c163_2025_lm_0013','none').
legal_moment_part_of_agreement('c163_2025_lm_0013','contrato_ocs_163_2025').
legal_relation_instance('c163_2025_norm_0013','duty_to_act','c163_2025_provider','perform_on_site_service').
document_unit_parent('c163_2025_norm_0014','c163_2025_et_00028').
et_provenance('c163_2025_norm_0014','et_ocs_163_2025',paragraphs([28])).
et_provenance_page('c163_2025_norm_0014','et_ocs_163_2025',pages([10])).
et_clause_scope('c163_2025_norm_0014','general').
contract_clause('contrato_ocs_163_2025','c163_2025_norm_0014','ET 3.4','3.4. Após a migração com sucesso das cinco partições, será feita pelo BNDES a transferência das conexões (FICON, Ethernet) restantes dos Mainframes atuais (z14) para os novos Mainframes (z16).').
clause_of('c163_2025_norm_0014','contrato_ocs_163_2025').
et_legal_relation('c163_2025_norm_0014','duty_to_act','c163_2025_customer','transfer_remaining_mainframe_connections','after_successful_partition_migration','general').
et_action_target('c163_2025_norm_0014','transfer_remaining_mainframe_connections','customer_mainframe_connections').
action_type('transfer_remaining_mainframe_connections').
action_label('transfer_remaining_mainframe_connections','transfer remaining mainframe connections').
instance_of('c163_2025_lm_0014','duty_to_act').
instance_of('c163_2025_lm_0014','sc_burden_or_lack').
legal_moment_source('c163_2025_lm_0014','c163_2025_norm_0014').
legal_moment_bearer('c163_2025_lm_0014','c163_2025_customer').
legal_moment_action('c163_2025_lm_0014','transfer_remaining_mainframe_connections').
legal_moment_condition('c163_2025_lm_0014','after_successful_partition_migration').
legal_moment_part_of_agreement('c163_2025_lm_0014','contrato_ocs_163_2025').
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Níveis mínimos de serviços estabelecidos e previsão de ajustes de pagamento e penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. Exigência de comprovação de qualificação técnica.','Contratada').
contract_risk_allocation_source('risk_163_2025_001','doc_ocs_163_2025',23,102).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de assistência técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_163_2025_002','doc_ocs_163_2025',23,103).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de assistência técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_163_2025_003','doc_ocs_163_2025',23,202).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_163_2025_004','doc_ocs_163_2025',23,203).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_163_2025_005','doc_ocs_163_2025',24,102).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_006','Risco da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Planejamento orçamentário.','BNDES').
contract_risk_allocation_source('risk_163_2025_006','doc_ocs_163_2025',24,202).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_007','Risco Técnico e/ou Operacional','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação da solução.','01. Mapeamento de customizações e planejamento das ações de implementação.','BNDES').
contract_risk_allocation_source('risk_163_2025_007','doc_ocs_163_2025',24,302).
contract_risk_allocation('contrato_ocs_163_2025','risk_163_2025_008','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_163_2025_008','doc_ocs_163_2025',25,102).
