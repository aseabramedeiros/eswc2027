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

% === ABox: OCS 052/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_052_2026','Contrato_OCS_052_2026.pdf','22983bec84975a17ebd7019aa0135e17bbdc6d0afcb6c9eabe82f2589003637f',22).
fkm_document_for_contract('doc_ocs_052_2026','contrato_ocs_052_2026').
source_page('doc_ocs_052_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP CONTRATO OCS Nº 0052/2026 CONTRATO SAP Nº 4400006880 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E FUTURE TECHNOLOGIES INFORMÁTICA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e FUTURE TECHNOLOGIES INFORMÁTICA LTDA, domiciliada em Rua Afrânio Melo Franco Nº 333 – SALAS 104A à 109A - Bloco A – Quitandinha – Petrópolis – Rio de Janeiro - CEP 25.651-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.933.257/0001-69, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 019/2026 - BNDES, com fulcro no Art. 29, incisos II, da Lei 13.303/2016. autorizado em 05/02/2026, por intermédio da IP ATI/DESET nº 004/2026, de 29/01/2026, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1. OBJETO: Contratação de subscrição de uso, atualização e suporte técnico especializado para solução de antivírus Symantec Endpoint Protection para servidores Windows, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 33.700,15 (trinta e três mil e setecentos reais e quinze centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 09/03/2026.').
source_page('doc_ocs_052_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: I. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. O descumprimento de tal prazo sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato; II. advertência; III. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos').
source_page('doc_ocs_052_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração; e I. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. 5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
source_page('doc_ocs_052_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
source_page('doc_ocs_052_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
source_page('doc_ocs_052_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo. 8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 9. GESTÃO: Fica designado Gestor o Coordenador de Serviço da Gerência de Produção e Continuidade de TI, da ATI (ATI/DESET/GPRO), função atualmente exercida pelo funcionário Alexandre Britto Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E em caso de ausência do gestor, seu substituto, Daniel da Cunha Schmidt. 10. FORO: Cidade do Rio de Janeiro. 11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento. 11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES FUTURE TECHNOLOGIES INFORMÁTICA LTDA.').
source_page('doc_ocs_052_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP TESTEMUNHAS: _________________________________ ________________________________').
source_page('doc_ocs_052_2026',8,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET ANEXO I - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de subscrição de uso, atualização e suporte técnico especializado de Symantec Endpoint Protection (SEP) para servidores, conforme as condições constantes destas Especificações Técnicas e de seus Anexos. 1.2. A renovação se refere a 315 licenças de Symantec Endpoint Protection versão 14 ou superior, para servidores Windows Server 2008 R2 64 bits e versões superiores, pelo período de 12 (doze) meses, sem possibilidade de renovação. 2. CONSIDERAÇÕES GERAIS 2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES. 2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato. 2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada. 2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato. ATI/DESET Página 1 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',9,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada. 2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. 2.7. O BNDES poderá solicitar reuniões com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato. 3. AMBIENTE TECNOLÓGICO DO BNDES 3.1. O BNDES utiliza o Symantec Endpoint Protection (SEP) para proteção de servidores físicos e virtuais. 3.2. O BNDES utiliza a plataforma VMware vSphere (VMware ESXi) de virtualização para sustentar seus servidores virtuais. 4. DESCRIÇÃO DO OBJETO 4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP. 4.2. O serviço de suporte técnico inclui as atualizações da base de dados de ameaças conhecidas e heurísticas para detecção de ameaças desconhecidas. 4.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência de severidade crítica (1), inclusive em feriados e fins de semana. 4.4. A tabela abaixo caracteriza o nível de serviço de acordo com a severidade da ocorrência: ATI/DESET Página 2 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',10,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET Severidade Descrição Tempo de atendimento Disponibilidade: 24x7 Produto indisponível causando impactos Crítica (1) no ambiente de produção. Início de atendimento: em até 1 (uma) hora. Disponibilidade: horário comercial Funcionalidade do produto severamente Alta (2) limitada, causando impactos ao negócio. Início de atendimento: em até 2 (duas) horas. Disponibilidade: horário A maior parte das funcionalidades do comercial Média (3) produto estão disponíveis com baixo impacto ao negócio. Início de atendimento: em até 4 (horas). Disponibilidade: Horário Produto funcionando com problemas comercial menores. Baixa (4) Início de atendimento: em 1 (um) dia. 4.5. O serviço de suporte técnico inclui o acesso pleno ao Portal de Suporte e Base de Conhecimento do fabricante. 4.6. Os manuais e demais documentações devem estar disponíveis para consulta do BNDES pela internet ou serem enviadas em formato digital. As documentações devem ser atualizadas sempre que forem lançadas novas versões, sem ônus adicional ao BNDES. 4.7. A renovação da subscrição deve ser ativada de forma centralizada e sem a necessidade de instalação de novo software nos servidores do BNDES. 5. PRAZOS, CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS 5.1. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. ATI/DESET Página 3 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',11,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 5.2. Após o recebimento da documentação que comprova que a renovação foi efetivada, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório. 5.3. A equipe técnica do BNDES, sempre que julgar necessário, realizará consultas ao sítio do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5.4. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da entrega aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 6. PENALIDADES 6.1. O descumprimento do prazo estabelecido no item 5.1 sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato. 6.2. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: 6.2.1. Advertência; 6.2.2. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração; 6.2.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. ATI/DESET Página 4 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',12,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 6.3. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 7. VIGÊNCIA CONTRATUAL 7.1. A vigência do Contrato será de 12 (doze) meses, sem possibilidade de renovação, a contar da data de sua assinatura ou de 09/03/2026, o que ocorrer por último. 8. CONDIÇÕES DE PAGAMENTO 8.1. O pagamento do valor referente a subscrição de uso, atualização e suporte técnico especializado da solução será efetuado em uma parcela anual e ocorrerá após a emissão do “Termo de Recebimento Definitivo” (subitem 5.4). 8.2. A fatura será analisada pelo Gestor do respectivo Contrato ou por membros da equipe técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir nova fatura com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 8.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 9. GARANTIA CONTRATUAL 9.1. Devido ao valor desta contratação, não será exigida da Contratada a prestação de garantia contratual. 10. CONFIDENCIALIDADE ATI/DESET Página 5 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',13,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 10.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. 11. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 11.1. Além de outras obrigações estabelecidas nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada: 11.1.1. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES; 11.1.2. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; 11.1.3. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato; 11.1.4. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade; 11.1.5. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato; 11.1.6. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato; 11.1.7. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; ATI/DESET Página 6 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',14,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 11.1.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato; 11.1.9. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes; 11.1.10. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo; 11.1.11. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores. ATI/DESET Página 7 de 7 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçaves David Silva Boechat ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',15,'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 Proposta comercial no: 2026101-01 Rio de Janeiro, 28 de janeiro de 2026. Ao BNDS - BANCO NACIONAL DE DESENVOLVIMENTO SOCIAL. Prezado(a), Segue nossa proposta comercial para aquisição do(s) produto(s)/serviço(s) listado(s) abaixo: Valor Total Item Descrição Quant. R$ 01 Endpoint Protection, Subscription License with Support, AGG-SES – SUB 100-499 Devices, 1Y * 315 R$ 33.700,15 Total R$ 33.700,15 *Suporte do Fabricante Condições comerciais Forma de pagamento: À vista Validade da proposta: 28/02/2026 Prazo de entrega: Em até 10 dias após a emissão da ordem de compra. Observações: Impostos e taxas já inclusos. Atenciosamente, André Luis Ribeiro Alo Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
source_page('doc_ocs_052_2026',16,'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 A Future Pioneira no mercado brasileiro de Segurança da Informação, possuímos uma sólida base de clientes, distribuídos em diversos portes e seguimentos, atendendo desde grandes empresas públicas e privadas, até empresas de médio porte. Atuando sempre com ferramentas líderes e fabricantes reconhecidos, temos uma equipe altamente qualificada e estamos preparados para entender e endereçar os desafios de nossos clientes, atendendo de forma consultiva e apoiando as empresas nos crescentes desafios relacionados à Segurança da Informação. Com um modelo adaptável, atendemos tanto os clientes que desejam realizar apenas compras tradicionais (aquisição de produtos, implantação e treinamento), quanto àqueles que entendem a Segurança da Informação como um serviço essencial e optam pela contratação de SLA (produtos e serviços entregues como uma única solução), podendo desta forma focar na estratégia e em seu negócio. Com isso mantemos uma empresa sustentável e sempre pronta a apoiar nossos clientes. Nossas Soluções Entendemos que cada componente do ecossistema de TI precisa ser protegido de forma planejada e ordenada. Neste sentido, baseamos nossa estratégia de defesa em três pilares: Planejamento, Proteção e Resposta, distribuídos em oito soluções completas. Planejamento § Adequação às leis e normas No pilar de Planejamento, através de nossa solução de Adequação às Leis e Normas, analisamos o ambiente do cliente com base nas principais Leis, Normas e Frameworks de mercado, identificamos seu nível atual de maturidade, entendemos seus objetivos de curto, médio e longo prazo, e, com isso, o apoiamos a traçar um roadmap de segurança, baseando- nos nas suas necessidades e orçamento. Proteção No pilar de Proteção, aplicamos o modelo de defesa em profundidade, diluindo o orçamento do cliente entre cinco diferentes camadas, evitando assim que o comprometimento de uma linha de defesa deixe o ambiente totalmente desprotegido. § Proteção de Usuários Devido à evolução do ecossistema de T.I., além dos seus colaboradores, clientes e parceiros de negócio tornaram-se usuários dos sistemas de informação das companhias. Este cenário, em conjunto com o advento do trabalho remoto, faz com que os usuários estejam por todas as partes (dentro da empresa, mas também em suas respectivas casas, cybercafés, ou mesmo dentro de outras companhias). Assim, uma solução completa de segurança da informação deve proteger os usuários onde quer que eles estejam. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
source_page('doc_ocs_052_2026',17,'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 § Proteção das Informações Com a evolução dos modelos de negócio, cada vez mais digitais, a informação consolidou-se como o bem mais valioso da maioria das empresas. Entretanto, agora elas podem estar armazenadas em seu data center, em uma nuvem pública ou mesmo em um dispositivo pessoal de seu colaborador. A Future utiliza toda a sua experiência para apoiar seus clientes a proteger suas informações mais críticas durante todo seu ciclo de vida, desde sua criação até seu descarte. § Proteção dos Meios de Comunicação A evolução tecnológica e a demanda crescente por mobilidade muda a cada dia os limites dos perímetros conhecidos. Agora, além de proteger a rede tradicional, os gestores de T.I. e de Segurança da Informação direcionam sua atenção para as redes wi-fi, redes OT e IoT, e principalmente para a nuvem. Assim, para proteger a comunicação é necessário ir muito além de comprar apenas um NGFW. § Proteção dos Dispositivos Foi-se o tempo em que proteger os desktops e os servidores corporativos garantiam a proteção do parque computacional de uma empresa, ou que a instalação de um antimalware protegia um dispositivo. Hoje em dia BYOD já é uma realidade, assim como o uso de dispositivos OT, IoT e IaaS (infraestrutura como serviço). Por outro lado, ferramentas tradicionais antimalware não são capazes de parar ataques direcionados e ameaças avançadas. § Proteção das Aplicações Devido a transformação digital as aplicações corporativas ganham cada vez mais espaço nas reuniões executivas. De modo geral, o negócio de uma companhia está baseado nestas aplicações ou, minimamente, depende delas para operar em termos de gestão, logística, entre outros. Assim, proteger as aplicações de negócio tornou-se vital para as companhias. Resposta § Gestão de Ameaças Muitas empresas abordam a gestão das ameaças através de processos pontuais, tais como varreduras de vulnerabilidades, testes de invasão ou monitoração de incidentes. A Future propõe a seus clientes uma abordagem completa sobre o tema, unindo Gestão de Riscos e a Gestão dos Incidentes, com todos os seus subprocessos, para garantir uma visão 360o sobre o tema. § Gestão da Continuidade do Negócio Uma vez que o negócio das empresas está cada vez mais dependente de seus sistemas de informação, garantir a operação adequada destes sistemas muitas vezes é garantir a própria continuidade do negócio. Entretanto, isso supõe um grande desafio, uma vez que, além de tecnologia, envolve processos e pessoas. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
source_page('doc_ocs_052_2026',18,'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 Camadas de Serviço Através de nossas duas avançadas centrais de inteligência (SIC), provemos aos nossos clientes uma abordagem completa de serviços de segurança para todas as nossas soluções, distribuída em cinco camadas. Com processos e sistemas alinhados com as práticas do ITIL e do PMI, e uma equipe de especialistas certificados e experientes, tais centrais operam em regime 24 x 7 x 365, com infraestrutura redundante que atende aos mais rígidos padrões de operação de TI. Mantendo o viés da flexibilidade, nossos clientes podem contratar uma das camadas ou combiná-las do modo mais adequado ao atendimento de suas necessidades. Suporte Operação Proatividade Preditividade Consultoria § Suporte Com profissionais certificados nas principais tecnologias do mercado, incluindo aquelas que não são comercializadas pela Future, garantimos o suporte aos ativos de segurança através de um sistema de Service Desk completo. Com abertura de chamados online, níveis de severidade, SLA e ampla base de conhecimento, solucionamos problemas e realizamos a manutenção preventiva e evolutiva do ambiente operacional, além da atualização constante das versões dos produtos gerenciados, o que minimiza os impactos das mudanças, garantindo a segurança e a continuidade dos negócios. § Operação A fim de endereçar um dos principais desafios das empresas atualmente, a escassez de mão de obra própria, temos equipes altamente especializadas para garantir o funcionamento das tecnologias de proteção de segurança, de forma padronizada e em regime 24x7x365. Assim, nossos clientes podem focar seu time nos níveis tático e estratégico, garantindo a excelência de seu negócio enquanto garantimos a segurança das suas informações. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
source_page('doc_ocs_052_2026',19,'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 § Proatividade A inclusão da camada de proatividade às anteriores eleva o nível do serviço ao que é conhecido como Serviço Gerenciado. Atuando de forma proativa, analisamos constantemente o ambiente de nossos clientes e seus mecanismos de proteção. Assim, graças a todo o conhecimento gerado por nossa equipe de pesquisas, garantimos a adequação às boas práticas de mercado, aumentando a capacidade de resposta aos incidentes e mantendo o ambiente de nossos clientes seguro. § Preditividade A inclusão da camada de preditividade agrega inteligência avançada à central de operação de segurança (SOC) a transformando em uma central de inteligência de segurança (SIC). A análise das ameaças e incidentes globais provê ao nosso time a capacidade de antever eventuais ataques aos nossos clientes, podendo desta forma implantar controles compensatórios emergenciais em casos de necessidade. § Consultoria A quinta camada, a de consultoria, objetiva apoiar o cliente na definição das melhores estratégias de segurança para seu ambiente. Integrado ao SIC, nosso time de consultoria está diretamente relacionado com os profissionais que melhor entendem de cyber defesa e de cyber ataque, garantindo que nossos clientes tenham uma arquitetura adequada para proteção e resposta às ameaças. Parceiros Focados em entregar soluções completas e mantendo sempre um padrão de excelência, trabalhamos com grandes marcas e fabricantes inovadores, buscando sempre produtos que agreguem valor aos nossos serviços. Assim, possibilitamos aos nossos clientes desenvolver seus negócios em um ambiente mais seguro. Seja cliente Future e tenha sempre com quem contar! As informações contidas nesta proposta e em seus anexos são consideradas confidenciais, sendo expressamente proibida a divulgação de seu conteúdo e dos dados tratados direta e indiretamente neste processo. As partes assumem o compromisso de não divulgar a terceiros, nem dar destinação diversa a tais informações, que não seja para os fins deste processo. A proposta só deve ser divulgada para fins de avaliação de seu conteúdo, a fim de aprovação do objeto da mesma. Constitui-se, da mesma forma, condição de sigilo, todas as tratativas, informações, documentos, condições comerciais, memórias de cálculo, oriundos do relacionamento pré e pós-contratual, que em conjunto com o item acima, são designadas “Informações Comerciais”, os quais, por sua natureza, caracterizam o acesso a informações privilegiadas pelas partes, inclusive por seus representantes, empregados e prepostos. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
source_page('doc_ocs_052_2026',20,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO II – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. Penalidade (Ajuste de penalidades. pagamento). Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET Página 1 de 3 Elaborado por: Revisado por: David Silva Boechat Gedir Fabiano de Moraes Gonçaves ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',21,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por parte serviços de suporte e orientação para manter a prestação do da Contratada técnica. serviço. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 2 de 3 Elaborado por: Revisado por: David Silva Boechat Gedir Fabiano de Moraes Gonçaves ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
source_page('doc_ocs_052_2026',22,'Lista de Assinaturas Sistema SMD / Trâmite: 202414').
instance_of('contrato_ocs_052_2026','legal_service_agreement').
instance_of('c052_2026_provider','agent').
instance_of('c052_2026_customer','agent').
contract('contrato_ocs_052_2026').
plays_role('c052_2026_provider','hired_service_provider_role','contrato_ocs_052_2026').
plays_role('c052_2026_customer','service_customer_role','contrato_ocs_052_2026').
contract_metadata('contrato_ocs_052_2026','numero_ocs','052/2026').
contract_metadata_source('contrato_ocs_052_2026','numero_ocs','doc_ocs_052_2026',1).
contract_metadata('contrato_ocs_052_2026','numero_sap','4400006880').
contract_metadata_source('contrato_ocs_052_2026','numero_sap','doc_ocs_052_2026',1).
contract_metadata('contrato_ocs_052_2026','contratado','FUTURE TECHNOLOGIES INFORMÁTICA LTDA.').
contract_metadata_source('contrato_ocs_052_2026','contratado','doc_ocs_052_2026',1).
contract_metadata('contrato_ocs_052_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_052_2026','contratante','doc_ocs_052_2026',1).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400006880').
clause_of('c052_2026_main_00001','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',1,'Preambulo','CONTRATO SAP Nº 4400006880').
contract_source_location('doc_ocs_052_2026',1,pages([1])).
contract_provenance('c052_2026_main_00001','doc_ocs_052_2026',paragraphs([1])).
contract_provenance_page('c052_2026_main_00001','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E FUTURE TECHNOLOGIES INFORMÁTICA LTDA., NA FORMA ABAIXO:').
clause_of('c052_2026_main_00002','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E FUTURE TECHNOLOGIES INFORMÁTICA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_052_2026',2,pages([1])).
contract_provenance('c052_2026_main_00002','doc_ocs_052_2026',paragraphs([2])).
contract_provenance_page('c052_2026_main_00002','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e FUTURE TECHNOLOGIES INFORMÁTICA LTDA, domiciliada em Rua Afrânio Melo Franco Nº 333 – SALAS 104A à 109A - Bloco A – Quitandinha – Petrópolis – Rio de Janeiro - CEP 25.651-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.933.257/0001-69, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 019/2026 - BNDES, com fulcro no Art. 29, incisos II, da Lei 13.303/2016. autorizado em 05/02/2026, por intermédio da IP ATI/DESET nº 004/2026, de 29/01/2026, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c052_2026_main_00003','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e FUTURE TECHNOLOGIES INFORMÁTICA LTDA, domiciliada em Rua Afrânio Melo Franco Nº 333 – SALAS 104A à 109A - Bloco A – Quitandinha – Petrópolis – Rio de Janeiro - CEP 25.651-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.933.257/0001-69, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 019/2026 - BNDES, com fulcro no Art. 29, incisos II, da Lei 13.303/2016. autorizado em 05/02/2026, por intermédio da IP ATI/DESET nº 004/2026, de 29/01/2026, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_052_2026',3,pages([1])).
contract_provenance('c052_2026_main_00003','doc_ocs_052_2026',paragraphs([3])).
contract_provenance_page('c052_2026_main_00003','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00004','1. OBJETO','1. OBJETO: Contratação de subscrição de uso, atualização e suporte técnico especializado para solução de antivírus Symantec Endpoint Protection para servidores Windows, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c052_2026_main_00004','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',4,'1. OBJETO','1. OBJETO: Contratação de subscrição de uso, atualização e suporte técnico especializado para solução de antivírus Symantec Endpoint Protection para servidores Windows, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_052_2026',4,pages([1])).
contract_provenance('c052_2026_main_00004','doc_ocs_052_2026',paragraphs([4])).
contract_provenance_page('c052_2026_main_00004','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00005','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 33.700,15 (trinta e três mil e setecentos reais e quinze centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
clause_of('c052_2026_main_00005','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',5,'2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 33.700,15 (trinta e três mil e setecentos reais e quinze centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais.').
contract_source_location('doc_ocs_052_2026',5,pages([1])).
contract_provenance('c052_2026_main_00005','doc_ocs_052_2026',paragraphs([5])).
contract_provenance_page('c052_2026_main_00005','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00006','3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 09/03/2026.').
clause_of('c052_2026_main_00006','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',6,'3. VIGÊNCIA','3. VIGÊNCIA: O presente Contrato terá duração de 12 (doze) meses, a contar do dia 09/03/2026.').
contract_source_location('doc_ocs_052_2026',6,pages([1])).
contract_provenance('c052_2026_main_00006','doc_ocs_052_2026',paragraphs([6])).
contract_provenance_page('c052_2026_main_00006','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00007','4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c052_2026_main_00007','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',7,'4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única anual, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_052_2026',7,pages([2])).
contract_provenance('c052_2026_main_00007','doc_ocs_052_2026',paragraphs([7])).
contract_provenance_page('c052_2026_main_00007','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00008','4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
clause_of('c052_2026_main_00008','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',8,'4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
contract_source_location('doc_ocs_052_2026',8,pages([2])).
contract_provenance('c052_2026_main_00008','doc_ocs_052_2026',paragraphs([8])).
contract_provenance_page('c052_2026_main_00008','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00009','4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c052_2026_main_00009','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',9,'4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_052_2026',9,pages([2])).
contract_provenance('c052_2026_main_00009','doc_ocs_052_2026',paragraphs([9])).
contract_provenance_page('c052_2026_main_00009','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00010','5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
clause_of('c052_2026_main_00010','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',10,'5. PENALIDADES','5. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
contract_source_location('doc_ocs_052_2026',10,pages([2])).
contract_provenance('c052_2026_main_00010','doc_ocs_052_2026',paragraphs([10])).
contract_provenance_page('c052_2026_main_00010','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00011','5. PENALIDADES','I. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. O descumprimento de tal prazo sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato;').
clause_of('c052_2026_main_00011','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',11,'5. PENALIDADES','I. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. O descumprimento de tal prazo sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato;').
contract_source_location('doc_ocs_052_2026',11,pages([2])).
contract_provenance('c052_2026_main_00011','doc_ocs_052_2026',paragraphs([11])).
contract_provenance_page('c052_2026_main_00011','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00012','5. PENALIDADES','II. advertência;').
clause_of('c052_2026_main_00012','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',12,'5. PENALIDADES','II. advertência;').
contract_source_location('doc_ocs_052_2026',12,pages([2])).
contract_provenance('c052_2026_main_00012','doc_ocs_052_2026',paragraphs([12])).
contract_provenance_page('c052_2026_main_00012','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00013','5. PENALIDADES','III. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos').
clause_of('c052_2026_main_00013','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',13,'5. PENALIDADES','III. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos').
contract_source_location('doc_ocs_052_2026',13,pages([2])).
contract_provenance('c052_2026_main_00013','doc_ocs_052_2026',paragraphs([13])).
contract_provenance_page('c052_2026_main_00013','doc_ocs_052_2026',pages([2])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00014','5. PENALIDADES','nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração; e').
clause_of('c052_2026_main_00014','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',14,'5. PENALIDADES','nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração; e').
contract_source_location('doc_ocs_052_2026',14,pages([3])).
contract_provenance('c052_2026_main_00014','doc_ocs_052_2026',paragraphs([14])).
contract_provenance_page('c052_2026_main_00014','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00015','5. PENALIDADES','I. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c052_2026_main_00015','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',15,'5. PENALIDADES','I. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida.').
contract_source_location('doc_ocs_052_2026',15,pages([3])).
contract_provenance('c052_2026_main_00015','doc_ocs_052_2026',paragraphs([15])).
contract_provenance_page('c052_2026_main_00015','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00016','5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c052_2026_main_00016','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',16,'5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_052_2026',16,pages([3])).
contract_provenance('c052_2026_main_00016','doc_ocs_052_2026',paragraphs([16])).
contract_provenance_page('c052_2026_main_00016','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00017','5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c052_2026_main_00017','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',17,'5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_052_2026',17,pages([3])).
contract_provenance('c052_2026_main_00017','doc_ocs_052_2026',paragraphs([17])).
contract_provenance_page('c052_2026_main_00017','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00018','5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
clause_of('c052_2026_main_00018','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',18,'5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
contract_source_location('doc_ocs_052_2026',18,pages([3])).
contract_provenance('c052_2026_main_00018','doc_ocs_052_2026',paragraphs([18])).
contract_provenance_page('c052_2026_main_00018','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00019','5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c052_2026_main_00019','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',19,'5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_052_2026',19,pages([3])).
contract_provenance('c052_2026_main_00019','doc_ocs_052_2026',paragraphs([19])).
contract_provenance_page('c052_2026_main_00019','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00020','5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c052_2026_main_00020','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',20,'5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_052_2026',20,pages([3])).
contract_provenance('c052_2026_main_00020','doc_ocs_052_2026',paragraphs([20])).
contract_provenance_page('c052_2026_main_00020','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00021','5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c052_2026_main_00021','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',21,'5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_052_2026',21,pages([3])).
contract_provenance('c052_2026_main_00021','doc_ocs_052_2026',paragraphs([21])).
contract_provenance_page('c052_2026_main_00021','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00022','5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c052_2026_main_00022','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',22,'5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_052_2026',22,pages([3])).
contract_provenance('c052_2026_main_00022','doc_ocs_052_2026',paragraphs([22])).
contract_provenance_page('c052_2026_main_00022','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00023','5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c052_2026_main_00023','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',23,'5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_052_2026',23,pages([3])).
contract_provenance('c052_2026_main_00023','doc_ocs_052_2026',paragraphs([23])).
contract_provenance_page('c052_2026_main_00023','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00024','5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c052_2026_main_00024','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',24,'5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_052_2026',24,pages([3])).
contract_provenance('c052_2026_main_00024','doc_ocs_052_2026',paragraphs([24])).
contract_provenance_page('c052_2026_main_00024','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00025','5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c052_2026_main_00025','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',25,'5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_052_2026',25,pages([3])).
contract_provenance('c052_2026_main_00025','doc_ocs_052_2026',paragraphs([25])).
contract_provenance_page('c052_2026_main_00025','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00026','5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c052_2026_main_00026','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',26,'5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_052_2026',26,pages([3])).
contract_provenance('c052_2026_main_00026','doc_ocs_052_2026',paragraphs([26])).
contract_provenance_page('c052_2026_main_00026','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00027','6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c052_2026_main_00027','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',27,'6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_052_2026',27,pages([3])).
contract_provenance('c052_2026_main_00027','doc_ocs_052_2026',paragraphs([27])).
contract_provenance_page('c052_2026_main_00027','doc_ocs_052_2026',pages([3])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00028','6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c052_2026_main_00028','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',28,'6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_052_2026',28,pages([4])).
contract_provenance('c052_2026_main_00028','doc_ocs_052_2026',paragraphs([28])).
contract_provenance_page('c052_2026_main_00028','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00029','6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c052_2026_main_00029','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',29,'6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_052_2026',29,pages([4])).
contract_provenance('c052_2026_main_00029','doc_ocs_052_2026',paragraphs([29])).
contract_provenance_page('c052_2026_main_00029','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00030','6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c052_2026_main_00030','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',30,'6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_052_2026',30,pages([4])).
contract_provenance('c052_2026_main_00030','doc_ocs_052_2026',paragraphs([30])).
contract_provenance_page('c052_2026_main_00030','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00031','6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c052_2026_main_00031','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',31,'6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_052_2026',31,pages([4])).
contract_provenance('c052_2026_main_00031','doc_ocs_052_2026',paragraphs([31])).
contract_provenance_page('c052_2026_main_00031','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00032','6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c052_2026_main_00032','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',32,'6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_052_2026',32,pages([4])).
contract_provenance('c052_2026_main_00032','doc_ocs_052_2026',paragraphs([32])).
contract_provenance_page('c052_2026_main_00032','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00033','6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c052_2026_main_00033','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',33,'6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_052_2026',33,pages([4])).
contract_provenance('c052_2026_main_00033','doc_ocs_052_2026',paragraphs([33])).
contract_provenance_page('c052_2026_main_00033','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00034','6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c052_2026_main_00034','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',34,'6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_052_2026',34,pages([4])).
contract_provenance('c052_2026_main_00034','doc_ocs_052_2026',paragraphs([34])).
contract_provenance_page('c052_2026_main_00034','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00035','6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c052_2026_main_00035','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',35,'6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_052_2026',35,pages([4])).
contract_provenance('c052_2026_main_00035','doc_ocs_052_2026',paragraphs([35])).
contract_provenance_page('c052_2026_main_00035','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00036','6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c052_2026_main_00036','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',36,'6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_052_2026',36,pages([4])).
contract_provenance('c052_2026_main_00036','doc_ocs_052_2026',paragraphs([36])).
contract_provenance_page('c052_2026_main_00036','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00037','6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c052_2026_main_00037','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',37,'6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_052_2026',37,pages([4])).
contract_provenance('c052_2026_main_00037','doc_ocs_052_2026',paragraphs([37])).
contract_provenance_page('c052_2026_main_00037','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00038','6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
clause_of('c052_2026_main_00038','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',38,'6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
contract_source_location('doc_ocs_052_2026',38,pages([4])).
contract_provenance('c052_2026_main_00038','doc_ocs_052_2026',paragraphs([38])).
contract_provenance_page('c052_2026_main_00038','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00039','6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c052_2026_main_00039','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',39,'6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_052_2026',39,pages([4])).
contract_provenance('c052_2026_main_00039','doc_ocs_052_2026',paragraphs([39])).
contract_provenance_page('c052_2026_main_00039','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00040','6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c052_2026_main_00040','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',40,'6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_052_2026',40,pages([4])).
contract_provenance('c052_2026_main_00040','doc_ocs_052_2026',paragraphs([40])).
contract_provenance_page('c052_2026_main_00040','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00041','7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c052_2026_main_00041','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',41,'7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_052_2026',41,pages([4])).
contract_provenance('c052_2026_main_00041','doc_ocs_052_2026',paragraphs([41])).
contract_provenance_page('c052_2026_main_00041','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00042','7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c052_2026_main_00042','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',42,'7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_052_2026',42,pages([4])).
contract_provenance('c052_2026_main_00042','doc_ocs_052_2026',paragraphs([42])).
contract_provenance_page('c052_2026_main_00042','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00043','7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c052_2026_main_00043','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',43,'7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_052_2026',43,pages([4])).
contract_provenance('c052_2026_main_00043','doc_ocs_052_2026',paragraphs([43])).
contract_provenance_page('c052_2026_main_00043','doc_ocs_052_2026',pages([4])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00044','7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c052_2026_main_00044','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',44,'7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_052_2026',44,pages([5])).
contract_provenance('c052_2026_main_00044','doc_ocs_052_2026',paragraphs([44])).
contract_provenance_page('c052_2026_main_00044','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00045','7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c052_2026_main_00045','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',45,'7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_source_location('doc_ocs_052_2026',45,pages([5])).
contract_provenance('c052_2026_main_00045','doc_ocs_052_2026',paragraphs([45])).
contract_provenance_page('c052_2026_main_00045','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00046','7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c052_2026_main_00046','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',46,'7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_052_2026',46,pages([5])).
contract_provenance('c052_2026_main_00046','doc_ocs_052_2026',paragraphs([46])).
contract_provenance_page('c052_2026_main_00046','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00047','7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c052_2026_main_00047','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',47,'7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_052_2026',47,pages([5])).
contract_provenance('c052_2026_main_00047','doc_ocs_052_2026',paragraphs([47])).
contract_provenance_page('c052_2026_main_00047','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00048','7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c052_2026_main_00048','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',48,'7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_source_location('doc_ocs_052_2026',48,pages([5])).
contract_provenance('c052_2026_main_00048','doc_ocs_052_2026',paragraphs([48])).
contract_provenance_page('c052_2026_main_00048','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00049','7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
clause_of('c052_2026_main_00049','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',49,'7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
contract_source_location('doc_ocs_052_2026',49,pages([5])).
contract_provenance('c052_2026_main_00049','doc_ocs_052_2026',paragraphs([49])).
contract_provenance_page('c052_2026_main_00049','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00050','7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c052_2026_main_00050','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',50,'7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_052_2026',50,pages([5])).
contract_provenance('c052_2026_main_00050','doc_ocs_052_2026',paragraphs([50])).
contract_provenance_page('c052_2026_main_00050','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00051','7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c052_2026_main_00051','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',51,'7. OBRIGAÇÕES DA CONTRATADA','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_052_2026',51,pages([5])).
contract_provenance('c052_2026_main_00051','doc_ocs_052_2026',paragraphs([51])).
contract_provenance_page('c052_2026_main_00051','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00052','7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
clause_of('c052_2026_main_00052','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',52,'7. OBRIGAÇÕES DA CONTRATADA','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
contract_source_location('doc_ocs_052_2026',52,pages([5])).
contract_provenance('c052_2026_main_00052','doc_ocs_052_2026',paragraphs([52])).
contract_provenance_page('c052_2026_main_00052','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00053','7. OBRIGAÇÕES DA CONTRATADA','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
clause_of('c052_2026_main_00053','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',53,'7. OBRIGAÇÕES DA CONTRATADA','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
contract_source_location('doc_ocs_052_2026',53,pages([5])).
contract_provenance('c052_2026_main_00053','doc_ocs_052_2026',paragraphs([53])).
contract_provenance_page('c052_2026_main_00053','doc_ocs_052_2026',pages([5])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00054','7. OBRIGAÇÕES DA CONTRATADA','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo.').
clause_of('c052_2026_main_00054','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',54,'7. OBRIGAÇÕES DA CONTRATADA','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo.').
contract_source_location('doc_ocs_052_2026',54,pages([6])).
contract_provenance('c052_2026_main_00054','doc_ocs_052_2026',paragraphs([54])).
contract_provenance_page('c052_2026_main_00054','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00055','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c052_2026_main_00055','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',55,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_052_2026',55,pages([6])).
contract_provenance('c052_2026_main_00055','doc_ocs_052_2026',paragraphs([55])).
contract_provenance_page('c052_2026_main_00055','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00056','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Coordenador de Serviço da Gerência de Produção e Continuidade de TI, da ATI (ATI/DESET/GPRO), função atualmente exercida pelo funcionário Alexandre Britto Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E em caso de ausência do gestor, seu substituto, Daniel da Cunha Schmidt.').
clause_of('c052_2026_main_00056','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',56,'9. GESTÃO','9. GESTÃO: Fica designado Gestor o Coordenador de Serviço da Gerência de Produção e Continuidade de TI, da ATI (ATI/DESET/GPRO), função atualmente exercida pelo funcionário Alexandre Britto Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E em caso de ausência do gestor, seu substituto, Daniel da Cunha Schmidt.').
contract_source_location('doc_ocs_052_2026',56,pages([6])).
contract_provenance('c052_2026_main_00056','doc_ocs_052_2026',paragraphs([56])).
contract_provenance_page('c052_2026_main_00056','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00057','10. FORO','10. FORO: Cidade do Rio de Janeiro.').
clause_of('c052_2026_main_00057','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',57,'10. FORO','10. FORO: Cidade do Rio de Janeiro.').
contract_source_location('doc_ocs_052_2026',57,pages([6])).
contract_provenance('c052_2026_main_00057','doc_ocs_052_2026',paragraphs([57])).
contract_provenance_page('c052_2026_main_00057','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00058','11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
clause_of('c052_2026_main_00058','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',58,'11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
contract_source_location('doc_ocs_052_2026',58,pages([6])).
contract_provenance('c052_2026_main_00058','doc_ocs_052_2026',paragraphs([58])).
contract_provenance_page('c052_2026_main_00058','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00059','11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
clause_of('c052_2026_main_00059','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',59,'11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
contract_source_location('doc_ocs_052_2026',59,pages([6])).
contract_provenance('c052_2026_main_00059','doc_ocs_052_2026',paragraphs([59])).
contract_provenance_page('c052_2026_main_00059','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00060','11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c052_2026_main_00060','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',60,'11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_052_2026',60,pages([6])).
contract_provenance('c052_2026_main_00060','doc_ocs_052_2026',paragraphs([60])).
contract_provenance_page('c052_2026_main_00060','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00061','11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c052_2026_main_00061','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',61,'11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_052_2026',61,pages([6])).
contract_provenance('c052_2026_main_00061','doc_ocs_052_2026',paragraphs([61])).
contract_provenance_page('c052_2026_main_00061','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00062','11. DISPOSIÇÕES FINAIS','FUTURE TECHNOLOGIES INFORMÁTICA LTDA.').
clause_of('c052_2026_main_00062','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',62,'11. DISPOSIÇÕES FINAIS','FUTURE TECHNOLOGIES INFORMÁTICA LTDA.').
contract_source_location('doc_ocs_052_2026',62,pages([6])).
contract_provenance('c052_2026_main_00062','doc_ocs_052_2026',paragraphs([62])).
contract_provenance_page('c052_2026_main_00062','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00063','11. DISPOSIÇÕES FINAIS','TESTEMUNHAS:').
clause_of('c052_2026_main_00063','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',63,'11. DISPOSIÇÕES FINAIS','TESTEMUNHAS:').
contract_source_location('doc_ocs_052_2026',63,pages([7])).
contract_provenance('c052_2026_main_00063','doc_ocs_052_2026',paragraphs([63])).
contract_provenance_page('c052_2026_main_00063','doc_ocs_052_2026',pages([7])).
contract_clause('contrato_ocs_052_2026','c052_2026_main_00064','11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________').
clause_of('c052_2026_main_00064','contrato_ocs_052_2026').
contract_source_unit('doc_ocs_052_2026',64,'11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________').
contract_source_location('doc_ocs_052_2026',64,pages([7])).
contract_provenance('c052_2026_main_00064','doc_ocs_052_2026',paragraphs([64])).
contract_provenance_page('c052_2026_main_00064','doc_ocs_052_2026',pages([7])).
contract_clause('contrato_ocs_052_2026','c052_2026_et_00001','Preambulo','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c052_2026_et_00001','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',1,'ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_052_2026',1,'pagina_8').
et_source_location('et_ocs_052_2026',1,pages([8])).
et_specification('et_ocs_052_2026',1,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c052_2026_et_00001','et_ocs_052_2026',paragraphs([1])).
et_provenance_page('c052_2026_et_00001','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00001','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00002','ET 1','1. OBJETO').
clause_of('c052_2026_et_00002','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',2,'1. OBJETO').
et_source_item('et_ocs_052_2026',2,'1').
et_source_location('et_ocs_052_2026',2,pages([8])).
et_specification('et_ocs_052_2026',2,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','1. OBJETO').
et_provenance('c052_2026_et_00002','et_ocs_052_2026',paragraphs([2])).
et_provenance_page('c052_2026_et_00002','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00002','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00003','ET 1.1','1.1. Contratação de subscrição de uso, atualização e suporte técnico especializado de Symantec Endpoint Protection (SEP) para servidores, conforme as condições constantes destas Especificações Técnicas e de seus Anexos.').
clause_of('c052_2026_et_00003','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',3,'1.1. Contratação de subscrição de uso, atualização e suporte técnico especializado de Symantec Endpoint Protection (SEP) para servidores, conforme as condições constantes destas Especificações Técnicas e de seus Anexos.').
et_source_item('et_ocs_052_2026',3,'1.1').
et_source_location('et_ocs_052_2026',3,pages([8])).
et_specification('et_ocs_052_2026',3,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','1.1. Contratação de subscrição de uso, atualização e suporte técnico especializado de Symantec Endpoint Protection (SEP) para servidores, conforme as condições constantes destas Especificações Técnicas e de seus Anexos.').
et_provenance('c052_2026_et_00003','et_ocs_052_2026',paragraphs([3])).
et_provenance_page('c052_2026_et_00003','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00003','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00004','ET 1.2','1.2. A renovação se refere a 315 licenças de Symantec Endpoint Protection versão 14 ou superior, para servidores Windows Server 2008 R2 64 bits e versões superiores, pelo período de 12 (doze) meses, sem possibilidade de renovação.').
clause_of('c052_2026_et_00004','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',4,'1.2. A renovação se refere a 315 licenças de Symantec Endpoint Protection versão 14 ou superior, para servidores Windows Server 2008 R2 64 bits e versões superiores, pelo período de 12 (doze) meses, sem possibilidade de renovação.').
et_source_item('et_ocs_052_2026',4,'1.2').
et_source_location('et_ocs_052_2026',4,pages([8])).
et_specification('et_ocs_052_2026',4,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','1.2. A renovação se refere a 315 licenças de Symantec Endpoint Protection versão 14 ou superior, para servidores Windows Server 2008 R2 64 bits e versões superiores, pelo período de 12 (doze) meses, sem possibilidade de renovação.').
et_provenance('c052_2026_et_00004','et_ocs_052_2026',paragraphs([4])).
et_provenance_page('c052_2026_et_00004','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00004','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00005','ET 2','2. CONSIDERAÇÕES GERAIS').
clause_of('c052_2026_et_00005','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',5,'2. CONSIDERAÇÕES GERAIS').
et_source_item('et_ocs_052_2026',5,'2').
et_source_location('et_ocs_052_2026',5,pages([8])).
et_specification('et_ocs_052_2026',5,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2. CONSIDERAÇÕES GERAIS').
et_provenance('c052_2026_et_00005','et_ocs_052_2026',paragraphs([5])).
et_provenance_page('c052_2026_et_00005','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00005','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00006','ET 2.1','2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
clause_of('c052_2026_et_00006','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',6,'2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
et_source_item('et_ocs_052_2026',6,'2.1').
et_source_location('et_ocs_052_2026',6,pages([8])).
et_specification('et_ocs_052_2026',6,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
et_provenance('c052_2026_et_00006','et_ocs_052_2026',paragraphs([6])).
et_provenance_page('c052_2026_et_00006','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00006','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00007','ET 2.2','2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
clause_of('c052_2026_et_00007','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',7,'2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
et_source_item('et_ocs_052_2026',7,'2.2').
et_source_location('et_ocs_052_2026',7,pages([8])).
et_specification('et_ocs_052_2026',7,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
et_provenance('c052_2026_et_00007','et_ocs_052_2026',paragraphs([7])).
et_provenance_page('c052_2026_et_00007','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00007','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00008','ET 2.3','2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
clause_of('c052_2026_et_00008','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',8,'2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
et_source_item('et_ocs_052_2026',8,'2.3').
et_source_location('et_ocs_052_2026',8,pages([8])).
et_specification('et_ocs_052_2026',8,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
et_provenance('c052_2026_et_00008','et_ocs_052_2026',paragraphs([8])).
et_provenance_page('c052_2026_et_00008','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00008','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00009','ET 2.4','2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato. ATI/DESET Página 1 de 7').
clause_of('c052_2026_et_00009','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',9,'2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato. ATI/DESET Página 1 de 7').
et_source_item('et_ocs_052_2026',9,'2.4').
et_source_location('et_ocs_052_2026',9,pages([8])).
et_specification('et_ocs_052_2026',9,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato. ATI/DESET Página 1 de 7').
et_provenance('c052_2026_et_00009','et_ocs_052_2026',paragraphs([9])).
et_provenance_page('c052_2026_et_00009','et_ocs_052_2026',pages([8])).
et_clause_scope('c052_2026_et_00009','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00010','ET 2.5','2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
clause_of('c052_2026_et_00010','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',10,'2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
et_source_item('et_ocs_052_2026',10,'2.5').
et_source_location('et_ocs_052_2026',10,pages([9])).
et_specification('et_ocs_052_2026',10,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
et_provenance('c052_2026_et_00010','et_ocs_052_2026',paragraphs([10])).
et_provenance_page('c052_2026_et_00010','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00010','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00011','ET 2.6','2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c052_2026_et_00011','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',11,'2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_source_item('et_ocs_052_2026',11,'2.6').
et_source_location('et_ocs_052_2026',11,pages([9])).
et_specification('et_ocs_052_2026',11,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_provenance('c052_2026_et_00011','et_ocs_052_2026',paragraphs([11])).
et_provenance_page('c052_2026_et_00011','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00011','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00012','ET 2.7','2.7. O BNDES poderá solicitar reuniões com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
clause_of('c052_2026_et_00012','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',12,'2.7. O BNDES poderá solicitar reuniões com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
et_source_item('et_ocs_052_2026',12,'2.7').
et_source_location('et_ocs_052_2026',12,pages([9])).
et_specification('et_ocs_052_2026',12,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','2.7. O BNDES poderá solicitar reuniões com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
et_provenance('c052_2026_et_00012','et_ocs_052_2026',paragraphs([12])).
et_provenance_page('c052_2026_et_00012','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00012','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00013','ET 3','3. AMBIENTE TECNOLÓGICO DO BNDES').
clause_of('c052_2026_et_00013','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',13,'3. AMBIENTE TECNOLÓGICO DO BNDES').
et_source_item('et_ocs_052_2026',13,'3').
et_source_location('et_ocs_052_2026',13,pages([9])).
et_specification('et_ocs_052_2026',13,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','3. AMBIENTE TECNOLÓGICO DO BNDES').
et_provenance('c052_2026_et_00013','et_ocs_052_2026',paragraphs([13])).
et_provenance_page('c052_2026_et_00013','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00013','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00014','ET 3.1','3.1. O BNDES utiliza o Symantec Endpoint Protection (SEP) para proteção de servidores físicos e virtuais.').
clause_of('c052_2026_et_00014','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',14,'3.1. O BNDES utiliza o Symantec Endpoint Protection (SEP) para proteção de servidores físicos e virtuais.').
et_source_item('et_ocs_052_2026',14,'3.1').
et_source_location('et_ocs_052_2026',14,pages([9])).
et_specification('et_ocs_052_2026',14,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','3.1. O BNDES utiliza o Symantec Endpoint Protection (SEP) para proteção de servidores físicos e virtuais.').
et_provenance('c052_2026_et_00014','et_ocs_052_2026',paragraphs([14])).
et_provenance_page('c052_2026_et_00014','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00014','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00015','ET 3.2','3.2. O BNDES utiliza a plataforma VMware vSphere (VMware ESXi) de virtualização para sustentar seus servidores virtuais.').
clause_of('c052_2026_et_00015','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',15,'3.2. O BNDES utiliza a plataforma VMware vSphere (VMware ESXi) de virtualização para sustentar seus servidores virtuais.').
et_source_item('et_ocs_052_2026',15,'3.2').
et_source_location('et_ocs_052_2026',15,pages([9])).
et_specification('et_ocs_052_2026',15,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','3.2. O BNDES utiliza a plataforma VMware vSphere (VMware ESXi) de virtualização para sustentar seus servidores virtuais.').
et_provenance('c052_2026_et_00015','et_ocs_052_2026',paragraphs([15])).
et_provenance_page('c052_2026_et_00015','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00015','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00016','ET 4','4. DESCRIÇÃO DO OBJETO').
clause_of('c052_2026_et_00016','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',16,'4. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_052_2026',16,'4').
et_source_location('et_ocs_052_2026',16,pages([9])).
et_specification('et_ocs_052_2026',16,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4. DESCRIÇÃO DO OBJETO').
et_provenance('c052_2026_et_00016','et_ocs_052_2026',paragraphs([16])).
et_provenance_page('c052_2026_et_00016','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00016','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00017','ET 4.1','4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP.').
clause_of('c052_2026_et_00017','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',17,'4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP.').
et_source_item('et_ocs_052_2026',17,'4.1').
et_source_location('et_ocs_052_2026',17,pages([9])).
et_specification('et_ocs_052_2026',17,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP.').
et_provenance('c052_2026_et_00017','et_ocs_052_2026',paragraphs([17])).
et_provenance_page('c052_2026_et_00017','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00017','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00018','ET 4.2','4.2. O serviço de suporte técnico inclui as atualizações da base de dados de ameaças conhecidas e heurísticas para detecção de ameaças desconhecidas.').
clause_of('c052_2026_et_00018','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',18,'4.2. O serviço de suporte técnico inclui as atualizações da base de dados de ameaças conhecidas e heurísticas para detecção de ameaças desconhecidas.').
et_source_item('et_ocs_052_2026',18,'4.2').
et_source_location('et_ocs_052_2026',18,pages([9])).
et_specification('et_ocs_052_2026',18,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.2. O serviço de suporte técnico inclui as atualizações da base de dados de ameaças conhecidas e heurísticas para detecção de ameaças desconhecidas.').
et_provenance('c052_2026_et_00018','et_ocs_052_2026',paragraphs([18])).
et_provenance_page('c052_2026_et_00018','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00018','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00019','ET 4.3','4.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência de severidade crítica (1), inclusive em feriados e fins de semana.').
clause_of('c052_2026_et_00019','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',19,'4.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência de severidade crítica (1), inclusive em feriados e fins de semana.').
et_source_item('et_ocs_052_2026',19,'4.3').
et_source_location('et_ocs_052_2026',19,pages([9])).
et_specification('et_ocs_052_2026',19,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência de severidade crítica (1), inclusive em feriados e fins de semana.').
et_provenance('c052_2026_et_00019','et_ocs_052_2026',paragraphs([19])).
et_provenance_page('c052_2026_et_00019','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00019','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00020','ET 4.4','4.4. A tabela abaixo caracteriza o nível de serviço de acordo com a severidade da ocorrência: ATI/DESET Página 2 de 7').
clause_of('c052_2026_et_00020','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',20,'4.4. A tabela abaixo caracteriza o nível de serviço de acordo com a severidade da ocorrência: ATI/DESET Página 2 de 7').
et_source_item('et_ocs_052_2026',20,'4.4').
et_source_location('et_ocs_052_2026',20,pages([9])).
et_specification('et_ocs_052_2026',20,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.4. A tabela abaixo caracteriza o nível de serviço de acordo com a severidade da ocorrência: ATI/DESET Página 2 de 7').
et_provenance('c052_2026_et_00020','et_ocs_052_2026',paragraphs([20])).
et_provenance_page('c052_2026_et_00020','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_et_00020','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00021','ET 4.4','Severidade Descrição Tempo de atendimento Disponibilidade: 24x7 Produto indisponível causando impactos Crítica (1) no ambiente de produção. Início de atendimento: em até 1 (uma) hora. Disponibilidade: horário comercial Funcionalidade do produto severamente Alta (2) limitada, causando impactos ao negócio. Início de atendimento: em até 2 (duas) horas. Disponibilidade: horário A maior parte das funcionalidades do comercial Média (3) produto estão disponíveis com baixo impacto ao negócio. Início de atendimento: em até 4 (horas). Disponibilidade: Horário Produto funcionando com problemas comercial menores. Baixa (4) Início de atendimento: em 1 (um) dia.').
clause_of('c052_2026_et_00021','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',21,'Severidade Descrição Tempo de atendimento Disponibilidade: 24x7 Produto indisponível causando impactos Crítica (1) no ambiente de produção. Início de atendimento: em até 1 (uma) hora. Disponibilidade: horário comercial Funcionalidade do produto severamente Alta (2) limitada, causando impactos ao negócio. Início de atendimento: em até 2 (duas) horas. Disponibilidade: horário A maior parte das funcionalidades do comercial Média (3) produto estão disponíveis com baixo impacto ao negócio. Início de atendimento: em até 4 (horas). Disponibilidade: Horário Produto funcionando com problemas comercial menores. Baixa (4) Início de atendimento: em 1 (um) dia.').
et_source_item('et_ocs_052_2026',21,'pagina_10').
et_source_location('et_ocs_052_2026',21,pages([10])).
et_specification('et_ocs_052_2026',21,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','Severidade Descrição Tempo de atendimento Disponibilidade: 24x7 Produto indisponível causando impactos Crítica (1) no ambiente de produção. Início de atendimento: em até 1 (uma) hora. Disponibilidade: horário comercial Funcionalidade do produto severamente Alta (2) limitada, causando impactos ao negócio. Início de atendimento: em até 2 (duas) horas. Disponibilidade: horário A maior parte das funcionalidades do comercial Média (3) produto estão disponíveis com baixo impacto ao negócio. Início de atendimento: em até 4 (horas). Disponibilidade: Horário Produto funcionando com problemas comercial menores. Baixa (4) Início de atendimento: em 1 (um) dia.').
et_provenance('c052_2026_et_00021','et_ocs_052_2026',paragraphs([21])).
et_provenance_page('c052_2026_et_00021','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00021','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00022','ET 4.5','4.5. O serviço de suporte técnico inclui o acesso pleno ao Portal de Suporte e Base de Conhecimento do fabricante.').
clause_of('c052_2026_et_00022','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',22,'4.5. O serviço de suporte técnico inclui o acesso pleno ao Portal de Suporte e Base de Conhecimento do fabricante.').
et_source_item('et_ocs_052_2026',22,'4.5').
et_source_location('et_ocs_052_2026',22,pages([10])).
et_specification('et_ocs_052_2026',22,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.5. O serviço de suporte técnico inclui o acesso pleno ao Portal de Suporte e Base de Conhecimento do fabricante.').
et_provenance('c052_2026_et_00022','et_ocs_052_2026',paragraphs([22])).
et_provenance_page('c052_2026_et_00022','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00022','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00023','ET 4.6','4.6. Os manuais e demais documentações devem estar disponíveis para consulta do BNDES pela internet ou serem enviadas em formato digital. As documentações devem ser atualizadas sempre que forem lançadas novas versões, sem ônus adicional ao BNDES.').
clause_of('c052_2026_et_00023','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',23,'4.6. Os manuais e demais documentações devem estar disponíveis para consulta do BNDES pela internet ou serem enviadas em formato digital. As documentações devem ser atualizadas sempre que forem lançadas novas versões, sem ônus adicional ao BNDES.').
et_source_item('et_ocs_052_2026',23,'4.6').
et_source_location('et_ocs_052_2026',23,pages([10])).
et_specification('et_ocs_052_2026',23,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.6. Os manuais e demais documentações devem estar disponíveis para consulta do BNDES pela internet ou serem enviadas em formato digital. As documentações devem ser atualizadas sempre que forem lançadas novas versões, sem ônus adicional ao BNDES.').
et_provenance('c052_2026_et_00023','et_ocs_052_2026',paragraphs([23])).
et_provenance_page('c052_2026_et_00023','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00023','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00024','ET 4.7','4.7. A renovação da subscrição deve ser ativada de forma centralizada e sem a necessidade de instalação de novo software nos servidores do BNDES.').
clause_of('c052_2026_et_00024','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',24,'4.7. A renovação da subscrição deve ser ativada de forma centralizada e sem a necessidade de instalação de novo software nos servidores do BNDES.').
et_source_item('et_ocs_052_2026',24,'4.7').
et_source_location('et_ocs_052_2026',24,pages([10])).
et_specification('et_ocs_052_2026',24,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','4.7. A renovação da subscrição deve ser ativada de forma centralizada e sem a necessidade de instalação de novo software nos servidores do BNDES.').
et_provenance('c052_2026_et_00024','et_ocs_052_2026',paragraphs([24])).
et_provenance_page('c052_2026_et_00024','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00024','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00025','ET 5','5. PRAZOS, CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS').
clause_of('c052_2026_et_00025','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',25,'5. PRAZOS, CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS').
et_source_item('et_ocs_052_2026',25,'5').
et_source_location('et_ocs_052_2026',25,pages([10])).
et_specification('et_ocs_052_2026',25,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','5. PRAZOS, CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS').
et_provenance('c052_2026_et_00025','et_ocs_052_2026',paragraphs([25])).
et_provenance_page('c052_2026_et_00025','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00025','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00026','ET 5.1','5.1. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. ATI/DESET Página 3 de 7').
clause_of('c052_2026_et_00026','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',26,'5.1. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. ATI/DESET Página 3 de 7').
et_source_item('et_ocs_052_2026',26,'5.1').
et_source_location('et_ocs_052_2026',26,pages([10])).
et_specification('et_ocs_052_2026',26,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','5.1. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. ATI/DESET Página 3 de 7').
et_provenance('c052_2026_et_00026','et_ocs_052_2026',paragraphs([26])).
et_provenance_page('c052_2026_et_00026','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_et_00026','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00027','ET 5.2','5.2. Após o recebimento da documentação que comprova que a renovação foi efetivada, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório.').
clause_of('c052_2026_et_00027','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',27,'5.2. Após o recebimento da documentação que comprova que a renovação foi efetivada, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório.').
et_source_item('et_ocs_052_2026',27,'5.2').
et_source_location('et_ocs_052_2026',27,pages([11])).
et_specification('et_ocs_052_2026',27,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','5.2. Após o recebimento da documentação que comprova que a renovação foi efetivada, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório.').
et_provenance('c052_2026_et_00027','et_ocs_052_2026',paragraphs([27])).
et_provenance_page('c052_2026_et_00027','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00027','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00028','ET 5.3','5.3. A equipe técnica do BNDES, sempre que julgar necessário, realizará consultas ao sítio do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c052_2026_et_00028','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',28,'5.3. A equipe técnica do BNDES, sempre que julgar necessário, realizará consultas ao sítio do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_052_2026',28,'5.3').
et_source_location('et_ocs_052_2026',28,pages([11])).
et_specification('et_ocs_052_2026',28,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','5.3. A equipe técnica do BNDES, sempre que julgar necessário, realizará consultas ao sítio do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_provenance('c052_2026_et_00028','et_ocs_052_2026',paragraphs([28])).
et_provenance_page('c052_2026_et_00028','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00028','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00029','ET 5.4','5.4. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da entrega aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
clause_of('c052_2026_et_00029','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',29,'5.4. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da entrega aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
et_source_item('et_ocs_052_2026',29,'5.4').
et_source_location('et_ocs_052_2026',29,pages([11])).
et_specification('et_ocs_052_2026',29,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','5.4. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da entrega aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
et_provenance('c052_2026_et_00029','et_ocs_052_2026',paragraphs([29])).
et_provenance_page('c052_2026_et_00029','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00029','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00030','ET 6','6. PENALIDADES').
clause_of('c052_2026_et_00030','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',30,'6. PENALIDADES').
et_source_item('et_ocs_052_2026',30,'6').
et_source_location('et_ocs_052_2026',30,pages([11])).
et_specification('et_ocs_052_2026',30,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6. PENALIDADES').
et_provenance('c052_2026_et_00030','et_ocs_052_2026',paragraphs([30])).
et_provenance_page('c052_2026_et_00030','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00030','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00031','ET 6.1','6.1. O descumprimento do prazo estabelecido no item 5.1 sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato.').
clause_of('c052_2026_et_00031','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',31,'6.1. O descumprimento do prazo estabelecido no item 5.1 sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato.').
et_source_item('et_ocs_052_2026',31,'6.1').
et_source_location('et_ocs_052_2026',31,pages([11])).
et_specification('et_ocs_052_2026',31,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.1. O descumprimento do prazo estabelecido no item 5.1 sujeitará à Contratada a multa correspondente a 0,5% (cinco décimos por cento) do valor global do respectivo contrato, por dia útil de atraso, limitado ao valor máximo de 10% (dez por cento) do valor global do respectivo Contrato.').
et_provenance('c052_2026_et_00031','et_ocs_052_2026',paragraphs([31])).
et_provenance_page('c052_2026_et_00031','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00031','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00032','ET 6.2','6.2. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
clause_of('c052_2026_et_00032','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',32,'6.2. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_052_2026',32,'6.2').
et_source_location('et_ocs_052_2026',32,pages([11])).
et_specification('et_ocs_052_2026',32,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.2. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_provenance('c052_2026_et_00032','et_ocs_052_2026',paragraphs([32])).
et_provenance_page('c052_2026_et_00032','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00032','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00033','ET 6.2.1','6.2.1. Advertência;').
clause_of('c052_2026_et_00033','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',33,'6.2.1. Advertência;').
et_source_item('et_ocs_052_2026',33,'6.2.1').
et_source_location('et_ocs_052_2026',33,pages([11])).
et_specification('et_ocs_052_2026',33,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.2.1. Advertência;').
et_provenance('c052_2026_et_00033','et_ocs_052_2026',paragraphs([33])).
et_provenance_page('c052_2026_et_00033','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00033','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00034','ET 6.2.2','6.2.2. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração;').
clause_of('c052_2026_et_00034','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',34,'6.2.2. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração;').
et_source_item('et_ocs_052_2026',34,'6.2.2').
et_source_location('et_ocs_052_2026',34,pages([11])).
et_specification('et_ocs_052_2026',34,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.2.2. Multa de até 10% (dez por cento) sobre a parcela do Contrato descumprida, em virtude da inobservância de quaisquer obrigações e prazos não previstos nas alíneas anteriores ou de qualquer outro descumprimento contratual, apurado de acordo com a gravidade da infração;').
et_provenance('c052_2026_et_00034','et_ocs_052_2026',paragraphs([34])).
et_provenance_page('c052_2026_et_00034','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00034','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00035','ET 6.2.3','6.2.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. ATI/DESET Página 4 de 7').
clause_of('c052_2026_et_00035','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',35,'6.2.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. ATI/DESET Página 4 de 7').
et_source_item('et_ocs_052_2026',35,'6.2.3').
et_source_location('et_ocs_052_2026',35,pages([11])).
et_specification('et_ocs_052_2026',35,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.2.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e gravidade da infração cometida. ATI/DESET Página 4 de 7').
et_provenance('c052_2026_et_00035','et_ocs_052_2026',paragraphs([35])).
et_provenance_page('c052_2026_et_00035','et_ocs_052_2026',pages([11])).
et_clause_scope('c052_2026_et_00035','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00036','ET 6.3','6.3. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c052_2026_et_00036','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',36,'6.3. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_052_2026',36,'6.3').
et_source_location('et_ocs_052_2026',36,pages([12])).
et_specification('et_ocs_052_2026',36,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','6.3. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_provenance('c052_2026_et_00036','et_ocs_052_2026',paragraphs([36])).
et_provenance_page('c052_2026_et_00036','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00036','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00037','ET 7','7. VIGÊNCIA CONTRATUAL').
clause_of('c052_2026_et_00037','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',37,'7. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_052_2026',37,'7').
et_source_location('et_ocs_052_2026',37,pages([12])).
et_specification('et_ocs_052_2026',37,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','7. VIGÊNCIA CONTRATUAL').
et_provenance('c052_2026_et_00037','et_ocs_052_2026',paragraphs([37])).
et_provenance_page('c052_2026_et_00037','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00037','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00038','ET 7.1','7.1. A vigência do Contrato será de 12 (doze) meses, sem possibilidade de renovação, a contar da data de sua assinatura ou de 09/03/2026, o que ocorrer por último.').
clause_of('c052_2026_et_00038','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',38,'7.1. A vigência do Contrato será de 12 (doze) meses, sem possibilidade de renovação, a contar da data de sua assinatura ou de 09/03/2026, o que ocorrer por último.').
et_source_item('et_ocs_052_2026',38,'7.1').
et_source_location('et_ocs_052_2026',38,pages([12])).
et_specification('et_ocs_052_2026',38,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','7.1. A vigência do Contrato será de 12 (doze) meses, sem possibilidade de renovação, a contar da data de sua assinatura ou de 09/03/2026, o que ocorrer por último.').
et_provenance('c052_2026_et_00038','et_ocs_052_2026',paragraphs([38])).
et_provenance_page('c052_2026_et_00038','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00038','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00039','ET 8','8. CONDIÇÕES DE PAGAMENTO').
clause_of('c052_2026_et_00039','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',39,'8. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_052_2026',39,'8').
et_source_location('et_ocs_052_2026',39,pages([12])).
et_specification('et_ocs_052_2026',39,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','8. CONDIÇÕES DE PAGAMENTO').
et_provenance('c052_2026_et_00039','et_ocs_052_2026',paragraphs([39])).
et_provenance_page('c052_2026_et_00039','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00039','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00040','ET 8.1','8.1. O pagamento do valor referente a subscrição de uso, atualização e suporte técnico especializado da solução será efetuado em uma parcela anual e ocorrerá após a emissão do “Termo de Recebimento Definitivo” (subitem 5.4).').
clause_of('c052_2026_et_00040','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',40,'8.1. O pagamento do valor referente a subscrição de uso, atualização e suporte técnico especializado da solução será efetuado em uma parcela anual e ocorrerá após a emissão do “Termo de Recebimento Definitivo” (subitem 5.4).').
et_source_item('et_ocs_052_2026',40,'8.1').
et_source_location('et_ocs_052_2026',40,pages([12])).
et_specification('et_ocs_052_2026',40,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','8.1. O pagamento do valor referente a subscrição de uso, atualização e suporte técnico especializado da solução será efetuado em uma parcela anual e ocorrerá após a emissão do “Termo de Recebimento Definitivo” (subitem 5.4).').
et_provenance('c052_2026_et_00040','et_ocs_052_2026',paragraphs([40])).
et_provenance_page('c052_2026_et_00040','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00040','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00041','ET 8.2','8.2. A fatura será analisada pelo Gestor do respectivo Contrato ou por membros da equipe técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir nova fatura com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of('c052_2026_et_00041','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',41,'8.2. A fatura será analisada pelo Gestor do respectivo Contrato ou por membros da equipe técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir nova fatura com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_052_2026',41,'8.2').
et_source_location('et_ocs_052_2026',41,pages([12])).
et_specification('et_ocs_052_2026',41,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','8.2. A fatura será analisada pelo Gestor do respectivo Contrato ou por membros da equipe técnica do BNDES, sob sua supervisão, cabendo à Contratada, caso sejam encontradas divergências, emitir nova fatura com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_provenance('c052_2026_et_00041','et_ocs_052_2026',paragraphs([41])).
et_provenance_page('c052_2026_et_00041','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00041','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00042','ET 8.3','8.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c052_2026_et_00042','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',42,'8.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_052_2026',42,'8.3').
et_source_location('et_ocs_052_2026',42,pages([12])).
et_specification('et_ocs_052_2026',42,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','8.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c052_2026_et_00042','et_ocs_052_2026',paragraphs([42])).
et_provenance_page('c052_2026_et_00042','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00042','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00043','ET 9','9. GARANTIA CONTRATUAL').
clause_of('c052_2026_et_00043','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',43,'9. GARANTIA CONTRATUAL').
et_source_item('et_ocs_052_2026',43,'9').
et_source_location('et_ocs_052_2026',43,pages([12])).
et_specification('et_ocs_052_2026',43,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','9. GARANTIA CONTRATUAL').
et_provenance('c052_2026_et_00043','et_ocs_052_2026',paragraphs([43])).
et_provenance_page('c052_2026_et_00043','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00043','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00044','ET 9.1','9.1. Devido ao valor desta contratação, não será exigida da Contratada a prestação de garantia contratual.').
clause_of('c052_2026_et_00044','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',44,'9.1. Devido ao valor desta contratação, não será exigida da Contratada a prestação de garantia contratual.').
et_source_item('et_ocs_052_2026',44,'9.1').
et_source_location('et_ocs_052_2026',44,pages([12])).
et_specification('et_ocs_052_2026',44,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','9.1. Devido ao valor desta contratação, não será exigida da Contratada a prestação de garantia contratual.').
et_provenance('c052_2026_et_00044','et_ocs_052_2026',paragraphs([44])).
et_provenance_page('c052_2026_et_00044','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00044','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00045','ET 10','10. CONFIDENCIALIDADE ATI/DESET Página 5 de 7').
clause_of('c052_2026_et_00045','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',45,'10. CONFIDENCIALIDADE ATI/DESET Página 5 de 7').
et_source_item('et_ocs_052_2026',45,'10').
et_source_location('et_ocs_052_2026',45,pages([12])).
et_specification('et_ocs_052_2026',45,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','10. CONFIDENCIALIDADE ATI/DESET Página 5 de 7').
et_provenance('c052_2026_et_00045','et_ocs_052_2026',paragraphs([45])).
et_provenance_page('c052_2026_et_00045','et_ocs_052_2026',pages([12])).
et_clause_scope('c052_2026_et_00045','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00046','ET 10.1','10.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c052_2026_et_00046','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',46,'10.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
et_source_item('et_ocs_052_2026',46,'10.1').
et_source_location('et_ocs_052_2026',46,pages([13])).
et_specification('et_ocs_052_2026',46,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','10.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
et_provenance('c052_2026_et_00046','et_ocs_052_2026',paragraphs([46])).
et_provenance_page('c052_2026_et_00046','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00046','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00047','ET 11','11. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c052_2026_et_00047','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',47,'11. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_052_2026',47,'11').
et_source_location('et_ocs_052_2026',47,pages([13])).
et_specification('et_ocs_052_2026',47,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c052_2026_et_00047','et_ocs_052_2026',paragraphs([47])).
et_provenance_page('c052_2026_et_00047','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00047','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00048','ET 11.1','11.1. Além de outras obrigações estabelecidas nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
clause_of('c052_2026_et_00048','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',48,'11.1. Além de outras obrigações estabelecidas nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
et_source_item('et_ocs_052_2026',48,'11.1').
et_source_location('et_ocs_052_2026',48,pages([13])).
et_specification('et_ocs_052_2026',48,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1. Além de outras obrigações estabelecidas nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
et_provenance('c052_2026_et_00048','et_ocs_052_2026',paragraphs([48])).
et_provenance_page('c052_2026_et_00048','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00048','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00049','ET 11.1.1','11.1.1. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
clause_of('c052_2026_et_00049','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',49,'11.1.1. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
et_source_item('et_ocs_052_2026',49,'11.1.1').
et_source_location('et_ocs_052_2026',49,pages([13])).
et_specification('et_ocs_052_2026',49,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.1. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
et_provenance('c052_2026_et_00049','et_ocs_052_2026',paragraphs([49])).
et_provenance_page('c052_2026_et_00049','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00049','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00050','ET 11.1.2','11.1.2. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c052_2026_et_00050','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',50,'11.1.2. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
et_source_item('et_ocs_052_2026',50,'11.1.2').
et_source_location('et_ocs_052_2026',50,pages([13])).
et_specification('et_ocs_052_2026',50,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.2. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
et_provenance('c052_2026_et_00050','et_ocs_052_2026',paragraphs([50])).
et_provenance_page('c052_2026_et_00050','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00050','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00051','ET 11.1.3','11.1.3. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
clause_of('c052_2026_et_00051','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',51,'11.1.3. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
et_source_item('et_ocs_052_2026',51,'11.1.3').
et_source_location('et_ocs_052_2026',51,pages([13])).
et_specification('et_ocs_052_2026',51,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.3. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
et_provenance('c052_2026_et_00051','et_ocs_052_2026',paragraphs([51])).
et_provenance_page('c052_2026_et_00051','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00051','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00052','ET 11.1.4','11.1.4. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
clause_of('c052_2026_et_00052','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',52,'11.1.4. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
et_source_item('et_ocs_052_2026',52,'11.1.4').
et_source_location('et_ocs_052_2026',52,pages([13])).
et_specification('et_ocs_052_2026',52,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.4. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
et_provenance('c052_2026_et_00052','et_ocs_052_2026',paragraphs([52])).
et_provenance_page('c052_2026_et_00052','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00052','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00053','ET 11.1.5','11.1.5. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
clause_of('c052_2026_et_00053','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',53,'11.1.5. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
et_source_item('et_ocs_052_2026',53,'11.1.5').
et_source_location('et_ocs_052_2026',53,pages([13])).
et_specification('et_ocs_052_2026',53,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.5. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
et_provenance('c052_2026_et_00053','et_ocs_052_2026',paragraphs([53])).
et_provenance_page('c052_2026_et_00053','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00053','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00054','ET 11.1.6','11.1.6. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
clause_of('c052_2026_et_00054','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',54,'11.1.6. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
et_source_item('et_ocs_052_2026',54,'11.1.6').
et_source_location('et_ocs_052_2026',54,pages([13])).
et_specification('et_ocs_052_2026',54,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.6. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
et_provenance('c052_2026_et_00054','et_ocs_052_2026',paragraphs([54])).
et_provenance_page('c052_2026_et_00054','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00054','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00055','ET 11.1.7','11.1.7. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; ATI/DESET Página 6 de 7').
clause_of('c052_2026_et_00055','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',55,'11.1.7. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; ATI/DESET Página 6 de 7').
et_source_item('et_ocs_052_2026',55,'11.1.7').
et_source_location('et_ocs_052_2026',55,pages([13])).
et_specification('et_ocs_052_2026',55,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.7. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; ATI/DESET Página 6 de 7').
et_provenance('c052_2026_et_00055','et_ocs_052_2026',paragraphs([55])).
et_provenance_page('c052_2026_et_00055','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_et_00055','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00056','ET 11.1.8','11.1.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
clause_of('c052_2026_et_00056','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',56,'11.1.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
et_source_item('et_ocs_052_2026',56,'11.1.8').
et_source_location('et_ocs_052_2026',56,pages([14])).
et_specification('et_ocs_052_2026',56,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
et_provenance('c052_2026_et_00056','et_ocs_052_2026',paragraphs([56])).
et_provenance_page('c052_2026_et_00056','et_ocs_052_2026',pages([14])).
et_clause_scope('c052_2026_et_00056','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00057','ET 11.1.9','11.1.9. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
clause_of('c052_2026_et_00057','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',57,'11.1.9. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
et_source_item('et_ocs_052_2026',57,'11.1.9').
et_source_location('et_ocs_052_2026',57,pages([14])).
et_specification('et_ocs_052_2026',57,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.9. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
et_provenance('c052_2026_et_00057','et_ocs_052_2026',paragraphs([57])).
et_provenance_page('c052_2026_et_00057','et_ocs_052_2026',pages([14])).
et_clause_scope('c052_2026_et_00057','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00058','ET 11.1.10','11.1.10. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
clause_of('c052_2026_et_00058','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',58,'11.1.10. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
et_source_item('et_ocs_052_2026',58,'11.1.10').
et_source_location('et_ocs_052_2026',58,pages([14])).
et_specification('et_ocs_052_2026',58,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.10. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
et_provenance('c052_2026_et_00058','et_ocs_052_2026',paragraphs([58])).
et_provenance_page('c052_2026_et_00058','et_ocs_052_2026',pages([14])).
et_clause_scope('c052_2026_et_00058','general').
contract_clause('contrato_ocs_052_2026','c052_2026_et_00059','ET 11.1.11','11.1.11. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores. ATI/DESET Página 7 de 7').
clause_of('c052_2026_et_00059','contrato_ocs_052_2026').
et_source_paragraph('et_ocs_052_2026',59,'11.1.11. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores. ATI/DESET Página 7 de 7').
et_source_item('et_ocs_052_2026',59,'11.1.11').
et_source_location('et_ocs_052_2026',59,pages([14])).
et_specification('et_ocs_052_2026',59,'symantec_endpoint_protection_subscription_updates_and_technical_support','documented_item','11.1.11. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores. ATI/DESET Página 7 de 7').
et_provenance('c052_2026_et_00059','et_ocs_052_2026',paragraphs([59])).
et_provenance_page('c052_2026_et_00059','et_ocs_052_2026',pages([14])).
et_clause_scope('c052_2026_et_00059','general').
et_document('et_ocs_052_2026','Contrato_OCS_052_2026.pdf','22983bec84975a17ebd7019aa0135e17bbdc6d0afcb6c9eabe82f2589003637f').
et_document_for_contract('et_ocs_052_2026','contrato_ocs_052_2026').
et_document_pdf_pages('et_ocs_052_2026',[8,9,10,11,12,13,14]).
et_document_link('et_ocs_052_2026','contrato_ocs_052_2026','c052_2026_main_00004').
annex_document_status('contrato_ocs_052_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_052_2026',2,'page_15',[15],'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 Proposta comercial no: 2026101-01 Rio de Janeiro, 28 de janeiro de 2026. Ao BNDS - BANCO NACIONAL DE DESENVOLVIMENTO SOCIAL. Prezado(a), Segue nossa proposta comercial para aquisição do(s) produto(s)/serviço(s) listado(s) abaixo: Valor Total Item Descrição Quant. R$ 01 Endpoint Protection, Subscription License with Support, AGG-SES – SUB 100-499 Devices, 1Y * 315 R$ 33.700,15 Total R$ 33.700,15 *Suporte do Fabricante Condições comerciais Forma de pagamento: À vista Validade da proposta: 28/02/2026 Prazo de entrega: Em até 10 dias após a emissão da ordem de compra. Observações: Impostos e taxas já inclusos. Atenciosamente, André Luis Ribeiro Alo Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
annex_source_unit('doc_ocs_052_2026',2,'page_16',[16],'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 A Future Pioneira no mercado brasileiro de Segurança da Informação, possuímos uma sólida base de clientes, distribuídos em diversos portes e seguimentos, atendendo desde grandes empresas públicas e privadas, até empresas de médio porte. Atuando sempre com ferramentas líderes e fabricantes reconhecidos, temos uma equipe altamente qualificada e estamos preparados para entender e endereçar os desafios de nossos clientes, atendendo de forma consultiva e apoiando as empresas nos crescentes desafios relacionados à Segurança da Informação. Com um modelo adaptável, atendemos tanto os clientes que desejam realizar apenas compras tradicionais (aquisição de produtos, implantação e treinamento), quanto àqueles que entendem a Segurança da Informação como um serviço essencial e optam pela contratação de SLA (produtos e serviços entregues como uma única solução), podendo desta forma focar na estratégia e em seu negócio. Com isso mantemos uma empresa sustentável e sempre pronta a apoiar nossos clientes. Nossas Soluções Entendemos que cada componente do ecossistema de TI precisa ser protegido de forma planejada e ordenada. Neste sentido, baseamos nossa estratégia de defesa em três pilares: Planejamento, Proteção e Resposta, distribuídos em oito soluções completas. Planejamento § Adequação às leis e normas No pilar de Planejamento, através de nossa solução de Adequação às Leis e Normas, analisamos o ambiente do cliente com base nas principais Leis, Normas e Frameworks de mercado, identificamos seu nível atual de maturidade, entendemos seus objetivos de curto, médio e longo prazo, e, com isso, o apoiamos a traçar um roadmap de segurança, baseando- nos nas suas necessidades e orçamento. Proteção No pilar de Proteção, aplicamos o modelo de defesa em profundidade, diluindo o orçamento do cliente entre cinco diferentes camadas, evitando assim que o comprometimento de uma linha de defesa deixe o ambiente totalmente desprotegido. § Proteção de Usuários Devido à evolução do ecossistema de T.I., além dos seus colaboradores, clientes e parceiros de negócio tornaram-se usuários dos sistemas de informação das companhias. Este cenário, em conjunto com o advento do trabalho remoto, faz com que os usuários estejam por todas as partes (dentro da empresa, mas também em suas respectivas casas, cybercafés, ou mesmo dentro de outras companhias). Assim, uma solução completa de segurança da informação deve proteger os usuários onde quer que eles estejam. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
annex_source_unit('doc_ocs_052_2026',2,'page_17',[17],'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 § Proteção das Informações Com a evolução dos modelos de negócio, cada vez mais digitais, a informação consolidou-se como o bem mais valioso da maioria das empresas. Entretanto, agora elas podem estar armazenadas em seu data center, em uma nuvem pública ou mesmo em um dispositivo pessoal de seu colaborador. A Future utiliza toda a sua experiência para apoiar seus clientes a proteger suas informações mais críticas durante todo seu ciclo de vida, desde sua criação até seu descarte. § Proteção dos Meios de Comunicação A evolução tecnológica e a demanda crescente por mobilidade muda a cada dia os limites dos perímetros conhecidos. Agora, além de proteger a rede tradicional, os gestores de T.I. e de Segurança da Informação direcionam sua atenção para as redes wi-fi, redes OT e IoT, e principalmente para a nuvem. Assim, para proteger a comunicação é necessário ir muito além de comprar apenas um NGFW. § Proteção dos Dispositivos Foi-se o tempo em que proteger os desktops e os servidores corporativos garantiam a proteção do parque computacional de uma empresa, ou que a instalação de um antimalware protegia um dispositivo. Hoje em dia BYOD já é uma realidade, assim como o uso de dispositivos OT, IoT e IaaS (infraestrutura como serviço). Por outro lado, ferramentas tradicionais antimalware não são capazes de parar ataques direcionados e ameaças avançadas. § Proteção das Aplicações Devido a transformação digital as aplicações corporativas ganham cada vez mais espaço nas reuniões executivas. De modo geral, o negócio de uma companhia está baseado nestas aplicações ou, minimamente, depende delas para operar em termos de gestão, logística, entre outros. Assim, proteger as aplicações de negócio tornou-se vital para as companhias. Resposta § Gestão de Ameaças Muitas empresas abordam a gestão das ameaças através de processos pontuais, tais como varreduras de vulnerabilidades, testes de invasão ou monitoração de incidentes. A Future propõe a seus clientes uma abordagem completa sobre o tema, unindo Gestão de Riscos e a Gestão dos Incidentes, com todos os seus subprocessos, para garantir uma visão 360o sobre o tema. § Gestão da Continuidade do Negócio Uma vez que o negócio das empresas está cada vez mais dependente de seus sistemas de informação, garantir a operação adequada destes sistemas muitas vezes é garantir a própria continuidade do negócio. Entretanto, isso supõe um grande desafio, uma vez que, além de tecnologia, envolve processos e pessoas. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
annex_source_unit('doc_ocs_052_2026',2,'page_18',[18],'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 Camadas de Serviço Através de nossas duas avançadas centrais de inteligência (SIC), provemos aos nossos clientes uma abordagem completa de serviços de segurança para todas as nossas soluções, distribuída em cinco camadas. Com processos e sistemas alinhados com as práticas do ITIL e do PMI, e uma equipe de especialistas certificados e experientes, tais centrais operam em regime 24 x 7 x 365, com infraestrutura redundante que atende aos mais rígidos padrões de operação de TI. Mantendo o viés da flexibilidade, nossos clientes podem contratar uma das camadas ou combiná-las do modo mais adequado ao atendimento de suas necessidades. Suporte Operação Proatividade Preditividade Consultoria § Suporte Com profissionais certificados nas principais tecnologias do mercado, incluindo aquelas que não são comercializadas pela Future, garantimos o suporte aos ativos de segurança através de um sistema de Service Desk completo. Com abertura de chamados online, níveis de severidade, SLA e ampla base de conhecimento, solucionamos problemas e realizamos a manutenção preventiva e evolutiva do ambiente operacional, além da atualização constante das versões dos produtos gerenciados, o que minimiza os impactos das mudanças, garantindo a segurança e a continuidade dos negócios. § Operação A fim de endereçar um dos principais desafios das empresas atualmente, a escassez de mão de obra própria, temos equipes altamente especializadas para garantir o funcionamento das tecnologias de proteção de segurança, de forma padronizada e em regime 24x7x365. Assim, nossos clientes podem focar seu time nos níveis tático e estratégico, garantindo a excelência de seu negócio enquanto garantimos a segurança das suas informações. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
annex_source_unit('doc_ocs_052_2026',2,'page_19',[19],'Future Technologies lnformática LTDA CNPJ: 01.933.257/0001-69 Insc. Est.: 78.568.585 § Proatividade A inclusão da camada de proatividade às anteriores eleva o nível do serviço ao que é conhecido como Serviço Gerenciado. Atuando de forma proativa, analisamos constantemente o ambiente de nossos clientes e seus mecanismos de proteção. Assim, graças a todo o conhecimento gerado por nossa equipe de pesquisas, garantimos a adequação às boas práticas de mercado, aumentando a capacidade de resposta aos incidentes e mantendo o ambiente de nossos clientes seguro. § Preditividade A inclusão da camada de preditividade agrega inteligência avançada à central de operação de segurança (SOC) a transformando em uma central de inteligência de segurança (SIC). A análise das ameaças e incidentes globais provê ao nosso time a capacidade de antever eventuais ataques aos nossos clientes, podendo desta forma implantar controles compensatórios emergenciais em casos de necessidade. § Consultoria A quinta camada, a de consultoria, objetiva apoiar o cliente na definição das melhores estratégias de segurança para seu ambiente. Integrado ao SIC, nosso time de consultoria está diretamente relacionado com os profissionais que melhor entendem de cyber defesa e de cyber ataque, garantindo que nossos clientes tenham uma arquitetura adequada para proteção e resposta às ameaças. Parceiros Focados em entregar soluções completas e mantendo sempre um padrão de excelência, trabalhamos com grandes marcas e fabricantes inovadores, buscando sempre produtos que agreguem valor aos nossos serviços. Assim, possibilitamos aos nossos clientes desenvolver seus negócios em um ambiente mais seguro. Seja cliente Future e tenha sempre com quem contar! As informações contidas nesta proposta e em seus anexos são consideradas confidenciais, sendo expressamente proibida a divulgação de seu conteúdo e dos dados tratados direta e indiretamente neste processo. As partes assumem o compromisso de não divulgar a terceiros, nem dar destinação diversa a tais informações, que não seja para os fins deste processo. A proposta só deve ser divulgada para fins de avaliação de seu conteúdo, a fim de aprovação do objeto da mesma. Constitui-se, da mesma forma, condição de sigilo, todas as tratativas, informações, documentos, condições comerciais, memórias de cálculo, oriundos do relacionamento pré e pós-contratual, que em conjunto com o item acima, são designadas “Informações Comerciais”, os quais, por sua natureza, caracterizam o acesso a informações privilegiadas pelas partes, inclusive por seus representantes, empregados e prepostos. Rua Doutor Nelson de Sa Earp, N° 95 - Salas 515 e 516 +55 (24) 2232-5850 Centro - Petrópolis/RJ - Brasil CEP: 25.680-195 contato@future.com.br www.future.com.br Documento Restrito').
annex_source_unit('doc_ocs_052_2026',2,'page_20',[20],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO II – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. Penalidade (Ajuste de penalidades. pagamento). Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET Página 1 de 3 Elaborado por: Revisado por: David Silva Boechat Gedir Fabiano de Moraes Gonçaves ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
annex_source_unit('doc_ocs_052_2026',2,'page_21',[21],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por parte serviços de suporte e orientação para manter a prestação do da Contratada técnica. serviço. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 2 de 3 Elaborado por: Revisado por: David Silva Boechat Gedir Fabiano de Moraes Gonçaves ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 111816-8 Matr. 09510-9').
document_unit_parent('c052_2026_norm_0001','c052_2026_main_00004').
contract_provenance('c052_2026_norm_0001','doc_ocs_052_2026',paragraphs([4])).
contract_provenance_page('c052_2026_norm_0001','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0001','1. OBJETO','1. OBJETO: Contratação de subscrição de uso, atualização e suporte técnico especializado para solução de antivírus Symantec Endpoint Protection para servidores Windows, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c052_2026_norm_0001','contrato_ocs_052_2026').
contract_legal_relation('c052_2026_norm_0001','duty_to_act','c052_2026_provider','perform_contracted_service','none','general').
contract_action_target('c052_2026_norm_0001','perform_contracted_service','symantec_endpoint_protection_subscription_updates_and_technical_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c052_2026_lm_0001','duty_to_act').
instance_of('c052_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0001','c052_2026_norm_0001').
legal_moment_bearer('c052_2026_lm_0001','c052_2026_provider').
legal_moment_action('c052_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c052_2026_lm_0001','none').
legal_moment_part_of_agreement('c052_2026_lm_0001','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0001','duty_to_act','c052_2026_provider','perform_contracted_service').
document_unit_parent('c052_2026_norm_0002','c052_2026_main_00056').
contract_provenance('c052_2026_norm_0002','doc_ocs_052_2026',paragraphs([56])).
contract_provenance_page('c052_2026_norm_0002','doc_ocs_052_2026',pages([6])).
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0002','9. GESTÃO','9. GESTÃO: Fica designado Gestor o Coordenador de Serviço da Gerência de Produção e Continuidade de TI, da ATI (ATI/DESET/GPRO), função atualmente exercida pelo funcionário Alexandre Britto Goulart, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E em caso de ausência do gestor, seu substituto, Daniel da Cunha Schmidt.').
clause_of('c052_2026_norm_0002','contrato_ocs_052_2026').
contract_legal_relation('c052_2026_norm_0002','right_to_action','c052_2026_customer','audit_contract_execution','none','general').
contract_action_target('c052_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c052_2026_lm_0002','right_to_action').
instance_of('c052_2026_lm_0002','sc_entitlement').
legal_moment_source('c052_2026_lm_0002','c052_2026_norm_0002').
legal_moment_bearer('c052_2026_lm_0002','c052_2026_customer').
legal_moment_action('c052_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c052_2026_lm_0002','none').
legal_moment_part_of_agreement('c052_2026_lm_0002','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0002','right_to_action','c052_2026_customer','audit_contract_execution').
document_unit_parent('c052_2026_norm_0003','c052_2026_main_00004').
contract_provenance('c052_2026_norm_0003','doc_ocs_052_2026',paragraphs([4])).
contract_provenance_page('c052_2026_norm_0003','doc_ocs_052_2026',pages([1])).
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0003','1. OBJETO','1. OBJETO: Contratação de subscrição de uso, atualização e suporte técnico especializado para solução de antivírus Symantec Endpoint Protection para servidores Windows, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c052_2026_norm_0003','contrato_ocs_052_2026').
contract_legal_relation('c052_2026_norm_0003','duty_to_act','c052_2026_provider','provide_technical_support','none','general').
contract_action_target('c052_2026_norm_0003','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c052_2026_lm_0003','duty_to_act').
instance_of('c052_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0003','c052_2026_norm_0003').
legal_moment_bearer('c052_2026_lm_0003','c052_2026_provider').
legal_moment_action('c052_2026_lm_0003','provide_technical_support').
legal_moment_condition('c052_2026_lm_0003','none').
legal_moment_part_of_agreement('c052_2026_lm_0003','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0003','duty_to_act','c052_2026_provider','provide_technical_support').
document_unit_parent('c052_2026_norm_0004','c052_2026_et_00017').
et_provenance('c052_2026_norm_0004','et_ocs_052_2026',paragraphs([17])).
et_provenance_page('c052_2026_norm_0004','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_norm_0004','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0004','ET 4.1','4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP.').
clause_of('c052_2026_norm_0004','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0004','duty_to_act','c052_2026_provider','provide_technical_support','none','general').
et_action_target('c052_2026_norm_0004','provide_technical_support','customer_systems').
instance_of('c052_2026_lm_0004','duty_to_act').
instance_of('c052_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0004','c052_2026_norm_0004').
legal_moment_bearer('c052_2026_lm_0004','c052_2026_provider').
legal_moment_action('c052_2026_lm_0004','provide_technical_support').
legal_moment_condition('c052_2026_lm_0004','none').
legal_moment_part_of_agreement('c052_2026_lm_0004','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0004','duty_to_act','c052_2026_provider','provide_technical_support').
document_unit_parent('c052_2026_norm_0005','c052_2026_et_00017').
et_provenance('c052_2026_norm_0005','et_ocs_052_2026',paragraphs([17])).
et_provenance_page('c052_2026_norm_0005','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_norm_0005','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0005','ET 4.1','4.1. O serviço de suporte técnico abrangerá a manutenção e atualização de todos os componentes do SEP.').
clause_of('c052_2026_norm_0005','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0005','duty_to_act','c052_2026_provider','maintain_and_update_all_contracted_solution_components','none','general').
et_action_target('c052_2026_norm_0005','maintain_and_update_all_contracted_solution_components','customer_security_systems').
action_type('maintain_and_update_all_contracted_solution_components').
action_label('maintain_and_update_all_contracted_solution_components','maintain and update all contracted solution components').
instance_of('c052_2026_lm_0005','duty_to_act').
instance_of('c052_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0005','c052_2026_norm_0005').
legal_moment_bearer('c052_2026_lm_0005','c052_2026_provider').
legal_moment_action('c052_2026_lm_0005','maintain_and_update_all_contracted_solution_components').
legal_moment_condition('c052_2026_lm_0005','none').
legal_moment_part_of_agreement('c052_2026_lm_0005','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0005','duty_to_act','c052_2026_provider','maintain_and_update_all_contracted_solution_components').
document_unit_parent('c052_2026_norm_0006','c052_2026_et_00018').
et_provenance('c052_2026_norm_0006','et_ocs_052_2026',paragraphs([18])).
et_provenance_page('c052_2026_norm_0006','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_norm_0006','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0006','ET 4.2','4.2. O serviço de suporte técnico inclui as atualizações da base de dados de ameaças conhecidas e heurísticas para detecção de ameaças desconhecidas.').
clause_of('c052_2026_norm_0006','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0006','duty_to_act','c052_2026_provider','provide_threat_database_and_heuristic_updates','none','general').
et_action_target('c052_2026_norm_0006','provide_threat_database_and_heuristic_updates','customer_endpoint_protection_software').
action_type('provide_threat_database_and_heuristic_updates').
action_label('provide_threat_database_and_heuristic_updates','provide threat database and heuristic updates').
instance_of('c052_2026_lm_0006','duty_to_act').
instance_of('c052_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0006','c052_2026_norm_0006').
legal_moment_bearer('c052_2026_lm_0006','c052_2026_provider').
legal_moment_action('c052_2026_lm_0006','provide_threat_database_and_heuristic_updates').
legal_moment_condition('c052_2026_lm_0006','none').
legal_moment_part_of_agreement('c052_2026_lm_0006','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0006','duty_to_act','c052_2026_provider','provide_threat_database_and_heuristic_updates').
document_unit_parent('c052_2026_norm_0007','c052_2026_et_00019').
et_provenance('c052_2026_norm_0007','et_ocs_052_2026',paragraphs([19])).
et_provenance_page('c052_2026_norm_0007','et_ocs_052_2026',pages([9])).
et_clause_scope('c052_2026_norm_0007','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0007','ET 4.3','4.3. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência de severidade crítica (1), inclusive em feriados e fins de semana.').
clause_of('c052_2026_norm_0007','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0007','duty_to_act','c052_2026_provider','provide_24x7_support_for_critical_incidents','if_ticket_critical_severity','general').
et_action_target('c052_2026_norm_0007','provide_24x7_support_for_critical_incidents','customer_endpoint_protection_software').
action_type('provide_24x7_support_for_critical_incidents').
action_label('provide_24x7_support_for_critical_incidents','provide 24x7 support for critical incidents').
instance_of('c052_2026_lm_0007','duty_to_act').
instance_of('c052_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0007','c052_2026_norm_0007').
legal_moment_bearer('c052_2026_lm_0007','c052_2026_provider').
legal_moment_action('c052_2026_lm_0007','provide_24x7_support_for_critical_incidents').
legal_moment_condition('c052_2026_lm_0007','if_ticket_critical_severity').
legal_moment_part_of_agreement('c052_2026_lm_0007','contrato_ocs_052_2026').
document_unit_parent('c052_2026_norm_0008','c052_2026_et_00022').
et_provenance('c052_2026_norm_0008','et_ocs_052_2026',paragraphs([22])).
et_provenance_page('c052_2026_norm_0008','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_norm_0008','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0008','ET 4.5','4.5. O serviço de suporte técnico inclui o acesso pleno ao Portal de Suporte e Base de Conhecimento do fabricante.').
clause_of('c052_2026_norm_0008','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0008','duty_to_act','c052_2026_provider','make_manufacturer_support_portal_available_to_customer','none','general').
et_action_target('c052_2026_norm_0008','make_manufacturer_support_portal_available_to_customer','manufacturer_support_portal').
action_type('make_manufacturer_support_portal_available_to_customer').
action_label('make_manufacturer_support_portal_available_to_customer','make manufacturer support portal available to customer').
instance_of('c052_2026_lm_0008','duty_to_act').
instance_of('c052_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0008','c052_2026_norm_0008').
legal_moment_bearer('c052_2026_lm_0008','c052_2026_provider').
legal_moment_action('c052_2026_lm_0008','make_manufacturer_support_portal_available_to_customer').
legal_moment_condition('c052_2026_lm_0008','none').
legal_moment_part_of_agreement('c052_2026_lm_0008','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0008','duty_to_act','c052_2026_provider','make_manufacturer_support_portal_available_to_customer').
document_unit_parent('c052_2026_norm_0009','c052_2026_et_00023').
et_provenance('c052_2026_norm_0009','et_ocs_052_2026',paragraphs([23])).
et_provenance_page('c052_2026_norm_0009','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_norm_0009','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0009','ET 4.6','4.6. Os manuais e demais documentações devem estar disponíveis para consulta do BNDES pela internet ou serem enviadas em formato digital. As documentações devem ser atualizadas sempre que forem lançadas novas versões, sem ônus adicional ao BNDES.').
clause_of('c052_2026_norm_0009','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0009','duty_to_act','c052_2026_provider','deliver_updated_software_documentation','none','general').
et_action_target('c052_2026_norm_0009','deliver_updated_software_documentation','customer_software_documentation').
action_type('deliver_updated_software_documentation').
action_label('deliver_updated_software_documentation','deliver updated software documentation').
instance_of('c052_2026_lm_0009','duty_to_act').
instance_of('c052_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0009','c052_2026_norm_0009').
legal_moment_bearer('c052_2026_lm_0009','c052_2026_provider').
legal_moment_action('c052_2026_lm_0009','deliver_updated_software_documentation').
legal_moment_condition('c052_2026_lm_0009','none').
legal_moment_part_of_agreement('c052_2026_lm_0009','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0009','duty_to_act','c052_2026_provider','deliver_updated_software_documentation').
document_unit_parent('c052_2026_norm_0010','c052_2026_et_00024').
et_provenance('c052_2026_norm_0010','et_ocs_052_2026',paragraphs([24])).
et_provenance_page('c052_2026_norm_0010','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_norm_0010','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0010','ET 4.7','4.7. A renovação da subscrição deve ser ativada de forma centralizada e sem a necessidade de instalação de novo software nos servidores do BNDES.').
clause_of('c052_2026_norm_0010','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0010','duty_to_act','c052_2026_provider','activate_subscription_renewal_centrally_without_new_server_software_installation','none','general').
et_action_target('c052_2026_norm_0010','activate_subscription_renewal_centrally_without_new_server_software_installation','customer_endpoint_protection_subscription').
action_type('activate_subscription_renewal_centrally_without_new_server_software_installation').
action_label('activate_subscription_renewal_centrally_without_new_server_software_installation','activate subscription renewal centrally without new server software installation').
instance_of('c052_2026_lm_0010','duty_to_act').
instance_of('c052_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0010','c052_2026_norm_0010').
legal_moment_bearer('c052_2026_lm_0010','c052_2026_provider').
legal_moment_action('c052_2026_lm_0010','activate_subscription_renewal_centrally_without_new_server_software_installation').
legal_moment_condition('c052_2026_lm_0010','none').
legal_moment_part_of_agreement('c052_2026_lm_0010','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0010','duty_to_act','c052_2026_provider','activate_subscription_renewal_centrally_without_new_server_software_installation').
document_unit_parent('c052_2026_norm_0011','c052_2026_et_00026').
et_provenance('c052_2026_norm_0011','et_ocs_052_2026',paragraphs([26])).
et_provenance_page('c052_2026_norm_0011','et_ocs_052_2026',pages([10])).
et_clause_scope('c052_2026_norm_0011','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0011','ET 5.1','5.1. A Contratada deverá executar, em até 10 (dez) dias corridos a partir da convocação do BNDES, a entrega da documentação emitida pelo fabricante que comprove a efetivação da renovação da subscrição de uso, atualização e suporte técnico especializado do produto por 12 meses, contendo, minimamente, a menção ao BNDES como usuário final das licenças, o quantitativo de licenças e o período de validade das mesmas. ATI/DESET Página 3 de 7').
clause_of('c052_2026_norm_0011','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0011','duty_to_act','c052_2026_provider','deliver_manufacturer_subscription_renewal_confirmation','upon_customer_request','general').
et_action_target('c052_2026_norm_0011','deliver_manufacturer_subscription_renewal_confirmation','customer_endpoint_protection_subscription').
action_type('deliver_manufacturer_subscription_renewal_confirmation').
action_label('deliver_manufacturer_subscription_renewal_confirmation','deliver manufacturer subscription renewal confirmation').
instance_of('c052_2026_lm_0011','duty_to_act').
instance_of('c052_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0011','c052_2026_norm_0011').
legal_moment_bearer('c052_2026_lm_0011','c052_2026_provider').
legal_moment_action('c052_2026_lm_0011','deliver_manufacturer_subscription_renewal_confirmation').
legal_moment_condition('c052_2026_lm_0011','upon_customer_request').
legal_moment_part_of_agreement('c052_2026_lm_0011','contrato_ocs_052_2026').
document_unit_parent('c052_2026_norm_0012','c052_2026_et_00046').
et_provenance('c052_2026_norm_0012','et_ocs_052_2026',paragraphs([46])).
et_provenance_page('c052_2026_norm_0012','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_norm_0012','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0012','ET 10.1','10.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c052_2026_norm_0012','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0012','duty_to_act','c052_2026_provider','maintain_confidentiality_of_information','if_access_to_confidential_information','general').
et_action_target('c052_2026_norm_0012','maintain_confidentiality_of_information','customer_information').
action_type('maintain_confidentiality_of_information').
action_label('maintain_confidentiality_of_information','maintain confidentiality of information').
instance_of('c052_2026_lm_0012','duty_to_act').
instance_of('c052_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0012','c052_2026_norm_0012').
legal_moment_bearer('c052_2026_lm_0012','c052_2026_provider').
legal_moment_action('c052_2026_lm_0012','maintain_confidentiality_of_information').
legal_moment_condition('c052_2026_lm_0012','if_access_to_confidential_information').
legal_moment_part_of_agreement('c052_2026_lm_0012','contrato_ocs_052_2026').
document_unit_parent('c052_2026_norm_0013','c052_2026_et_00053').
et_provenance('c052_2026_norm_0013','et_ocs_052_2026',paragraphs([53])).
et_provenance_page('c052_2026_norm_0013','et_ocs_052_2026',pages([13])).
et_clause_scope('c052_2026_norm_0013','general').
contract_clause('contrato_ocs_052_2026','c052_2026_norm_0013','ET 11.1.5','11.1.5. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
clause_of('c052_2026_norm_0013','contrato_ocs_052_2026').
et_legal_relation('c052_2026_norm_0013','duty_to_act','c052_2026_provider','allow_customer_contract_inspections','none','general').
et_action_target('c052_2026_norm_0013','allow_customer_contract_inspections','contract_execution').
action_type('allow_customer_contract_inspections').
action_label('allow_customer_contract_inspections','allow customer contract inspections').
instance_of('c052_2026_lm_0013','duty_to_act').
instance_of('c052_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c052_2026_lm_0013','c052_2026_norm_0013').
legal_moment_bearer('c052_2026_lm_0013','c052_2026_provider').
legal_moment_action('c052_2026_lm_0013','allow_customer_contract_inspections').
legal_moment_condition('c052_2026_lm_0013','none').
legal_moment_part_of_agreement('c052_2026_lm_0013','contrato_ocs_052_2026').
legal_relation_instance('c052_2026_norm_0013','duty_to_act','c052_2026_provider','allow_customer_contract_inspections').
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. Penalidade (Ajuste de pagamento).','Contratada').
contract_risk_allocation_source('risk_052_2026_001','doc_ocs_052_2026',20,102).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_052_2026_002','doc_ocs_052_2026',20,103).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('risk_052_2026_003','doc_ocs_052_2026',20,202).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_052_2026_004','doc_ocs_052_2026',20,203).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_052_2026_005','doc_ocs_052_2026',21,102).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_006','Risco da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço.','BNDES').
contract_risk_allocation_source('risk_052_2026_006','doc_ocs_052_2026',21,202).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_007','Risco da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('risk_052_2026_007','doc_ocs_052_2026',21,203).
contract_risk_allocation('contrato_ocs_052_2026','risk_052_2026_008','Risco Técnico e/ou Operacional','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_052_2026_008','doc_ocs_052_2026',21,302).
