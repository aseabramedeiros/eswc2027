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

% ===== ABox documental: fonte exclusiva, o PDF deste contrato =====
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_289_2025','Contrato_OCS_289_2025.pdf','3c0b8eb3ad5d6f9763b62f49a90dc2de5c8d673faae85619e5fb0c2eac1a54db',53).
fkm_document_for_contract('doc_ocs_289_2025','contrato_ocs_289_2025').
source_page('doc_ocs_289_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP CONTRATO OCS Nº 289/2025 CONTRATO SAP Nº 4400006549 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFONICA BRASIL S.A., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFONICA BRASIL S.A., com sede em Av. Engenheiro Luiz Carlos Berrini, nº 1376, Cidade Monções, São Paulo/SP, CEP 04.571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0001-62, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 127/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016, autorizado em 13/08/2025, por intermédio da IP ATI/DESET nº 021/2025, de 04/08/2025, conforme previsão orçamentária sob rubricas n° 3101300003 e 3101300099, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_289_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP 1. OBJETO: Prestação de serviços para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nas condições discriminadas nas Especificações Técnicas e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor mensal de R$ 949,00 (novecentos e quarenta e nove reais), perfazendo o valor global de até R$ R$ 34.164,00 (trinta e quatro mil e cento e sessenta e quatro reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de: i) até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e ii) 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses. 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e 2').
source_page('doc_ocs_289_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/08/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a 3').
source_page('doc_ocs_289_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste. 6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: I. advertência; II. multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO; III. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais; e IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 4').
source_page('doc_ocs_289_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP 6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, 5').
source_page('doc_ocs_289_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: 6').
source_page('doc_ocs_289_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES; 7').
source_page('doc_ocs_289_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais; XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo; XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 10. GESTÃO: Fica designado Gestor o Sr. José Maciel Franco Junior, coordenador de serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas, e, em caso de ausência do gestor, os Srs. Alessandro Levachof Berim e Marco Antonio Menezes Santo. 11. FORO: Cidade do Rio de Janeiro. 12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. 8').
source_page('doc_ocs_289_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DECOMP Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento. 12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES TELEFONICA BRASIL S.A. Testemunhas: __________________________________ __________________________________ 9').
source_page('doc_ocs_289_2025',10,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO II - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo: 1.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 1.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses. 1.2. O objeto será contratado em 1 (um) único item de ACESSO BLOOMBERG, com vistas a permitir que haja redundância e independência entre a nova rede, substituindo o item correspondente ao objeto do antigo contrato OCS nº 112/2021 (Oi), e a rede existente, objeto do contrato OCS nº 113/2021 (Algar): 1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',11,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino 621 Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP 1.3. O ACESSO BLOOMBERG especificado no item 1.2.1 deverá ser arrematado por empresa distinta da CONTRATADA pelo contrato OCS nº 113/2021 (Algar), com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada no item 0, para que a redundância estabelecida pelo item 1.2, possa ser garantida por intermédio da utilização de redes de dados com infraestruturas diferentes para esta comunicação de dados. 1.4. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação. 1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas. 2. DESCRIÇÃO 2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à contratação da prestação de serviço de comunicação de dados, entre a rede do BNDES e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas. 2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, será doravante denominado como Unidade Funcional. 2.3. A rede de acesso que fará parte do ACESSO BLOOMBERG – PRINCIPAL (instalação na Localidade A, conforme item 3) é uma abordagem à rede de acesso da Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibilizará ao BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',12,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 2.4. GLOSSÁRIO 2.4.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso. 2.4.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso. 2.4.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica. 2.4.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à CONTRATADA. 2.4.5. LAN (Local Area Network): rede local de computadores. 2.4.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP. 2.4.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium). 2.4.8. Última Milha ou Last Mile: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE). Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',13,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 3. UNIDADE FUNCIONAL DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ 4. SERVIÇO DE ACESSO BLOOMBERG 4.1. CONDIÇÕES GERAIS 4.1.1. Caberá à CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados. 4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES. 4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.1.4. A CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',14,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.2. CONDIÇÕES TÉCNICAS 4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 4.2.2. Todos os equipamentos e canais de comunicação instalados pela CONTRATADA, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association). 4.2.3. Todos os equipamentos alocados pela CONTRATADA para a prestação dos serviços deverão ser instalados em racks de 19 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES. 4.2.4. Além disto, todos os equipamentos instalados pela CONTRATADA para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A. 4.2.5. Todos os equipamentos e canais de comunicação cedidos pela CONTRATADA para prestação dos serviços poderão ocupar, na localidade do item Erro! Fonte de referência não encontrada., no máximo, 4 (quatro) unidades de rack (“4U”). Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',15,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',16,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.2.6. Os custos da CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria. 4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir. 4.2.8. A CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo. 4.2.9. Os equipamentos e canais de comunicação deverão ser instalados na respectiva localidade do item Erro! Fonte de referência não encontrada.. 4.2.10. Caberá a CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG. 4.2.11. A CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO. 4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5. 4.3. REDE BLOOMBERG 4.3.1. A CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',17,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 50 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item Erro! Fonte de referência não encontrada.), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operador, e; 4.3.1.2. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center da Bloomberg e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center da Bloomberg (item 1.2.1)e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo) 4.3.2. A largura de banda de ACESSO BLOOMBERG listada no subitem Erro! Fonte de referência não encontrada. são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet. 4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado pela CONTRATADA como banda adicional. 4.3.4. A CONTRATADA não poderá realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES. 4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido pela Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',18,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET CONTRATADA. 4.4. NÍVEIS MÍNIMOS DE SERVIÇO (NMS) 4.4.1. CONDIÇÕES GERAIS 4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução do serviço de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5. 4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.7.1. 4.4.1.4. O serviço de ACESSO BLOOMBERG implantado pela CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas. 4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa. 4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',19,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos 4.4.1.7. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES. 4.4.1.8. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5. 4.4.1.9. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura. 4.4.1.10. A CONTRATADA, durante o Tempo de Resolução dos chamados, não estará desobrigada do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderá considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas. 4.4.1.11. Na abertura do chamado, a CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado. 4.4.1.12. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',20,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.1.13. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES. 4.4.1.14. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão. 4.4.1.15. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderado pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre a CONTRATADA e o BNDES. 4.4.1.16. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',21,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.1.17. No momento de encerramento de cada chamado, a CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e- mails da Central de Monitoração do BNDES. 4.4.2. REGIME DE OPERAÇÃO 4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados. 4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS 4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem Erro! Fonte de referência não encontrada. deverá ser de, no mínimo, 90% (noventa por cento). 4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: § Ti · D = ¨1 − ¸ × 100 © Tm ¹ Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',22,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES. 4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES. 4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela. 4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos. 4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação. 4.4.3.8. Durante toda a vigência do CONTRATO, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',23,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente. 4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES. 4.5. GERÊNCIA PROATIVA DO SERVIÇO 4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4. 4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas. 4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento da CONTRATADA conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço. 4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema. 4.5.5. Os chamados abertos pela CONTRATADA deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. A CONTRATADA deverá atender aos prazos especificados no item 4.4.1.6. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',24,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração. 4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA. 4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG 4.6.1. Plano de Implantação do Serviço 4.6.1.1. A CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos. 4.6.1.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. 4.6.1.3. Todas as incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',25,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.6.1.4. A aprovação do Plano de Implantação do Serviço dar-se- á de acordo com os critérios estabelecidos no subitem 4.6.1.1, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções. 4.6.2. Implantação do Serviço 4.6.2.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 0 e a CONTRATADA terá até 60 (sessenta) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas. 4.6.2.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 15 (quinze) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. 4.6.2.3. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas. 4.6.2.4. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES. 4.6.2.5. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço de Implantação, para CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em CONTRATO, simultaneamente: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',26,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.6.2.6. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3. 4.6.2.7. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.2.2. 4.6.2.8. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.2.7. 4.6.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 4.6 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo. 4.7. AJUSTES DE PAGAMENTO 4.7.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de implantação descumprimento De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do pagamento dias corridos de atraso referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do pagamento referente ao corridos de atraso valor da implantação e multa – subitem Erro! Fonte de referência não encontrada.. 4.7.2. Na hipótese da CONTRATADA deixar de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',27,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento) 4.7.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%. 4.7.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 4.7.2.1, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima. 4.7.3. Os prazos máximos estipulados no item 4.7.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) 30% (trinta por cento) e multa – Menor que 60,00% subitem Erro! Fonte de referência não encontrada. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',28,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.7.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.7.1 e 4.7.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item Erro! Fonte de referência não encontrada., que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 4.7.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 4.7.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 4.7.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 4.8. OBRIGAÇÕES TÉCNICAS 4.8.1. A CONTRATADA estará obrigada a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES: 4.8.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',29,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϮϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada.. 4.8.2. A CONTRATADA deverá também: 4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA; 4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto; 4.8.2.3. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.4. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.5. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.6. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',30,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',31,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϮϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.2.7. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada; 4.8.2.8. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço; 4.8.2.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO; 4.8.2.10. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; 4.8.2.11. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; 4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO; 4.8.2.13. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 4.8.2.14. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',32,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.2.15. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 4.8.2.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 4.8.2.17. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.18. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 4.9. OBRIGAÇÕES DA CONTRATADA 4.9.1. Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA: 4.9.2. Manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; 4.9.3. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitação; 4.9.4. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',33,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.5. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; 4.9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; 4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; 4.9.8. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do CONTRATO; 4.9.9. Designar 1 (um) preposto como responsável pelo CONTRATO firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; 4.9.10. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente CONTRATO; 4.9.11. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes; 4.9.12. Garantir que o objeto do CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo ; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',34,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO. 4.9.14. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 4.9.15. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 4.9.17. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 4.9.18. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade - Representante, assinado por seus representantes legais; 4.9.19. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO; 4.9.20. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; 4.9.21. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e das obrigações relacionadas a este fato; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',35,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.22. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES, cuja cópia será disponibilizada para a CONTRATADA após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade; 4.9.23. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; 4.9.24. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 4.9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 4.9.26. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO; 4.9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 4.9.28. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas; 4.9.29. Ser responsável por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 4.9.30. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',36,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 5. VISTORIA FACULTATIVA 5.1. É facultado às empresas vistoriar as instalações citadas no item 1.2, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta. 5.2. Em nenhuma hipótese a empresa poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 5.3. Será possível vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 5.4. Durante a vistoria, a empresa será acompanhada por um empregado do BNDES, devendo marcar pelo e-mail licitacoes.infra@bndes.gov.br. 5.5. Todas as vistorias das instalações na Unidade Funcional, citada no item 3, deverão ser solicitadas quando da solicitação de cotação pelo BNDES. 5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 5.8. Durante a vistoria da Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',37,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado. 6. DOCUMENTOS DA PROPOSTA 6.1. Deverá ser apresentada a seguinte documentação para aceitação da proposta: a) Proposta de preços, com preenchimento do modelo de Planilha de Preços disponibilizado pelo BNDES; b) Para a comprovação dos requisitos técnicos será exigido: i. Descrição das características dos equipamentos e circuitos de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; ii. Declaração da própria empresa de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações. 6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 6.2.1. Descrição do OBJETO; 6.2.2. Identificação: nome, endereço completo, CEP e CNPJ; 6.2.3. Identificação do responsável, com seu CPF; 6.2.4. Data e assinatura do responsável; 6.2.5. Prazo de validade da proposta; 6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada. 6.3. Deverá ser apresentada uma Proposta de Preços. 6.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',38,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 6.5. A Proposta de Preços deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 6.6. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de envio da proposta. 6.7. O valor global da proposta comercial corresponderá ao somatório dos preços dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 6.8. Deverá ser apresentada Planilha de Formação de Preços, observando o modelo disponibilizado pelo BNDES, contendo valores unitários mensais e totais. 6.8.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados. 6.8.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 6.9. Não é permitido alterar a estrutura da Planilha de Formação de Preços sem anuência do BNDES. 6.10. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas constantes de sua Proposta e de eventuais documentos a ela anexados. 6.11. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',39,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 7. PAGAMENTOS 7.1. O início da prestação dos serviços ocorrerá após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação. Nenhum pagamento deverá ser efetuado antes da emissão do Termo. 7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no CONTRATO, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação. 7.2. O pagamento para o serviço mensal de acesso, suporte e gerenciamento será conforme os preços individualizados apresentados na proposta comercial da CONTRATADA subtraído de eventuais ajustes (descontos) em função do não cumprimento dos Níveis Mínimos de Serviço (NMS) estabelecidos no item Erro! Fonte de referência não encontrada. destas especificações, sendo: 7.2.1. O pagamento pelo acesso, suporte e gerenciamento será efetuado em parcelas mensais, no mês subsequente à prestação do serviço; 7.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor do primeiro mês cobrado proporcionalmente ao tempo utilizado para o serviço. 7.4. Qualquer pagamento somente poderá ser realizado mediante atendimento expresso das condições de prestação dos serviços, estipuladas no contrato e em seus anexos. 7.5. Para toda efetivação de pagamento, a CONTRATADA deverá apresentar a via original do documento fiscal, seguindo o procedimento do BNDES para apresentação e cadastramento em sistema. O documento fiscal deverá ser apresentado com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento e conter sempre o número do contrato. 7.6. As faturas serão analisadas pelo Gestor do Contrato e por membros da Equipe Técnica de Acompanhamento dos Serviços, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES dentro do mês de competência do faturamento. 7.7. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',40,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança, dentro do mês de competência do faturamento, com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 7.8. Havendo erro na fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à CONTRATADA e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES. 8. PENALIDADES 8.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis contados da notificação do BNDES: 8.1.1. Advertência; 8.1.2. Multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item Erro! Fonte de referência não encontrada.; 8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais, que não estejam previstas no item 8.1.2, inclusive para o descumprimento dos itens Erro! Fonte de referência não encontrada., Erro! Fonte de referência não encontrada. e Erro! Fonte de referência não encontrada.; e 8.1.4. Suspensão do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',41,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 8.2. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa. 8.3. O total das multas aplicadas não poderá exceder a 10% (dez por cento) do valor global do CONTRATO. 9. VIGÊNCIA CONTRATUAL 9.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será: 9.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 9.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses. 10. REAJUSTE 10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de contrato aprovada pelo BNDES. 10.2. O contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 10.3. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. 11. HIPÓTESES DE EXTINÇÃO CONTRATUAL 11.1. O CONTRATO a ser celebrado poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',42,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de CONTRATO ou Créditos, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XII. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',43,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 11.2. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CONTRATO, a mora superior a 90 (noventa) dias. 11.3. Os casos de extinção contratual convencionadas no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelação judicial. 12. SUBCONTRATAÇÃO DA ÚLTIMA MILHA 12.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',44,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 12.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado. 12.1.2. É vedada a subcontratação dos demais serviços. 12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas. 12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço. 12.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, a CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO. No caso de subcontratação, devem ser observadas, ainda, as seguintes condições: 12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos; 12.5. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar; 12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
source_page('doc_ocs_289_2025',45,'PROPOSTA TÉCNICA COMERCIAL Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES Proposta Sales Force: 0003790688 Produto: Metrolan 20Mbps Data: 11/08/2025 Versão: 250711a ***Este documento está clasificado como PUBLICO por TELEFÓNICA. ***This document is classified as PUBLIC by TELEFÓNICA.').
source_page('doc_ocs_289_2025',46,'DA EMPRESA: Razão Social: TELEFONICA S.A CNPJ: 02.558.157/0001-62 Endereço Completo: Avenida Engenheiro Luiz Carlos Berrini nº 1376 Cep: 04571-936 Contato: Rosangela Cristina Fernandes da Silva Correa E-mail: rosangela.correa@telefonica.com Telefone: 21-99555-8233 Ao BNDES Rio de Janeiro - RJ Olá, Considerando a necessidade de promover a digitalização na sua empresa, apresentamos a seguir nossa Proposta Técnica Comercial. Entendemos que para sua companhia é primordial acompanhar as transformações e queremos ser o parceiro que lhes apoiará nessa jornada. Junto com Vivo Empresas sua empresa passará a ter também toda a expertise da Telefônica Tech, empresa do grupo Telefônica que responde globalmente pelos serviços B2B de Segurança, Cloud, IoT e Big Data. A Telefonica Tech possui presença mundial e centros estratégicos na Espanha, Brasil, Reino Unido, Alemanha e Hispam. O intuito é disponibilizarmos a sua empresa o poder de integrar tecnologias projetando soluções únicas para o seu negócio. Juntas, Vivo Empresas e Telefônica Tech, possuem a missão de facilitar e acelerar a transformação digital da sua empresa projetando soluções únicas para o seu negócio, suportadas por profissionais altamente capacitados, processos e plataformas inteligentes e um ecossistema dinâmico de parcerias estratégicas com os fabricantes líderes de mercado. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 1 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',47,'1. 1.1 Telefônica Por que Um dos maiores grupos de Telecom do mundo contratar Experiência garantida com mais de 90 anos de atuação Operação em 14 países Vivo 48,4 bi euros de receita anual 11 SOCs (Security Operations Center) Empresas? 25 Data Centers 1.2 Vivo 93 milhões de clientes R$44 Bi em receita líquida Maior rede de Fibra da América Latina R$9bi de investimento 8ª marca mais valiosa do Brasil Maior rede móvel 3G/4G/4.5G 1.3 Vivo Empresas 1,5 milhão de clientes corporativos Amplo portfólio de soluções digitais SOC referência pela excelência operacional ISO27001 4 Data Centers Um dos líderes do quadrante mágico do Gartner para serviços M2M Parcerias estratégicas com os maiores fornecedores de serviços digitais PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 2 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',48,'2. Oferecemos digitalização em um poderoso ecossistema a Tecnologia partir da nossa excelência em conectividade. Entendemos que as empresas precisam de soluções modulares, com valor baseadas em: o Tamanho do negócio o Setor de atuação o Nível de maturidade digital Conectividade: Comece a IoT: Digitalize o seu negócio digitalização da sua empresa conectando coisas de maneira se conectando com a melhor inteligente rede do Brasil Cloud: Acesse as melhores soluções TI: Gerencie o seu negócio de Cloud em um só lugar enquanto nós cuidamos da sua TI Equipamentos: Aperfeiçoe o Gestão de Tecnologia: Acelere seu desempenho da sua equipe e negócio com os melhores serviços empresa com soluções sob medida profissionais e gerenciados Segurança: Proteja seu negócio Big Data: Transforme sua empresa contra ataques cibernéticos com e crie novas oportunidades de quem mais entende de segurança negócios com inteligência de dados da informação Ferramentas de Colaboração: Garanta produtividade para a sua empresa em qualquer lugar, gerando mais negócios PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 3 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',49,'3. Neste documento, detalhamos a solução Vivo Portfólio de Metrolan. Ressaltamos que qualquer alteração no escopo aqui produtos apresentado poderá resultar em mudanças nas estimativas de prazos, preços e outras condições. para esse Esta proposta cancela e substitui toda e qualquer proposta apresentada anteriormente pela Vivo projeto Empresas. METROLAN A Linha Privativa de Comunicação de Dados é o serviço destinado à interligação de dois ou mais pontos, que permite a conexão de equipamentos e a troca de dados em velocidades, que podem variar de 64Kbps até 10 Gbps, através de uma comunicação integrada e segura. Este serviço permite que as empresas interliguem suas redes de computadores (LANs) entre matriz, ﬁliais, principais clientes, cadeia de fornecedores e parceiros de negócios, formando uma rede privativa segura e de qualidade. Vantagens da Solução O Metrolan apresenta as seguintes vantagens: ü Transparente a protocolos, ou seja, não interfere na aplicação da sua empresa; ü 100% de garantia de banda, não compartilha os recursos com outros clientes; ü Fornecido em diversas opções de velocidade; ü Disponibilidade do produto em âmbito internacional. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 4 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',50,'Suporte Técnico A VIVO conta com uma área de pós-vendas que está disponível para auxiliar o cliente nas questões de instalação, ativação, faturamento de serviços e produtos corporativos. A Central funciona 24 horas, 7 dias por semana, durante todo o ano. Os contatos telefônicos são registrados em nosso sistema para acompanharmos a resolução do problema até sua finalização, mantendo atualizados o histórico e informações de contato. Central de Atendimento Corporativo VIVO (EMPRESAS) 0800 0151 551 SLA de Disponibilidade Garantia de Disponibilidade mínima mensal de 99,7% por ponto/serviço. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 5 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',51,'4. Ressaltamos que qualquer alteração no escopo aqui apresentado Condições poderá resultar em mudanças nas estimativas de prazos, preços e outras condições. comerciais Esta proposta cancela e substitui toda e qualquer proposta apresentada anteriormente pela Vivo Empresas. Prazo Contratual: 36 meses podendo ser prorrogado até 60 meses Mensalidade Opções Endereço A Endereço B Produto Qtd Com Impostos Av. República do Chile, Rua Bento Branco de Link Dedicado Circuito 1 100 – Centro – Rio de Andrade Filho, 621- São 1 R$ 949,00 Metrolan de 50Mbps Janeiro – RJ – 20031-917 Paulo - SP - 04757-000 Condições Especiais · As condições apresentadas são válidas para a contratação das soluções em conjunto – porém, vale ressaltar que são serviços distintos; · Haverá emissão de uma fatura para cada um dos serviços que compõe esta condição especial; · Os valores aqui definidos estão em acordo com o documento “Link Bloomberg - Especificações Técnicas” · Os valores aqui definidos serão válidos apenas após aprovação executiva da Vivo Empresas / Telefônica Brasil · Validade – 90 dias PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 6 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',52,'5. A equipe da Vivo Empresas está à disposição Considerações para esclarecer qualquer dúvida referente a esta proposta. finais Se decidirem seguir em frente conosco, estaremos prontos para fornecer os melhores produtos, serviços e atendimento de alta qualidade em todas as etapas do processo, contribuindo para a transformação da sua empresa e cumprindo nosso propósito de Digitalizar para Aproximar. Rio de Janeiro, 11 de agosto de 2025 Rosangela Cristina Fernandes Da Silva Correa Gerente de Negócio +55 21 99555-8233 rosangela.correa@telefonica.com Marcos C Medeiros Graciano Consultor de Pré-vendas +55 21 99995-2020 marcos.graciano@telefonica.com PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 7 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
source_page('doc_ocs_289_2025',53,'Lista de Assinaturas Sistema SMD / Trâmite: 183118').
instance_of('contrato_ocs_289_2025','legal_service_agreement').
instance_of('c289_2025_provider','agent').
instance_of('c289_2025_customer','agent').
contract('contrato_ocs_289_2025').
plays_role('c289_2025_provider','hired_service_provider_role','contrato_ocs_289_2025').
plays_role('c289_2025_customer','service_customer_role','contrato_ocs_289_2025').
contract_metadata('contrato_ocs_289_2025','numero_ocs','289/2025').
contract_metadata_source('contrato_ocs_289_2025','numero_ocs','doc_ocs_289_2025',1).
contract_metadata('contrato_ocs_289_2025','numero_sap','4400006549').
contract_metadata_source('contrato_ocs_289_2025','numero_sap','doc_ocs_289_2025',1).
contract_metadata('contrato_ocs_289_2025','contratado','TELEFONICA BRASIL S.A.').
contract_metadata_source('contrato_ocs_289_2025','contratado','doc_ocs_289_2025',1).
contract_metadata('contrato_ocs_289_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_289_2025','contratante','doc_ocs_289_2025',1).
et_document('et_ocs_289_2025','Contrato_OCS_289_2025.pdf','3c0b8eb3ad5d6f9763b62f49a90dc2de5c8d673faae85619e5fb0c2eac1a54db').
et_document_for_contract('et_ocs_289_2025','contrato_ocs_289_2025').
et_document_pdf_pages('et_ocs_289_2025',[10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44]).
contract_source_unit('doc_ocs_289_2025',1,'preamble','CONTRATO OCS Nº 289/2025 CONTRATO SAP Nº 4400006549').
contract_source_location('doc_ocs_289_2025',1,[1]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0001','preamble','CONTRATO OCS Nº 289/2025 CONTRATO SAP Nº 4400006549').
clause_of('c289_2025_main_0001','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0001','doc_ocs_289_2025',paragraphs([1])).
contract_provenance_page('c289_2025_main_0001','doc_ocs_289_2025',pages([1])).
contract_source_unit('doc_ocs_289_2025',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFONICA BRASIL S.A., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_289_2025',2,[1]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFONICA BRASIL S.A., NA FORMA ABAIXO:').
clause_of('c289_2025_main_0002','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0002','doc_ocs_289_2025',paragraphs([2])).
contract_provenance_page('c289_2025_main_0002','doc_ocs_289_2025',pages([1])).
contract_source_unit('doc_ocs_289_2025',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFONICA BRASIL S.A., com sede em Av. Engenheiro Luiz Carlos Berrini, nº 1376, Cidade Monções, São Paulo/SP, CEP 04.571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0001-62, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 127/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016, autorizado em 13/08/2025, por intermédio da IP ATI/DESET nº 021/2025, de 04/08/2025, conforme previsão orçamentária sob rubricas n° 3101300003 e 3101300099, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_289_2025',3,[1]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFONICA BRASIL S.A., com sede em Av. Engenheiro Luiz Carlos Berrini, nº 1376, Cidade Monções, São Paulo/SP, CEP 04.571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0001-62, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 127/2025 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016, autorizado em 13/08/2025, por intermédio da IP ATI/DESET nº 021/2025, de 04/08/2025, conforme previsão orçamentária sob rubricas n° 3101300003 e 3101300099, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c289_2025_main_0003','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0003','doc_ocs_289_2025',paragraphs([3])).
contract_provenance_page('c289_2025_main_0003','doc_ocs_289_2025',pages([1])).
contract_source_unit('doc_ocs_289_2025',4,'1. OBJETO','1. OBJETO: Prestação de serviços para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nas condições discriminadas nas Especificações Técnicas e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_289_2025',4,[2]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0004','1. OBJETO','1. OBJETO: Prestação de serviços para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nas condições discriminadas nas Especificações Técnicas e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c289_2025_main_0004','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0004','doc_ocs_289_2025',paragraphs([4])).
contract_provenance_page('c289_2025_main_0004','doc_ocs_289_2025',pages([2])).
contract_source_unit('doc_ocs_289_2025',5,'2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor mensal de R$ 949,00 (novecentos e quarenta e nove reais), perfazendo o valor global de até R$ R$ 34.164,00 (trinta e quatro mil e cento e sessenta e quatro reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de:').
contract_source_location('doc_ocs_289_2025',5,[2]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0005','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor mensal de R$ 949,00 (novecentos e quarenta e nove reais), perfazendo o valor global de até R$ R$ 34.164,00 (trinta e quatro mil e cento e sessenta e quatro reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de:').
clause_of('c289_2025_main_0005','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0005','doc_ocs_289_2025',paragraphs([5])).
contract_provenance_page('c289_2025_main_0005','doc_ocs_289_2025',pages([2])).
contract_source_unit('doc_ocs_289_2025',6,'2. PREÇO / i)','i) até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e ii) 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
contract_source_location('doc_ocs_289_2025',6,[2]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0006','2. PREÇO / i)','i) até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e ii) 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
clause_of('c289_2025_main_0006','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0006','doc_ocs_289_2025',paragraphs([6])).
contract_provenance_page('c289_2025_main_0006','doc_ocs_289_2025',pages([2])).
contract_source_unit('doc_ocs_289_2025',7,'4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços.').
contract_source_location('doc_ocs_289_2025',7,[2,3]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0007','4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços.').
clause_of('c289_2025_main_0007','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0007','doc_ocs_289_2025',paragraphs([7])).
contract_provenance_page('c289_2025_main_0007','doc_ocs_289_2025',pages([2,3])).
contract_source_unit('doc_ocs_289_2025',8,'4. PAGAMENTO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/08/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_289_2025',8,[3]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0008','4. PAGAMENTO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/08/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c289_2025_main_0008','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0008','doc_ocs_289_2025',paragraphs([8])).
contract_provenance_page('c289_2025_main_0008','doc_ocs_289_2025',pages([3])).
contract_source_unit('doc_ocs_289_2025',9,'4. PAGAMENTO / Parágrafo Segundo','A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_289_2025',9,[3]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0009','4. PAGAMENTO / Parágrafo Segundo','A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c289_2025_main_0009','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0009','doc_ocs_289_2025',paragraphs([9])).
contract_provenance_page('c289_2025_main_0009','doc_ocs_289_2025',pages([3])).
contract_source_unit('doc_ocs_289_2025',10,'4. PAGAMENTO / Parágrafo Segundo / I.','I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a').
contract_source_location('doc_ocs_289_2025',10,[3]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0010','4. PAGAMENTO / Parágrafo Segundo / I.','I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a').
clause_of('c289_2025_main_0010','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0010','doc_ocs_289_2025',paragraphs([10])).
contract_provenance_page('c289_2025_main_0010','doc_ocs_289_2025',pages([3])).
contract_source_unit('doc_ocs_289_2025',11,'4. PAGAMENTO / Parágrafo Segundo','CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_289_2025',11,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0011','4. PAGAMENTO / Parágrafo Segundo','CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c289_2025_main_0011','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0011','doc_ocs_289_2025',paragraphs([11])).
contract_provenance_page('c289_2025_main_0011','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',12,'4. PAGAMENTO / Parágrafo Segundo / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_289_2025',12,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0012','4. PAGAMENTO / Parágrafo Segundo / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c289_2025_main_0012','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0012','doc_ocs_289_2025',paragraphs([12])).
contract_provenance_page('c289_2025_main_0012','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',13,'4. PAGAMENTO / Parágrafo Segundo / III.','III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_289_2025',13,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0013','4. PAGAMENTO / Parágrafo Segundo / III.','III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c289_2025_main_0013','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0013','doc_ocs_289_2025',paragraphs([13])).
contract_provenance_page('c289_2025_main_0013','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',14,'4. PAGAMENTO / Parágrafo Segundo / IV.','IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste.').
contract_source_location('doc_ocs_289_2025',14,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0014','4. PAGAMENTO / Parágrafo Segundo / IV.','IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste.').
clause_of('c289_2025_main_0014','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0014','doc_ocs_289_2025',paragraphs([14])).
contract_provenance_page('c289_2025_main_0014','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',15,'6. PENALIDADES','6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
contract_source_location('doc_ocs_289_2025',15,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0015','6. PENALIDADES','6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
clause_of('c289_2025_main_0015','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0015','doc_ocs_289_2025',paragraphs([15])).
contract_provenance_page('c289_2025_main_0015','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',16,'6. PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_289_2025',16,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0016','6. PENALIDADES / I.','I. advertência;').
clause_of('c289_2025_main_0016','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0016','doc_ocs_289_2025',paragraphs([16])).
contract_provenance_page('c289_2025_main_0016','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',17,'6. PENALIDADES / II.','II. multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO;').
contract_source_location('doc_ocs_289_2025',17,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0017','6. PENALIDADES / II.','II. multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO;').
clause_of('c289_2025_main_0017','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0017','doc_ocs_289_2025',paragraphs([17])).
contract_provenance_page('c289_2025_main_0017','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',18,'6. PENALIDADES / III.','III. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais; e').
contract_source_location('doc_ocs_289_2025',18,[4]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0018','6. PENALIDADES / III.','III. multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais; e').
clause_of('c289_2025_main_0018','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0018','doc_ocs_289_2025',paragraphs([18])).
contract_provenance_page('c289_2025_main_0018','doc_ocs_289_2025',pages([4])).
contract_source_unit('doc_ocs_289_2025',19,'6. PENALIDADES / IV.','IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_289_2025',19,[4,5]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0019','6. PENALIDADES / IV.','IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c289_2025_main_0019','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0019','doc_ocs_289_2025',paragraphs([19])).
contract_provenance_page('c289_2025_main_0019','doc_ocs_289_2025',pages([4,5])).
contract_source_unit('doc_ocs_289_2025',20,'6. PENALIDADES / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_289_2025',20,[5]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0020','6. PENALIDADES / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c289_2025_main_0020','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0020','doc_ocs_289_2025',paragraphs([20])).
contract_provenance_page('c289_2025_main_0020','doc_ocs_289_2025',pages([5])).
contract_source_unit('doc_ocs_289_2025',21,'6. PENALIDADES / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_289_2025',21,[5]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0021','6. PENALIDADES / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c289_2025_main_0021','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0021','doc_ocs_289_2025',paragraphs([21])).
contract_provenance_page('c289_2025_main_0021','doc_ocs_289_2025',pages([5])).
contract_source_unit('doc_ocs_289_2025',22,'6. PENALIDADES / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_289_2025',22,[5]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0022','6. PENALIDADES / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c289_2025_main_0022','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0022','doc_ocs_289_2025',paragraphs([22])).
contract_provenance_page('c289_2025_main_0022','doc_ocs_289_2025',pages([5])).
contract_source_unit('doc_ocs_289_2025',23,'7. EXTINÇÃO','7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_289_2025',23,[5]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0023','7. EXTINÇÃO','7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c289_2025_main_0023','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0023','doc_ocs_289_2025',paragraphs([23])).
contract_provenance_page('c289_2025_main_0023','doc_ocs_289_2025',pages([5])).
contract_source_unit('doc_ocs_289_2025',24,'7. EXTINÇÃO / I.','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_289_2025',24,[5,6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0024','7. EXTINÇÃO / I.','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c289_2025_main_0024','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0024','doc_ocs_289_2025',paragraphs([24])).
contract_provenance_page('c289_2025_main_0024','doc_ocs_289_2025',pages([5,6])).
contract_source_unit('doc_ocs_289_2025',25,'7. EXTINÇÃO / II.','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_289_2025',25,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0025','7. EXTINÇÃO / II.','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c289_2025_main_0025','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0025','doc_ocs_289_2025',paragraphs([25])).
contract_provenance_page('c289_2025_main_0025','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',26,'7. EXTINÇÃO / III.','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_289_2025',26,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0026','7. EXTINÇÃO / III.','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c289_2025_main_0026','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0026','doc_ocs_289_2025',paragraphs([26])).
contract_provenance_page('c289_2025_main_0026','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',27,'7. EXTINÇÃO / IV.','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_289_2025',27,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0027','7. EXTINÇÃO / IV.','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c289_2025_main_0027','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0027','doc_ocs_289_2025',paragraphs([27])).
contract_provenance_page('c289_2025_main_0027','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',28,'7. EXTINÇÃO / V.','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_289_2025',28,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0028','7. EXTINÇÃO / V.','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c289_2025_main_0028','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0028','doc_ocs_289_2025',paragraphs([28])).
contract_provenance_page('c289_2025_main_0028','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',29,'7. EXTINÇÃO / VI.','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_289_2025',29,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0029','7. EXTINÇÃO / VI.','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c289_2025_main_0029','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0029','doc_ocs_289_2025',paragraphs([29])).
contract_provenance_page('c289_2025_main_0029','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',30,'7. EXTINÇÃO / VII.','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_289_2025',30,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0030','7. EXTINÇÃO / VII.','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c289_2025_main_0030','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0030','doc_ocs_289_2025',paragraphs([30])).
contract_provenance_page('c289_2025_main_0030','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',31,'7. EXTINÇÃO / VIII.','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_289_2025',31,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0031','7. EXTINÇÃO / VIII.','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c289_2025_main_0031','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0031','doc_ocs_289_2025',paragraphs([31])).
contract_provenance_page('c289_2025_main_0031','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',32,'7. EXTINÇÃO / IX.','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_289_2025',32,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0032','7. EXTINÇÃO / IX.','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c289_2025_main_0032','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0032','doc_ocs_289_2025',paragraphs([32])).
contract_provenance_page('c289_2025_main_0032','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',33,'7. EXTINÇÃO / X.','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_289_2025',33,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0033','7. EXTINÇÃO / X.','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c289_2025_main_0033','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0033','doc_ocs_289_2025',paragraphs([33])).
contract_provenance_page('c289_2025_main_0033','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',34,'7. EXTINÇÃO / XI.','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_289_2025',34,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0034','7. EXTINÇÃO / XI.','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c289_2025_main_0034','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0034','doc_ocs_289_2025',paragraphs([34])).
contract_provenance_page('c289_2025_main_0034','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',35,'8. OBRIGAÇÕES DA CONTRATADA','8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_289_2025',35,[6]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0035','8. OBRIGAÇÕES DA CONTRATADA','8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c289_2025_main_0035','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0035','doc_ocs_289_2025',paragraphs([35])).
contract_provenance_page('c289_2025_main_0035','doc_ocs_289_2025',pages([6])).
contract_source_unit('doc_ocs_289_2025',36,'8. OBRIGAÇÕES DA CONTRATADA / I.','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_289_2025',36,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0036','8. OBRIGAÇÕES DA CONTRATADA / I.','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c289_2025_main_0036','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0036','doc_ocs_289_2025',paragraphs([36])).
contract_provenance_page('c289_2025_main_0036','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',37,'8. OBRIGAÇÕES DA CONTRATADA / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_289_2025',37,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0037','8. OBRIGAÇÕES DA CONTRATADA / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c289_2025_main_0037','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0037','doc_ocs_289_2025',paragraphs([37])).
contract_provenance_page('c289_2025_main_0037','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',38,'8. OBRIGAÇÕES DA CONTRATADA / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_289_2025',38,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0038','8. OBRIGAÇÕES DA CONTRATADA / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c289_2025_main_0038','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0038','doc_ocs_289_2025',paragraphs([38])).
contract_provenance_page('c289_2025_main_0038','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',39,'8. OBRIGAÇÕES DA CONTRATADA / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_source_location('doc_ocs_289_2025',39,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0039','8. OBRIGAÇÕES DA CONTRATADA / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c289_2025_main_0039','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0039','doc_ocs_289_2025',paragraphs([39])).
contract_provenance_page('c289_2025_main_0039','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',40,'8. OBRIGAÇÕES DA CONTRATADA / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_289_2025',40,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0040','8. OBRIGAÇÕES DA CONTRATADA / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c289_2025_main_0040','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0040','doc_ocs_289_2025',paragraphs([40])).
contract_provenance_page('c289_2025_main_0040','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',41,'8. OBRIGAÇÕES DA CONTRATADA / VI.','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante:').
contract_source_location('doc_ocs_289_2025',41,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0041','8. OBRIGAÇÕES DA CONTRATADA / VI.','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante:').
clause_of('c289_2025_main_0041','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0041','doc_ocs_289_2025',paragraphs([41])).
contract_provenance_page('c289_2025_main_0041','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',42,'8. OBRIGAÇÕES DA CONTRATADA / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou').
contract_source_location('doc_ocs_289_2025',42,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0042','8. OBRIGAÇÕES DA CONTRATADA / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou').
clause_of('c289_2025_main_0042','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0042','doc_ocs_289_2025',paragraphs([42])).
contract_provenance_page('c289_2025_main_0042','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',43,'8. OBRIGAÇÕES DA CONTRATADA / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_289_2025',43,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0043','8. OBRIGAÇÕES DA CONTRATADA / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c289_2025_main_0043','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0043','doc_ocs_289_2025',paragraphs([43])).
contract_provenance_page('c289_2025_main_0043','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',44,'8. OBRIGAÇÕES DA CONTRATADA / VII.','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_source_location('doc_ocs_289_2025',44,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0044','8. OBRIGAÇÕES DA CONTRATADA / VII.','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c289_2025_main_0044','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0044','doc_ocs_289_2025',paragraphs([44])).
contract_provenance_page('c289_2025_main_0044','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',45,'8. OBRIGAÇÕES DA CONTRATADA / VIII.','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
contract_source_location('doc_ocs_289_2025',45,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0045','8. OBRIGAÇÕES DA CONTRATADA / VIII.','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
clause_of('c289_2025_main_0045','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0045','doc_ocs_289_2025',paragraphs([45])).
contract_provenance_page('c289_2025_main_0045','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',46,'8. OBRIGAÇÕES DA CONTRATADA / IX.','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_289_2025',46,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0046','8. OBRIGAÇÕES DA CONTRATADA / IX.','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c289_2025_main_0046','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0046','doc_ocs_289_2025',paragraphs([46])).
contract_provenance_page('c289_2025_main_0046','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',47,'8. OBRIGAÇÕES DA CONTRATADA / X.','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES;').
contract_source_location('doc_ocs_289_2025',47,[7]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0047','8. OBRIGAÇÕES DA CONTRATADA / X.','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES;').
clause_of('c289_2025_main_0047','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0047','doc_ocs_289_2025',paragraphs([47])).
contract_provenance_page('c289_2025_main_0047','doc_ocs_289_2025',pages([7])).
contract_source_unit('doc_ocs_289_2025',48,'8. OBRIGAÇÕES DA CONTRATADA / XI.','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais;').
contract_source_location('doc_ocs_289_2025',48,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0048','8. OBRIGAÇÕES DA CONTRATADA / XI.','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais;').
clause_of('c289_2025_main_0048','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0048','doc_ocs_289_2025',paragraphs([48])).
contract_provenance_page('c289_2025_main_0048','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',49,'8. OBRIGAÇÕES DA CONTRATADA / XII.','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo;').
contract_source_location('doc_ocs_289_2025',49,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0049','8. OBRIGAÇÕES DA CONTRATADA / XII.','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo;').
clause_of('c289_2025_main_0049','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0049','doc_ocs_289_2025',paragraphs([49])).
contract_provenance_page('c289_2025_main_0049','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',50,'8. OBRIGAÇÕES DA CONTRATADA / XIII.','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
contract_source_location('doc_ocs_289_2025',50,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0050','8. OBRIGAÇÕES DA CONTRATADA / XIII.','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c289_2025_main_0050','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0050','doc_ocs_289_2025',paragraphs([50])).
contract_provenance_page('c289_2025_main_0050','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',51,'9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_289_2025',51,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0051','9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c289_2025_main_0051','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0051','doc_ocs_289_2025',paragraphs([51])).
contract_provenance_page('c289_2025_main_0051','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',52,'10. GESTÃO','10. GESTÃO: Fica designado Gestor o Sr. José Maciel Franco Junior, coordenador de serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas, e, em caso de ausência do gestor, os Srs. Alessandro Levachof Berim e Marco Antonio Menezes Santo.').
contract_source_location('doc_ocs_289_2025',52,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0052','10. GESTÃO','10. GESTÃO: Fica designado Gestor o Sr. José Maciel Franco Junior, coordenador de serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas, e, em caso de ausência do gestor, os Srs. Alessandro Levachof Berim e Marco Antonio Menezes Santo.').
clause_of('c289_2025_main_0052','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0052','doc_ocs_289_2025',paragraphs([52])).
contract_provenance_page('c289_2025_main_0052','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',53,'11. FORO','11. FORO: Cidade do Rio de Janeiro.').
contract_source_location('doc_ocs_289_2025',53,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0053','11. FORO','11. FORO: Cidade do Rio de Janeiro.').
clause_of('c289_2025_main_0053','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0053','doc_ocs_289_2025',paragraphs([53])).
contract_provenance_page('c289_2025_main_0053','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',54,'12. DISPOSIÇÕES FINAIS','12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal.').
contract_source_location('doc_ocs_289_2025',54,[8]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0054','12. DISPOSIÇÕES FINAIS','12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal.').
clause_of('c289_2025_main_0054','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0054','doc_ocs_289_2025',paragraphs([54])).
contract_provenance_page('c289_2025_main_0054','doc_ocs_289_2025',pages([8])).
contract_source_unit('doc_ocs_289_2025',55,'12. DISPOSIÇÕES FINAIS','Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento. 12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_289_2025',55,[9]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0055','12. DISPOSIÇÕES FINAIS','Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento. 12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c289_2025_main_0055','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0055','doc_ocs_289_2025',paragraphs([55])).
contract_provenance_page('c289_2025_main_0055','doc_ocs_289_2025',pages([9])).
contract_source_unit('doc_ocs_289_2025',56,'12. DISPOSIÇÕES FINAIS','TELEFONICA BRASIL S.A.').
contract_source_location('doc_ocs_289_2025',56,[9]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0056','12. DISPOSIÇÕES FINAIS','TELEFONICA BRASIL S.A.').
clause_of('c289_2025_main_0056','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0056','doc_ocs_289_2025',paragraphs([56])).
contract_provenance_page('c289_2025_main_0056','doc_ocs_289_2025',pages([9])).
contract_source_unit('doc_ocs_289_2025',57,'12. DISPOSIÇÕES FINAIS','Testemunhas: __________________________________ __________________________________').
contract_source_location('doc_ocs_289_2025',57,[9]).
contract_clause('contrato_ocs_289_2025','c289_2025_main_0057','12. DISPOSIÇÕES FINAIS','Testemunhas: __________________________________ __________________________________').
clause_of('c289_2025_main_0057','contrato_ocs_289_2025').
contract_provenance('c289_2025_main_0057','doc_ocs_289_2025',paragraphs([57])).
contract_provenance_page('c289_2025_main_0057','doc_ocs_289_2025',pages([9])).
et_source_paragraph('et_ocs_289_2025',1,'ANEXO II - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_289_2025',1,'preamble').
et_source_location('et_ocs_289_2025',1,pages([10])).
et_specification('et_ocs_289_2025',1,'dedicated_bloomberg_access_and_network_management','documented_item','ANEXO II - ESPECIFICAÇÕES TÉCNICAS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0001','preamble','ANEXO II - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c289_2025_et_0001','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0001','et_ocs_289_2025',paragraphs([1])).
et_provenance_page('c289_2025_et_0001','et_ocs_289_2025',pages([10])).
et_source_paragraph('et_ocs_289_2025',2,'1. OBJETO').
et_source_item('et_ocs_289_2025',2,'1').
et_source_location('et_ocs_289_2025',2,pages([10])).
et_specification('et_ocs_289_2025',2,'dedicated_bloomberg_access_and_network_management','documented_item','1. OBJETO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0002','1','1. OBJETO').
clause_of('c289_2025_et_0002','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0002','et_ocs_289_2025',paragraphs([2])).
et_provenance_page('c289_2025_et_0002','et_ocs_289_2025',pages([10])).
et_source_paragraph('et_ocs_289_2025',3,'1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo:').
et_source_item('et_ocs_289_2025',3,'1.1').
et_source_location('et_ocs_289_2025',3,pages([10])).
et_specification('et_ocs_289_2025',3,'dedicated_bloomberg_access_and_network_management','documented_item','1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0003','1.1','1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo:').
clause_of('c289_2025_et_0003','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0003','et_ocs_289_2025',paragraphs([3])).
et_provenance_page('c289_2025_et_0003','et_ocs_289_2025',pages([10])).
et_source_paragraph('et_ocs_289_2025',4,'1.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 1.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
et_source_item('et_ocs_289_2025',4,'1.1.1').
et_source_location('et_ocs_289_2025',4,pages([10])).
et_specification('et_ocs_289_2025',4,'dedicated_bloomberg_access_and_network_management','documented_item','1.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 1.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0004','1.1.1','1.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 1.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
clause_of('c289_2025_et_0004','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0004','et_ocs_289_2025',paragraphs([4])).
et_provenance_page('c289_2025_et_0004','et_ocs_289_2025',pages([10])).
et_source_paragraph('et_ocs_289_2025',5,'1.2. O objeto será contratado em 1 (um) único item de ACESSO BLOOMBERG, com vistas a permitir que haja redundância e independência entre a nova rede, substituindo o item correspondente ao objeto do antigo contrato OCS nº 112/2021 (Oi), e a rede existente, objeto do contrato OCS nº 113/2021 (Algar):').
et_source_item('et_ocs_289_2025',5,'1.2').
et_source_location('et_ocs_289_2025',5,pages([10])).
et_specification('et_ocs_289_2025',5,'dedicated_bloomberg_access_and_network_management','documented_item','1.2. O objeto será contratado em 1 (um) único item de ACESSO BLOOMBERG, com vistas a permitir que haja redundância e independência entre a nova rede, substituindo o item correspondente ao objeto do antigo contrato OCS nº 112/2021 (Oi), e a rede existente, objeto do contrato OCS nº 113/2021 (Algar):').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0005','1.2','1.2. O objeto será contratado em 1 (um) único item de ACESSO BLOOMBERG, com vistas a permitir que haja redundância e independência entre a nova rede, substituindo o item correspondente ao objeto do antigo contrato OCS nº 112/2021 (Oi), e a rede existente, objeto do contrato OCS nº 113/2021 (Algar):').
clause_of('c289_2025_et_0005','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0005','et_ocs_289_2025',paragraphs([5])).
et_provenance_page('c289_2025_et_0005','et_ocs_289_2025',pages([10])).
et_source_paragraph('et_ocs_289_2025',6,'1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP').
et_source_item('et_ocs_289_2025',6,'1.2.1').
et_source_location('et_ocs_289_2025',6,pages([10,11])).
et_specification('et_ocs_289_2025',6,'dedicated_bloomberg_access_and_network_management','documented_item','1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0006','1.2.1','1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP').
clause_of('c289_2025_et_0006','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0006','et_ocs_289_2025',paragraphs([6])).
et_provenance_page('c289_2025_et_0006','et_ocs_289_2025',pages([10,11])).
et_source_paragraph('et_ocs_289_2025',7,'1.3. O ACESSO BLOOMBERG especificado no item 1.2.1 deverá ser arrematado por empresa distinta da CONTRATADA pelo contrato OCS nº 113/2021 (Algar), com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada no item 0, para que a redundância estabelecida pelo item 1.2, possa ser garantida por intermédio da utilização de redes de dados com infraestruturas diferentes para esta comunicação de dados.').
et_source_item('et_ocs_289_2025',7,'1.3').
et_source_location('et_ocs_289_2025',7,pages([11])).
et_specification('et_ocs_289_2025',7,'dedicated_bloomberg_access_and_network_management','documented_item','1.3. O ACESSO BLOOMBERG especificado no item 1.2.1 deverá ser arrematado por empresa distinta da CONTRATADA pelo contrato OCS nº 113/2021 (Algar), com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada no item 0, para que a redundância estabelecida pelo item 1.2, possa ser garantida por intermédio da utilização de redes de dados com infraestruturas diferentes para esta comunicação de dados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0007','1.3','1.3. O ACESSO BLOOMBERG especificado no item 1.2.1 deverá ser arrematado por empresa distinta da CONTRATADA pelo contrato OCS nº 113/2021 (Algar), com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada no item 0, para que a redundância estabelecida pelo item 1.2, possa ser garantida por intermédio da utilização de redes de dados com infraestruturas diferentes para esta comunicação de dados.').
clause_of('c289_2025_et_0007','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0007','et_ocs_289_2025',paragraphs([7])).
et_provenance_page('c289_2025_et_0007','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',8,'1.4. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação.').
et_source_item('et_ocs_289_2025',8,'1.4').
et_source_location('et_ocs_289_2025',8,pages([11])).
et_specification('et_ocs_289_2025',8,'dedicated_bloomberg_access_and_network_management','documented_item','1.4. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0008','1.4','1.4. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação.').
clause_of('c289_2025_et_0008','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0008','et_ocs_289_2025',paragraphs([8])).
et_provenance_page('c289_2025_et_0008','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',9,'1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas.').
et_source_item('et_ocs_289_2025',9,'1.5').
et_source_location('et_ocs_289_2025',9,pages([11])).
et_specification('et_ocs_289_2025',9,'dedicated_bloomberg_access_and_network_management','documented_item','1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0009','1.5','1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas.').
clause_of('c289_2025_et_0009','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0009','et_ocs_289_2025',paragraphs([9])).
et_provenance_page('c289_2025_et_0009','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',10,'2. DESCRIÇÃO').
et_source_item('et_ocs_289_2025',10,'2').
et_source_location('et_ocs_289_2025',10,pages([11])).
et_specification('et_ocs_289_2025',10,'dedicated_bloomberg_access_and_network_management','documented_item','2. DESCRIÇÃO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0010','2','2. DESCRIÇÃO').
clause_of('c289_2025_et_0010','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0010','et_ocs_289_2025',paragraphs([10])).
et_provenance_page('c289_2025_et_0010','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',11,'2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à contratação da prestação de serviço de comunicação de dados, entre a rede do BNDES e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
et_source_item('et_ocs_289_2025',11,'2.1').
et_source_location('et_ocs_289_2025',11,pages([11])).
et_specification('et_ocs_289_2025',11,'dedicated_bloomberg_access_and_network_management','documented_item','2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à contratação da prestação de serviço de comunicação de dados, entre a rede do BNDES e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0011','2.1','2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à contratação da prestação de serviço de comunicação de dados, entre a rede do BNDES e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
clause_of('c289_2025_et_0011','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0011','et_ocs_289_2025',paragraphs([11])).
et_provenance_page('c289_2025_et_0011','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',12,'2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, será doravante denominado como Unidade Funcional.').
et_source_item('et_ocs_289_2025',12,'2.2').
et_source_location('et_ocs_289_2025',12,pages([11])).
et_specification('et_ocs_289_2025',12,'dedicated_bloomberg_access_and_network_management','documented_item','2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, será doravante denominado como Unidade Funcional.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0012','2.2','2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, será doravante denominado como Unidade Funcional.').
clause_of('c289_2025_et_0012','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0012','et_ocs_289_2025',paragraphs([12])).
et_provenance_page('c289_2025_et_0012','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',13,'2.3. A rede de acesso que fará parte do ACESSO BLOOMBERG – PRINCIPAL (instalação na Localidade A, conforme item 3) é uma abordagem à rede de acesso da Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibilizará ao BNDES.').
et_source_item('et_ocs_289_2025',13,'2.3').
et_source_location('et_ocs_289_2025',13,pages([11])).
et_specification('et_ocs_289_2025',13,'dedicated_bloomberg_access_and_network_management','documented_item','2.3. A rede de acesso que fará parte do ACESSO BLOOMBERG – PRINCIPAL (instalação na Localidade A, conforme item 3) é uma abordagem à rede de acesso da Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibilizará ao BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0013','2.3','2.3. A rede de acesso que fará parte do ACESSO BLOOMBERG – PRINCIPAL (instalação na Localidade A, conforme item 3) é uma abordagem à rede de acesso da Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibilizará ao BNDES.').
clause_of('c289_2025_et_0013','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0013','et_ocs_289_2025',paragraphs([13])).
et_provenance_page('c289_2025_et_0013','et_ocs_289_2025',pages([11])).
et_source_paragraph('et_ocs_289_2025',14,'2.4. GLOSSÁRIO').
et_source_item('et_ocs_289_2025',14,'2.4').
et_source_location('et_ocs_289_2025',14,pages([12])).
et_specification('et_ocs_289_2025',14,'dedicated_bloomberg_access_and_network_management','documented_item','2.4. GLOSSÁRIO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0014','2.4','2.4. GLOSSÁRIO').
clause_of('c289_2025_et_0014','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0014','et_ocs_289_2025',paragraphs([14])).
et_provenance_page('c289_2025_et_0014','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',15,'2.4.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
et_source_item('et_ocs_289_2025',15,'2.4.1').
et_source_location('et_ocs_289_2025',15,pages([12])).
et_specification('et_ocs_289_2025',15,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0015','2.4.1','2.4.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
clause_of('c289_2025_et_0015','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0015','et_ocs_289_2025',paragraphs([15])).
et_provenance_page('c289_2025_et_0015','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',16,'2.4.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
et_source_item('et_ocs_289_2025',16,'2.4.2').
et_source_location('et_ocs_289_2025',16,pages([12])).
et_specification('et_ocs_289_2025',16,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0016','2.4.2','2.4.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
clause_of('c289_2025_et_0016','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0016','et_ocs_289_2025',paragraphs([16])).
et_provenance_page('c289_2025_et_0016','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',17,'2.4.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
et_source_item('et_ocs_289_2025',17,'2.4.3').
et_source_location('et_ocs_289_2025',17,pages([12])).
et_specification('et_ocs_289_2025',17,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0017','2.4.3','2.4.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
clause_of('c289_2025_et_0017','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0017','et_ocs_289_2025',paragraphs([17])).
et_provenance_page('c289_2025_et_0017','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',18,'2.4.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à CONTRATADA.').
et_source_item('et_ocs_289_2025',18,'2.4.4').
et_source_location('et_ocs_289_2025',18,pages([12])).
et_specification('et_ocs_289_2025',18,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à CONTRATADA.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0018','2.4.4','2.4.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à CONTRATADA.').
clause_of('c289_2025_et_0018','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0018','et_ocs_289_2025',paragraphs([18])).
et_provenance_page('c289_2025_et_0018','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',19,'2.4.5. LAN (Local Area Network): rede local de computadores.').
et_source_item('et_ocs_289_2025',19,'2.4.5').
et_source_location('et_ocs_289_2025',19,pages([12])).
et_specification('et_ocs_289_2025',19,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.5. LAN (Local Area Network): rede local de computadores.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0019','2.4.5','2.4.5. LAN (Local Area Network): rede local de computadores.').
clause_of('c289_2025_et_0019','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0019','et_ocs_289_2025',paragraphs([19])).
et_provenance_page('c289_2025_et_0019','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',20,'2.4.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
et_source_item('et_ocs_289_2025',20,'2.4.6').
et_source_location('et_ocs_289_2025',20,pages([12])).
et_specification('et_ocs_289_2025',20,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0020','2.4.6','2.4.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
clause_of('c289_2025_et_0020','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0020','et_ocs_289_2025',paragraphs([20])).
et_provenance_page('c289_2025_et_0020','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',21,'2.4.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
et_source_item('et_ocs_289_2025',21,'2.4.7').
et_source_location('et_ocs_289_2025',21,pages([12])).
et_specification('et_ocs_289_2025',21,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0021','2.4.7','2.4.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
clause_of('c289_2025_et_0021','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0021','et_ocs_289_2025',paragraphs([21])).
et_provenance_page('c289_2025_et_0021','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',22,'2.4.8. Última Milha ou Last Mile: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
et_source_item('et_ocs_289_2025',22,'2.4.8').
et_source_location('et_ocs_289_2025',22,pages([12])).
et_specification('et_ocs_289_2025',22,'dedicated_bloomberg_access_and_network_management','documented_item','2.4.8. Última Milha ou Last Mile: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0022','2.4.8','2.4.8. Última Milha ou Last Mile: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
clause_of('c289_2025_et_0022','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0022','et_ocs_289_2025',paragraphs([22])).
et_provenance_page('c289_2025_et_0022','et_ocs_289_2025',pages([12])).
et_source_paragraph('et_ocs_289_2025',23,'3. UNIDADE FUNCIONAL DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
et_source_item('et_ocs_289_2025',23,'3').
et_source_location('et_ocs_289_2025',23,pages([13])).
et_specification('et_ocs_289_2025',23,'dedicated_bloomberg_access_and_network_management','documented_item','3. UNIDADE FUNCIONAL DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0023','3','3. UNIDADE FUNCIONAL DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
clause_of('c289_2025_et_0023','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0023','et_ocs_289_2025',paragraphs([23])).
et_provenance_page('c289_2025_et_0023','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',24,'4. SERVIÇO DE ACESSO BLOOMBERG').
et_source_item('et_ocs_289_2025',24,'4').
et_source_location('et_ocs_289_2025',24,pages([13])).
et_specification('et_ocs_289_2025',24,'dedicated_bloomberg_access_and_network_management','documented_item','4. SERVIÇO DE ACESSO BLOOMBERG').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0024','4','4. SERVIÇO DE ACESSO BLOOMBERG').
clause_of('c289_2025_et_0024','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0024','et_ocs_289_2025',paragraphs([24])).
et_provenance_page('c289_2025_et_0024','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',25,'4.1. CONDIÇÕES GERAIS').
et_source_item('et_ocs_289_2025',25,'4.1').
et_source_location('et_ocs_289_2025',25,pages([13])).
et_specification('et_ocs_289_2025',25,'dedicated_bloomberg_access_and_network_management','documented_item','4.1. CONDIÇÕES GERAIS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0025','4.1','4.1. CONDIÇÕES GERAIS').
clause_of('c289_2025_et_0025','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0025','et_ocs_289_2025',paragraphs([25])).
et_provenance_page('c289_2025_et_0025','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',26,'4.1.1. Caberá à CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
et_source_item('et_ocs_289_2025',26,'4.1.1').
et_source_location('et_ocs_289_2025',26,pages([13])).
et_specification('et_ocs_289_2025',26,'dedicated_bloomberg_access_and_network_management','documented_item','4.1.1. Caberá à CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0026','4.1.1','4.1.1. Caberá à CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
clause_of('c289_2025_et_0026','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0026','et_ocs_289_2025',paragraphs([26])).
et_provenance_page('c289_2025_et_0026','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',27,'4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
et_source_item('et_ocs_289_2025',27,'4.1.2').
et_source_location('et_ocs_289_2025',27,pages([13])).
et_specification('et_ocs_289_2025',27,'dedicated_bloomberg_access_and_network_management','documented_item','4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0027','4.1.2','4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
clause_of('c289_2025_et_0027','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0027','et_ocs_289_2025',paragraphs([27])).
et_provenance_page('c289_2025_et_0027','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',28,'4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_source_item('et_ocs_289_2025',28,'4.1.3').
et_source_location('et_ocs_289_2025',28,pages([13])).
et_specification('et_ocs_289_2025',28,'dedicated_bloomberg_access_and_network_management','documented_item','4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0028','4.1.3','4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
clause_of('c289_2025_et_0028','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0028','et_ocs_289_2025',paragraphs([28])).
et_provenance_page('c289_2025_et_0028','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',29,'4.1.4. A CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
et_source_item('et_ocs_289_2025',29,'4.1.4').
et_source_location('et_ocs_289_2025',29,pages([13])).
et_specification('et_ocs_289_2025',29,'dedicated_bloomberg_access_and_network_management','documented_item','4.1.4. A CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0029','4.1.4','4.1.4. A CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
clause_of('c289_2025_et_0029','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0029','et_ocs_289_2025',paragraphs([29])).
et_provenance_page('c289_2025_et_0029','et_ocs_289_2025',pages([13])).
et_source_paragraph('et_ocs_289_2025',30,'4.2. CONDIÇÕES TÉCNICAS').
et_source_item('et_ocs_289_2025',30,'4.2').
et_source_location('et_ocs_289_2025',30,pages([14])).
et_specification('et_ocs_289_2025',30,'dedicated_bloomberg_access_and_network_management','documented_item','4.2. CONDIÇÕES TÉCNICAS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0030','4.2','4.2. CONDIÇÕES TÉCNICAS').
clause_of('c289_2025_et_0030','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0030','et_ocs_289_2025',paragraphs([30])).
et_provenance_page('c289_2025_et_0030','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',31,'4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
et_source_item('et_ocs_289_2025',31,'4.2.1').
et_source_location('et_ocs_289_2025',31,pages([14])).
et_specification('et_ocs_289_2025',31,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0031','4.2.1','4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c289_2025_et_0031','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0031','et_ocs_289_2025',paragraphs([31])).
et_provenance_page('c289_2025_et_0031','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',32,'4.2.2. Todos os equipamentos e canais de comunicação instalados pela CONTRATADA, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
et_source_item('et_ocs_289_2025',32,'4.2.2').
et_source_location('et_ocs_289_2025',32,pages([14])).
et_specification('et_ocs_289_2025',32,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.2. Todos os equipamentos e canais de comunicação instalados pela CONTRATADA, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0032','4.2.2','4.2.2. Todos os equipamentos e canais de comunicação instalados pela CONTRATADA, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
clause_of('c289_2025_et_0032','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0032','et_ocs_289_2025',paragraphs([32])).
et_provenance_page('c289_2025_et_0032','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',33,'4.2.3. Todos os equipamentos alocados pela CONTRATADA para a prestação dos serviços deverão ser instalados em racks de 19 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
et_source_item('et_ocs_289_2025',33,'4.2.3').
et_source_location('et_ocs_289_2025',33,pages([14])).
et_specification('et_ocs_289_2025',33,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.3. Todos os equipamentos alocados pela CONTRATADA para a prestação dos serviços deverão ser instalados em racks de 19 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0033','4.2.3','4.2.3. Todos os equipamentos alocados pela CONTRATADA para a prestação dos serviços deverão ser instalados em racks de 19 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
clause_of('c289_2025_et_0033','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0033','et_ocs_289_2025',paragraphs([33])).
et_provenance_page('c289_2025_et_0033','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',34,'4.2.4. Além disto, todos os equipamentos instalados pela CONTRATADA para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
et_source_item('et_ocs_289_2025',34,'4.2.4').
et_source_location('et_ocs_289_2025',34,pages([14])).
et_specification('et_ocs_289_2025',34,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.4. Além disto, todos os equipamentos instalados pela CONTRATADA para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0034','4.2.4','4.2.4. Além disto, todos os equipamentos instalados pela CONTRATADA para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
clause_of('c289_2025_et_0034','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0034','et_ocs_289_2025',paragraphs([34])).
et_provenance_page('c289_2025_et_0034','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',35,'4.2.5. Todos os equipamentos e canais de comunicação cedidos pela CONTRATADA para prestação dos serviços poderão ocupar, na localidade do item Erro! Fonte de referência não encontrada., no máximo, 4 (quatro) unidades de rack (“4U”).').
et_source_item('et_ocs_289_2025',35,'4.2.5').
et_source_location('et_ocs_289_2025',35,pages([14])).
et_specification('et_ocs_289_2025',35,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.5. Todos os equipamentos e canais de comunicação cedidos pela CONTRATADA para prestação dos serviços poderão ocupar, na localidade do item Erro! Fonte de referência não encontrada., no máximo, 4 (quatro) unidades de rack (“4U”).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0035','4.2.5','4.2.5. Todos os equipamentos e canais de comunicação cedidos pela CONTRATADA para prestação dos serviços poderão ocupar, na localidade do item Erro! Fonte de referência não encontrada., no máximo, 4 (quatro) unidades de rack (“4U”).').
clause_of('c289_2025_et_0035','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0035','et_ocs_289_2025',paragraphs([35])).
et_provenance_page('c289_2025_et_0035','et_ocs_289_2025',pages([14])).
et_source_paragraph('et_ocs_289_2025',36,'4.2.6. Os custos da CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
et_source_item('et_ocs_289_2025',36,'4.2.6').
et_source_location('et_ocs_289_2025',36,pages([16])).
et_specification('et_ocs_289_2025',36,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.6. Os custos da CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0036','4.2.6','4.2.6. Os custos da CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
clause_of('c289_2025_et_0036','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0036','et_ocs_289_2025',paragraphs([36])).
et_provenance_page('c289_2025_et_0036','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',37,'4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
et_source_item('et_ocs_289_2025',37,'4.2.7').
et_source_location('et_ocs_289_2025',37,pages([16])).
et_specification('et_ocs_289_2025',37,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0037','4.2.7','4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
clause_of('c289_2025_et_0037','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0037','et_ocs_289_2025',paragraphs([37])).
et_provenance_page('c289_2025_et_0037','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',38,'4.2.8. A CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
et_source_item('et_ocs_289_2025',38,'4.2.8').
et_source_location('et_ocs_289_2025',38,pages([16])).
et_specification('et_ocs_289_2025',38,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.8. A CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0038','4.2.8','4.2.8. A CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
clause_of('c289_2025_et_0038','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0038','et_ocs_289_2025',paragraphs([38])).
et_provenance_page('c289_2025_et_0038','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',39,'4.2.9. Os equipamentos e canais de comunicação deverão ser instalados na respectiva localidade do item Erro! Fonte de referência não encontrada..').
et_source_item('et_ocs_289_2025',39,'4.2.9').
et_source_location('et_ocs_289_2025',39,pages([16])).
et_specification('et_ocs_289_2025',39,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.9. Os equipamentos e canais de comunicação deverão ser instalados na respectiva localidade do item Erro! Fonte de referência não encontrada..').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0039','4.2.9','4.2.9. Os equipamentos e canais de comunicação deverão ser instalados na respectiva localidade do item Erro! Fonte de referência não encontrada..').
clause_of('c289_2025_et_0039','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0039','et_ocs_289_2025',paragraphs([39])).
et_provenance_page('c289_2025_et_0039','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',40,'4.2.10. Caberá a CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
et_source_item('et_ocs_289_2025',40,'4.2.10').
et_source_location('et_ocs_289_2025',40,pages([16])).
et_specification('et_ocs_289_2025',40,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.10. Caberá a CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0040','4.2.10','4.2.10. Caberá a CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
clause_of('c289_2025_et_0040','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0040','et_ocs_289_2025',paragraphs([40])).
et_provenance_page('c289_2025_et_0040','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',41,'4.2.11. A CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
et_source_item('et_ocs_289_2025',41,'4.2.11').
et_source_location('et_ocs_289_2025',41,pages([16])).
et_specification('et_ocs_289_2025',41,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.11. A CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0041','4.2.11','4.2.11. A CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
clause_of('c289_2025_et_0041','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0041','et_ocs_289_2025',paragraphs([41])).
et_provenance_page('c289_2025_et_0041','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',42,'4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
et_source_item('et_ocs_289_2025',42,'4.2.12').
et_source_location('et_ocs_289_2025',42,pages([16])).
et_specification('et_ocs_289_2025',42,'dedicated_bloomberg_access_and_network_management','documented_item','4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0042','4.2.12','4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
clause_of('c289_2025_et_0042','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0042','et_ocs_289_2025',paragraphs([42])).
et_provenance_page('c289_2025_et_0042','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',43,'4.3. REDE BLOOMBERG').
et_source_item('et_ocs_289_2025',43,'4.3').
et_source_location('et_ocs_289_2025',43,pages([16])).
et_specification('et_ocs_289_2025',43,'dedicated_bloomberg_access_and_network_management','documented_item','4.3. REDE BLOOMBERG').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0043','4.3','4.3. REDE BLOOMBERG').
clause_of('c289_2025_et_0043','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0043','et_ocs_289_2025',paragraphs([43])).
et_provenance_page('c289_2025_et_0043','et_ocs_289_2025',pages([16])).
et_source_paragraph('et_ocs_289_2025',44,'4.3.1. A CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 50 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item Erro! Fonte de referência não encontrada.), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operador, e;').
et_source_item('et_ocs_289_2025',44,'4.3.1').
et_source_location('et_ocs_289_2025',44,pages([16,17])).
et_specification('et_ocs_289_2025',44,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.1. A CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 50 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item Erro! Fonte de referência não encontrada.), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operador, e;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0044','4.3.1','4.3.1. A CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 50 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item Erro! Fonte de referência não encontrada.), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operador, e;').
clause_of('c289_2025_et_0044','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0044','et_ocs_289_2025',paragraphs([44])).
et_provenance_page('c289_2025_et_0044','et_ocs_289_2025',pages([16,17])).
et_source_paragraph('et_ocs_289_2025',45,'4.3.1.2. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center da Bloomberg e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center da Bloomberg (item 1.2.1)e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
et_source_item('et_ocs_289_2025',45,'4.3.1.2').
et_source_location('et_ocs_289_2025',45,pages([17])).
et_specification('et_ocs_289_2025',45,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.1.2. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center da Bloomberg e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center da Bloomberg (item 1.2.1)e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0045','4.3.1.2','4.3.1.2. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center da Bloomberg e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center da Bloomberg (item 1.2.1)e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
clause_of('c289_2025_et_0045','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0045','et_ocs_289_2025',paragraphs([45])).
et_provenance_page('c289_2025_et_0045','et_ocs_289_2025',pages([17])).
et_source_paragraph('et_ocs_289_2025',46,'4.3.2. A largura de banda de ACESSO BLOOMBERG listada no subitem Erro! Fonte de referência não encontrada. são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
et_source_item('et_ocs_289_2025',46,'4.3.2').
et_source_location('et_ocs_289_2025',46,pages([17])).
et_specification('et_ocs_289_2025',46,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.2. A largura de banda de ACESSO BLOOMBERG listada no subitem Erro! Fonte de referência não encontrada. são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0046','4.3.2','4.3.2. A largura de banda de ACESSO BLOOMBERG listada no subitem Erro! Fonte de referência não encontrada. são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
clause_of('c289_2025_et_0046','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0046','et_ocs_289_2025',paragraphs([46])).
et_provenance_page('c289_2025_et_0046','et_ocs_289_2025',pages([17])).
et_source_paragraph('et_ocs_289_2025',47,'4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado pela CONTRATADA como banda adicional.').
et_source_item('et_ocs_289_2025',47,'4.3.3').
et_source_location('et_ocs_289_2025',47,pages([17])).
et_specification('et_ocs_289_2025',47,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado pela CONTRATADA como banda adicional.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0047','4.3.3','4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado pela CONTRATADA como banda adicional.').
clause_of('c289_2025_et_0047','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0047','et_ocs_289_2025',paragraphs([47])).
et_provenance_page('c289_2025_et_0047','et_ocs_289_2025',pages([17])).
et_source_paragraph('et_ocs_289_2025',48,'4.3.4. A CONTRATADA não poderá realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
et_source_item('et_ocs_289_2025',48,'4.3.4').
et_source_location('et_ocs_289_2025',48,pages([17])).
et_specification('et_ocs_289_2025',48,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.4. A CONTRATADA não poderá realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0048','4.3.4','4.3.4. A CONTRATADA não poderá realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
clause_of('c289_2025_et_0048','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0048','et_ocs_289_2025',paragraphs([48])).
et_provenance_page('c289_2025_et_0048','et_ocs_289_2025',pages([17])).
et_source_paragraph('et_ocs_289_2025',49,'4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido pela CONTRATADA.').
et_source_item('et_ocs_289_2025',49,'4.3.5').
et_source_location('et_ocs_289_2025',49,pages([17,18])).
et_specification('et_ocs_289_2025',49,'dedicated_bloomberg_access_and_network_management','documented_item','4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido pela CONTRATADA.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0049','4.3.5','4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido pela CONTRATADA.').
clause_of('c289_2025_et_0049','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0049','et_ocs_289_2025',paragraphs([49])).
et_provenance_page('c289_2025_et_0049','et_ocs_289_2025',pages([17,18])).
et_source_paragraph('et_ocs_289_2025',50,'4.4. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
et_source_item('et_ocs_289_2025',50,'4.4').
et_source_location('et_ocs_289_2025',50,pages([18])).
et_specification('et_ocs_289_2025',50,'dedicated_bloomberg_access_and_network_management','documented_item','4.4. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0050','4.4','4.4. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
clause_of('c289_2025_et_0050','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0050','et_ocs_289_2025',paragraphs([50])).
et_provenance_page('c289_2025_et_0050','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',51,'4.4.1. CONDIÇÕES GERAIS').
et_source_item('et_ocs_289_2025',51,'4.4.1').
et_source_location('et_ocs_289_2025',51,pages([18])).
et_specification('et_ocs_289_2025',51,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1. CONDIÇÕES GERAIS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0051','4.4.1','4.4.1. CONDIÇÕES GERAIS').
clause_of('c289_2025_et_0051','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0051','et_ocs_289_2025',paragraphs([51])).
et_provenance_page('c289_2025_et_0051','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',52,'4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_289_2025',52,'4.4.1.1').
et_source_location('et_ocs_289_2025',52,pages([18])).
et_specification('et_ocs_289_2025',52,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0052','4.4.1.1','4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c289_2025_et_0052','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0052','et_ocs_289_2025',paragraphs([52])).
et_provenance_page('c289_2025_et_0052','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',53,'4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução do serviço de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5.').
et_source_item('et_ocs_289_2025',53,'4.4.1.2').
et_source_location('et_ocs_289_2025',53,pages([18])).
et_specification('et_ocs_289_2025',53,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução do serviço de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0053','4.4.1.2','4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução do serviço de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5.').
clause_of('c289_2025_et_0053','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0053','et_ocs_289_2025',paragraphs([53])).
et_provenance_page('c289_2025_et_0053','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',54,'4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.7.1.').
et_source_item('et_ocs_289_2025',54,'4.4.1.3').
et_source_location('et_ocs_289_2025',54,pages([18])).
et_specification('et_ocs_289_2025',54,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.7.1.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0054','4.4.1.3','4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.7.1.').
clause_of('c289_2025_et_0054','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0054','et_ocs_289_2025',paragraphs([54])).
et_provenance_page('c289_2025_et_0054','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',55,'4.4.1.4. O serviço de ACESSO BLOOMBERG implantado pela CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
et_source_item('et_ocs_289_2025',55,'4.4.1.4').
et_source_location('et_ocs_289_2025',55,pages([18])).
et_specification('et_ocs_289_2025',55,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.4. O serviço de ACESSO BLOOMBERG implantado pela CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0055','4.4.1.4','4.4.1.4. O serviço de ACESSO BLOOMBERG implantado pela CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
clause_of('c289_2025_et_0055','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0055','et_ocs_289_2025',paragraphs([55])).
et_provenance_page('c289_2025_et_0055','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',56,'4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
et_source_item('et_ocs_289_2025',56,'4.4.1.5').
et_source_location('et_ocs_289_2025',56,pages([18])).
et_specification('et_ocs_289_2025',56,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0056','4.4.1.5','4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
clause_of('c289_2025_et_0056','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0056','et_ocs_289_2025',paragraphs([56])).
et_provenance_page('c289_2025_et_0056','et_ocs_289_2025',pages([18])).
et_source_paragraph('et_ocs_289_2025',57,'4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
et_source_item('et_ocs_289_2025',57,'4.4.1.6').
et_source_location('et_ocs_289_2025',57,pages([18,19])).
et_specification('et_ocs_289_2025',57,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0057','4.4.1.6','4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
clause_of('c289_2025_et_0057','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0057','et_ocs_289_2025',paragraphs([57])).
et_provenance_page('c289_2025_et_0057','et_ocs_289_2025',pages([18,19])).
et_source_paragraph('et_ocs_289_2025',58,'4.4.1.7. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
et_source_item('et_ocs_289_2025',58,'4.4.1.7').
et_source_location('et_ocs_289_2025',58,pages([19])).
et_specification('et_ocs_289_2025',58,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.7. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0058','4.4.1.7','4.4.1.7. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
clause_of('c289_2025_et_0058','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0058','et_ocs_289_2025',paragraphs([58])).
et_provenance_page('c289_2025_et_0058','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',59,'4.4.1.8. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
et_source_item('et_ocs_289_2025',59,'4.4.1.8').
et_source_location('et_ocs_289_2025',59,pages([19])).
et_specification('et_ocs_289_2025',59,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.8. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0059','4.4.1.8','4.4.1.8. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
clause_of('c289_2025_et_0059','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0059','et_ocs_289_2025',paragraphs([59])).
et_provenance_page('c289_2025_et_0059','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',60,'4.4.1.9. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
et_source_item('et_ocs_289_2025',60,'4.4.1.9').
et_source_location('et_ocs_289_2025',60,pages([19])).
et_specification('et_ocs_289_2025',60,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.9. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0060','4.4.1.9','4.4.1.9. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
clause_of('c289_2025_et_0060','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0060','et_ocs_289_2025',paragraphs([60])).
et_provenance_page('c289_2025_et_0060','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',61,'4.4.1.10. A CONTRATADA, durante o Tempo de Resolução dos chamados, não estará desobrigada do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderá considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
et_source_item('et_ocs_289_2025',61,'4.4.1.10').
et_source_location('et_ocs_289_2025',61,pages([19])).
et_specification('et_ocs_289_2025',61,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.10. A CONTRATADA, durante o Tempo de Resolução dos chamados, não estará desobrigada do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderá considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0061','4.4.1.10','4.4.1.10. A CONTRATADA, durante o Tempo de Resolução dos chamados, não estará desobrigada do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderá considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
clause_of('c289_2025_et_0061','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0061','et_ocs_289_2025',paragraphs([61])).
et_provenance_page('c289_2025_et_0061','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',62,'4.4.1.11. Na abertura do chamado, a CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
et_source_item('et_ocs_289_2025',62,'4.4.1.11').
et_source_location('et_ocs_289_2025',62,pages([19])).
et_specification('et_ocs_289_2025',62,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.11. Na abertura do chamado, a CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0062','4.4.1.11','4.4.1.11. Na abertura do chamado, a CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
clause_of('c289_2025_et_0062','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0062','et_ocs_289_2025',paragraphs([62])).
et_provenance_page('c289_2025_et_0062','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',63,'4.4.1.12. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_289_2025',63,'4.4.1.12').
et_source_location('et_ocs_289_2025',63,pages([19])).
et_specification('et_ocs_289_2025',63,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.12. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0063','4.4.1.12','4.4.1.12. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c289_2025_et_0063','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0063','et_ocs_289_2025',paragraphs([63])).
et_provenance_page('c289_2025_et_0063','et_ocs_289_2025',pages([19])).
et_source_paragraph('et_ocs_289_2025',64,'4.4.1.13. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
et_source_item('et_ocs_289_2025',64,'4.4.1.13').
et_source_location('et_ocs_289_2025',64,pages([20])).
et_specification('et_ocs_289_2025',64,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.13. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0064','4.4.1.13','4.4.1.13. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
clause_of('c289_2025_et_0064','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0064','et_ocs_289_2025',paragraphs([64])).
et_provenance_page('c289_2025_et_0064','et_ocs_289_2025',pages([20])).
et_source_paragraph('et_ocs_289_2025',65,'4.4.1.14. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
et_source_item('et_ocs_289_2025',65,'4.4.1.14').
et_source_location('et_ocs_289_2025',65,pages([20])).
et_specification('et_ocs_289_2025',65,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.14. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0065','4.4.1.14','4.4.1.14. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
clause_of('c289_2025_et_0065','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0065','et_ocs_289_2025',paragraphs([65])).
et_provenance_page('c289_2025_et_0065','et_ocs_289_2025',pages([20])).
et_source_paragraph('et_ocs_289_2025',66,'4.4.1.15. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderado pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre a CONTRATADA e o BNDES.').
et_source_item('et_ocs_289_2025',66,'4.4.1.15').
et_source_location('et_ocs_289_2025',66,pages([20])).
et_specification('et_ocs_289_2025',66,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.15. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderado pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre a CONTRATADA e o BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0066','4.4.1.15','4.4.1.15. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderado pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre a CONTRATADA e o BNDES.').
clause_of('c289_2025_et_0066','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0066','et_ocs_289_2025',paragraphs([66])).
et_provenance_page('c289_2025_et_0066','et_ocs_289_2025',pages([20])).
et_source_paragraph('et_ocs_289_2025',67,'4.4.1.16. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1.').
et_source_item('et_ocs_289_2025',67,'4.4.1.16').
et_source_location('et_ocs_289_2025',67,pages([20])).
et_specification('et_ocs_289_2025',67,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.16. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0067','4.4.1.16','4.4.1.16. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1.').
clause_of('c289_2025_et_0067','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0067','et_ocs_289_2025',paragraphs([67])).
et_provenance_page('c289_2025_et_0067','et_ocs_289_2025',pages([20])).
et_source_paragraph('et_ocs_289_2025',68,'4.4.1.17. No momento de encerramento de cada chamado, a CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e- mails da Central de Monitoração do BNDES.').
et_source_item('et_ocs_289_2025',68,'4.4.1.17').
et_source_location('et_ocs_289_2025',68,pages([21])).
et_specification('et_ocs_289_2025',68,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.1.17. No momento de encerramento de cada chamado, a CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e- mails da Central de Monitoração do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0068','4.4.1.17','4.4.1.17. No momento de encerramento de cada chamado, a CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e- mails da Central de Monitoração do BNDES.').
clause_of('c289_2025_et_0068','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0068','et_ocs_289_2025',paragraphs([68])).
et_provenance_page('c289_2025_et_0068','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',69,'4.4.2. REGIME DE OPERAÇÃO').
et_source_item('et_ocs_289_2025',69,'4.4.2').
et_source_location('et_ocs_289_2025',69,pages([21])).
et_specification('et_ocs_289_2025',69,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.2. REGIME DE OPERAÇÃO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0069','4.4.2','4.4.2. REGIME DE OPERAÇÃO').
clause_of('c289_2025_et_0069','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0069','et_ocs_289_2025',paragraphs([69])).
et_provenance_page('c289_2025_et_0069','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',70,'4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
et_source_item('et_ocs_289_2025',70,'4.4.2.1').
et_source_location('et_ocs_289_2025',70,pages([21])).
et_specification('et_ocs_289_2025',70,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0070','4.4.2.1','4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
clause_of('c289_2025_et_0070','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0070','et_ocs_289_2025',paragraphs([70])).
et_provenance_page('c289_2025_et_0070','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',71,'4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_source_item('et_ocs_289_2025',71,'4.4.2.2').
et_source_location('et_ocs_289_2025',71,pages([21])).
et_specification('et_ocs_289_2025',71,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0071','4.4.2.2','4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
clause_of('c289_2025_et_0071','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0071','et_ocs_289_2025',paragraphs([71])).
et_provenance_page('c289_2025_et_0071','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',72,'4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
et_source_item('et_ocs_289_2025',72,'4.4.3').
et_source_location('et_ocs_289_2025',72,pages([21])).
et_specification('et_ocs_289_2025',72,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0072','4.4.3','4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
clause_of('c289_2025_et_0072','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0072','et_ocs_289_2025',paragraphs([72])).
et_provenance_page('c289_2025_et_0072','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',73,'4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem Erro! Fonte de referência não encontrada. deverá ser de, no mínimo, 90% (noventa por cento).').
et_source_item('et_ocs_289_2025',73,'4.4.3.1').
et_source_location('et_ocs_289_2025',73,pages([21])).
et_specification('et_ocs_289_2025',73,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem Erro! Fonte de referência não encontrada. deverá ser de, no mínimo, 90% (noventa por cento).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0073','4.4.3.1','4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem Erro! Fonte de referência não encontrada. deverá ser de, no mínimo, 90% (noventa por cento).').
clause_of('c289_2025_et_0073','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0073','et_ocs_289_2025',paragraphs([73])).
et_provenance_page('c289_2025_et_0073','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',74,'4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: § Ti · D = ¨1 − ¸ × 100 © Tm ¹ Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
et_source_item('et_ocs_289_2025',74,'4.4.3.2').
et_source_location('et_ocs_289_2025',74,pages([21])).
et_specification('et_ocs_289_2025',74,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: § Ti · D = ¨1 − ¸ × 100 © Tm ¹ Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0074','4.4.3.2','4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: § Ti · D = ¨1 − ¸ × 100 © Tm ¹ Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
clause_of('c289_2025_et_0074','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0074','et_ocs_289_2025',paragraphs([74])).
et_provenance_page('c289_2025_et_0074','et_ocs_289_2025',pages([21])).
et_source_paragraph('et_ocs_289_2025',75,'4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
et_source_item('et_ocs_289_2025',75,'4.4.3.3').
et_source_location('et_ocs_289_2025',75,pages([22])).
et_specification('et_ocs_289_2025',75,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0075','4.4.3.3','4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
clause_of('c289_2025_et_0075','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0075','et_ocs_289_2025',paragraphs([75])).
et_provenance_page('c289_2025_et_0075','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',76,'4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
et_source_item('et_ocs_289_2025',76,'4.4.3.4').
et_source_location('et_ocs_289_2025',76,pages([22])).
et_specification('et_ocs_289_2025',76,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0076','4.4.3.4','4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
clause_of('c289_2025_et_0076','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0076','et_ocs_289_2025',paragraphs([76])).
et_provenance_page('c289_2025_et_0076','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',77,'4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
et_source_item('et_ocs_289_2025',77,'4.4.3.5').
et_source_location('et_ocs_289_2025',77,pages([22])).
et_specification('et_ocs_289_2025',77,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0077','4.4.3.5','4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
clause_of('c289_2025_et_0077','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0077','et_ocs_289_2025',paragraphs([77])).
et_provenance_page('c289_2025_et_0077','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',78,'4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes').
et_source_item('et_ocs_289_2025',78,'4.4.3.6').
et_source_location('et_ocs_289_2025',78,pages([22])).
et_specification('et_ocs_289_2025',78,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0078','4.4.3.6','4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes').
clause_of('c289_2025_et_0078','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0078','et_ocs_289_2025',paragraphs([78])).
et_provenance_page('c289_2025_et_0078','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',79,'1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
et_source_item('et_ocs_289_2025',79,'1.440').
et_source_location('et_ocs_289_2025',79,pages([22])).
et_specification('et_ocs_289_2025',79,'dedicated_bloomberg_access_and_network_management','documented_item','1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0079','1.440','1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
clause_of('c289_2025_et_0079','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0079','et_ocs_289_2025',paragraphs([79])).
et_provenance_page('c289_2025_et_0079','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',80,'4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
et_source_item('et_ocs_289_2025',80,'4.4.3.7').
et_source_location('et_ocs_289_2025',80,pages([22])).
et_specification('et_ocs_289_2025',80,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0080','4.4.3.7','4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
clause_of('c289_2025_et_0080','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0080','et_ocs_289_2025',paragraphs([80])).
et_provenance_page('c289_2025_et_0080','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',81,'4.4.3.8. Durante toda a vigência do CONTRATO, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
et_source_item('et_ocs_289_2025',81,'4.4.3.8').
et_source_location('et_ocs_289_2025',81,pages([22])).
et_specification('et_ocs_289_2025',81,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.8. Durante toda a vigência do CONTRATO, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0081','4.4.3.8','4.4.3.8. Durante toda a vigência do CONTRATO, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
clause_of('c289_2025_et_0081','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0081','et_ocs_289_2025',paragraphs([81])).
et_provenance_page('c289_2025_et_0081','et_ocs_289_2025',pages([22])).
et_source_paragraph('et_ocs_289_2025',82,'4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
et_source_item('et_ocs_289_2025',82,'4.4.3.9').
et_source_location('et_ocs_289_2025',82,pages([23])).
et_specification('et_ocs_289_2025',82,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0082','4.4.3.9','4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
clause_of('c289_2025_et_0082','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0082','et_ocs_289_2025',paragraphs([82])).
et_provenance_page('c289_2025_et_0082','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',83,'4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
et_source_item('et_ocs_289_2025',83,'4.4.3.10').
et_source_location('et_ocs_289_2025',83,pages([23])).
et_specification('et_ocs_289_2025',83,'dedicated_bloomberg_access_and_network_management','documented_item','4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0083','4.4.3.10','4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
clause_of('c289_2025_et_0083','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0083','et_ocs_289_2025',paragraphs([83])).
et_provenance_page('c289_2025_et_0083','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',84,'4.5. GERÊNCIA PROATIVA DO SERVIÇO').
et_source_item('et_ocs_289_2025',84,'4.5').
et_source_location('et_ocs_289_2025',84,pages([23])).
et_specification('et_ocs_289_2025',84,'dedicated_bloomberg_access_and_network_management','documented_item','4.5. GERÊNCIA PROATIVA DO SERVIÇO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0084','4.5','4.5. GERÊNCIA PROATIVA DO SERVIÇO').
clause_of('c289_2025_et_0084','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0084','et_ocs_289_2025',paragraphs([84])).
et_provenance_page('c289_2025_et_0084','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',85,'4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
et_source_item('et_ocs_289_2025',85,'4.5.1').
et_source_location('et_ocs_289_2025',85,pages([23])).
et_specification('et_ocs_289_2025',85,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0085','4.5.1','4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
clause_of('c289_2025_et_0085','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0085','et_ocs_289_2025',paragraphs([85])).
et_provenance_page('c289_2025_et_0085','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',86,'4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
et_source_item('et_ocs_289_2025',86,'4.5.2').
et_source_location('et_ocs_289_2025',86,pages([23])).
et_specification('et_ocs_289_2025',86,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0086','4.5.2','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
clause_of('c289_2025_et_0086','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0086','et_ocs_289_2025',paragraphs([86])).
et_provenance_page('c289_2025_et_0086','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',87,'4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento da CONTRATADA conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
et_source_item('et_ocs_289_2025',87,'4.5.3').
et_source_location('et_ocs_289_2025',87,pages([23])).
et_specification('et_ocs_289_2025',87,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento da CONTRATADA conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0087','4.5.3','4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento da CONTRATADA conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
clause_of('c289_2025_et_0087','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0087','et_ocs_289_2025',paragraphs([87])).
et_provenance_page('c289_2025_et_0087','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',88,'4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
et_source_item('et_ocs_289_2025',88,'4.5.4').
et_source_location('et_ocs_289_2025',88,pages([23])).
et_specification('et_ocs_289_2025',88,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0088','4.5.4','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
clause_of('c289_2025_et_0088','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0088','et_ocs_289_2025',paragraphs([88])).
et_provenance_page('c289_2025_et_0088','et_ocs_289_2025',pages([23])).
et_source_paragraph('et_ocs_289_2025',89,'4.5.5. Os chamados abertos pela CONTRATADA deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. A CONTRATADA deverá atender aos prazos especificados no item 4.4.1.6. Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
et_source_item('et_ocs_289_2025',89,'4.5.5').
et_source_location('et_ocs_289_2025',89,pages([23,24])).
et_specification('et_ocs_289_2025',89,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.5. Os chamados abertos pela CONTRATADA deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. A CONTRATADA deverá atender aos prazos especificados no item 4.4.1.6. Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0089','4.5.5','4.5.5. Os chamados abertos pela CONTRATADA deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. A CONTRATADA deverá atender aos prazos especificados no item 4.4.1.6. Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
clause_of('c289_2025_et_0089','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0089','et_ocs_289_2025',paragraphs([89])).
et_provenance_page('c289_2025_et_0089','et_ocs_289_2025',pages([23,24])).
et_source_paragraph('et_ocs_289_2025',90,'4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
et_source_item('et_ocs_289_2025',90,'4.5.6').
et_source_location('et_ocs_289_2025',90,pages([24])).
et_specification('et_ocs_289_2025',90,'dedicated_bloomberg_access_and_network_management','documented_item','4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0090','4.5.6','4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
clause_of('c289_2025_et_0090','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0090','et_ocs_289_2025',paragraphs([90])).
et_provenance_page('c289_2025_et_0090','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',91,'4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
et_source_item('et_ocs_289_2025',91,'4.6').
et_source_location('et_ocs_289_2025',91,pages([24])).
et_specification('et_ocs_289_2025',91,'dedicated_bloomberg_access_and_network_management','documented_item','4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0091','4.6','4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
clause_of('c289_2025_et_0091','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0091','et_ocs_289_2025',paragraphs([91])).
et_provenance_page('c289_2025_et_0091','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',92,'4.6.1. Plano de Implantação do Serviço').
et_source_item('et_ocs_289_2025',92,'4.6.1').
et_source_location('et_ocs_289_2025',92,pages([24])).
et_specification('et_ocs_289_2025',92,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.1. Plano de Implantação do Serviço').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0092','4.6.1','4.6.1. Plano de Implantação do Serviço').
clause_of('c289_2025_et_0092','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0092','et_ocs_289_2025',paragraphs([92])).
et_provenance_page('c289_2025_et_0092','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',93,'4.6.1.1. A CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
et_source_item('et_ocs_289_2025',93,'4.6.1.1').
et_source_location('et_ocs_289_2025',93,pages([24])).
et_specification('et_ocs_289_2025',93,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.1.1. A CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0093','4.6.1.1','4.6.1.1. A CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
clause_of('c289_2025_et_0093','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0093','et_ocs_289_2025',paragraphs([93])).
et_provenance_page('c289_2025_et_0093','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',94,'4.6.1.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções.').
et_source_item('et_ocs_289_2025',94,'4.6.1.2').
et_source_location('et_ocs_289_2025',94,pages([24])).
et_specification('et_ocs_289_2025',94,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.1.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0094','4.6.1.2','4.6.1.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções.').
clause_of('c289_2025_et_0094','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0094','et_ocs_289_2025',paragraphs([94])).
et_provenance_page('c289_2025_et_0094','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',95,'4.6.1.3. Todas as incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA.').
et_source_item('et_ocs_289_2025',95,'4.6.1.3').
et_source_location('et_ocs_289_2025',95,pages([24])).
et_specification('et_ocs_289_2025',95,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.1.3. Todas as incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0095','4.6.1.3','4.6.1.3. Todas as incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA.').
clause_of('c289_2025_et_0095','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0095','et_ocs_289_2025',paragraphs([95])).
et_provenance_page('c289_2025_et_0095','et_ocs_289_2025',pages([24])).
et_source_paragraph('et_ocs_289_2025',96,'4.6.1.4. A aprovação do Plano de Implantação do Serviço dar-se- á de acordo com os critérios estabelecidos no subitem 4.6.1.1, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
et_source_item('et_ocs_289_2025',96,'4.6.1.4').
et_source_location('et_ocs_289_2025',96,pages([25])).
et_specification('et_ocs_289_2025',96,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.1.4. A aprovação do Plano de Implantação do Serviço dar-se- á de acordo com os critérios estabelecidos no subitem 4.6.1.1, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0096','4.6.1.4','4.6.1.4. A aprovação do Plano de Implantação do Serviço dar-se- á de acordo com os critérios estabelecidos no subitem 4.6.1.1, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
clause_of('c289_2025_et_0096','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0096','et_ocs_289_2025',paragraphs([96])).
et_provenance_page('c289_2025_et_0096','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',97,'4.6.2. Implantação do Serviço').
et_source_item('et_ocs_289_2025',97,'4.6.2').
et_source_location('et_ocs_289_2025',97,pages([25])).
et_specification('et_ocs_289_2025',97,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2. Implantação do Serviço').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0097','4.6.2','4.6.2. Implantação do Serviço').
clause_of('c289_2025_et_0097','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0097','et_ocs_289_2025',paragraphs([97])).
et_provenance_page('c289_2025_et_0097','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',98,'4.6.2.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 0 e a CONTRATADA terá até 60 (sessenta) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
et_source_item('et_ocs_289_2025',98,'4.6.2.1').
et_source_location('et_ocs_289_2025',98,pages([25])).
et_specification('et_ocs_289_2025',98,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 0 e a CONTRATADA terá até 60 (sessenta) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0098','4.6.2.1','4.6.2.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 0 e a CONTRATADA terá até 60 (sessenta) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
clause_of('c289_2025_et_0098','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0098','et_ocs_289_2025',paragraphs([98])).
et_provenance_page('c289_2025_et_0098','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',99,'4.6.2.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 15 (quinze) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço.').
et_source_item('et_ocs_289_2025',99,'4.6.2.2').
et_source_location('et_ocs_289_2025',99,pages([25])).
et_specification('et_ocs_289_2025',99,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 15 (quinze) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0099','4.6.2.2','4.6.2.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 15 (quinze) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço.').
clause_of('c289_2025_et_0099','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0099','et_ocs_289_2025',paragraphs([99])).
et_provenance_page('c289_2025_et_0099','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',100,'4.6.2.3. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
et_source_item('et_ocs_289_2025',100,'4.6.2.3').
et_source_location('et_ocs_289_2025',100,pages([25])).
et_specification('et_ocs_289_2025',100,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.3. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0100','4.6.2.3','4.6.2.3. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
clause_of('c289_2025_et_0100','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0100','et_ocs_289_2025',paragraphs([100])).
et_provenance_page('c289_2025_et_0100','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',101,'4.6.2.4. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
et_source_item('et_ocs_289_2025',101,'4.6.2.4').
et_source_location('et_ocs_289_2025',101,pages([25])).
et_specification('et_ocs_289_2025',101,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.4. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0101','4.6.2.4','4.6.2.4. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
clause_of('c289_2025_et_0101','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0101','et_ocs_289_2025',paragraphs([101])).
et_provenance_page('c289_2025_et_0101','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',102,'4.6.2.5. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço de Implantação, para CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em CONTRATO, simultaneamente:').
et_source_item('et_ocs_289_2025',102,'4.6.2.5').
et_source_location('et_ocs_289_2025',102,pages([25])).
et_specification('et_ocs_289_2025',102,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.5. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço de Implantação, para CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em CONTRATO, simultaneamente:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0102','4.6.2.5','4.6.2.5. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço de Implantação, para CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em CONTRATO, simultaneamente:').
clause_of('c289_2025_et_0102','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0102','et_ocs_289_2025',paragraphs([102])).
et_provenance_page('c289_2025_et_0102','et_ocs_289_2025',pages([25])).
et_source_paragraph('et_ocs_289_2025',103,'4.6.2.6. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
et_source_item('et_ocs_289_2025',103,'4.6.2.6').
et_source_location('et_ocs_289_2025',103,pages([26])).
et_specification('et_ocs_289_2025',103,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.6. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0103','4.6.2.6','4.6.2.6. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
clause_of('c289_2025_et_0103','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0103','et_ocs_289_2025',paragraphs([103])).
et_provenance_page('c289_2025_et_0103','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',104,'4.6.2.7. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.2.2.').
et_source_item('et_ocs_289_2025',104,'4.6.2.7').
et_source_location('et_ocs_289_2025',104,pages([26])).
et_specification('et_ocs_289_2025',104,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.7. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.2.2.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0104','4.6.2.7','4.6.2.7. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.2.2.').
clause_of('c289_2025_et_0104','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0104','et_ocs_289_2025',paragraphs([104])).
et_provenance_page('c289_2025_et_0104','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',105,'4.6.2.8. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.2.7.').
et_source_item('et_ocs_289_2025',105,'4.6.2.8').
et_source_location('et_ocs_289_2025',105,pages([26])).
et_specification('et_ocs_289_2025',105,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.2.8. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.2.7.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0105','4.6.2.8','4.6.2.8. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.2.7.').
clause_of('c289_2025_et_0105','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0105','et_ocs_289_2025',paragraphs([105])).
et_provenance_page('c289_2025_et_0105','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',106,'4.6.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 4.6 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
et_source_item('et_ocs_289_2025',106,'4.6.3').
et_source_location('et_ocs_289_2025',106,pages([26])).
et_specification('et_ocs_289_2025',106,'dedicated_bloomberg_access_and_network_management','documented_item','4.6.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 4.6 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0106','4.6.3','4.6.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 4.6 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
clause_of('c289_2025_et_0106','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0106','et_ocs_289_2025',paragraphs([106])).
et_provenance_page('c289_2025_et_0106','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',107,'4.7. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_289_2025',107,'4.7').
et_source_location('et_ocs_289_2025',107,pages([26])).
et_specification('et_ocs_289_2025',107,'dedicated_bloomberg_access_and_network_management','documented_item','4.7. AJUSTES DE PAGAMENTO').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0107','4.7','4.7. AJUSTES DE PAGAMENTO').
clause_of('c289_2025_et_0107','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0107','et_ocs_289_2025',paragraphs([107])).
et_provenance_page('c289_2025_et_0107','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',108,'4.7.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de implantação descumprimento De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do pagamento dias corridos de atraso referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do pagamento referente ao corridos de atraso valor da implantação e multa – subitem Erro! Fonte de referência não encontrada..').
et_source_item('et_ocs_289_2025',108,'4.7.1').
et_source_location('et_ocs_289_2025',108,pages([26])).
et_specification('et_ocs_289_2025',108,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de implantação descumprimento De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do pagamento dias corridos de atraso referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do pagamento referente ao corridos de atraso valor da implantação e multa – subitem Erro! Fonte de referência não encontrada..').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0108','4.7.1','4.7.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de implantação descumprimento De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do pagamento dias corridos de atraso referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do pagamento referente ao corridos de atraso valor da implantação e multa – subitem Erro! Fonte de referência não encontrada..').
clause_of('c289_2025_et_0108','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0108','et_ocs_289_2025',paragraphs([108])).
et_provenance_page('c289_2025_et_0108','et_ocs_289_2025',pages([26])).
et_source_paragraph('et_ocs_289_2025',109,'4.7.2. Na hipótese da CONTRATADA deixar de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
et_source_item('et_ocs_289_2025',109,'4.7.2').
et_source_location('et_ocs_289_2025',109,pages([26,27])).
et_specification('et_ocs_289_2025',109,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.2. Na hipótese da CONTRATADA deixar de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0109','4.7.2','4.7.2. Na hipótese da CONTRATADA deixar de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
clause_of('c289_2025_et_0109','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0109','et_ocs_289_2025',paragraphs([109])).
et_provenance_page('c289_2025_et_0109','et_ocs_289_2025',pages([26,27])).
et_source_paragraph('et_ocs_289_2025',110,'4.7.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
et_source_item('et_ocs_289_2025',110,'4.7.2.1').
et_source_location('et_ocs_289_2025',110,pages([27])).
et_specification('et_ocs_289_2025',110,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0110','4.7.2.1','4.7.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
clause_of('c289_2025_et_0110','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0110','et_ocs_289_2025',paragraphs([110])).
et_provenance_page('c289_2025_et_0110','et_ocs_289_2025',pages([27])).
et_source_paragraph('et_ocs_289_2025',111,'4.7.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 4.7.2.1, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
et_source_item('et_ocs_289_2025',111,'4.7.2.2').
et_source_location('et_ocs_289_2025',111,pages([27])).
et_specification('et_ocs_289_2025',111,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 4.7.2.1, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0111','4.7.2.2','4.7.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 4.7.2.1, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
clause_of('c289_2025_et_0111','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0111','et_ocs_289_2025',paragraphs([111])).
et_provenance_page('c289_2025_et_0111','et_ocs_289_2025',pages([27])).
et_source_paragraph('et_ocs_289_2025',112,'4.7.3. Os prazos máximos estipulados no item 4.7.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) 30% (trinta por cento) e multa – Menor que 60,00% subitem Erro! Fonte de referência não encontrada.').
et_source_item('et_ocs_289_2025',112,'4.7.3').
et_source_location('et_ocs_289_2025',112,pages([27])).
et_specification('et_ocs_289_2025',112,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.3. Os prazos máximos estipulados no item 4.7.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) 30% (trinta por cento) e multa – Menor que 60,00% subitem Erro! Fonte de referência não encontrada.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0112','4.7.3','4.7.3. Os prazos máximos estipulados no item 4.7.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) 30% (trinta por cento) e multa – Menor que 60,00% subitem Erro! Fonte de referência não encontrada.').
clause_of('c289_2025_et_0112','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0112','et_ocs_289_2025',paragraphs([112])).
et_provenance_page('c289_2025_et_0112','et_ocs_289_2025',pages([27])).
et_source_paragraph('et_ocs_289_2025',113,'4.7.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.7.1 e 4.7.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item Erro! Fonte de referência não encontrada., que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_289_2025',113,'4.7.4').
et_source_location('et_ocs_289_2025',113,pages([28])).
et_specification('et_ocs_289_2025',113,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.7.1 e 4.7.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item Erro! Fonte de referência não encontrada., que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0113','4.7.4','4.7.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.7.1 e 4.7.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item Erro! Fonte de referência não encontrada., que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c289_2025_et_0113','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0113','et_ocs_289_2025',paragraphs([113])).
et_provenance_page('c289_2025_et_0113','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',114,'4.7.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_289_2025',114,'4.7.4.1').
et_source_location('et_ocs_289_2025',114,pages([28])).
et_specification('et_ocs_289_2025',114,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0114','4.7.4.1','4.7.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c289_2025_et_0114','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0114','et_ocs_289_2025',paragraphs([114])).
et_provenance_page('c289_2025_et_0114','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',115,'4.7.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_item('et_ocs_289_2025',115,'4.7.4.2').
et_source_location('et_ocs_289_2025',115,pages([28])).
et_specification('et_ocs_289_2025',115,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0115','4.7.4.2','4.7.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
clause_of('c289_2025_et_0115','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0115','et_ocs_289_2025',paragraphs([115])).
et_provenance_page('c289_2025_et_0115','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',116,'4.7.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_289_2025',116,'4.7.5').
et_source_location('et_ocs_289_2025',116,pages([28])).
et_specification('et_ocs_289_2025',116,'dedicated_bloomberg_access_and_network_management','documented_item','4.7.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0116','4.7.5','4.7.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c289_2025_et_0116','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0116','et_ocs_289_2025',paragraphs([116])).
et_provenance_page('c289_2025_et_0116','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',117,'4.8. OBRIGAÇÕES TÉCNICAS').
et_source_item('et_ocs_289_2025',117,'4.8').
et_source_location('et_ocs_289_2025',117,pages([28])).
et_specification('et_ocs_289_2025',117,'dedicated_bloomberg_access_and_network_management','documented_item','4.8. OBRIGAÇÕES TÉCNICAS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0117','4.8','4.8. OBRIGAÇÕES TÉCNICAS').
clause_of('c289_2025_et_0117','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0117','et_ocs_289_2025',paragraphs([117])).
et_provenance_page('c289_2025_et_0117','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',118,'4.8.1. A CONTRATADA estará obrigada a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
et_source_item('et_ocs_289_2025',118,'4.8.1').
et_source_location('et_ocs_289_2025',118,pages([28])).
et_specification('et_ocs_289_2025',118,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.1. A CONTRATADA estará obrigada a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0118','4.8.1','4.8.1. A CONTRATADA estará obrigada a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
clause_of('c289_2025_et_0118','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0118','et_ocs_289_2025',paragraphs([118])).
et_provenance_page('c289_2025_et_0118','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',119,'4.8.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
et_source_item('et_ocs_289_2025',119,'4.8.1.1').
et_source_location('et_ocs_289_2025',119,pages([28])).
et_specification('et_ocs_289_2025',119,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0119','4.8.1.1','4.8.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
clause_of('c289_2025_et_0119','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0119','et_ocs_289_2025',paragraphs([119])).
et_provenance_page('c289_2025_et_0119','et_ocs_289_2025',pages([28])).
et_source_paragraph('et_ocs_289_2025',120,'4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada..').
et_source_item('et_ocs_289_2025',120,'4.8.1.2').
et_source_location('et_ocs_289_2025',120,pages([29])).
et_specification('et_ocs_289_2025',120,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada..').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0120','4.8.1.2','4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada..').
clause_of('c289_2025_et_0120','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0120','et_ocs_289_2025',paragraphs([120])).
et_provenance_page('c289_2025_et_0120','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',121,'4.8.2. A CONTRATADA deverá também:').
et_source_item('et_ocs_289_2025',121,'4.8.2').
et_source_location('et_ocs_289_2025',121,pages([29])).
et_specification('et_ocs_289_2025',121,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2. A CONTRATADA deverá também:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0121','4.8.2','4.8.2. A CONTRATADA deverá também:').
clause_of('c289_2025_et_0121','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0121','et_ocs_289_2025',paragraphs([121])).
et_provenance_page('c289_2025_et_0121','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',122,'4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA;').
et_source_item('et_ocs_289_2025',122,'4.8.2.1').
et_source_location('et_ocs_289_2025',122,pages([29])).
et_specification('et_ocs_289_2025',122,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0122','4.8.2.1','4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA;').
clause_of('c289_2025_et_0122','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0122','et_ocs_289_2025',paragraphs([122])).
et_provenance_page('c289_2025_et_0122','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',123,'4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
et_source_item('et_ocs_289_2025',123,'4.8.2.2').
et_source_location('et_ocs_289_2025',123,pages([29])).
et_specification('et_ocs_289_2025',123,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0123','4.8.2.2','4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
clause_of('c289_2025_et_0123','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0123','et_ocs_289_2025',paragraphs([123])).
et_provenance_page('c289_2025_et_0123','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',124,'4.8.2.3. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_289_2025',124,'4.8.2.3').
et_source_location('et_ocs_289_2025',124,pages([29])).
et_specification('et_ocs_289_2025',124,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.3. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0124','4.8.2.3','4.8.2.3. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c289_2025_et_0124','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0124','et_ocs_289_2025',paragraphs([124])).
et_provenance_page('c289_2025_et_0124','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',125,'4.8.2.4. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_289_2025',125,'4.8.2.4').
et_source_location('et_ocs_289_2025',125,pages([29])).
et_specification('et_ocs_289_2025',125,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.4. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0125','4.8.2.4','4.8.2.4. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c289_2025_et_0125','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0125','et_ocs_289_2025',paragraphs([125])).
et_provenance_page('c289_2025_et_0125','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',126,'4.8.2.5. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_289_2025',126,'4.8.2.5').
et_source_location('et_ocs_289_2025',126,pages([29])).
et_specification('et_ocs_289_2025',126,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.5. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0126','4.8.2.5','4.8.2.5. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c289_2025_et_0126','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0126','et_ocs_289_2025',paragraphs([126])).
et_provenance_page('c289_2025_et_0126','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',127,'4.8.2.6. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
et_source_item('et_ocs_289_2025',127,'4.8.2.6').
et_source_location('et_ocs_289_2025',127,pages([29])).
et_specification('et_ocs_289_2025',127,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.6. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0127','4.8.2.6','4.8.2.6. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
clause_of('c289_2025_et_0127','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0127','et_ocs_289_2025',paragraphs([127])).
et_provenance_page('c289_2025_et_0127','et_ocs_289_2025',pages([29])).
et_source_paragraph('et_ocs_289_2025',128,'4.8.2.7. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
et_source_item('et_ocs_289_2025',128,'4.8.2.7').
et_source_location('et_ocs_289_2025',128,pages([31])).
et_specification('et_ocs_289_2025',128,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.7. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0128','4.8.2.7','4.8.2.7. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
clause_of('c289_2025_et_0128','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0128','et_ocs_289_2025',paragraphs([128])).
et_provenance_page('c289_2025_et_0128','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',129,'4.8.2.8. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
et_source_item('et_ocs_289_2025',129,'4.8.2.8').
et_source_location('et_ocs_289_2025',129,pages([31])).
et_specification('et_ocs_289_2025',129,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.8. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0129','4.8.2.8','4.8.2.8. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
clause_of('c289_2025_et_0129','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0129','et_ocs_289_2025',paragraphs([129])).
et_provenance_page('c289_2025_et_0129','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',130,'4.8.2.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
et_source_item('et_ocs_289_2025',130,'4.8.2.9').
et_source_location('et_ocs_289_2025',130,pages([31])).
et_specification('et_ocs_289_2025',130,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0130','4.8.2.9','4.8.2.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
clause_of('c289_2025_et_0130','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0130','et_ocs_289_2025',paragraphs([130])).
et_provenance_page('c289_2025_et_0130','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',131,'4.8.2.10. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
et_source_item('et_ocs_289_2025',131,'4.8.2.10').
et_source_location('et_ocs_289_2025',131,pages([31])).
et_specification('et_ocs_289_2025',131,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.10. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0131','4.8.2.10','4.8.2.10. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c289_2025_et_0131','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0131','et_ocs_289_2025',paragraphs([131])).
et_provenance_page('c289_2025_et_0131','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',132,'4.8.2.11. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
et_source_item('et_ocs_289_2025',132,'4.8.2.11').
et_source_location('et_ocs_289_2025',132,pages([31])).
et_specification('et_ocs_289_2025',132,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.11. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0132','4.8.2.11','4.8.2.11. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c289_2025_et_0132','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0132','et_ocs_289_2025',paragraphs([132])).
et_provenance_page('c289_2025_et_0132','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',133,'4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
et_source_item('et_ocs_289_2025',133,'4.8.2.12').
et_source_location('et_ocs_289_2025',133,pages([31])).
et_specification('et_ocs_289_2025',133,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0133','4.8.2.12','4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c289_2025_et_0133','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0133','et_ocs_289_2025',paragraphs([133])).
et_provenance_page('c289_2025_et_0133','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',134,'4.8.2.13. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_289_2025',134,'4.8.2.13').
et_source_location('et_ocs_289_2025',134,pages([31])).
et_specification('et_ocs_289_2025',134,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.13. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0134','4.8.2.13','4.8.2.13. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c289_2025_et_0134','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0134','et_ocs_289_2025',paragraphs([134])).
et_provenance_page('c289_2025_et_0134','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',135,'4.8.2.14. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_source_item('et_ocs_289_2025',135,'4.8.2.14').
et_source_location('et_ocs_289_2025',135,pages([31])).
et_specification('et_ocs_289_2025',135,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.14. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0135','4.8.2.14','4.8.2.14. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c289_2025_et_0135','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0135','et_ocs_289_2025',paragraphs([135])).
et_provenance_page('c289_2025_et_0135','et_ocs_289_2025',pages([31])).
et_source_paragraph('et_ocs_289_2025',136,'4.8.2.15. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_289_2025',136,'4.8.2.15').
et_source_location('et_ocs_289_2025',136,pages([32])).
et_specification('et_ocs_289_2025',136,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.15. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0136','4.8.2.15','4.8.2.15. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c289_2025_et_0136','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0136','et_ocs_289_2025',paragraphs([136])).
et_provenance_page('c289_2025_et_0136','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',137,'4.8.2.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_289_2025',137,'4.8.2.16').
et_source_location('et_ocs_289_2025',137,pages([32])).
et_specification('et_ocs_289_2025',137,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0137','4.8.2.16','4.8.2.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c289_2025_et_0137','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0137','et_ocs_289_2025',paragraphs([137])).
et_provenance_page('c289_2025_et_0137','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',138,'4.8.2.17. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_289_2025',138,'4.8.2.17').
et_source_location('et_ocs_289_2025',138,pages([32])).
et_specification('et_ocs_289_2025',138,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.17. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0138','4.8.2.17','4.8.2.17. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c289_2025_et_0138','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0138','et_ocs_289_2025',paragraphs([138])).
et_provenance_page('c289_2025_et_0138','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',139,'4.8.2.18. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_item('et_ocs_289_2025',139,'4.8.2.18').
et_source_location('et_ocs_289_2025',139,pages([32])).
et_specification('et_ocs_289_2025',139,'dedicated_bloomberg_access_and_network_management','documented_item','4.8.2.18. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0139','4.8.2.18','4.8.2.18. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c289_2025_et_0139','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0139','et_ocs_289_2025',paragraphs([139])).
et_provenance_page('c289_2025_et_0139','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',140,'4.9. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_289_2025',140,'4.9').
et_source_location('et_ocs_289_2025',140,pages([32])).
et_specification('et_ocs_289_2025',140,'dedicated_bloomberg_access_and_network_management','documented_item','4.9. OBRIGAÇÕES DA CONTRATADA').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0140','4.9','4.9. OBRIGAÇÕES DA CONTRATADA').
clause_of('c289_2025_et_0140','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0140','et_ocs_289_2025',paragraphs([140])).
et_provenance_page('c289_2025_et_0140','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',141,'4.9.1. Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA:').
et_source_item('et_ocs_289_2025',141,'4.9.1').
et_source_location('et_ocs_289_2025',141,pages([32])).
et_specification('et_ocs_289_2025',141,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.1. Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0141','4.9.1','4.9.1. Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA:').
clause_of('c289_2025_et_0141','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0141','et_ocs_289_2025',paragraphs([141])).
et_provenance_page('c289_2025_et_0141','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',142,'4.9.2. Manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_289_2025',142,'4.9.2').
et_source_location('et_ocs_289_2025',142,pages([32])).
et_specification('et_ocs_289_2025',142,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.2. Manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0142','4.9.2','4.9.2. Manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c289_2025_et_0142','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0142','et_ocs_289_2025',paragraphs([142])).
et_provenance_page('c289_2025_et_0142','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',143,'4.9.3. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitação;').
et_source_item('et_ocs_289_2025',143,'4.9.3').
et_source_location('et_ocs_289_2025',143,pages([32])).
et_specification('et_ocs_289_2025',143,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.3. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitação;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0143','4.9.3','4.9.3. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitação;').
clause_of('c289_2025_et_0143','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0143','et_ocs_289_2025',paragraphs([143])).
et_provenance_page('c289_2025_et_0143','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',144,'4.9.4. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
et_source_item('et_ocs_289_2025',144,'4.9.4').
et_source_location('et_ocs_289_2025',144,pages([32])).
et_specification('et_ocs_289_2025',144,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.4. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0144','4.9.4','4.9.4. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c289_2025_et_0144','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0144','et_ocs_289_2025',paragraphs([144])).
et_provenance_page('c289_2025_et_0144','et_ocs_289_2025',pages([32])).
et_source_paragraph('et_ocs_289_2025',145,'4.9.5. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
et_source_item('et_ocs_289_2025',145,'4.9.5').
et_source_location('et_ocs_289_2025',145,pages([33])).
et_specification('et_ocs_289_2025',145,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.5. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0145','4.9.5','4.9.5. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c289_2025_et_0145','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0145','et_ocs_289_2025',paragraphs([145])).
et_provenance_page('c289_2025_et_0145','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',146,'4.9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
et_source_item('et_ocs_289_2025',146,'4.9.6').
et_source_location('et_ocs_289_2025',146,pages([33])).
et_specification('et_ocs_289_2025',146,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0146','4.9.6','4.9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c289_2025_et_0146','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0146','et_ocs_289_2025',paragraphs([146])).
et_provenance_page('c289_2025_et_0146','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',147,'4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
et_source_item('et_ocs_289_2025',147,'4.9.7').
et_source_location('et_ocs_289_2025',147,pages([33])).
et_specification('et_ocs_289_2025',147,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0147','4.9.7','4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c289_2025_et_0147','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0147','et_ocs_289_2025',paragraphs([147])).
et_provenance_page('c289_2025_et_0147','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',148,'4.9.8. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do CONTRATO;').
et_source_item('et_ocs_289_2025',148,'4.9.8').
et_source_location('et_ocs_289_2025',148,pages([33])).
et_specification('et_ocs_289_2025',148,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.8. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0148','4.9.8','4.9.8. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do CONTRATO;').
clause_of('c289_2025_et_0148','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0148','et_ocs_289_2025',paragraphs([148])).
et_provenance_page('c289_2025_et_0148','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',149,'4.9.9. Designar 1 (um) preposto como responsável pelo CONTRATO firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
et_source_item('et_ocs_289_2025',149,'4.9.9').
et_source_location('et_ocs_289_2025',149,pages([33])).
et_specification('et_ocs_289_2025',149,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.9. Designar 1 (um) preposto como responsável pelo CONTRATO firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0149','4.9.9','4.9.9. Designar 1 (um) preposto como responsável pelo CONTRATO firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c289_2025_et_0149','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0149','et_ocs_289_2025',paragraphs([149])).
et_provenance_page('c289_2025_et_0149','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',150,'4.9.10. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente CONTRATO;').
et_source_item('et_ocs_289_2025',150,'4.9.10').
et_source_location('et_ocs_289_2025',150,pages([33])).
et_specification('et_ocs_289_2025',150,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.10. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0150','4.9.10','4.9.10. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente CONTRATO;').
clause_of('c289_2025_et_0150','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0150','et_ocs_289_2025',paragraphs([150])).
et_provenance_page('c289_2025_et_0150','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',151,'4.9.11. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
et_source_item('et_ocs_289_2025',151,'4.9.11').
et_source_location('et_ocs_289_2025',151,pages([33])).
et_specification('et_ocs_289_2025',151,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.11. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0151','4.9.11','4.9.11. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
clause_of('c289_2025_et_0151','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0151','et_ocs_289_2025',paragraphs([151])).
et_provenance_page('c289_2025_et_0151','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',152,'4.9.12. Garantir que o objeto do CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
et_source_item('et_ocs_289_2025',152,'4.9.12').
et_source_location('et_ocs_289_2025',152,pages([33])).
et_specification('et_ocs_289_2025',152,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.12. Garantir que o objeto do CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0152','4.9.12','4.9.12. Garantir que o objeto do CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo ;').
clause_of('c289_2025_et_0152','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0152','et_ocs_289_2025',paragraphs([152])).
et_provenance_page('c289_2025_et_0152','et_ocs_289_2025',pages([33])).
et_source_paragraph('et_ocs_289_2025',153,'4.9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
et_source_item('et_ocs_289_2025',153,'4.9.13').
et_source_location('et_ocs_289_2025',153,pages([34])).
et_specification('et_ocs_289_2025',153,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0153','4.9.13','4.9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO.').
clause_of('c289_2025_et_0153','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0153','et_ocs_289_2025',paragraphs([153])).
et_provenance_page('c289_2025_et_0153','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',154,'4.9.14. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_289_2025',154,'4.9.14').
et_source_location('et_ocs_289_2025',154,pages([34])).
et_specification('et_ocs_289_2025',154,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.14. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0154','4.9.14','4.9.14. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c289_2025_et_0154','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0154','et_ocs_289_2025',paragraphs([154])).
et_provenance_page('c289_2025_et_0154','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',155,'4.9.15. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_source_item('et_ocs_289_2025',155,'4.9.15').
et_source_location('et_ocs_289_2025',155,pages([34])).
et_specification('et_ocs_289_2025',155,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.15. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0155','4.9.15','4.9.15. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c289_2025_et_0155','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0155','et_ocs_289_2025',paragraphs([155])).
et_provenance_page('c289_2025_et_0155','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',156,'4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_289_2025',156,'4.9.16').
et_source_location('et_ocs_289_2025',156,pages([34])).
et_specification('et_ocs_289_2025',156,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0156','4.9.16','4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c289_2025_et_0156','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0156','et_ocs_289_2025',paragraphs([156])).
et_provenance_page('c289_2025_et_0156','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',157,'4.9.17. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_289_2025',157,'4.9.17').
et_source_location('et_ocs_289_2025',157,pages([34])).
et_specification('et_ocs_289_2025',157,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.17. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0157','4.9.17','4.9.17. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c289_2025_et_0157','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0157','et_ocs_289_2025',paragraphs([157])).
et_provenance_page('c289_2025_et_0157','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',158,'4.9.18. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade - Representante, assinado por seus representantes legais;').
et_source_item('et_ocs_289_2025',158,'4.9.18').
et_source_location('et_ocs_289_2025',158,pages([34])).
et_specification('et_ocs_289_2025',158,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.18. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade - Representante, assinado por seus representantes legais;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0158','4.9.18','4.9.18. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade - Representante, assinado por seus representantes legais;').
clause_of('c289_2025_et_0158','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0158','et_ocs_289_2025',paragraphs([158])).
et_provenance_page('c289_2025_et_0158','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',159,'4.9.19. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
et_source_item('et_ocs_289_2025',159,'4.9.19').
et_source_location('et_ocs_289_2025',159,pages([34])).
et_specification('et_ocs_289_2025',159,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.19. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0159','4.9.19','4.9.19. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO;').
clause_of('c289_2025_et_0159','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0159','et_ocs_289_2025',paragraphs([159])).
et_provenance_page('c289_2025_et_0159','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',160,'4.9.20. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
et_source_item('et_ocs_289_2025',160,'4.9.20').
et_source_location('et_ocs_289_2025',160,pages([34])).
et_specification('et_ocs_289_2025',160,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.20. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0160','4.9.20','4.9.20. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
clause_of('c289_2025_et_0160','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0160','et_ocs_289_2025',paragraphs([160])).
et_provenance_page('c289_2025_et_0160','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',161,'4.9.21. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e das obrigações relacionadas a este fato;').
et_source_item('et_ocs_289_2025',161,'4.9.21').
et_source_location('et_ocs_289_2025',161,pages([34])).
et_specification('et_ocs_289_2025',161,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.21. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e das obrigações relacionadas a este fato;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0161','4.9.21','4.9.21. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e das obrigações relacionadas a este fato;').
clause_of('c289_2025_et_0161','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0161','et_ocs_289_2025',paragraphs([161])).
et_provenance_page('c289_2025_et_0161','et_ocs_289_2025',pages([34])).
et_source_paragraph('et_ocs_289_2025',162,'4.9.22. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES, cuja cópia será disponibilizada para a CONTRATADA após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
et_source_item('et_ocs_289_2025',162,'4.9.22').
et_source_location('et_ocs_289_2025',162,pages([35])).
et_specification('et_ocs_289_2025',162,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.22. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES, cuja cópia será disponibilizada para a CONTRATADA após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0162','4.9.22','4.9.22. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES, cuja cópia será disponibilizada para a CONTRATADA após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade;').
clause_of('c289_2025_et_0162','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0162','et_ocs_289_2025',paragraphs([162])).
et_provenance_page('c289_2025_et_0162','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',163,'4.9.23. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_source_item('et_ocs_289_2025',163,'4.9.23').
et_source_location('et_ocs_289_2025',163,pages([35])).
et_specification('et_ocs_289_2025',163,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.23. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0163','4.9.23','4.9.23. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c289_2025_et_0163','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0163','et_ocs_289_2025',paragraphs([163])).
et_provenance_page('c289_2025_et_0163','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',164,'4.9.24. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_289_2025',164,'4.9.24').
et_source_location('et_ocs_289_2025',164,pages([35])).
et_specification('et_ocs_289_2025',164,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.24. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0164','4.9.24','4.9.24. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c289_2025_et_0164','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0164','et_ocs_289_2025',paragraphs([164])).
et_provenance_page('c289_2025_et_0164','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',165,'4.9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_289_2025',165,'4.9.25').
et_source_location('et_ocs_289_2025',165,pages([35])).
et_specification('et_ocs_289_2025',165,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0165','4.9.25','4.9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c289_2025_et_0165','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0165','et_ocs_289_2025',paragraphs([165])).
et_provenance_page('c289_2025_et_0165','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',166,'4.9.26. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO;').
et_source_item('et_ocs_289_2025',166,'4.9.26').
et_source_location('et_ocs_289_2025',166,pages([35])).
et_specification('et_ocs_289_2025',166,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.26. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0166','4.9.26','4.9.26. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO;').
clause_of('c289_2025_et_0166','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0166','et_ocs_289_2025',paragraphs([166])).
et_provenance_page('c289_2025_et_0166','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',167,'4.9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_item('et_ocs_289_2025',167,'4.9.27').
et_source_location('et_ocs_289_2025',167,pages([35])).
et_specification('et_ocs_289_2025',167,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0167','4.9.27','4.9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c289_2025_et_0167','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0167','et_ocs_289_2025',paragraphs([167])).
et_provenance_page('c289_2025_et_0167','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',168,'4.9.28. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas;').
et_source_item('et_ocs_289_2025',168,'4.9.28').
et_source_location('et_ocs_289_2025',168,pages([35])).
et_specification('et_ocs_289_2025',168,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.28. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0168','4.9.28','4.9.28. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas;').
clause_of('c289_2025_et_0168','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0168','et_ocs_289_2025',paragraphs([168])).
et_provenance_page('c289_2025_et_0168','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',169,'4.9.29. Ser responsável por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_289_2025',169,'4.9.29').
et_source_location('et_ocs_289_2025',169,pages([35])).
et_specification('et_ocs_289_2025',169,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.29. Ser responsável por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0169','4.9.29','4.9.29. Ser responsável por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of('c289_2025_et_0169','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0169','et_ocs_289_2025',paragraphs([169])).
et_provenance_page('c289_2025_et_0169','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',170,'4.9.30. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_289_2025',170,'4.9.30').
et_source_location('et_ocs_289_2025',170,pages([35])).
et_specification('et_ocs_289_2025',170,'dedicated_bloomberg_access_and_network_management','documented_item','4.9.30. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0170','4.9.30','4.9.30. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c289_2025_et_0170','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0170','et_ocs_289_2025',paragraphs([170])).
et_provenance_page('c289_2025_et_0170','et_ocs_289_2025',pages([35])).
et_source_paragraph('et_ocs_289_2025',171,'5. VISTORIA FACULTATIVA').
et_source_item('et_ocs_289_2025',171,'5').
et_source_location('et_ocs_289_2025',171,pages([36])).
et_specification('et_ocs_289_2025',171,'dedicated_bloomberg_access_and_network_management','documented_item','5. VISTORIA FACULTATIVA').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0171','5','5. VISTORIA FACULTATIVA').
clause_of('c289_2025_et_0171','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0171','et_ocs_289_2025',paragraphs([171])).
et_provenance_page('c289_2025_et_0171','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',172,'5.1. É facultado às empresas vistoriar as instalações citadas no item 1.2, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
et_source_item('et_ocs_289_2025',172,'5.1').
et_source_location('et_ocs_289_2025',172,pages([36])).
et_specification('et_ocs_289_2025',172,'dedicated_bloomberg_access_and_network_management','documented_item','5.1. É facultado às empresas vistoriar as instalações citadas no item 1.2, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0172','5.1','5.1. É facultado às empresas vistoriar as instalações citadas no item 1.2, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
clause_of('c289_2025_et_0172','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0172','et_ocs_289_2025',paragraphs([172])).
et_provenance_page('c289_2025_et_0172','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',173,'5.2. Em nenhuma hipótese a empresa poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_source_item('et_ocs_289_2025',173,'5.2').
et_source_location('et_ocs_289_2025',173,pages([36])).
et_specification('et_ocs_289_2025',173,'dedicated_bloomberg_access_and_network_management','documented_item','5.2. Em nenhuma hipótese a empresa poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0173','5.2','5.2. Em nenhuma hipótese a empresa poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
clause_of('c289_2025_et_0173','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0173','et_ocs_289_2025',paragraphs([173])).
et_provenance_page('c289_2025_et_0173','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',174,'5.3. Será possível vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_289_2025',174,'5.3').
et_source_location('et_ocs_289_2025',174,pages([36])).
et_specification('et_ocs_289_2025',174,'dedicated_bloomberg_access_and_network_management','documented_item','5.3. Será possível vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0174','5.3','5.3. Será possível vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c289_2025_et_0174','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0174','et_ocs_289_2025',paragraphs([174])).
et_provenance_page('c289_2025_et_0174','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',175,'5.4. Durante a vistoria, a empresa será acompanhada por um empregado do BNDES, devendo marcar pelo e-mail licitacoes.infra@bndes.gov.br.').
et_source_item('et_ocs_289_2025',175,'5.4').
et_source_location('et_ocs_289_2025',175,pages([36])).
et_specification('et_ocs_289_2025',175,'dedicated_bloomberg_access_and_network_management','documented_item','5.4. Durante a vistoria, a empresa será acompanhada por um empregado do BNDES, devendo marcar pelo e-mail licitacoes.infra@bndes.gov.br.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0175','5.4','5.4. Durante a vistoria, a empresa será acompanhada por um empregado do BNDES, devendo marcar pelo e-mail licitacoes.infra@bndes.gov.br.').
clause_of('c289_2025_et_0175','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0175','et_ocs_289_2025',paragraphs([175])).
et_provenance_page('c289_2025_et_0175','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',176,'5.5. Todas as vistorias das instalações na Unidade Funcional, citada no item 3, deverão ser solicitadas quando da solicitação de cotação pelo BNDES.').
et_source_item('et_ocs_289_2025',176,'5.5').
et_source_location('et_ocs_289_2025',176,pages([36])).
et_specification('et_ocs_289_2025',176,'dedicated_bloomberg_access_and_network_management','documented_item','5.5. Todas as vistorias das instalações na Unidade Funcional, citada no item 3, deverão ser solicitadas quando da solicitação de cotação pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0176','5.5','5.5. Todas as vistorias das instalações na Unidade Funcional, citada no item 3, deverão ser solicitadas quando da solicitação de cotação pelo BNDES.').
clause_of('c289_2025_et_0176','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0176','et_ocs_289_2025',paragraphs([176])).
et_provenance_page('c289_2025_et_0176','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',177,'5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_source_item('et_ocs_289_2025',177,'5.6').
et_source_location('et_ocs_289_2025',177,pages([36])).
et_specification('et_ocs_289_2025',177,'dedicated_bloomberg_access_and_network_management','documented_item','5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0177','5.6','5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
clause_of('c289_2025_et_0177','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0177','et_ocs_289_2025',paragraphs([177])).
et_provenance_page('c289_2025_et_0177','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',178,'5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_source_item('et_ocs_289_2025',178,'5.7').
et_source_location('et_ocs_289_2025',178,pages([36])).
et_specification('et_ocs_289_2025',178,'dedicated_bloomberg_access_and_network_management','documented_item','5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0178','5.7','5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
clause_of('c289_2025_et_0178','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0178','et_ocs_289_2025',paragraphs([178])).
et_provenance_page('c289_2025_et_0178','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',179,'5.8. Durante a vistoria da Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_source_item('et_ocs_289_2025',179,'5.8').
et_source_location('et_ocs_289_2025',179,pages([36])).
et_specification('et_ocs_289_2025',179,'dedicated_bloomberg_access_and_network_management','documented_item','5.8. Durante a vistoria da Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0179','5.8','5.8. Durante a vistoria da Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
clause_of('c289_2025_et_0179','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0179','et_ocs_289_2025',paragraphs([179])).
et_provenance_page('c289_2025_et_0179','et_ocs_289_2025',pages([36])).
et_source_paragraph('et_ocs_289_2025',180,'5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_289_2025',180,'5.9').
et_source_location('et_ocs_289_2025',180,pages([37])).
et_specification('et_ocs_289_2025',180,'dedicated_bloomberg_access_and_network_management','documented_item','5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0180','5.9','5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c289_2025_et_0180','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0180','et_ocs_289_2025',paragraphs([180])).
et_provenance_page('c289_2025_et_0180','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',181,'6. DOCUMENTOS DA PROPOSTA').
et_source_item('et_ocs_289_2025',181,'6').
et_source_location('et_ocs_289_2025',181,pages([37])).
et_specification('et_ocs_289_2025',181,'dedicated_bloomberg_access_and_network_management','documented_item','6. DOCUMENTOS DA PROPOSTA').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0181','6','6. DOCUMENTOS DA PROPOSTA').
clause_of('c289_2025_et_0181','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0181','et_ocs_289_2025',paragraphs([181])).
et_provenance_page('c289_2025_et_0181','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',182,'6.1. Deverá ser apresentada a seguinte documentação para aceitação da proposta: a) Proposta de preços, com preenchimento do modelo de Planilha de Preços disponibilizado pelo BNDES; b) Para a comprovação dos requisitos técnicos será exigido: i. Descrição das características dos equipamentos e circuitos de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; ii. Declaração da própria empresa de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
et_source_item('et_ocs_289_2025',182,'6.1').
et_source_location('et_ocs_289_2025',182,pages([37])).
et_specification('et_ocs_289_2025',182,'dedicated_bloomberg_access_and_network_management','documented_item','6.1. Deverá ser apresentada a seguinte documentação para aceitação da proposta: a) Proposta de preços, com preenchimento do modelo de Planilha de Preços disponibilizado pelo BNDES; b) Para a comprovação dos requisitos técnicos será exigido: i. Descrição das características dos equipamentos e circuitos de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; ii. Declaração da própria empresa de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0182','6.1','6.1. Deverá ser apresentada a seguinte documentação para aceitação da proposta: a) Proposta de preços, com preenchimento do modelo de Planilha de Preços disponibilizado pelo BNDES; b) Para a comprovação dos requisitos técnicos será exigido: i. Descrição das características dos equipamentos e circuitos de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; ii. Declaração da própria empresa de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
clause_of('c289_2025_et_0182','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0182','et_ocs_289_2025',paragraphs([182])).
et_provenance_page('c289_2025_et_0182','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',183,'6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_289_2025',183,'6.2').
et_source_location('et_ocs_289_2025',183,pages([37])).
et_specification('et_ocs_289_2025',183,'dedicated_bloomberg_access_and_network_management','documented_item','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0183','6.2','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c289_2025_et_0183','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0183','et_ocs_289_2025',paragraphs([183])).
et_provenance_page('c289_2025_et_0183','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',184,'6.2.1. Descrição do OBJETO;').
et_source_item('et_ocs_289_2025',184,'6.2.1').
et_source_location('et_ocs_289_2025',184,pages([37])).
et_specification('et_ocs_289_2025',184,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.1. Descrição do OBJETO;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0184','6.2.1','6.2.1. Descrição do OBJETO;').
clause_of('c289_2025_et_0184','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0184','et_ocs_289_2025',paragraphs([184])).
et_provenance_page('c289_2025_et_0184','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',185,'6.2.2. Identificação: nome, endereço completo, CEP e CNPJ;').
et_source_item('et_ocs_289_2025',185,'6.2.2').
et_source_location('et_ocs_289_2025',185,pages([37])).
et_specification('et_ocs_289_2025',185,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.2. Identificação: nome, endereço completo, CEP e CNPJ;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0185','6.2.2','6.2.2. Identificação: nome, endereço completo, CEP e CNPJ;').
clause_of('c289_2025_et_0185','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0185','et_ocs_289_2025',paragraphs([185])).
et_provenance_page('c289_2025_et_0185','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',186,'6.2.3. Identificação do responsável, com seu CPF;').
et_source_item('et_ocs_289_2025',186,'6.2.3').
et_source_location('et_ocs_289_2025',186,pages([37])).
et_specification('et_ocs_289_2025',186,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.3. Identificação do responsável, com seu CPF;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0186','6.2.3','6.2.3. Identificação do responsável, com seu CPF;').
clause_of('c289_2025_et_0186','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0186','et_ocs_289_2025',paragraphs([186])).
et_provenance_page('c289_2025_et_0186','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',187,'6.2.4. Data e assinatura do responsável;').
et_source_item('et_ocs_289_2025',187,'6.2.4').
et_source_location('et_ocs_289_2025',187,pages([37])).
et_specification('et_ocs_289_2025',187,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.4. Data e assinatura do responsável;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0187','6.2.4','6.2.4. Data e assinatura do responsável;').
clause_of('c289_2025_et_0187','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0187','et_ocs_289_2025',paragraphs([187])).
et_provenance_page('c289_2025_et_0187','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',188,'6.2.5. Prazo de validade da proposta;').
et_source_item('et_ocs_289_2025',188,'6.2.5').
et_source_location('et_ocs_289_2025',188,pages([37])).
et_specification('et_ocs_289_2025',188,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.5. Prazo de validade da proposta;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0188','6.2.5','6.2.5. Prazo de validade da proposta;').
clause_of('c289_2025_et_0188','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0188','et_ocs_289_2025',paragraphs([188])).
et_provenance_page('c289_2025_et_0188','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',189,'6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
et_source_item('et_ocs_289_2025',189,'6.2.6').
et_source_location('et_ocs_289_2025',189,pages([37])).
et_specification('et_ocs_289_2025',189,'dedicated_bloomberg_access_and_network_management','documented_item','6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0189','6.2.6','6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
clause_of('c289_2025_et_0189','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0189','et_ocs_289_2025',paragraphs([189])).
et_provenance_page('c289_2025_et_0189','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',190,'6.3. Deverá ser apresentada uma Proposta de Preços.').
et_source_item('et_ocs_289_2025',190,'6.3').
et_source_location('et_ocs_289_2025',190,pages([37])).
et_specification('et_ocs_289_2025',190,'dedicated_bloomberg_access_and_network_management','documented_item','6.3. Deverá ser apresentada uma Proposta de Preços.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0190','6.3','6.3. Deverá ser apresentada uma Proposta de Preços.').
clause_of('c289_2025_et_0190','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0190','et_ocs_289_2025',paragraphs([190])).
et_provenance_page('c289_2025_et_0190','et_ocs_289_2025',pages([37])).
et_source_paragraph('et_ocs_289_2025',191,'6.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_289_2025',191,'6.4').
et_source_location('et_ocs_289_2025',191,pages([37,38])).
et_specification('et_ocs_289_2025',191,'dedicated_bloomberg_access_and_network_management','documented_item','6.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0191','6.4','6.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c289_2025_et_0191','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0191','et_ocs_289_2025',paragraphs([191])).
et_provenance_page('c289_2025_et_0191','et_ocs_289_2025',pages([37,38])).
et_source_paragraph('et_ocs_289_2025',192,'6.5. A Proposta de Preços deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_289_2025',192,'6.5').
et_source_location('et_ocs_289_2025',192,pages([38])).
et_specification('et_ocs_289_2025',192,'dedicated_bloomberg_access_and_network_management','documented_item','6.5. A Proposta de Preços deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0192','6.5','6.5. A Proposta de Preços deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c289_2025_et_0192','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0192','et_ocs_289_2025',paragraphs([192])).
et_provenance_page('c289_2025_et_0192','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',193,'6.6. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de envio da proposta.').
et_source_item('et_ocs_289_2025',193,'6.6').
et_source_location('et_ocs_289_2025',193,pages([38])).
et_specification('et_ocs_289_2025',193,'dedicated_bloomberg_access_and_network_management','documented_item','6.6. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de envio da proposta.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0193','6.6','6.6. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de envio da proposta.').
clause_of('c289_2025_et_0193','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0193','et_ocs_289_2025',paragraphs([193])).
et_provenance_page('c289_2025_et_0193','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',194,'6.7. O valor global da proposta comercial corresponderá ao somatório dos preços dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_289_2025',194,'6.7').
et_source_location('et_ocs_289_2025',194,pages([38])).
et_specification('et_ocs_289_2025',194,'dedicated_bloomberg_access_and_network_management','documented_item','6.7. O valor global da proposta comercial corresponderá ao somatório dos preços dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0194','6.7','6.7. O valor global da proposta comercial corresponderá ao somatório dos preços dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c289_2025_et_0194','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0194','et_ocs_289_2025',paragraphs([194])).
et_provenance_page('c289_2025_et_0194','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',195,'6.8. Deverá ser apresentada Planilha de Formação de Preços, observando o modelo disponibilizado pelo BNDES, contendo valores unitários mensais e totais.').
et_source_item('et_ocs_289_2025',195,'6.8').
et_source_location('et_ocs_289_2025',195,pages([38])).
et_specification('et_ocs_289_2025',195,'dedicated_bloomberg_access_and_network_management','documented_item','6.8. Deverá ser apresentada Planilha de Formação de Preços, observando o modelo disponibilizado pelo BNDES, contendo valores unitários mensais e totais.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0195','6.8','6.8. Deverá ser apresentada Planilha de Formação de Preços, observando o modelo disponibilizado pelo BNDES, contendo valores unitários mensais e totais.').
clause_of('c289_2025_et_0195','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0195','et_ocs_289_2025',paragraphs([195])).
et_provenance_page('c289_2025_et_0195','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',196,'6.8.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados.').
et_source_item('et_ocs_289_2025',196,'6.8.1').
et_source_location('et_ocs_289_2025',196,pages([38])).
et_specification('et_ocs_289_2025',196,'dedicated_bloomberg_access_and_network_management','documented_item','6.8.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0196','6.8.1','6.8.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados.').
clause_of('c289_2025_et_0196','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0196','et_ocs_289_2025',paragraphs([196])).
et_provenance_page('c289_2025_et_0196','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',197,'6.8.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_289_2025',197,'6.8.2').
et_source_location('et_ocs_289_2025',197,pages([38])).
et_specification('et_ocs_289_2025',197,'dedicated_bloomberg_access_and_network_management','documented_item','6.8.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0197','6.8.2','6.8.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c289_2025_et_0197','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0197','et_ocs_289_2025',paragraphs([197])).
et_provenance_page('c289_2025_et_0197','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',198,'6.9. Não é permitido alterar a estrutura da Planilha de Formação de Preços sem anuência do BNDES.').
et_source_item('et_ocs_289_2025',198,'6.9').
et_source_location('et_ocs_289_2025',198,pages([38])).
et_specification('et_ocs_289_2025',198,'dedicated_bloomberg_access_and_network_management','documented_item','6.9. Não é permitido alterar a estrutura da Planilha de Formação de Preços sem anuência do BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0198','6.9','6.9. Não é permitido alterar a estrutura da Planilha de Formação de Preços sem anuência do BNDES.').
clause_of('c289_2025_et_0198','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0198','et_ocs_289_2025',paragraphs([198])).
et_provenance_page('c289_2025_et_0198','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',199,'6.10. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas constantes de sua Proposta e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_289_2025',199,'6.10').
et_source_location('et_ocs_289_2025',199,pages([38])).
et_specification('et_ocs_289_2025',199,'dedicated_bloomberg_access_and_network_management','documented_item','6.10. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas constantes de sua Proposta e de eventuais documentos a ela anexados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0199','6.10','6.10. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas constantes de sua Proposta e de eventuais documentos a ela anexados.').
clause_of('c289_2025_et_0199','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0199','et_ocs_289_2025',paragraphs([199])).
et_provenance_page('c289_2025_et_0199','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',200,'6.11. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_289_2025',200,'6.11').
et_source_location('et_ocs_289_2025',200,pages([38])).
et_specification('et_ocs_289_2025',200,'dedicated_bloomberg_access_and_network_management','documented_item','6.11. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0200','6.11','6.11. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
clause_of('c289_2025_et_0200','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0200','et_ocs_289_2025',paragraphs([200])).
et_provenance_page('c289_2025_et_0200','et_ocs_289_2025',pages([38])).
et_source_paragraph('et_ocs_289_2025',201,'7. PAGAMENTOS').
et_source_item('et_ocs_289_2025',201,'7').
et_source_location('et_ocs_289_2025',201,pages([39])).
et_specification('et_ocs_289_2025',201,'dedicated_bloomberg_access_and_network_management','documented_item','7. PAGAMENTOS').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0201','7','7. PAGAMENTOS').
clause_of('c289_2025_et_0201','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0201','et_ocs_289_2025',paragraphs([201])).
et_provenance_page('c289_2025_et_0201','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',202,'7.1. O início da prestação dos serviços ocorrerá após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação. Nenhum pagamento deverá ser efetuado antes da emissão do Termo.').
et_source_item('et_ocs_289_2025',202,'7.1').
et_source_location('et_ocs_289_2025',202,pages([39])).
et_specification('et_ocs_289_2025',202,'dedicated_bloomberg_access_and_network_management','documented_item','7.1. O início da prestação dos serviços ocorrerá após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação. Nenhum pagamento deverá ser efetuado antes da emissão do Termo.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0202','7.1','7.1. O início da prestação dos serviços ocorrerá após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação. Nenhum pagamento deverá ser efetuado antes da emissão do Termo.').
clause_of('c289_2025_et_0202','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0202','et_ocs_289_2025',paragraphs([202])).
et_provenance_page('c289_2025_et_0202','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',203,'7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no CONTRATO, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
et_source_item('et_ocs_289_2025',203,'7.1.1').
et_source_location('et_ocs_289_2025',203,pages([39])).
et_specification('et_ocs_289_2025',203,'dedicated_bloomberg_access_and_network_management','documented_item','7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no CONTRATO, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0203','7.1.1','7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no CONTRATO, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
clause_of('c289_2025_et_0203','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0203','et_ocs_289_2025',paragraphs([203])).
et_provenance_page('c289_2025_et_0203','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',204,'7.2. O pagamento para o serviço mensal de acesso, suporte e gerenciamento será conforme os preços individualizados apresentados na proposta comercial da CONTRATADA subtraído de eventuais ajustes (descontos) em função do não cumprimento dos Níveis Mínimos de Serviço (NMS) estabelecidos no item Erro! Fonte de referência não encontrada. destas especificações, sendo:').
et_source_item('et_ocs_289_2025',204,'7.2').
et_source_location('et_ocs_289_2025',204,pages([39])).
et_specification('et_ocs_289_2025',204,'dedicated_bloomberg_access_and_network_management','documented_item','7.2. O pagamento para o serviço mensal de acesso, suporte e gerenciamento será conforme os preços individualizados apresentados na proposta comercial da CONTRATADA subtraído de eventuais ajustes (descontos) em função do não cumprimento dos Níveis Mínimos de Serviço (NMS) estabelecidos no item Erro! Fonte de referência não encontrada. destas especificações, sendo:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0204','7.2','7.2. O pagamento para o serviço mensal de acesso, suporte e gerenciamento será conforme os preços individualizados apresentados na proposta comercial da CONTRATADA subtraído de eventuais ajustes (descontos) em função do não cumprimento dos Níveis Mínimos de Serviço (NMS) estabelecidos no item Erro! Fonte de referência não encontrada. destas especificações, sendo:').
clause_of('c289_2025_et_0204','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0204','et_ocs_289_2025',paragraphs([204])).
et_provenance_page('c289_2025_et_0204','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',205,'7.2.1. O pagamento pelo acesso, suporte e gerenciamento será efetuado em parcelas mensais, no mês subsequente à prestação do serviço;').
et_source_item('et_ocs_289_2025',205,'7.2.1').
et_source_location('et_ocs_289_2025',205,pages([39])).
et_specification('et_ocs_289_2025',205,'dedicated_bloomberg_access_and_network_management','documented_item','7.2.1. O pagamento pelo acesso, suporte e gerenciamento será efetuado em parcelas mensais, no mês subsequente à prestação do serviço;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0205','7.2.1','7.2.1. O pagamento pelo acesso, suporte e gerenciamento será efetuado em parcelas mensais, no mês subsequente à prestação do serviço;').
clause_of('c289_2025_et_0205','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0205','et_ocs_289_2025',paragraphs([205])).
et_provenance_page('c289_2025_et_0205','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',206,'7.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor do primeiro mês cobrado proporcionalmente ao tempo utilizado para o serviço.').
et_source_item('et_ocs_289_2025',206,'7.3').
et_source_location('et_ocs_289_2025',206,pages([39])).
et_specification('et_ocs_289_2025',206,'dedicated_bloomberg_access_and_network_management','documented_item','7.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor do primeiro mês cobrado proporcionalmente ao tempo utilizado para o serviço.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0206','7.3','7.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor do primeiro mês cobrado proporcionalmente ao tempo utilizado para o serviço.').
clause_of('c289_2025_et_0206','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0206','et_ocs_289_2025',paragraphs([206])).
et_provenance_page('c289_2025_et_0206','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',207,'7.4. Qualquer pagamento somente poderá ser realizado mediante atendimento expresso das condições de prestação dos serviços, estipuladas no contrato e em seus anexos.').
et_source_item('et_ocs_289_2025',207,'7.4').
et_source_location('et_ocs_289_2025',207,pages([39])).
et_specification('et_ocs_289_2025',207,'dedicated_bloomberg_access_and_network_management','documented_item','7.4. Qualquer pagamento somente poderá ser realizado mediante atendimento expresso das condições de prestação dos serviços, estipuladas no contrato e em seus anexos.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0207','7.4','7.4. Qualquer pagamento somente poderá ser realizado mediante atendimento expresso das condições de prestação dos serviços, estipuladas no contrato e em seus anexos.').
clause_of('c289_2025_et_0207','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0207','et_ocs_289_2025',paragraphs([207])).
et_provenance_page('c289_2025_et_0207','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',208,'7.5. Para toda efetivação de pagamento, a CONTRATADA deverá apresentar a via original do documento fiscal, seguindo o procedimento do BNDES para apresentação e cadastramento em sistema. O documento fiscal deverá ser apresentado com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento e conter sempre o número do contrato.').
et_source_item('et_ocs_289_2025',208,'7.5').
et_source_location('et_ocs_289_2025',208,pages([39])).
et_specification('et_ocs_289_2025',208,'dedicated_bloomberg_access_and_network_management','documented_item','7.5. Para toda efetivação de pagamento, a CONTRATADA deverá apresentar a via original do documento fiscal, seguindo o procedimento do BNDES para apresentação e cadastramento em sistema. O documento fiscal deverá ser apresentado com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento e conter sempre o número do contrato.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0208','7.5','7.5. Para toda efetivação de pagamento, a CONTRATADA deverá apresentar a via original do documento fiscal, seguindo o procedimento do BNDES para apresentação e cadastramento em sistema. O documento fiscal deverá ser apresentado com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento e conter sempre o número do contrato.').
clause_of('c289_2025_et_0208','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0208','et_ocs_289_2025',paragraphs([208])).
et_provenance_page('c289_2025_et_0208','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',209,'7.6. As faturas serão analisadas pelo Gestor do Contrato e por membros da Equipe Técnica de Acompanhamento dos Serviços, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES dentro do mês de competência do faturamento.').
et_source_item('et_ocs_289_2025',209,'7.6').
et_source_location('et_ocs_289_2025',209,pages([39])).
et_specification('et_ocs_289_2025',209,'dedicated_bloomberg_access_and_network_management','documented_item','7.6. As faturas serão analisadas pelo Gestor do Contrato e por membros da Equipe Técnica de Acompanhamento dos Serviços, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES dentro do mês de competência do faturamento.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0209','7.6','7.6. As faturas serão analisadas pelo Gestor do Contrato e por membros da Equipe Técnica de Acompanhamento dos Serviços, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES dentro do mês de competência do faturamento.').
clause_of('c289_2025_et_0209','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0209','et_ocs_289_2025',paragraphs([209])).
et_provenance_page('c289_2025_et_0209','et_ocs_289_2025',pages([39])).
et_source_paragraph('et_ocs_289_2025',210,'7.7. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança, dentro do mês de competência do faturamento, com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_289_2025',210,'7.7').
et_source_location('et_ocs_289_2025',210,pages([39,40])).
et_specification('et_ocs_289_2025',210,'dedicated_bloomberg_access_and_network_management','documented_item','7.7. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança, dentro do mês de competência do faturamento, com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0210','7.7','7.7. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança, dentro do mês de competência do faturamento, com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c289_2025_et_0210','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0210','et_ocs_289_2025',paragraphs([210])).
et_provenance_page('c289_2025_et_0210','et_ocs_289_2025',pages([39,40])).
et_source_paragraph('et_ocs_289_2025',211,'7.8. Havendo erro na fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à CONTRATADA e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
et_source_item('et_ocs_289_2025',211,'7.8').
et_source_location('et_ocs_289_2025',211,pages([40])).
et_specification('et_ocs_289_2025',211,'dedicated_bloomberg_access_and_network_management','documented_item','7.8. Havendo erro na fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à CONTRATADA e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0211','7.8','7.8. Havendo erro na fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à CONTRATADA e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES.').
clause_of('c289_2025_et_0211','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0211','et_ocs_289_2025',paragraphs([211])).
et_provenance_page('c289_2025_et_0211','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',212,'8. PENALIDADES').
et_source_item('et_ocs_289_2025',212,'8').
et_source_location('et_ocs_289_2025',212,pages([40])).
et_specification('et_ocs_289_2025',212,'dedicated_bloomberg_access_and_network_management','documented_item','8. PENALIDADES').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0212','8','8. PENALIDADES').
clause_of('c289_2025_et_0212','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0212','et_ocs_289_2025',paragraphs([212])).
et_provenance_page('c289_2025_et_0212','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',213,'8.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis contados da notificação do BNDES:').
et_source_item('et_ocs_289_2025',213,'8.1').
et_source_location('et_ocs_289_2025',213,pages([40])).
et_specification('et_ocs_289_2025',213,'dedicated_bloomberg_access_and_network_management','documented_item','8.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis contados da notificação do BNDES:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0213','8.1','8.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis contados da notificação do BNDES:').
clause_of('c289_2025_et_0213','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0213','et_ocs_289_2025',paragraphs([213])).
et_provenance_page('c289_2025_et_0213','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',214,'8.1.1. Advertência;').
et_source_item('et_ocs_289_2025',214,'8.1.1').
et_source_location('et_ocs_289_2025',214,pages([40])).
et_specification('et_ocs_289_2025',214,'dedicated_bloomberg_access_and_network_management','documented_item','8.1.1. Advertência;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0214','8.1.1','8.1.1. Advertência;').
clause_of('c289_2025_et_0214','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0214','et_ocs_289_2025',paragraphs([214])).
et_provenance_page('c289_2025_et_0214','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',215,'8.1.2. Multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item Erro! Fonte de referência não encontrada.;').
et_source_item('et_ocs_289_2025',215,'8.1.2').
et_source_location('et_ocs_289_2025',215,pages([40])).
et_specification('et_ocs_289_2025',215,'dedicated_bloomberg_access_and_network_management','documented_item','8.1.2. Multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item Erro! Fonte de referência não encontrada.;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0215','8.1.2','8.1.2. Multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item Erro! Fonte de referência não encontrada.;').
clause_of('c289_2025_et_0215','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0215','et_ocs_289_2025',paragraphs([215])).
et_provenance_page('c289_2025_et_0215','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',216,'8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais, que não estejam previstas no item 8.1.2, inclusive para o descumprimento dos itens Erro! Fonte de referência não encontrada., Erro! Fonte de referência não encontrada. e Erro! Fonte de referência não encontrada.; e').
et_source_item('et_ocs_289_2025',216,'8.1.3').
et_source_location('et_ocs_289_2025',216,pages([40])).
et_specification('et_ocs_289_2025',216,'dedicated_bloomberg_access_and_network_management','documented_item','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais, que não estejam previstas no item 8.1.2, inclusive para o descumprimento dos itens Erro! Fonte de referência não encontrada., Erro! Fonte de referência não encontrada. e Erro! Fonte de referência não encontrada.; e').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0216','8.1.3','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais, que não estejam previstas no item 8.1.2, inclusive para o descumprimento dos itens Erro! Fonte de referência não encontrada., Erro! Fonte de referência não encontrada. e Erro! Fonte de referência não encontrada.; e').
clause_of('c289_2025_et_0216','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0216','et_ocs_289_2025',paragraphs([216])).
et_provenance_page('c289_2025_et_0216','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',217,'8.1.4. Suspensão do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
et_source_item('et_ocs_289_2025',217,'8.1.4').
et_source_location('et_ocs_289_2025',217,pages([40])).
et_specification('et_ocs_289_2025',217,'dedicated_bloomberg_access_and_network_management','documented_item','8.1.4. Suspensão do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0217','8.1.4','8.1.4. Suspensão do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos.').
clause_of('c289_2025_et_0217','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0217','et_ocs_289_2025',paragraphs([217])).
et_provenance_page('c289_2025_et_0217','et_ocs_289_2025',pages([40])).
et_source_paragraph('et_ocs_289_2025',218,'8.2. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_item('et_ocs_289_2025',218,'8.2').
et_source_location('et_ocs_289_2025',218,pages([41])).
et_specification('et_ocs_289_2025',218,'dedicated_bloomberg_access_and_network_management','documented_item','8.2. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0218','8.2','8.2. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c289_2025_et_0218','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0218','et_ocs_289_2025',paragraphs([218])).
et_provenance_page('c289_2025_et_0218','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',219,'8.3. O total das multas aplicadas não poderá exceder a 10% (dez por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_289_2025',219,'8.3').
et_source_location('et_ocs_289_2025',219,pages([41])).
et_specification('et_ocs_289_2025',219,'dedicated_bloomberg_access_and_network_management','documented_item','8.3. O total das multas aplicadas não poderá exceder a 10% (dez por cento) do valor global do CONTRATO.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0219','8.3','8.3. O total das multas aplicadas não poderá exceder a 10% (dez por cento) do valor global do CONTRATO.').
clause_of('c289_2025_et_0219','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0219','et_ocs_289_2025',paragraphs([219])).
et_provenance_page('c289_2025_et_0219','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',220,'9. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_289_2025',220,'9').
et_source_location('et_ocs_289_2025',220,pages([41])).
et_specification('et_ocs_289_2025',220,'dedicated_bloomberg_access_and_network_management','documented_item','9. VIGÊNCIA CONTRATUAL').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0220','9','9. VIGÊNCIA CONTRATUAL').
clause_of('c289_2025_et_0220','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0220','et_ocs_289_2025',paragraphs([220])).
et_provenance_page('c289_2025_et_0220','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',221,'9.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será:').
et_source_item('et_ocs_289_2025',221,'9.1').
et_source_location('et_ocs_289_2025',221,pages([41])).
et_specification('et_ocs_289_2025',221,'dedicated_bloomberg_access_and_network_management','documented_item','9.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0221','9.1','9.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será:').
clause_of('c289_2025_et_0221','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0221','et_ocs_289_2025',paragraphs([221])).
et_provenance_page('c289_2025_et_0221','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',222,'9.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 9.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
et_source_item('et_ocs_289_2025',222,'9.1.1').
et_source_location('et_ocs_289_2025',222,pages([41])).
et_specification('et_ocs_289_2025',222,'dedicated_bloomberg_access_and_network_management','documented_item','9.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 9.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0222','9.1.1','9.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 9.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses.').
clause_of('c289_2025_et_0222','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0222','et_ocs_289_2025',paragraphs([222])).
et_provenance_page('c289_2025_et_0222','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',223,'10. REAJUSTE').
et_source_item('et_ocs_289_2025',223,'10').
et_source_location('et_ocs_289_2025',223,pages([41])).
et_specification('et_ocs_289_2025',223,'dedicated_bloomberg_access_and_network_management','documented_item','10. REAJUSTE').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0223','10','10. REAJUSTE').
clause_of('c289_2025_et_0223','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0223','et_ocs_289_2025',paragraphs([223])).
et_provenance_page('c289_2025_et_0223','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',224,'10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de contrato aprovada pelo BNDES.').
et_source_item('et_ocs_289_2025',224,'10.1').
et_source_location('et_ocs_289_2025',224,pages([41])).
et_specification('et_ocs_289_2025',224,'dedicated_bloomberg_access_and_network_management','documented_item','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de contrato aprovada pelo BNDES.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0224','10.1','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de contrato aprovada pelo BNDES.').
clause_of('c289_2025_et_0224','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0224','et_ocs_289_2025',paragraphs([224])).
et_provenance_page('c289_2025_et_0224','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',225,'10.2. O contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_289_2025',225,'10.2').
et_source_location('et_ocs_289_2025',225,pages([41])).
et_specification('et_ocs_289_2025',225,'dedicated_bloomberg_access_and_network_management','documented_item','10.2. O contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0225','10.2','10.2. O contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c289_2025_et_0225','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0225','et_ocs_289_2025',paragraphs([225])).
et_provenance_page('c289_2025_et_0225','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',226,'10.3. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_source_item('et_ocs_289_2025',226,'10.3').
et_source_location('et_ocs_289_2025',226,pages([41])).
et_specification('et_ocs_289_2025',226,'dedicated_bloomberg_access_and_network_management','documented_item','10.3. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0226','10.3','10.3. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
clause_of('c289_2025_et_0226','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0226','et_ocs_289_2025',paragraphs([226])).
et_provenance_page('c289_2025_et_0226','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',227,'11. HIPÓTESES DE EXTINÇÃO CONTRATUAL').
et_source_item('et_ocs_289_2025',227,'11').
et_source_location('et_ocs_289_2025',227,pages([41])).
et_specification('et_ocs_289_2025',227,'dedicated_bloomberg_access_and_network_management','documented_item','11. HIPÓTESES DE EXTINÇÃO CONTRATUAL').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0227','11','11. HIPÓTESES DE EXTINÇÃO CONTRATUAL').
clause_of('c289_2025_et_0227','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0227','et_ocs_289_2025',paragraphs([227])).
et_provenance_page('c289_2025_et_0227','et_ocs_289_2025',pages([41])).
et_source_paragraph('et_ocs_289_2025',228,'11.1. O CONTRATO a ser celebrado poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de CONTRATO ou Créditos, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XII. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
et_source_item('et_ocs_289_2025',228,'11.1').
et_source_location('et_ocs_289_2025',228,pages([41,42])).
et_specification('et_ocs_289_2025',228,'dedicated_bloomberg_access_and_network_management','documented_item','11.1. O CONTRATO a ser celebrado poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de CONTRATO ou Créditos, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XII. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0228','11.1','11.1. O CONTRATO a ser celebrado poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de CONTRATO ou Créditos, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XII. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
clause_of('c289_2025_et_0228','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0228','et_ocs_289_2025',paragraphs([228])).
et_provenance_page('c289_2025_et_0228','et_ocs_289_2025',pages([41,42])).
et_source_paragraph('et_ocs_289_2025',229,'11.2. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CONTRATO, a mora superior a 90 (noventa) dias.').
et_source_item('et_ocs_289_2025',229,'11.2').
et_source_location('et_ocs_289_2025',229,pages([43])).
et_specification('et_ocs_289_2025',229,'dedicated_bloomberg_access_and_network_management','documented_item','11.2. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CONTRATO, a mora superior a 90 (noventa) dias.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0229','11.2','11.2. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CONTRATO, a mora superior a 90 (noventa) dias.').
clause_of('c289_2025_et_0229','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0229','et_ocs_289_2025',paragraphs([229])).
et_provenance_page('c289_2025_et_0229','et_ocs_289_2025',pages([43])).
et_source_paragraph('et_ocs_289_2025',230,'11.3. Os casos de extinção contratual convencionadas no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
et_source_item('et_ocs_289_2025',230,'11.3').
et_source_location('et_ocs_289_2025',230,pages([43])).
et_specification('et_ocs_289_2025',230,'dedicated_bloomberg_access_and_network_management','documented_item','11.3. Os casos de extinção contratual convencionadas no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0230','11.3','11.3. Os casos de extinção contratual convencionadas no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c289_2025_et_0230','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0230','et_ocs_289_2025',paragraphs([230])).
et_provenance_page('c289_2025_et_0230','et_ocs_289_2025',pages([43])).
et_source_paragraph('et_ocs_289_2025',231,'12. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
et_source_item('et_ocs_289_2025',231,'12').
et_source_location('et_ocs_289_2025',231,pages([43])).
et_specification('et_ocs_289_2025',231,'dedicated_bloomberg_access_and_network_management','documented_item','12. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0231','12','12. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
clause_of('c289_2025_et_0231','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0231','et_ocs_289_2025',paragraphs([231])).
et_provenance_page('c289_2025_et_0231','et_ocs_289_2025',pages([43])).
et_source_paragraph('et_ocs_289_2025',232,'12.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
et_source_item('et_ocs_289_2025',232,'12.1').
et_source_location('et_ocs_289_2025',232,pages([43])).
et_specification('et_ocs_289_2025',232,'dedicated_bloomberg_access_and_network_management','documented_item','12.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0232','12.1','12.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
clause_of('c289_2025_et_0232','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0232','et_ocs_289_2025',paragraphs([232])).
et_provenance_page('c289_2025_et_0232','et_ocs_289_2025',pages([43])).
et_source_paragraph('et_ocs_289_2025',233,'12.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
et_source_item('et_ocs_289_2025',233,'12.1.1').
et_source_location('et_ocs_289_2025',233,pages([44])).
et_specification('et_ocs_289_2025',233,'dedicated_bloomberg_access_and_network_management','documented_item','12.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0233','12.1.1','12.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
clause_of('c289_2025_et_0233','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0233','et_ocs_289_2025',paragraphs([233])).
et_provenance_page('c289_2025_et_0233','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',234,'12.1.2. É vedada a subcontratação dos demais serviços.').
et_source_item('et_ocs_289_2025',234,'12.1.2').
et_source_location('et_ocs_289_2025',234,pages([44])).
et_specification('et_ocs_289_2025',234,'dedicated_bloomberg_access_and_network_management','documented_item','12.1.2. É vedada a subcontratação dos demais serviços.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0234','12.1.2','12.1.2. É vedada a subcontratação dos demais serviços.').
clause_of('c289_2025_et_0234','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0234','et_ocs_289_2025',paragraphs([234])).
et_provenance_page('c289_2025_et_0234','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',235,'12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas.').
et_source_item('et_ocs_289_2025',235,'12.1.3').
et_source_location('et_ocs_289_2025',235,pages([44])).
et_specification('et_ocs_289_2025',235,'dedicated_bloomberg_access_and_network_management','documented_item','12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0235','12.1.3','12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas.').
clause_of('c289_2025_et_0235','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0235','et_ocs_289_2025',paragraphs([235])).
et_provenance_page('c289_2025_et_0235','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',236,'12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
et_source_item('et_ocs_289_2025',236,'12.2').
et_source_location('et_ocs_289_2025',236,pages([44])).
et_specification('et_ocs_289_2025',236,'dedicated_bloomberg_access_and_network_management','documented_item','12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0236','12.2','12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
clause_of('c289_2025_et_0236','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0236','et_ocs_289_2025',paragraphs([236])).
et_provenance_page('c289_2025_et_0236','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',237,'12.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, a CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO. No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
et_source_item('et_ocs_289_2025',237,'12.3').
et_source_location('et_ocs_289_2025',237,pages([44])).
et_specification('et_ocs_289_2025',237,'dedicated_bloomberg_access_and_network_management','documented_item','12.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, a CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO. No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0237','12.3','12.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, a CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO. No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
clause_of('c289_2025_et_0237','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0237','et_ocs_289_2025',paragraphs([237])).
et_provenance_page('c289_2025_et_0237','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',238,'12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
et_source_item('et_ocs_289_2025',238,'12.4').
et_source_location('et_ocs_289_2025',238,pages([44])).
et_specification('et_ocs_289_2025',238,'dedicated_bloomberg_access_and_network_management','documented_item','12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0238','12.4','12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
clause_of('c289_2025_et_0238','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0238','et_ocs_289_2025',paragraphs([238])).
et_provenance_page('c289_2025_et_0238','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',239,'12.5. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
et_source_item('et_ocs_289_2025',239,'12.5').
et_source_location('et_ocs_289_2025',239,pages([44])).
et_specification('et_ocs_289_2025',239,'dedicated_bloomberg_access_and_network_management','documented_item','12.5. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0239','12.5','12.5. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
clause_of('c289_2025_et_0239','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0239','et_ocs_289_2025',paragraphs([239])).
et_provenance_page('c289_2025_et_0239','et_ocs_289_2025',pages([44])).
et_source_paragraph('et_ocs_289_2025',240,'12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
et_source_item('et_ocs_289_2025',240,'12.6').
et_source_location('et_ocs_289_2025',240,pages([44])).
et_specification('et_ocs_289_2025',240,'dedicated_bloomberg_access_and_network_management','documented_item','12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
contract_clause('contrato_ocs_289_2025','c289_2025_et_0240','12.6','12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
clause_of('c289_2025_et_0240','contrato_ocs_289_2025').
et_provenance('c289_2025_et_0240','et_ocs_289_2025',paragraphs([240])).
et_provenance_page('c289_2025_et_0240','et_ocs_289_2025',pages([44])).
et_document_link('et_ocs_289_2025','contrato_ocs_289_2025','c289_2025_main_0004').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0001','1. OBJETO','1. OBJETO: Prestação de serviços para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nas condições discriminadas nas Especificações Técnicas e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c289_2025_norm_0001','contrato_ocs_289_2025').
contract_provenance('c289_2025_norm_0001','doc_ocs_289_2025',paragraphs([4])).
contract_provenance_page('c289_2025_norm_0001','doc_ocs_289_2025',pages([2])).
document_unit_parent('c289_2025_norm_0001','c289_2025_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c289_2025_norm_0001','duty_to_act','c289_2025_provider','perform_contracted_service','none','general').
contract_action_target('c289_2025_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c289_2025_norm_0001','duty_to_act','c289_2025_provider','perform_contracted_service').
instance_of('c289_2025_lm_0001','duty_to_act').
instance_of('c289_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0001','c289_2025_norm_0001').
legal_moment_bearer('c289_2025_lm_0001','c289_2025_provider').
legal_moment_action('c289_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c289_2025_lm_0001','none').
legal_moment_part_of_agreement('c289_2025_lm_0001','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0002','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor mensal de R$ 949,00 (novecentos e quarenta e nove reais), perfazendo o valor global de até R$ R$ 34.164,00 (trinta e quatro mil e cento e sessenta e quatro reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente Contrato terá duração de:').
clause_of('c289_2025_norm_0002','contrato_ocs_289_2025').
contract_provenance('c289_2025_norm_0002','doc_ocs_289_2025',paragraphs([5])).
contract_provenance_page('c289_2025_norm_0002','doc_ocs_289_2025',pages([2])).
document_unit_parent('c289_2025_norm_0002','c289_2025_main_0005').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c289_2025_norm_0002','duty_to_act','c289_2025_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c289_2025_norm_0002','pay_contract_price','contract_price').
instance_of('c289_2025_lm_0002','duty_to_act').
instance_of('c289_2025_lm_0002','sc_burden_or_lack').
legal_moment_source('c289_2025_lm_0002','c289_2025_norm_0002').
legal_moment_bearer('c289_2025_lm_0002','c289_2025_customer').
legal_moment_action('c289_2025_lm_0002','pay_contract_price').
legal_moment_condition('c289_2025_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c289_2025_lm_0002','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0003','10. GESTÃO','10. GESTÃO: Fica designado Gestor o Sr. José Maciel Franco Junior, coordenador de serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas, e, em caso de ausência do gestor, os Srs. Alessandro Levachof Berim e Marco Antonio Menezes Santo.').
clause_of('c289_2025_norm_0003','contrato_ocs_289_2025').
contract_provenance('c289_2025_norm_0003','doc_ocs_289_2025',paragraphs([52])).
contract_provenance_page('c289_2025_norm_0003','doc_ocs_289_2025',pages([8])).
document_unit_parent('c289_2025_norm_0003','c289_2025_main_0052').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c289_2025_norm_0003','right_to_action','c289_2025_customer','audit_contract_execution','none','general').
contract_action_target('c289_2025_norm_0003','audit_contract_execution','contract_execution').
legal_relation_instance('c289_2025_norm_0003','right_to_action','c289_2025_customer','audit_contract_execution').
instance_of('c289_2025_lm_0003','right_to_action').
instance_of('c289_2025_lm_0003','sc_entitlement').
legal_moment_source('c289_2025_lm_0003','c289_2025_norm_0003').
legal_moment_bearer('c289_2025_lm_0003','c289_2025_customer').
legal_moment_action('c289_2025_lm_0003','audit_contract_execution').
legal_moment_condition('c289_2025_lm_0003','none').
legal_moment_part_of_agreement('c289_2025_lm_0003','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0004','1.1','1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo:').
clause_of('c289_2025_norm_0004','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0004','et_ocs_289_2025',paragraphs([3])).
et_provenance_page('c289_2025_norm_0004','et_ocs_289_2025',pages([10])).
document_unit_parent('c289_2025_norm_0004','c289_2025_et_0003').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
et_legal_relation('c289_2025_norm_0004','duty_to_act','c289_2025_provider','provide_telecommunication_services','none','general').
et_action_target('c289_2025_norm_0004','provide_telecommunication_services','contracted_telecommunication_services').
et_clause_scope('c289_2025_norm_0004','general').
legal_relation_instance('c289_2025_norm_0004','duty_to_act','c289_2025_provider','provide_telecommunication_services').
instance_of('c289_2025_lm_0004','duty_to_act').
instance_of('c289_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0004','c289_2025_norm_0004').
legal_moment_bearer('c289_2025_lm_0004','c289_2025_provider').
legal_moment_action('c289_2025_lm_0004','provide_telecommunication_services').
legal_moment_condition('c289_2025_lm_0004','none').
legal_moment_part_of_agreement('c289_2025_lm_0004','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0005','1.2.1 / 4.2.7','1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP 4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
clause_of('c289_2025_norm_0005','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0005','et_ocs_289_2025',paragraphs([6,37])).
et_provenance_page('c289_2025_norm_0005','et_ocs_289_2025',pages([10,11,16])).
document_unit_parent('c289_2025_norm_0005','c289_2025_et_0006').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
et_legal_relation('c289_2025_norm_0005','duty_to_act','c289_2025_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c289_2025_norm_0005','install_it_equipment_in_customer_datacenters','customer_datacenters').
et_clause_scope('c289_2025_norm_0005','general').
legal_relation_instance('c289_2025_norm_0005','duty_to_act','c289_2025_provider','install_it_equipment_in_customer_datacenters').
instance_of('c289_2025_lm_0005','duty_to_act').
instance_of('c289_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0005','c289_2025_norm_0005').
legal_moment_bearer('c289_2025_lm_0005','c289_2025_provider').
legal_moment_action('c289_2025_lm_0005','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c289_2025_lm_0005','none').
legal_moment_part_of_agreement('c289_2025_lm_0005','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0006','4.2.7','4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
clause_of('c289_2025_norm_0006','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0006','et_ocs_289_2025',paragraphs([37])).
et_provenance_page('c289_2025_norm_0006','et_ocs_289_2025',pages([16])).
document_unit_parent('c289_2025_norm_0006','c289_2025_et_0037').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
et_legal_relation('c289_2025_norm_0006','duty_to_act','c289_2025_provider','perform_on_site_service','none','general').
et_action_target('c289_2025_norm_0006','perform_on_site_service','customer_facilities').
et_clause_scope('c289_2025_norm_0006','general').
legal_relation_instance('c289_2025_norm_0006','duty_to_act','c289_2025_provider','perform_on_site_service').
instance_of('c289_2025_lm_0006','duty_to_act').
instance_of('c289_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0006','c289_2025_norm_0006').
legal_moment_bearer('c289_2025_lm_0006','c289_2025_provider').
legal_moment_action('c289_2025_lm_0006','perform_on_site_service').
legal_moment_condition('c289_2025_lm_0006','none').
legal_moment_part_of_agreement('c289_2025_lm_0006','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0007','4.2.1 / 4.4.2.1 / 4.5.1 / 4.5.4','4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados. 4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4. 4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
clause_of('c289_2025_norm_0007','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0007','et_ocs_289_2025',paragraphs([31,70,85,88])).
et_provenance_page('c289_2025_norm_0007','et_ocs_289_2025',pages([14,21,23])).
document_unit_parent('c289_2025_norm_0007','c289_2025_et_0031').
action_type('operate_customer_networks').
action_label('operate_customer_networks','operate customer networks').
et_legal_relation('c289_2025_norm_0007','duty_to_act','c289_2025_provider','operate_customer_networks','none','general').
et_action_target('c289_2025_norm_0007','operate_customer_networks','customer_networks').
et_clause_scope('c289_2025_norm_0007','general').
legal_relation_instance('c289_2025_norm_0007','duty_to_act','c289_2025_provider','operate_customer_networks').
instance_of('c289_2025_lm_0007','duty_to_act').
instance_of('c289_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0007','c289_2025_norm_0007').
legal_moment_bearer('c289_2025_lm_0007','c289_2025_provider').
legal_moment_action('c289_2025_lm_0007','operate_customer_networks').
legal_moment_condition('c289_2025_lm_0007','none').
legal_moment_part_of_agreement('c289_2025_lm_0007','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0008','4.2.1','4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c289_2025_norm_0008','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0008','et_ocs_289_2025',paragraphs([31])).
et_provenance_page('c289_2025_norm_0008','et_ocs_289_2025',pages([14])).
document_unit_parent('c289_2025_norm_0008','c289_2025_et_0031').
action_type('access_or_modify_customer_local_network_equipment').
action_label('access_or_modify_customer_local_network_equipment','access or modify customer local network equipment').
et_legal_relation('c289_2025_norm_0008','duty_to_omit','c289_2025_provider','access_or_modify_customer_local_network_equipment','none','general').
et_action_target('c289_2025_norm_0008','access_or_modify_customer_local_network_equipment','customer_local_network_equipment').
et_clause_scope('c289_2025_norm_0008','general').
legal_relation_instance('c289_2025_norm_0008','duty_to_omit','c289_2025_provider','access_or_modify_customer_local_network_equipment').
instance_of('c289_2025_lm_0008','duty_to_omit').
instance_of('c289_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0008','c289_2025_norm_0008').
legal_moment_bearer('c289_2025_lm_0008','c289_2025_provider').
legal_moment_action('c289_2025_lm_0008','access_or_modify_customer_local_network_equipment').
legal_moment_condition('c289_2025_lm_0008','none').
legal_moment_part_of_agreement('c289_2025_lm_0008','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0009','4.5.2','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
clause_of('c289_2025_norm_0009','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0009','et_ocs_289_2025',paragraphs([86])).
et_provenance_page('c289_2025_norm_0009','et_ocs_289_2025',pages([23])).
document_unit_parent('c289_2025_norm_0009','c289_2025_et_0086').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
et_legal_relation('c289_2025_norm_0009','duty_to_act','c289_2025_provider','provide_technical_support','none','general').
et_action_target('c289_2025_norm_0009','provide_technical_support','contracted_technical_support').
et_clause_scope('c289_2025_norm_0009','general').
legal_relation_instance('c289_2025_norm_0009','duty_to_act','c289_2025_provider','provide_technical_support').
instance_of('c289_2025_lm_0009','duty_to_act').
instance_of('c289_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0009','c289_2025_norm_0009').
legal_moment_bearer('c289_2025_lm_0009','c289_2025_provider').
legal_moment_action('c289_2025_lm_0009','provide_technical_support').
legal_moment_condition('c289_2025_lm_0009','none').
legal_moment_part_of_agreement('c289_2025_lm_0009','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0010','4.5.4','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
clause_of('c289_2025_norm_0010','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0010','et_ocs_289_2025',paragraphs([88])).
et_provenance_page('c289_2025_norm_0010','et_ocs_289_2025',pages([23])).
document_unit_parent('c289_2025_norm_0010','c289_2025_et_0088').
action_type('recover_communication_service_failures').
action_label('recover_communication_service_failures','recover communication service failures').
et_legal_relation('c289_2025_norm_0010','duty_to_act','c289_2025_provider','recover_communication_service_failures','if_service_failure','general').
et_action_target('c289_2025_norm_0010','recover_communication_service_failures','customer_bloomberg_access_network').
et_clause_scope('c289_2025_norm_0010','general').
instance_of('c289_2025_lm_0010','duty_to_act').
instance_of('c289_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0010','c289_2025_norm_0010').
legal_moment_bearer('c289_2025_lm_0010','c289_2025_provider').
legal_moment_action('c289_2025_lm_0010','recover_communication_service_failures').
legal_moment_condition('c289_2025_lm_0010','if_service_failure').
legal_moment_part_of_agreement('c289_2025_lm_0010','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0011','4.8.1.2','4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada..').
clause_of('c289_2025_norm_0011','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0011','et_ocs_289_2025',paragraphs([120])).
et_provenance_page('c289_2025_norm_0011','et_ocs_289_2025',pages([29])).
document_unit_parent('c289_2025_norm_0011','c289_2025_et_0120').
action_type('remove_network_infrastructure_and_equipment').
action_label('remove_network_infrastructure_and_equipment','remove network infrastructure and equipment').
et_legal_relation('c289_2025_norm_0011','duty_to_act','c289_2025_provider','remove_network_infrastructure_and_equipment','at_contract_end_and_customer_authorization','general').
et_action_target('c289_2025_norm_0011','remove_network_infrastructure_and_equipment','provider_network_equipment').
et_clause_scope('c289_2025_norm_0011','general').
instance_of('c289_2025_lm_0011','duty_to_act').
instance_of('c289_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0011','c289_2025_norm_0011').
legal_moment_bearer('c289_2025_lm_0011','c289_2025_provider').
legal_moment_action('c289_2025_lm_0011','remove_network_infrastructure_and_equipment').
legal_moment_condition('c289_2025_lm_0011','at_contract_end_and_customer_authorization').
legal_moment_part_of_agreement('c289_2025_lm_0011','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0012','4.8.2.1','4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA;').
clause_of('c289_2025_norm_0012','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0012','et_ocs_289_2025',paragraphs([122])).
et_provenance_page('c289_2025_norm_0012','et_ocs_289_2025',pages([29])).
document_unit_parent('c289_2025_norm_0012','c289_2025_et_0122').
action_type('update_security_of_provider_equipment').
action_label('update_security_of_provider_equipment','update security of provider equipment').
et_legal_relation('c289_2025_norm_0012','duty_to_act','c289_2025_provider','update_security_of_provider_equipment','upon_customer_request','general').
et_action_target('c289_2025_norm_0012','update_security_of_provider_equipment','provider_network_equipment').
et_clause_scope('c289_2025_norm_0012','general').
instance_of('c289_2025_lm_0012','duty_to_act').
instance_of('c289_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0012','c289_2025_norm_0012').
legal_moment_bearer('c289_2025_lm_0012','c289_2025_provider').
legal_moment_action('c289_2025_lm_0012','update_security_of_provider_equipment').
legal_moment_condition('c289_2025_lm_0012','upon_customer_request').
legal_moment_part_of_agreement('c289_2025_lm_0012','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0013','4.8.2.2','4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
clause_of('c289_2025_norm_0013','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0013','et_ocs_289_2025',paragraphs([123])).
et_provenance_page('c289_2025_norm_0013','et_ocs_289_2025',pages([29])).
document_unit_parent('c289_2025_norm_0013','c289_2025_et_0123').
action_type('install_additional_communication_channels').
action_label('install_additional_communication_channels','install additional communication channels').
et_legal_relation('c289_2025_norm_0013','duty_to_act','c289_2025_provider','install_additional_communication_channels','upon_customer_request','general').
et_action_target('c289_2025_norm_0013','install_additional_communication_channels','customer_bloomberg_access_network').
et_clause_scope('c289_2025_norm_0013','general').
instance_of('c289_2025_lm_0013','duty_to_act').
instance_of('c289_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0013','c289_2025_norm_0013').
legal_moment_bearer('c289_2025_lm_0013','c289_2025_provider').
legal_moment_action('c289_2025_lm_0013','install_additional_communication_channels').
legal_moment_condition('c289_2025_lm_0013','upon_customer_request').
legal_moment_part_of_agreement('c289_2025_lm_0013','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0014','4.9.7','4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c289_2025_norm_0014','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0014','et_ocs_289_2025',paragraphs([147])).
et_provenance_page('c289_2025_norm_0014','et_ocs_289_2025',pages([33])).
document_unit_parent('c289_2025_norm_0014','c289_2025_et_0147').
et_legal_relation('c289_2025_norm_0014','right_to_action','c289_2025_customer','audit_contract_execution','none','general').
et_action_target('c289_2025_norm_0014','audit_contract_execution','contract_execution').
et_clause_scope('c289_2025_norm_0014','general').
legal_relation_instance('c289_2025_norm_0014','right_to_action','c289_2025_customer','audit_contract_execution').
instance_of('c289_2025_lm_0014','right_to_action').
instance_of('c289_2025_lm_0014','sc_entitlement').
legal_moment_source('c289_2025_lm_0014','c289_2025_norm_0014').
legal_moment_bearer('c289_2025_lm_0014','c289_2025_customer').
legal_moment_action('c289_2025_lm_0014','audit_contract_execution').
legal_moment_condition('c289_2025_lm_0014','none').
legal_moment_part_of_agreement('c289_2025_lm_0014','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0015','4.8.2.12','4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c289_2025_norm_0015','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0015','et_ocs_289_2025',paragraphs([133])).
et_provenance_page('c289_2025_norm_0015','et_ocs_289_2025',pages([31])).
document_unit_parent('c289_2025_norm_0015','c289_2025_et_0133').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
et_legal_relation('c289_2025_norm_0015','duty_to_act','c289_2025_provider','return_customer_resources','at_contract_end_if_provided','general').
et_action_target('c289_2025_norm_0015','return_customer_resources','customer_resources').
et_clause_scope('c289_2025_norm_0015','general').
instance_of('c289_2025_lm_0015','duty_to_act').
instance_of('c289_2025_lm_0015','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0015','c289_2025_norm_0015').
legal_moment_bearer('c289_2025_lm_0015','c289_2025_provider').
legal_moment_action('c289_2025_lm_0015','return_customer_resources').
legal_moment_condition('c289_2025_lm_0015','at_contract_end_if_provided').
legal_moment_part_of_agreement('c289_2025_lm_0015','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0016','4.8.2.12','4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c289_2025_norm_0016','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0016','et_ocs_289_2025',paragraphs([133])).
et_provenance_page('c289_2025_norm_0016','et_ocs_289_2025',pages([31])).
document_unit_parent('c289_2025_norm_0016','c289_2025_et_0133').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
et_legal_relation('c289_2025_norm_0016','duty_to_act','c289_2025_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
et_action_target('c289_2025_norm_0016','revoke_professional_access_profiles','provider_staff_access_profiles').
et_clause_scope('c289_2025_norm_0016','general').
instance_of('c289_2025_lm_0016','duty_to_act').
instance_of('c289_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0016','c289_2025_norm_0016').
legal_moment_bearer('c289_2025_lm_0016','c289_2025_provider').
legal_moment_action('c289_2025_lm_0016','revoke_professional_access_profiles').
legal_moment_condition('c289_2025_lm_0016','at_contract_end_if_existing').
legal_moment_part_of_agreement('c289_2025_lm_0016','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0017','4.8.2.12','4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c289_2025_norm_0017','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0017','et_ocs_289_2025',paragraphs([133])).
et_provenance_page('c289_2025_norm_0017','et_ocs_289_2025',pages([31])).
document_unit_parent('c289_2025_norm_0017','c289_2025_et_0133').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
et_legal_relation('c289_2025_norm_0017','duty_to_act','c289_2025_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
et_action_target('c289_2025_norm_0017','delete_professional_mailboxes','provider_staff_mailboxes').
et_clause_scope('c289_2025_norm_0017','general').
instance_of('c289_2025_lm_0017','duty_to_act').
instance_of('c289_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0017','c289_2025_norm_0017').
legal_moment_bearer('c289_2025_lm_0017','c289_2025_provider').
legal_moment_action('c289_2025_lm_0017','delete_professional_mailboxes').
legal_moment_condition('c289_2025_lm_0017','at_contract_end_if_existing').
legal_moment_part_of_agreement('c289_2025_lm_0017','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0018','4.9.16','4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c289_2025_norm_0018','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0018','et_ocs_289_2025',paragraphs([156])).
et_provenance_page('c289_2025_norm_0018','et_ocs_289_2025',pages([34])).
document_unit_parent('c289_2025_norm_0018','c289_2025_et_0156').
action_type('maintain_confidentiality_of_customer_information').
action_label('maintain_confidentiality_of_customer_information','maintain confidentiality of customer information').
et_legal_relation('c289_2025_norm_0018','duty_to_act','c289_2025_provider','maintain_confidentiality_of_customer_information','none','general').
et_action_target('c289_2025_norm_0018','maintain_confidentiality_of_customer_information','customer_information').
et_clause_scope('c289_2025_norm_0018','general').
legal_relation_instance('c289_2025_norm_0018','duty_to_act','c289_2025_provider','maintain_confidentiality_of_customer_information').
instance_of('c289_2025_lm_0018','duty_to_act').
instance_of('c289_2025_lm_0018','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0018','c289_2025_norm_0018').
legal_moment_bearer('c289_2025_lm_0018','c289_2025_provider').
legal_moment_action('c289_2025_lm_0018','maintain_confidentiality_of_customer_information').
legal_moment_condition('c289_2025_lm_0018','none').
legal_moment_part_of_agreement('c289_2025_lm_0018','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0019','1.5','1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas.').
clause_of('c289_2025_norm_0019','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0019','et_ocs_289_2025',paragraphs([9])).
et_provenance_page('c289_2025_norm_0019','et_ocs_289_2025',pages([11])).
document_unit_parent('c289_2025_norm_0019','c289_2025_et_0009').
action_type('subcontract_last_mile_network').
action_label('subcontract_last_mile_network','subcontract last mile network').
et_legal_relation('c289_2025_norm_0019','permission_to_act','c289_2025_provider','subcontract_last_mile_network','none','general').
et_action_target('c289_2025_norm_0019','subcontract_last_mile_network','contracted_network_access').
et_clause_scope('c289_2025_norm_0019','general').
legal_relation_instance('c289_2025_norm_0019','permission_to_act','c289_2025_provider','subcontract_last_mile_network').
instance_of('c289_2025_lm_0019','permission_to_act').
instance_of('c289_2025_lm_0019','hsp_entitlement').
legal_moment_source('c289_2025_lm_0019','c289_2025_norm_0019').
legal_moment_bearer('c289_2025_lm_0019','c289_2025_provider').
legal_moment_action('c289_2025_lm_0019','subcontract_last_mile_network').
legal_moment_condition('c289_2025_lm_0019','none').
legal_moment_part_of_agreement('c289_2025_lm_0019','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0020','12.1.2','12.1.2. É vedada a subcontratação dos demais serviços.').
clause_of('c289_2025_norm_0020','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0020','et_ocs_289_2025',paragraphs([234])).
et_provenance_page('c289_2025_norm_0020','et_ocs_289_2025',pages([44])).
document_unit_parent('c289_2025_norm_0020','c289_2025_et_0234').
action_type('subcontract_other_services').
action_label('subcontract_other_services','subcontract other services').
et_legal_relation('c289_2025_norm_0020','duty_to_omit','c289_2025_provider','subcontract_other_services','none','general').
et_action_target('c289_2025_norm_0020','subcontract_other_services','contracted_scope').
et_clause_scope('c289_2025_norm_0020','general').
legal_relation_instance('c289_2025_norm_0020','duty_to_omit','c289_2025_provider','subcontract_other_services').
instance_of('c289_2025_lm_0020','duty_to_omit').
instance_of('c289_2025_lm_0020','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0020','c289_2025_norm_0020').
legal_moment_bearer('c289_2025_lm_0020','c289_2025_provider').
legal_moment_action('c289_2025_lm_0020','subcontract_other_services').
legal_moment_condition('c289_2025_lm_0020','none').
legal_moment_part_of_agreement('c289_2025_lm_0020','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0021','12.1.3','12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas.').
clause_of('c289_2025_norm_0021','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0021','et_ocs_289_2025',paragraphs([235])).
et_provenance_page('c289_2025_norm_0021','et_ocs_289_2025',pages([44])).
document_unit_parent('c289_2025_norm_0021','c289_2025_et_0235').
action_type('select_different_subcontractor').
action_label('select_different_subcontractor','select different subcontractor').
et_legal_relation('c289_2025_norm_0021','duty_to_act','c289_2025_provider','select_different_subcontractor','if_subcontracted','general').
et_action_target('c289_2025_norm_0021','select_different_subcontractor','contracted_last_mile_service').
et_clause_scope('c289_2025_norm_0021','general').
instance_of('c289_2025_lm_0021','duty_to_act').
instance_of('c289_2025_lm_0021','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0021','c289_2025_norm_0021').
legal_moment_bearer('c289_2025_lm_0021','c289_2025_provider').
legal_moment_action('c289_2025_lm_0021','select_different_subcontractor').
legal_moment_condition('c289_2025_lm_0021','if_subcontracted').
legal_moment_part_of_agreement('c289_2025_lm_0021','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0022','12.2','12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
clause_of('c289_2025_norm_0022','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0022','et_ocs_289_2025',paragraphs([236])).
et_provenance_page('c289_2025_norm_0022','et_ocs_289_2025',pages([44])).
document_unit_parent('c289_2025_norm_0022','c289_2025_et_0236').
action_type('retain_full_service_responsibility').
action_label('retain_full_service_responsibility','retain full service responsibility').
et_legal_relation('c289_2025_norm_0022','duty_to_act','c289_2025_provider','retain_full_service_responsibility','none','general').
et_action_target('c289_2025_norm_0022','retain_full_service_responsibility','contracted_scope').
et_clause_scope('c289_2025_norm_0022','general').
legal_relation_instance('c289_2025_norm_0022','duty_to_act','c289_2025_provider','retain_full_service_responsibility').
instance_of('c289_2025_lm_0022','duty_to_act').
instance_of('c289_2025_lm_0022','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0022','c289_2025_norm_0022').
legal_moment_bearer('c289_2025_lm_0022','c289_2025_provider').
legal_moment_action('c289_2025_lm_0022','retain_full_service_responsibility').
legal_moment_condition('c289_2025_lm_0022','none').
legal_moment_part_of_agreement('c289_2025_lm_0022','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0023','12.4','12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
clause_of('c289_2025_norm_0023','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0023','et_ocs_289_2025',paragraphs([238])).
et_provenance_page('c289_2025_norm_0023','et_ocs_289_2025',pages([44])).
document_unit_parent('c289_2025_norm_0023','c289_2025_et_0238').
action_type('require_subcontractor_confidentiality_term').
action_label('require_subcontractor_confidentiality_term','require subcontractor confidentiality term').
et_legal_relation('c289_2025_norm_0023','duty_to_act','c289_2025_provider','require_subcontractor_confidentiality_term','if_subcontracted','general').
et_action_target('c289_2025_norm_0023','require_subcontractor_confidentiality_term','subcontractor').
et_clause_scope('c289_2025_norm_0023','general').
instance_of('c289_2025_lm_0023','duty_to_act').
instance_of('c289_2025_lm_0023','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0023','c289_2025_norm_0023').
legal_moment_bearer('c289_2025_lm_0023','c289_2025_provider').
legal_moment_action('c289_2025_lm_0023','require_subcontractor_confidentiality_term').
legal_moment_condition('c289_2025_lm_0023','if_subcontracted').
legal_moment_part_of_agreement('c289_2025_lm_0023','contrato_ocs_289_2025').
contract_clause('contrato_ocs_289_2025','c289_2025_norm_0024','12.6','12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
clause_of('c289_2025_norm_0024','contrato_ocs_289_2025').
et_provenance('c289_2025_norm_0024','et_ocs_289_2025',paragraphs([240])).
et_provenance_page('c289_2025_norm_0024','et_ocs_289_2025',pages([44])).
document_unit_parent('c289_2025_norm_0024','c289_2025_et_0240').
action_type('obtain_customer_authorization_for_subcontracting').
action_label('obtain_customer_authorization_for_subcontracting','obtain customer authorization for subcontracting').
et_legal_relation('c289_2025_norm_0024','duty_to_act','c289_2025_provider','obtain_customer_authorization_for_subcontracting','if_subcontracted','general').
et_action_target('c289_2025_norm_0024','obtain_customer_authorization_for_subcontracting','subcontractor').
et_clause_scope('c289_2025_norm_0024','general').
instance_of('c289_2025_lm_0024','duty_to_act').
instance_of('c289_2025_lm_0024','hsp_burden_or_lack').
legal_moment_source('c289_2025_lm_0024','c289_2025_norm_0024').
legal_moment_bearer('c289_2025_lm_0024','c289_2025_provider').
legal_moment_action('c289_2025_lm_0024','obtain_customer_authorization_for_subcontracting').
legal_moment_condition('c289_2025_lm_0024','if_subcontracted').
legal_moment_part_of_agreement('c289_2025_lm_0024','contrato_ocs_289_2025').
annex_document_status('contrato_ocs_289_2025',1,'executed_contract_annex').
annex_source_unit('doc_ocs_289_2025',1,'page_10',[10],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO II - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de serviço para permitir acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo implantação, suporte e gerenciamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo: 1.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 1.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses. 1.2. O objeto será contratado em 1 (um) único item de ACESSO BLOOMBERG, com vistas a permitir que haja redundância e independência entre a nova rede, substituindo o item correspondente ao objeto do antigo contrato OCS nº 112/2021 (Oi), e a rede existente, objeto do contrato OCS nº 113/2021 (Algar): 1.2.1. ACESSO BLOOMBERG - PRINCIPAL através de 1 (um) Circuito MetroEthernet Layer2 de 50 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg, conforme tabela abaixo, sendo obrigatória a prestação dos serviços de acesso, implantação, suporte e gerenciamento dos canais de comunicação de dados nas referidas localidades. Ponta A DC1 Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro CEP: 20031-917 – Rio de Janeiro – RJ Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_11',[11],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Ponta B DC2 Bloomberg (Bloomberg) Rua Bento Branco de Andrade Filho – SL Rack Mezanino 621 Jardim Dom Bosco CEP: 04757-000 - São Paulo - SP 1.3. O ACESSO BLOOMBERG especificado no item 1.2.1 deverá ser arrematado por empresa distinta da CONTRATADA pelo contrato OCS nº 113/2021 (Algar), com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada no item 0, para que a redundância estabelecida pelo item 1.2, possa ser garantida por intermédio da utilização de redes de dados com infraestruturas diferentes para esta comunicação de dados. 1.4. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação. 1.5. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone da CONTRATADA e a respectiva unidade do BNDES – Última Milha (“last mile”). No caso de opção pela subcontratação, a CONTRATADA não poderá indicar a mesma empresa contratada pelo contrato OCS nº 113/2021 (Algar) para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 destas Especificações Técnicas. 2. DESCRIÇÃO 2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à contratação da prestação de serviço de comunicação de dados, entre a rede do BNDES e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas. 2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, será doravante denominado como Unidade Funcional. 2.3. A rede de acesso que fará parte do ACESSO BLOOMBERG – PRINCIPAL (instalação na Localidade A, conforme item 3) é uma abordagem à rede de acesso da Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibilizará ao BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_12',[12],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 2.4. GLOSSÁRIO 2.4.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso. 2.4.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso. 2.4.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica. 2.4.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à CONTRATADA. 2.4.5. LAN (Local Area Network): rede local de computadores. 2.4.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP. 2.4.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium). 2.4.8. Última Milha ou Last Mile: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE). Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_13',[13],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 3. UNIDADE FUNCIONAL DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ 4. SERVIÇO DE ACESSO BLOOMBERG 4.1. CONDIÇÕES GERAIS 4.1.1. Caberá à CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados. 4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES. 4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.1.4. A CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_14',[14],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.2. CONDIÇÕES TÉCNICAS 4.2.1. A CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 4.2.2. Todos os equipamentos e canais de comunicação instalados pela CONTRATADA, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association). 4.2.3. Todos os equipamentos alocados pela CONTRATADA para a prestação dos serviços deverão ser instalados em racks de 19 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES. 4.2.4. Além disto, todos os equipamentos instalados pela CONTRATADA para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A. 4.2.5. Todos os equipamentos e canais de comunicação cedidos pela CONTRATADA para prestação dos serviços poderão ocupar, na localidade do item Erro! Fonte de referência não encontrada., no máximo, 4 (quatro) unidades de rack (“4U”). Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_15',[15],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_16',[16],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.2.6. Os custos da CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria. 4.2.7. Também caberá, a CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir. 4.2.8. A CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo. 4.2.9. Os equipamentos e canais de comunicação deverão ser instalados na respectiva localidade do item Erro! Fonte de referência não encontrada.. 4.2.10. Caberá a CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG. 4.2.11. A CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO. 4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5. 4.3. REDE BLOOMBERG 4.3.1. A CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_17',[17],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 50 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item Erro! Fonte de referência não encontrada.), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operador, e; 4.3.1.2. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center da Bloomberg e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center da Bloomberg (item 1.2.1)e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo) 4.3.2. A largura de banda de ACESSO BLOOMBERG listada no subitem Erro! Fonte de referência não encontrada. são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet. 4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado pela CONTRATADA como banda adicional. 4.3.4. A CONTRATADA não poderá realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES. 4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido pela Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_18',[18],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET CONTRATADA. 4.4. NÍVEIS MÍNIMOS DE SERVIÇO (NMS) 4.4.1. CONDIÇÕES GERAIS 4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução do serviço de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5. 4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.7.1. 4.4.1.4. O serviço de ACESSO BLOOMBERG implantado pela CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas. 4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa. 4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_19',[19],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos 4.4.1.7. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES. 4.4.1.8. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5. 4.4.1.9. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura. 4.4.1.10. A CONTRATADA, durante o Tempo de Resolução dos chamados, não estará desobrigada do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderá considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas. 4.4.1.11. Na abertura do chamado, a CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado. 4.4.1.12. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_20',[20],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.1.13. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES. 4.4.1.14. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão. 4.4.1.15. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderado pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre a CONTRATADA e o BNDES. 4.4.1.16. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_21',[21],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.1.17. No momento de encerramento de cada chamado, a CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e- mails da Central de Monitoração do BNDES. 4.4.2. REGIME DE OPERAÇÃO 4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados. 4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS 4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem Erro! Fonte de referência não encontrada. deverá ser de, no mínimo, 90% (noventa por cento). 4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: § Ti · D = ¨1 − ¸ × 100 © Tm ¹ Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_22',[22],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES. 4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES. 4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela. 4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos. 4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação. 4.4.3.8. Durante toda a vigência do CONTRATO, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_23',[23],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente. 4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES. 4.5. GERÊNCIA PROATIVA DO SERVIÇO 4.5.1. Caberá a CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4. 4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas. 4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento da CONTRATADA conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço. 4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema. 4.5.5. Os chamados abertos pela CONTRATADA deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. A CONTRATADA deverá atender aos prazos especificados no item 4.4.1.6. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_24',[24],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração. 4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA. 4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG 4.6.1. Plano de Implantação do Serviço 4.6.1.1. A CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos. 4.6.1.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. 4.6.1.3. Todas as incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_25',[25],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.6.1.4. A aprovação do Plano de Implantação do Serviço dar-se- á de acordo com os critérios estabelecidos no subitem 4.6.1.1, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções. 4.6.2. Implantação do Serviço 4.6.2.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 0 e a CONTRATADA terá até 60 (sessenta) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas. 4.6.2.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 15 (quinze) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. 4.6.2.3. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas. 4.6.2.4. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES. 4.6.2.5. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço de Implantação, para CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em CONTRATO, simultaneamente: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_26',[26],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.6.2.6. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3. 4.6.2.7. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.2.2. 4.6.2.8. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.2.7. 4.6.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 4.6 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo. 4.7. AJUSTES DE PAGAMENTO 4.7.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de implantação descumprimento De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do pagamento dias corridos de atraso referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do pagamento referente ao corridos de atraso valor da implantação e multa – subitem Erro! Fonte de referência não encontrada.. 4.7.2. Na hipótese da CONTRATADA deixar de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_27',[27],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento) 4.7.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%. 4.7.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 4.7.2.1, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima. 4.7.3. Os prazos máximos estipulados no item 4.7.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) 30% (trinta por cento) e multa – Menor que 60,00% subitem Erro! Fonte de referência não encontrada. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_28',[28],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϭϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.7.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.7.1 e 4.7.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item Erro! Fonte de referência não encontrada., que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 4.7.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 4.7.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 4.7.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 4.8. OBRIGAÇÕES TÉCNICAS 4.8.1. A CONTRATADA estará obrigada a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES: 4.8.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_29',[29],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϮϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem, no término da vigência contratual, é de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem Erro! Fonte de referência não encontrada.. 4.8.2. A CONTRATADA deverá também: 4.8.2.1. Atender solicitações do BNDES para atualizações de segurança que envolvam os equipamentos da CONTRATADA; 4.8.2.2. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto; 4.8.2.3. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.4. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.5. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.6. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_30',[30],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_31',[31],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϮϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.2.7. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada; 4.8.2.8. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço; 4.8.2.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO; 4.8.2.10. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; 4.8.2.11. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; 4.8.2.12. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO; 4.8.2.13. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 4.8.2.14. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_32',[32],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.8.2.15. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 4.8.2.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 4.8.2.17. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.8.2.18. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 4.9. OBRIGAÇÕES DA CONTRATADA 4.9.1. Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações da CONTRATADA: 4.9.2. Manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; 4.9.3. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a inexigibilidade de licitação; 4.9.4. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_33',[33],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.5. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; 4.9.6. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; 4.9.7. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; 4.9.8. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do CONTRATO; 4.9.9. Designar 1 (um) preposto como responsável pelo CONTRATO firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; 4.9.10. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente CONTRATO; 4.9.11. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do CONTRATO, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes; 4.9.12. Garantir que o objeto do CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo ; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_34',[34],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.13. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO. 4.9.14. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 4.9.15. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 4.9.16. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 4.9.17. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 4.9.18. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade - Representante, assinado por seus representantes legais; 4.9.19. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do CONTRATO; 4.9.20. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; 4.9.21. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e das obrigações relacionadas a este fato; Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_35',[35],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϲͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 4.9.22. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES, cuja cópia será disponibilizada para a CONTRATADA após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade; 4.9.23. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; 4.9.24. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 4.9.25. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 4.9.26. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO; 4.9.27. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 4.9.28. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas; 4.9.29. Ser responsável por quaisquer encargos de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 4.9.30. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_36',[36],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϳͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 5. VISTORIA FACULTATIVA 5.1. É facultado às empresas vistoriar as instalações citadas no item 1.2, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta. 5.2. Em nenhuma hipótese a empresa poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 5.3. Será possível vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 5.4. Durante a vistoria, a empresa será acompanhada por um empregado do BNDES, devendo marcar pelo e-mail licitacoes.infra@bndes.gov.br. 5.5. Todas as vistorias das instalações na Unidade Funcional, citada no item 3, deverão ser solicitadas quando da solicitação de cotação pelo BNDES. 5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 5.8. Durante a vistoria da Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_37',[37],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϴͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado. 6. DOCUMENTOS DA PROPOSTA 6.1. Deverá ser apresentada a seguinte documentação para aceitação da proposta: a) Proposta de preços, com preenchimento do modelo de Planilha de Preços disponibilizado pelo BNDES; b) Para a comprovação dos requisitos técnicos será exigido: i. Descrição das características dos equipamentos e circuitos de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; ii. Declaração da própria empresa de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações. 6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 6.2.1. Descrição do OBJETO; 6.2.2. Identificação: nome, endereço completo, CEP e CNPJ; 6.2.3. Identificação do responsável, com seu CPF; 6.2.4. Data e assinatura do responsável; 6.2.5. Prazo de validade da proposta; 6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada. 6.3. Deverá ser apresentada uma Proposta de Preços. 6.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_38',[38],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ Ϯϵͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 6.5. A Proposta de Preços deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 6.6. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de envio da proposta. 6.7. O valor global da proposta comercial corresponderá ao somatório dos preços dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 6.8. Deverá ser apresentada Planilha de Formação de Preços, observando o modelo disponibilizado pelo BNDES, contendo valores unitários mensais e totais. 6.8.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados. 6.8.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 6.9. Não é permitido alterar a estrutura da Planilha de Formação de Preços sem anuência do BNDES. 6.10. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas constantes de sua Proposta e de eventuais documentos a ela anexados. 6.11. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_39',[39],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϬͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 7. PAGAMENTOS 7.1. O início da prestação dos serviços ocorrerá após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação. Nenhum pagamento deverá ser efetuado antes da emissão do Termo. 7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no CONTRATO, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação. 7.2. O pagamento para o serviço mensal de acesso, suporte e gerenciamento será conforme os preços individualizados apresentados na proposta comercial da CONTRATADA subtraído de eventuais ajustes (descontos) em função do não cumprimento dos Níveis Mínimos de Serviço (NMS) estabelecidos no item Erro! Fonte de referência não encontrada. destas especificações, sendo: 7.2.1. O pagamento pelo acesso, suporte e gerenciamento será efetuado em parcelas mensais, no mês subsequente à prestação do serviço; 7.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor do primeiro mês cobrado proporcionalmente ao tempo utilizado para o serviço. 7.4. Qualquer pagamento somente poderá ser realizado mediante atendimento expresso das condições de prestação dos serviços, estipuladas no contrato e em seus anexos. 7.5. Para toda efetivação de pagamento, a CONTRATADA deverá apresentar a via original do documento fiscal, seguindo o procedimento do BNDES para apresentação e cadastramento em sistema. O documento fiscal deverá ser apresentado com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento e conter sempre o número do contrato. 7.6. As faturas serão analisadas pelo Gestor do Contrato e por membros da Equipe Técnica de Acompanhamento dos Serviços, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES dentro do mês de competência do faturamento. 7.7. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_40',[40],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϭͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança, dentro do mês de competência do faturamento, com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 7.8. Havendo erro na fatura ou circunstância que impeça a liquidação da despesa, aquela será devolvida à CONTRATADA e o pagamento ficará pendente até que a mesma providencie as medidas saneadoras. Nesta hipótese, o prazo para pagamento iniciar-se-á após a regularização da situação ou reapresentação do documento fiscal, não acarretando qualquer ônus para o BNDES. 8. PENALIDADES 8.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis contados da notificação do BNDES: 8.1.1. Advertência; 8.1.2. Multa de até 0,5% (zero vírgula cinco por cento), para cada 24 horas de indisponibilidade do serviço (frações serão consideradas proporcionalmente, com arredondamento para duas casas decimais), calculada sobre o valor global do serviço de acesso e limitada a 10% (dez por cento) do valor global do CONTRATO, no caso de serem excedidos os limites previstos no item Erro! Fonte de referência não encontrada.; 8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO, para o descumprimento de outras obrigações contratuais, que não estejam previstas no item 8.1.2, inclusive para o descumprimento dos itens Erro! Fonte de referência não encontrada., Erro! Fonte de referência não encontrada. e Erro! Fonte de referência não encontrada.; e 8.1.4. Suspensão do direito de licitar e contratar com o BNDES pelo prazo de até 2 (dois) anos. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_41',[41],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϮͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 8.2. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa. 8.3. O total das multas aplicadas não poderá exceder a 10% (dez por cento) do valor global do CONTRATO. 9. VIGÊNCIA CONTRATUAL 9.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será: 9.1.1. até 90 (noventa) dias, contados da assinatura do contrato para implantação do serviço, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo (TRD); e 9.1.2. 36 (trinta e seis) meses contados a partir da emissão do Termo de Recebimento Definitivo (TRD) para a sustentação do serviço suporte e gerenciamento dos canais de comunicação de dados, prorrogáveis até 60 (sessenta) meses. 10. REAJUSTE 10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de contrato aprovada pelo BNDES. 10.2. O contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 10.3. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. 11. HIPÓTESES DE EXTINÇÃO CONTRATUAL 11.1. O CONTRATO a ser celebrado poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_42',[42],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϯͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de CONTRATO ou Créditos, Sucessão Contratual e Subcontratação; VII. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei n.º 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução da CONTRATADA; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XII. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_43',[43],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϰͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 11.2. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CONTRATO, a mora superior a 90 (noventa) dias. 11.3. Os casos de extinção contratual convencionadas no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO e oportunidade de defesa, dispensada a necessidade de interpelação judicial. 12. SUBCONTRATAÇÃO DA ÚLTIMA MILHA 12.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_source_unit('doc_ocs_289_2025',1,'page_44',[44],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de assinatura do Contrato. WĄŐŝŶĂ ϯϱͬϯϱ Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 12.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado. 12.1.2. É vedada a subcontratação dos demais serviços. 12.1.3. A CONTRATADA deverá subcontratar empresas diferente da atual contratada, em atenção ao disposto no item 1.3 destas especificações técnicas. 12.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço. 12.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, a CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO. No caso de subcontratação, devem ser observadas, ainda, as seguintes condições: 12.4. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos; 12.5. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar; 12.6. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato. Elaborado por: Revisado por: Carlos Frederico Liberato Lopes José Maciel Franco Junior Analista de Sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 09971-6 Matr. 11174-0').
annex_document_status('contrato_ocs_289_2025',2,'executed_contract_annex').
annex_source_unit('doc_ocs_289_2025',2,'page_45',[45],'PROPOSTA TÉCNICA COMERCIAL Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES Proposta Sales Force: 0003790688 Produto: Metrolan 20Mbps Data: 11/08/2025 Versão: 250711a ***Este documento está clasificado como PUBLICO por TELEFÓNICA. ***This document is classified as PUBLIC by TELEFÓNICA.').
annex_source_unit('doc_ocs_289_2025',2,'page_46',[46],'DA EMPRESA: Razão Social: TELEFONICA S.A CNPJ: 02.558.157/0001-62 Endereço Completo: Avenida Engenheiro Luiz Carlos Berrini nº 1376 Cep: 04571-936 Contato: Rosangela Cristina Fernandes da Silva Correa E-mail: rosangela.correa@telefonica.com Telefone: 21-99555-8233 Ao BNDES Rio de Janeiro - RJ Olá, Considerando a necessidade de promover a digitalização na sua empresa, apresentamos a seguir nossa Proposta Técnica Comercial. Entendemos que para sua companhia é primordial acompanhar as transformações e queremos ser o parceiro que lhes apoiará nessa jornada. Junto com Vivo Empresas sua empresa passará a ter também toda a expertise da Telefônica Tech, empresa do grupo Telefônica que responde globalmente pelos serviços B2B de Segurança, Cloud, IoT e Big Data. A Telefonica Tech possui presença mundial e centros estratégicos na Espanha, Brasil, Reino Unido, Alemanha e Hispam. O intuito é disponibilizarmos a sua empresa o poder de integrar tecnologias projetando soluções únicas para o seu negócio. Juntas, Vivo Empresas e Telefônica Tech, possuem a missão de facilitar e acelerar a transformação digital da sua empresa projetando soluções únicas para o seu negócio, suportadas por profissionais altamente capacitados, processos e plataformas inteligentes e um ecossistema dinâmico de parcerias estratégicas com os fabricantes líderes de mercado. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 1 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_47',[47],'1. 1.1 Telefônica Por que Um dos maiores grupos de Telecom do mundo contratar Experiência garantida com mais de 90 anos de atuação Operação em 14 países Vivo 48,4 bi euros de receita anual 11 SOCs (Security Operations Center) Empresas? 25 Data Centers 1.2 Vivo 93 milhões de clientes R$44 Bi em receita líquida Maior rede de Fibra da América Latina R$9bi de investimento 8ª marca mais valiosa do Brasil Maior rede móvel 3G/4G/4.5G 1.3 Vivo Empresas 1,5 milhão de clientes corporativos Amplo portfólio de soluções digitais SOC referência pela excelência operacional ISO27001 4 Data Centers Um dos líderes do quadrante mágico do Gartner para serviços M2M Parcerias estratégicas com os maiores fornecedores de serviços digitais PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 2 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_48',[48],'2. Oferecemos digitalização em um poderoso ecossistema a Tecnologia partir da nossa excelência em conectividade. Entendemos que as empresas precisam de soluções modulares, com valor baseadas em: o Tamanho do negócio o Setor de atuação o Nível de maturidade digital Conectividade: Comece a IoT: Digitalize o seu negócio digitalização da sua empresa conectando coisas de maneira se conectando com a melhor inteligente rede do Brasil Cloud: Acesse as melhores soluções TI: Gerencie o seu negócio de Cloud em um só lugar enquanto nós cuidamos da sua TI Equipamentos: Aperfeiçoe o Gestão de Tecnologia: Acelere seu desempenho da sua equipe e negócio com os melhores serviços empresa com soluções sob medida profissionais e gerenciados Segurança: Proteja seu negócio Big Data: Transforme sua empresa contra ataques cibernéticos com e crie novas oportunidades de quem mais entende de segurança negócios com inteligência de dados da informação Ferramentas de Colaboração: Garanta produtividade para a sua empresa em qualquer lugar, gerando mais negócios PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 3 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_49',[49],'3. Neste documento, detalhamos a solução Vivo Portfólio de Metrolan. Ressaltamos que qualquer alteração no escopo aqui produtos apresentado poderá resultar em mudanças nas estimativas de prazos, preços e outras condições. para esse Esta proposta cancela e substitui toda e qualquer proposta apresentada anteriormente pela Vivo projeto Empresas. METROLAN A Linha Privativa de Comunicação de Dados é o serviço destinado à interligação de dois ou mais pontos, que permite a conexão de equipamentos e a troca de dados em velocidades, que podem variar de 64Kbps até 10 Gbps, através de uma comunicação integrada e segura. Este serviço permite que as empresas interliguem suas redes de computadores (LANs) entre matriz, ﬁliais, principais clientes, cadeia de fornecedores e parceiros de negócios, formando uma rede privativa segura e de qualidade. Vantagens da Solução O Metrolan apresenta as seguintes vantagens: ü Transparente a protocolos, ou seja, não interfere na aplicação da sua empresa; ü 100% de garantia de banda, não compartilha os recursos com outros clientes; ü Fornecido em diversas opções de velocidade; ü Disponibilidade do produto em âmbito internacional. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 4 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_50',[50],'Suporte Técnico A VIVO conta com uma área de pós-vendas que está disponível para auxiliar o cliente nas questões de instalação, ativação, faturamento de serviços e produtos corporativos. A Central funciona 24 horas, 7 dias por semana, durante todo o ano. Os contatos telefônicos são registrados em nosso sistema para acompanharmos a resolução do problema até sua finalização, mantendo atualizados o histórico e informações de contato. Central de Atendimento Corporativo VIVO (EMPRESAS) 0800 0151 551 SLA de Disponibilidade Garantia de Disponibilidade mínima mensal de 99,7% por ponto/serviço. PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 5 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_51',[51],'4. Ressaltamos que qualquer alteração no escopo aqui apresentado Condições poderá resultar em mudanças nas estimativas de prazos, preços e outras condições. comerciais Esta proposta cancela e substitui toda e qualquer proposta apresentada anteriormente pela Vivo Empresas. Prazo Contratual: 36 meses podendo ser prorrogado até 60 meses Mensalidade Opções Endereço A Endereço B Produto Qtd Com Impostos Av. República do Chile, Rua Bento Branco de Link Dedicado Circuito 1 100 – Centro – Rio de Andrade Filho, 621- São 1 R$ 949,00 Metrolan de 50Mbps Janeiro – RJ – 20031-917 Paulo - SP - 04757-000 Condições Especiais · As condições apresentadas são válidas para a contratação das soluções em conjunto – porém, vale ressaltar que são serviços distintos; · Haverá emissão de uma fatura para cada um dos serviços que compõe esta condição especial; · Os valores aqui definidos estão em acordo com o documento “Link Bloomberg - Especificações Técnicas” · Os valores aqui definidos serão válidos apenas após aprovação executiva da Vivo Empresas / Telefônica Brasil · Validade – 90 dias PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 6 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
annex_source_unit('doc_ocs_289_2025',2,'page_52',[52],'5. A equipe da Vivo Empresas está à disposição Considerações para esclarecer qualquer dúvida referente a esta proposta. finais Se decidirem seguir em frente conosco, estaremos prontos para fornecer os melhores produtos, serviços e atendimento de alta qualidade em todas as etapas do processo, contribuindo para a transformação da sua empresa e cumprindo nosso propósito de Digitalizar para Aproximar. Rio de Janeiro, 11 de agosto de 2025 Rosangela Cristina Fernandes Da Silva Correa Gerente de Negócio +55 21 99555-8233 rosangela.correa@telefonica.com Marcos C Medeiros Graciano Consultor de Pré-vendas +55 21 99995-2020 marcos.graciano@telefonica.com PROPRIEDADE DA TELEFÔNICA. TODA E QUALQUER PROPOSTA TÉCNICA COMERCIAL 7 REPRODUÇÃO, DISTRIBUIÇÃO, COMUNICAÇÃO PÚBLICA É EXPRESSAMENTE PROIBIDA SEM A SUA PRÉVIA AUTORIZAÇÃO.').
