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

% === ABox: OCS 035/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_035_2024','Contrato_OCS_035_2024.pdf','58d107afe648e12f7a0d9ddde7dd3821ae2fd47b78bc79751187c8b19e7d89f5',27).
fkm_document_for_contract('doc_ocs_035_2024','contrato_ocs_035_2024').
source_page('doc_ocs_035_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD CONTRATO OCS Nº 035/2024 CONTRATO SAP Nº 4400005787 DE A CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM I S O BANCO NACIONAL DE BN P DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E K2A PARTNERS CONSULTORIA LTDA, NA FORMA CÓ ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e K2A PARTNERS CONSULTORIA LTDA., com sede na Av. Cauaxi, nº 350, sala 503, Ed. Cauaxi Emp, Alphaville Centro Industrial e Empresarial, Barueri, São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 27.658.573/0001- 63, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 010/2024 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 23/01/2024, por intermédio da IP ATI/DESET nº 001/2024, de 05/01/2024, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no 8 Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e :0 X contratado o que se contém nas Cláusulas seguintes: 16 EI 4 IT 02 1. OBJETO: Prestação de serviços de consultoria para elaboração de estudo para a futura contratação de estações de trabalho na modalidade de serviço, para uso interno 2 /2 /0 08 1').
source_page('doc_ocs_035_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD no BNDES nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). DE A 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 41.400,00 (quarenta e um mil reais e quatrocentos reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim I S como os tributos, inclusive contribuições fiscais e parafiscais. BN P 3. VIGÊNCIA: CÓ O presente Contrato terá duração de 60 (sessenta) dias, a contar da data de sua assinatura, podendo ser prorrogado, por intermédio de aditivo epistolar, a critério do BNDES, até a completa execução de seu respectivo escopo. 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, 8 pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse :0 X CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o 16 EI documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4 IT 02 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o /2 documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou 2 /0 08 2').
source_page('doc_ocs_035_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. DE A 5. PENALIDADES: I S Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a BN P CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: CÓ I. advertência; II. multa, no valor de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO; a. o valor total das multas aplicadas não ultrapassará o limite de 30% (trinta por cento) do valor global do CONTRATO; e III. suspensão do direito de participar de processo seletivo e de contratar com o BNDES, pelo prazo de até 2 (dois) anos. 5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 8 :0 X 5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais 16 EI penalidades. 4 IT 02 5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança /2 judicial da diferença eventualmente não coberta pelos mencionados créditos. 2 /0 08 3').
source_page('doc_ocs_035_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD 5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, DE A observar-se-ão os termos da Lei nº 12.846/2013. 5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às I S sociedades ou profissionais que: BN P I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; CÓ III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas 8 quando da contratação; :0 X VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou 16 EI pelo Distrito Federal; VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar 4 IT 02 com o BNDES; 2 /2 /0 08 4').
source_page('doc_ocs_035_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; DE A X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da I S execução do objeto do CONTRATO, que caracterize a impossibilidade de BN P sua conclusão no prazo pactuado. 6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CÓ Contrato, a mora superior a 90 (noventa) dias. 6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não 8 restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou :0 X pelo acompanhamento da execução por parte do Gestor do CONTRATO; 16 EI V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer 4 IT 02 momento, exigir da CONTRATADA a comprovação de sua regularidade; 2 /2 /0 08 5').
source_page('doc_ocs_035_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei DE A Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. I S VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do BN P CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; CÓ IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. XI. observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. 8 :0 X 8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o 16 EI BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da 4 IT 02 impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 2 /2 /0 08 6').
source_page('doc_ocs_035_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD 9. GESTÃO: Fica designado Gestora a Sra. Fernanda Pereira Goulart, Coordenadora de Serviço da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, em DE A caso de ausência do gestor, o Sr. Bruno Ávila Galvão. I S 10. FORO: Cidade do Rio de Janeiro. BN P 11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com CÓ o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento. 11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES 8 :0 X K2A PARTNERS CONSULTORIA LTDA 16 EI 4 Testemunhas: IT 02 2 /2 _________________________________ ________________________________ /0 08 7').
source_page('doc_ocs_035_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD ANEXO I – PROJETO BÁSICO I DE A S BN P CÓ 8 :0 X 16 EI 4 IT 02 2 /2 /0 08 8').
source_page('doc_ocs_035_2024',9,'Classificagao: Documento Reservado até aprovacao zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 1 Unidade Gestora: ATI/DESET PROJETO BASICO OBJETO Contratagao de prestagao de servicos de consultoria para elaboragao de estudo para a futura contratagao de estacdes de trabalho na modalidade de servico, para uso interno no BNDES, de acordo com as normas legais e regulamentares aplicaveis a espécie e consoante especificagdes a seguir previstas. 2 GLOSSARIO 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 ACEITE: ato formal emitido pelo GESTOR DO CONTRATO que atesta a conformidade dos PRODUTOS entregues pela CONTRATADA com as especificacdes técnicas previstas neste TRMO DE REFERENCIA. BNDES: Banco Nacional de Desenvolvimento Econémico e Social - BNDES, empresa ptiblica dotada de personalidade juridica de direito privado e patrim6nio proprio, regida por seu Estatuto Social e pelas disposic6es legais que lhe sao aplicaveis, com sede e foro em Brasilia, Distrito Federal, e escritorio-base para este processo a Avenida Republica do Chile, n° 100, Centro, Rio de Janeiro, RJ, CEP 20.031-917, responsavel pela execucao e acompanhamento do CONTRATO. CONTRATADA: é a empresa a ser contratada para executar o servigo de consultoria para a elaboracao de estudo para a aquisigao de estagdes de trabalho para uso interno no BNDES. CONTRATO: é€ 0 contrato de prestagao de servico de consultoria. Desktop como Servico - Desktop as a Service (DaaS): 6 um servigo que fornece aos usuarios um ambiente de desktop virtualizado sob demanda, fornecido a partir de um local hospedado remotamente, em geral virtualizado em ambiente de computagao em nuvem. Este servigo inclui o provisionamento do ambiente, o fornecimento de patches e manutengao dos recursos para suportar a carga de trabalho do usuario. Esse nao é objetivo do estudo em tela. GESTOR DO CONTRATO: empregado designado pelo Sistema BNDES, responsavel pelo recebimento dos PRODUTOS, pela comprovagao da adequagao técnica do objeto do CONTRATO e pelo atestado de cumprimento de sua execucao. IPCA: {ndice Nacional de Precos ao Consumidor Amplo, calculado pelo Instituto Brasileiro de Geografia e Estatistica (IBGE). PARTICIPANTE: é a entidade participante do processo seletivo.').
source_page('doc_ocs_035_2024',10,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 2.9 2.10 2.11 2.12 2.13 2.14 2.15 Unidade Gestora: ATI/DESET PC as a Service (PCaaS): 6 uma modalidade de contratagéo em que o pagamento da estacao de trabalho disponibilizada é realizado por uma taxa mensal por usudrio para ter acesso a estacao de trabalho configurada e gerenciada. Essa modalidade se baseia no fornecimento do equipamento acrescido da prestagdo do servigo de suporte de configuragdo e outros servigos de suporte ao equipamento. Essa modalidade é diferente do Desktop as a Service (DaaS). PROJETO: para fins dos servigos contratados, compreende a elaboragao dos PRODUTOS especificados neste TERMO DE REFERENCIA. PRODUTOS: sao os resultados dos servigos a serem entregues ao BNDES, sob a forma de relatérios, especificados neste TERMO DE REFERENCIA. RECEBIMENTO DEFINITIVO: é 0 ateste pelo GESTOR DO CONTRATO, da entrega de todos os PRODUTOS pela CONTRATADA, de acordo com os servicos especificados neste TERMO DE REFERENCIA. RECIBO: ato formal emitido pelo GESTOR DO CONTRATO que atesta a entrega do PRODUTO. pela CONTRATADA, para posterior verificagao da sua conformidade com as especificagdes técnicas previstas neste TERMO DE REFERENCIA. TCU: O Tribunal de Contas da Uniao (TCU) 6rgao previsto em Constituigao Federal que exerce a_ fiscalizagao contdbil, financeira, orgamentaria, operacional e patrimonial da Unido e das entidades da administragao direta e administracao indireta. TCE: Tribunal de Contas de Estados Orgdos presentes em cada Unidade da Federagdo responsavel por fiscalizar os aspectos contabil, financeiro, orgamentario, operacional e patrimonial dos Estados e das entidades da administragao direta e administragao indireta vinculados aos Estados. 3 DESCRICAO DO OBJETO 3.1 ESPECIFICACAO DO OBJETO 3.1.1 Compreendem-se no objeto do processo seletivo ora proposto a elaboragdo e a _ entrega dos seguintes PRODUTOS pela CONTRATADA.').
source_page('doc_ocs_035_2024',11,'Classificagao: Documento Reservado até aprovacao zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 3.1.2 vi. vii. 3.1.3 Unidade Gestora: ATI/DESET Relatorio de mercado, que deve conter, dentre outros, os seguintes topicos: Experiéncias no mercado nacional de empresas privadas, publicas e/ou entes puiblicos e subnacionais na contratagdo de estagdes de trabalho como servigos (PCaaS). Trazer o status de cada edital bem como possiveis evidéncias de contratagdes (contratos, registros publicos), questionamentos e/ou embargos de 6rgaos de fiscalizacdo, como TCU e TCE ao processo. Descrigao de servigos incluidos nos tipos de contratos de PCaaS, como: guarda dos equipamentos, atendimentos de usuarios niveis 1 e 2, seguranga, instalagao das imagens e outros. Descrigao dos indicadores contratuais e ajustes de pagamento mediante niveis de SLAs estabelecidos e punigées aplicaveis. Opgao de trade-in,compra dos equipamentos em uso da contratante pelo fornecedor de PCaaS, em especialem experiéncias de governo, que tenham relatado vantajosidade econémica além do aspecto legal relacionado. Processo de especificagao de equipamentos, considerando: a) Aspectos técnicos: como. especificar capacidade de processamento, armazenamento e desempenho? b) Aspectos nao-técnicos: Como garantir que o parque de equipamentos nao seja muito heterogéneo’ de modelos/fabricantes? Quais critérios de aceitagaéo de equipamentos podem ser exigidos? Como definir o que pode ser aceitavel quanto ao estado de conservagao, tempo de uso, higienizagao, aspecto fisico? Levantamento dos tipos de equipamentos e acess6rios presentes nas licitagoes, como headsets, dockstations, teclados e mouses, trancas de seguranga para desktops e notebooks. Relatorio de planejamento das estagdes de trabalho no BNDES, considerando, dentre outros, os seguintes t6picos: Levantamento das _ necessidades de estagdes de_ trabalho, considerando demanda reprimida, para os proximos 5 anos com base em experiéncias de empresas e entes ptiblicos e privados para definigado de itens que podem fazer parte do escopo de um processo de PCaaS.').
source_page('doc_ocs_035_2024',12,'@) BNDES Classificagao: Documento Reservado até aprovacao Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET ii. Definigao das especificagdes técnicas minimas de desktops, notebooks, monitores e acess6rios (ex: dock station) para as novas estag6es de trabalho. 3.1.4 Relatdrio de Andlise do Custo Total de Propriedade i. O modelo de anialise do custo total de propriedade sera elaborado pelo método do Fluxo de Caixa Descontado, e sera disponibilizado por meio de planilha eletr6nica automatizada e desbloqueada, a qual devera conter: a. as premissas que fundamentam os calculos devem estar devidamente justificadas; sempre que possivel, se basear em medidas de mercado (de fato ou de direito), com a identificagao de quem as estabeleceu e de como a equipe da CONTRATADA teve ciéncia delas; ou Pesquisa de pregos com no minimo 3 fornecedores com base nas especificagdes minimas e nas quantidades necessdrias levantadas; as formulas de calculo definidas para se chegar as quantidades a contratar; os parametros de entrada, que sao quantidades usadas nos calculos, com as respectivas fontes dessas informag6es, ou seja, quantidades devidamente evidenciadas; a explicitagao dos calculos feitos, utilizando-se os elementos anteriores; o modelo deve estar em planilha em formato MS Excel editavel, sem links externos, de modo que possa ser auditado pelo BNDES. iii. Elaboragéo de ao menos os seguintes cendrios distintos para substituigdo das estagdes de trabalho: a) Cendrio base/cendario atual: equipamentos adquiridos pelo BNDES e gerenciados pelo contrato de servigo de service desk; b) transigao gradual do parque atual do BNDES para o modelo de servico: nesse cendrio a CONTRATADA deve considerar © quantitativo e as caracteristicas dos equipamentos em uso pelo BNDES até a entrada do contrato por servigo do PCaaS;').
source_page('doc_ocs_035_2024',13,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno vi. vii. Unidade Gestora: ATI/DESET c) 0 parque totalmente operado por contrato tipo servigo: nesse cendrio deve-se considerar apenas o contrato por servigo de PCaaS; d) opgao de trade-in para a contratada mostrar vantajosidade econdmica além do aspecto legal relacionado; e) leasing dos equipamentos; f) outro, caso demandado pelo BNDES ao longo do estudo. Para cada cenario, elaborar as alternativas de custo: aquisigao de estagdes de trabalho pelo BNDES - cendrio base; utilizacdo de estacdes de trabalho como servigo (PCaaS - PC as a Service). Considerar toda a infraestrutura necessdria para que os cendarios possam ser efetivos em termos de desempenho com o cenario base, ie, capacidade de processamento, armazenamento.. Para cada cenario, considerar o periodo de analise minimo de 10 anos, ou seja, incluir um ciclo de renovagao de 5 anos do contrato de PCaaS. Apresentar memoria de calculo, que deve conter, no minimo, os seguintes elementos: h. Ciclo de vida das estagdes de trabalho atuais e futuras; i. Eventual supressao de servicos no contrato de service desk atual; j. Custo de reposicao e gestao de estoque; k. Anilise tributaria (investimento, depreciacao, custeio, custo de oportunidade e etc); |. Estimativas de custos de SLAs e de suporte; m. Outros a serem considerados. 3.1.5 Relatério de operagdo das estagdes de trabalho no modelo de contrato por servigo, deve descrever, no minimo, os seguintes elementos: Melhores praticas da estratégia de substituigao de estagdes, com base nos cenarios elaborados, contemplando inclusive os casos de roubo/extravio; Melhores praticas de garantias e suporte, além de niveis de servicgo para solicitagao e reposigao de estacgdes de trabalho;').
source_page('doc_ocs_035_2024',14,'Classificagao: Documento Reservado até aprovacao A ” yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 3.2 Unidade Gestora: ATI/DESET iii | Melhores praticas detalhadas do processo de solicitagao e reposicgao de estagdes de trabalho através do Service Desk com eventual integragdo com empresa terceira de prestagao de atendimento de Service Desk; iv. Melhores praticas de requisitos de seguranga com base na PCSI e conversas com o BNDES. 3.1.6 Termo de Referéncia para contracgao de servigo de disponibilizagao de equipamento na modalidade PCaaS, de acordo com o cenario de contratagao a ser decidido pelo BNDES ao longo do estudo. 3.1.7 Sumario executivo para a contratagao de PCaaS. REGIME DE EXECUCAO E SUBCONTRATACAO 3.2.1 O pagamento dos servicos descritos neste PROJETO BASICO ocorrera conforme discriminado na PROPOSTA COMERCIAL, apés o ACEITE emitido pelo BNDES. 3.2.2 E vedada a subcontratacao de toda ou de parcela dos servicos pela CONTRATADA. 4 LOCAL E CONDICOES DE ENTREGA E DE PRESTACAO DOS SERVICOS 5.1. 5.1. 5.1. 5.1. Os PRODUTOS a que se refere este PROJETO BASICO serao elaborados nas dependéncias da CONTRATADA, cabendo a esta toda a responsabilidade quanto a infraestrutura e meios necessdrios a plena execugao dos servigos. Serao realizadas reunides por videoconferéncia. A CONTRATADA realizara todas as atividades necessarias, no ambito dos PRODUTOS, para atingir 0 escopo do CONTRATO, mantendo a qualidade e€ o prazo acordados para a execucao dos servicos. Caso a CONTRATADA necessite de outras informag6des durante a execugao dos servigos, deverd solicitar imediatamente. A pertinéncia desta solicitagdo estara sujeita a avaliagao e aprovagao pelo BNDES.').
source_page('doc_ocs_035_2024',15,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET 5 RECEBIMENTO DOS PRODUTOS 5.1. 5.2 5.3 Os PRODUTOS a serem entregues pela CONTRATADA devem estar, obrigatoriamente, em suas verses finais, nado devendo ser entregues, para este fim, em suas versOes preliminares, drafts, rascunhos ou similares. Entregue o PRODUTO pela CONTRATADA, 0 GESTOR DO CONTRATO emitira o respectivo RECIBO e dara inicio a verificagao da sua conformidade com as especificag6es técnicas previstas neste PROJETO BASICO, no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios. Verificada a necessidade de ajustes, corregdes e/ou substituigdes, o seguinte procedimento sera adotado: 5.3.1. A CONTRATADA sera convocada por escrito, por carta ou e-mail, a efetud- los, as suas expensas, em prazo a ser definido pelo BNDES, ou, na auséncia de acordo, em até 15 (quinze) dias corridos, contados da data da convocagao. 5.3.2. Realizados os ajustes e/ou as substituigdes solicitadas pelo BNDES, sera realizada nova avaliagao de conformidade pelo BNDES. 5.3.3. Nao realizados os ajustes e/ou as substituigdes solicitadas até a data estabelecida pelo BNDES ou em até 15 (quinze) dias corridos, contados da data da convocagao, nos termos previstos no item 5.3.1, 0 objeto PRODUTO sera rejeitado total ou parcialmente, ficando a CONTRATADA sujeita a aplicagao das penalidades previstas no CONTRATO. 5.4 5.5 Apos a verificagao de conformidade dos PRODUTOS com os critérios de aceitacao especificados no PROJETO BASICO e demais anexos ao CONTRATO, 0 GESTOR DO CONTRATO emitira o ACEITE do PRODUTO. Verificado o atendimento das especificagdes, condigdes e obrigagdes previstas neste PROJETO BASICO, no CONTRATO e em seus anexos, 0 GESTOR DO CONTRATO emitira o ACEITE, observado que este recebimento: a) constitui condigdo indispensavel para o pagamento do valor ajustado; b) transfere ao BNDES o contetido, manuseio e disposigdo dos PRODUTOS como seus proprios, mediante a condigdo de que cada copia contenha os avisos e isengdes de responsabilidade da CONTRATADA; c) nao exclui a_ responsabilidade da CONTRATADA por incorregdes reveladas posteriormente, nem pela garantia dos servigos realizados;').
source_page('doc_ocs_035_2024',16,'Classificagao: Documento Reservado até aprovacao yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET d) nao exclui a responsabilidade ético-profissional pela perfeita execucao contratual, dentro dos limites estabelecidos pela lei ou pelo CONTRATO; e e) nao exclui a obrigagdo da CONTRATADA em. efetuar atualizagGes e ajustes posteriores dos PRODUTOS de modo a atender ao processo de desestatizagao, de acordo com este PROJETO BASICO. 6 EXECUCAO DO OBJETO O objeto sera executado de acordo com as atividades e procedimentos descritos abaixo: 6.1 6.2 6.3 Todos os PRODUTOS deverao ser entregues em versao digital, utilizando-se, para tanto, do MS-Word e do MS-Excel. O material produzido pela CONTRATADA, a exemplo de planilhas de calculo e outros entregues em meio magnético, devera ser acompanhado de todas as formulas, senhas protetoras e outros mecanismos de seguranga utilizados. O procedimento para entrega dos PRODUTOS e execucao das demais atividades poderao ser modificados a critério do BNDES ou por solicitagao da CONTRATADA, mediante aprovagdo do BNDES, sem que lhe seja imputado quaisquer 6nus. 7 CONDICOES PARA ACEITACAO DA PROPOSTA 7.1 7.2 O PARTICIPANTE devera apresentar, como condigdo para aceitacao da proposta, proposta de prego cotada pelo valor global do objeto do processo seletivo, conforme as especificagdes e demais exigéncias citadas no processo seletivo, no qual ja deverao estar incluidos todos os impostos, taxas e contribuig6es, fiscais ou parafiscais, bem como quaisquer outras despesas necessdrias a execugao do objeto do CONTRATO. Deverao estar inclufdos no valor ofertado todos os beneficios e os custos diretos e indiretos decorrentes da execugao do objeto do presente processo seletivo, assim entendidas nao s6 as despesas diretas, com a aquisicao de materiais e pagamento de profissionais, como também as indiretas, dentre elas despesas com locomogao de_ seus profissionais (transportes), hospedagem e alimentacgao dos mesmos, despesas financeiras, contribuigdes devidas a Previdéncia Social, encargos sociais e trabalhistas, impostos, taxas, contribuigdes parafiscais e emolumentos incidentes sobre os servicos, ou Outras quaisquer despesas, sejam de que natureza forem, observado o disposto no subitem abaixo. 7.3.1. O pagamento pelos servigos sera efetuado exclusivamente pelo valor integral do CONTRATO.').
source_page('doc_ocs_035_2024',17,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET 8 OBRIGACOES DA CONTRATADA 8.1. 8.2. Além de outras obrigacées estipuladas no CONTRATO ou estabelecidas em lei, constituem, ainda, obrigagdes da CONTRATADA aquelas listadas neste PROJETO BASICO, devendo prestar os servicos e entregar os PRODUTOS em alto padrao de qualidade, compativeis com as melhores praticas de mercado. Obriga-se a CONTRATADA a: manter, durante a vigéncia do CONTRATO, todas as condigdes exigidas na ocasiao da contratagdo, comprovando, sempre que solicitado pelo BNDES, sua regularidade perante o Fundo de Garantia por Tempo de Servico - FGTS (CRF), a Previdéncia Social (CND), a Receita Federal, a Procuradoria Geral de Fazenda Nacional e demais exigéncias do CONTRATO; executar Os servicos objeto do CONTRATO em conformidade com a proposta aprovada, nos exatos moldes estabelecidos no processo seletivo, neste PROJETO BASICO e no CONTRATO, e em conformidade com o respectivo planejamento e instrucGes emitidas pelo BNDES; conduzir os trabalhos de acordo com as leis, regulamentos, posturas e normas técnicas, vigentes ou que venham a viger em estrita observancia as legislagGes Federal, Estadual e Municipal e a quaisquer ordens ou determinagdes do Poder Publico, incluindo 6rgaos de regulamentagao e fiscalizagao_profissionais, sendo a tinica responsavel pelas infragdes que venham a ser cometidas; arcar com todos os Onus e obrigagdes concernentes 4 legislagdo social, trabalhista, previdenciaria, tributdaria, fiscal, securitaria, comercial, civil e criminal que se relacionem direta ou indiretamente com a prestagao dos SERVICOS, inclusive no tocante a seus empregados, dirigentes e prepostos, pagando, inclusive, as multas porventura impostas pelas autoridades, de tudo dando ciéncia ao BNDES e cumprindo ao BNDES tao somente o pagamento do preco na forma ajustada; responsabilizar-se por qualquer 6nus decorrente de possivel chamamento do BNDES em juizo, como litisconsorte, em agao trabalhista ou de reparagao civil em decorréncia da execugdo dos SERVICOS, ficando o BNDES, desde ja, autorizado a glosar, nas faturas, as importancias estimadas com o processo. A inadimpléncia com referéncia aos encargos estabelecidos neste subitem nao transfere ao BNDES a responsabilidade por seu pagamento, nem podera onerar o objeto do contrato; responsabilizar-se por todo e qualquer prejuizo financeiro que o BNDES venha a sofrer devido a erros ou incorregdes na execucao dos servigos prestados, nos prazos previstos na legislagdo vigente;').
source_page('doc_ocs_035_2024',18,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 8) Unidade Gestora: ATI/DESET responsabilizar-se pelas despesas decorrentes da rejeicao dos servicos pelo BNDES, e pelos atrasos acarretados por esta rejeigao, bem como por qualquer multa a que vier a ser imposta pelo BNDES; comprovar o vinculo juridico entre os integrantes da equipe técnica e a CONTRATADA, sempre que assim solicitado pelo BNDES; observar as regras do Sistema de Escrituracgao Fiscal Digital das Obrigagoes Fiscais, Previdenciarias e Trabalhistas (eSocial), principalmente no tocante ao envio das informagées exigidas, de acordo com as regulamentag6es vigente; facilitar o pleno exercicio das fungcées do GESTOR DO CONTRATO, sendo o nao atendimento das solicitagGes feitas pelo BNDES considerado motivo para aplicagao das sang6es contratuais. O exercicio das fung¢des do GESTOR DO CONTRATO nao desobriga a CONTRATADA de sua propria responsabilidade quanto a adequada execucao dos servicos contratados; assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestacdo dos servigos ou na realizagao de quaisquer ajustes; prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nado tornadas puiblicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagdo dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicacao publicos e/ou privados; cumprir o objeto do CONTRATO, com a equipe técnica bdsica indicada no inicio da execugao contratual, ficando qualquer alteragdo na equipe sujeita a prévia aprovacao pelo BNDES; realizar a substituigdo de profissionais, sempre que o BNDES solicitar, em virtude do descumprimento pela CONTRATADA das obrigag6es contratuais previstas neste PROJETO BASICO, em um prazo de 10 (dez) dias titeis, de forma a nao impactar a execugao das atividades objeto do CONTRATO; manter, por seus representantes ou prepostos, sigilo em relacao a terceiros, quanto ao projeto em execucao; notificar imediatamente ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execugao do objeto deste PROJETO BASICO;').
source_page('doc_ocs_035_2024',19,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno r) Unidade Gestora: ATI/DESET observar as normas relativas ao sigilo e a confidencialidade de informagGées e dados_ disponibilizados, conforme determinado no TERMO_ DE CONFIDENCIALIDADE (Anexo do Processo Seletivo); apresentar, por ocasiao da realizagao da reuniao preliminar com o GESTOR DO CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo Seletivo), assinados por cada um dos profissionais integrantes da equipe a ser disponibilizada para a execugao dos servicos objeto do CONTRATO; apresentar, como anexo ao CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo_ Seletivo) assinado pelo representante legal da PARTICIPANTE; cumprir e obedecer as diretrizes e normas da Politica Corporativa de Segurancga da Informacgao do BNDES, a qual deverd ser consultada por intermédio do sitio www.bndes.gov.br ou requisitada ao GESTOR DO CONTRATO, necessarias para resguardar e assegurar que as informag6es sejam preservadas quanto a integridade e confidencialidade, sob pena de responsabilizar-se_ pelo ressarcimento de quaisquer danos, ou_ prejuizos causados ao BNDES, suas subsidiarias ou a terceiros, decorrentes de execucao do CONTRATO, bastando, para tanto, comunicagao por escrito; observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual deverd ser consultado por intermédio do _ sitio www.bndes.gov.br ou requisitado ao GESTOR DO CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execucao do objeto pautem seu comportamento e sua atuagdo pelos principios nele constantes; nao participar, direta ou indiretamente, da licitagao de um possivel contrato de equipamentos como servico, que é 0 objetivo desse estudo, a ser considerado pelo BNDES. Considera-se participagao indireta a existéncia de vinculo de natureza técnica, comercial, econémica ou financeira entre a CONTRATADA e algum dos licitantes participantes do certame relacionado ao futuro certame de equipamentos como servigo; 1. A restrigao disposta no presente inciso também se aplica: i) aos controladores, controladas, coligadas e entidades sob controle comum da CONTRATADA; e ii) as pessoas fisicas e juridicas que atuarao como contratadas ou prepostos da CONTRATADA para a execucado dos servicos técnicos pela CONTRATADA. 9 OBRIGACOES DO BNDES 9.1. Além de outras obrigacdes estipuladas neste PROJETO BASICO ou estabelecidas em lei, constituem, ainda, obrigagdes do BNDES:').
source_page('doc_ocs_035_2024',20,'Classificagao: Documento Reservado até aprovacao yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno 10 a) b) c) Unidade Gestora: ATI/DESET fiscalizar a execucgao do objeto dod CONTRATO; colaborar no sentido de obter as informagGes necessarias, relacionadas com o processo de desestatizagado, que venham a ser solicitadas pelos representantes ou prepostos da CONTRATADA; observar todas as exigéncias, obrigagdes, prazos e condigées previstas neste PROJETO BASICO; realizar o pagamento devido 4 CONTRATADA, nas condigoes estabelecidas neste PROJETO BASICO; comunicar a CONTRATADA, por escrito: i) quaisquer instrugdes ou procedimentos sobre assuntos relacionados com o CONTRATO; ii) a abertura de procedimento administrativo para a apuragao de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e iii) a aplicagao de eventual penalidade, nos termos do CONTRATO; fornecer 4 CONTRATADA, quando solicitado ao GESTOR DO CONTRATO, cépia do Cédigo de Etica do Sistema BNDES e da Politica Corporativa de Seguranga da Informacgao do BNDES. PENALIDADES 10.1 Em caso de descumprimento das _ exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigag6es contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficara sujeita 4s seguintes penalidades: adverténcia; multa, no valor de até 10% (dez por cento), apurada de acordo com a gravidade da infragao, incidente sobre o valor total do CONTRATO; b.1) O valor total das multas aplicadas nao ultrapassara o limite de 30% (trinta por cento) do valor global do CONTRATO. suspensao do direito de participar de processo seletivo e de contratar com o BNDES, pelo prazo de até 2 (dois) anos. 11 CONDICOES DE PAGAMENTO 11.1 Para que o BNDES possa efetuar os pagamentos devidos a CONTRATADA esta devera apresentar Nota Fiscal/Fatura relativa aos servigos/produtos efetivamente prestados, condicionado o pagamento ao ACEITE, pelo GESTOR DO CONTRATO, do cumprimento das obrigagdes contratuais.').
source_page('doc_ocs_035_2024',21,'Classificagao: Documento Reservado até aprovacao yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET 11.2 Os PRODUTOS deverdo ser validados pelo BNDES com a emissao do ACEITE, conforme item 5 deste PROJETO BASICO. Apos a emissao do ACEITE, a CONTRATADA podera emitir Nota Fiscal/Fatura. 11.3 O BNDES efetuard o pagamento por meio de crédito em conta bancaria em até 10 (dez) dias tteis, a contar da apresentagao da Nota Fiscal/Fatura, desde que tenha sido efetuado o ACEITE pelo GESTOR DO CONTRATO das obrigagGes contratuais assumidas pela CONTRATADA. 11.4 Os valores referentes a todos os PRODUTOS serao pagos 4 CONTRATADA, quando houver a entregar de todos relatérios previstos no item 3 deste PROJETO BASICO. 12 GARANTIA CONTRATUAL 12.1 A CONTRATADA prestara garantia contratual de 5% (cinco por cento) sobre o valor global do CONTRATO, na forma prevista no art. 70 da Lei n° 13.303/2016, no prazo de até 10 (dez) dias titeis, a contar da convocagao pelo GESTOR DO CONTRATO, prorrogaveis por igual periodo a critério do BNDES. 13 VIGENCIA_CONTRATUAL_E DATA DE INICIO DA PRESTACAO DOS SERVICOS 13.1 O CONTRATO tera duragao de 60 (sessenta) dias, a contar da sua assinatura, podendo ser prorrogado, a critério do BNDES, até a completa execucao de seu respectivo escopo, por ocasiao da continuidade do processo de desestatizacao. 14 PROPRIEDADE INTELECTUAL 14.1 A CONTRATADA, na forma do artigo 49 da Lei n° 9.610/98 e demais normativos aplicdveis, cederaé ao BNDES os direitos autorais patrimoniais relativos a produtos resultantes da prestagao do servico objeto deste PROJETO BASICO. O BNDES podera utilizar estes direitos autorais patrimoniais em novos projetos, independentemente da participagao da CONTRATADA, sem que haja necessidade de qualquer remuneragao, restando o BNDES inteiramente responsavel civil e criminalmente pela utilizagdo do seu contetido. 14.2 A CONTRATADA nao podera utilizar, divulgar ou comercializar tais produtos, salvo prévia e expressa autorizagao do BNDES. 14.3 A CONTRATADA deverd renunciar expressamente aos direitos sobre as planilhas, modelos e demais materiais elaborados no ambito da desestatizacao.').
source_page('doc_ocs_035_2024',22,'Classificagdo: Documento Reservado até aprovacao yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno Unidade Gestora: ATI/DESET 15 VALOR ESTIMADO E MAXIMO DA CONTRATACAO 15.1 EM DEFINICAO 16 REAJUSTE CONTRATUAL 16.1 O reajuste de precos, na forma prevista na Minuta de CONTRATO anexa ao Processo Seletivo, poderd ser requerido pela CONTRATADA a cada perfodo de 12 (doze) meses, adotando-se para tanto a aplicacao do IPCA acumulado no respectivo periodo. 17 GESTAO DO CONTRATO E EQUIPE DE APOIO AO PROCESSO SELETIVO 17.1 O GESTOR DO CONTRATO, bem como a EQUIPE DE APOIO AO PROCESSO SELETIVO serao designados oportunamente pelo BNDES. 18 REUNIAO PRELIMINAR 18.1 Em até 5 (cinco) dias Uteis, a partir da convocagdo do GESTOR DO CONTRATO, devera ser realizada reuniao preliminar para cumprimento do disposto a seguir: a) o BNDES deve disponibilizar a CONTRATADA as informagGes necessarias ao inicio da execucao do servigo; e b) a CONTRATADA deve apresentar a sua equipe e os TERMOS DE CONFIDENCIALIDADE (Anexos ao Processo Seletivo) assinados pela equipe indicada pela CONTRATADA e€ pelos representantes legais. 19 DOTACAO ORCAMENTARIA 19.1 Ha recursos financeiros para o pagamento a CONTRATADA.').
source_page('doc_ocs_035_2024',23,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES E yK//ʹDdZ/ Z/^K^ A. Riscos atinentes ao tempo da execução DE A Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras I S Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na BN P contratual Contratada. por culpa da serviços de suporte e orientação técnica e aplicação de execução contratual. 02. Penalidade (Ajuste de penalidades. pagamento). CÓ Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo 8 BNDES, que comprovadamente :0 repercuta no preço contratado, X observada a disciplina 16 EI contratual. 4 IT 02 2 /2 ATI/DESET Página 1 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
source_page('doc_ocs_035_2024',24,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada DE A Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. I tributário, em razão do resultado da Contratada. S ou de mudança da atividade BN P empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. CÓ e/ou do serviço. 8 :0 X 16 EI 4 IT 02 2 /2 ATI/DESET Página 2 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
source_page('doc_ocs_035_2024',25,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras DE A Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. I 02. Convocação do segundo S colocado no certame. BN P Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. CÓ custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras 8 :0 Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela X por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de 16 EI valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da 4 IT ausência de recolhimento, quantia despendida pelo 02 quando devido, sem que haja BNDES. culpa do BNDES. 2 /2 ATI/DESET Página 3 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
source_page('doc_ocs_035_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD ANEXO II – PROPOSTA I DE A S BN P CÓ 8 :0 X 16 EI 4 IT 02 2 /2 /0 08 26').
source_page('doc_ocs_035_2024',27,'7 Melhor solução para Gestão de Contratos & Redução de Custos - Telecom & TI 4 Nossa Proposta Valor Unitario Valor TTL DE A PROPOSTA COMERCIAL QTD Comentários Estudo para Aquisição de estações Tempo estimado do Projeto: 230 hrs executados durante I de Trabalho modelo HaaS 1 R$ 41.400,00 R$ 41.400,00 um periodo de 60 dias. S BN P IMPORTANTE: Para execução deste projeto estamos estimando CÓ aproximadamente 230 hrs (executadas durante um perido de 60 dias a partir da data da assinatura do contrato), com time sendo composto pelo CEO da K2A (Ex-CFO e Controller), da Diretora de Operações da K2A e de um Gerente de Projeto - PMO. 5 Condições Gerais ª Prazo de Pagamento o Os valores devidos a K2A Partners deverão ser pagos 30 dias após a entrega do projeto. ª Reajuste de Valores o Sem Reajuste ª Validade da Proposta o Esta proposta é válida por um período de 30 dias após a data da sua emissão. 8 :0 X 16 EI 4 IT 02 2 /2 /0 Av. Cauaxi, 350 5º. andar Alphaville www.k2apartners.com.br 08').
source_page_extraction_method('doc_ocs_035_2024',9,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',10,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',11,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',12,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',13,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',14,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',15,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',16,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',17,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',18,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',19,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',21,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_035_2024',22,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_035_2024','legal_service_agreement').
instance_of('c035_2024_provider','agent').
instance_of('c035_2024_customer','agent').
contract('contrato_ocs_035_2024').
plays_role('c035_2024_provider','hired_service_provider_role','contrato_ocs_035_2024').
plays_role('c035_2024_customer','service_customer_role','contrato_ocs_035_2024').
contract_metadata('contrato_ocs_035_2024','numero_ocs','035/2024').
contract_metadata_source('contrato_ocs_035_2024','numero_ocs','doc_ocs_035_2024',1).
contract_metadata('contrato_ocs_035_2024','numero_sap','4400005787').
contract_metadata_source('contrato_ocs_035_2024','numero_sap','doc_ocs_035_2024',1).
contract_metadata('contrato_ocs_035_2024','contratado','K2A PARTNERS CONSULTORIA LTDA').
contract_metadata_source('contrato_ocs_035_2024','contratado','doc_ocs_035_2024',1).
contract_metadata('contrato_ocs_035_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_035_2024','contratante','doc_ocs_035_2024',1).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005787').
clause_of('c035_2024_main_00001','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',1,'Preambulo','CONTRATO SAP Nº 4400005787').
contract_source_location('doc_ocs_035_2024',1,pages([1])).
contract_provenance('c035_2024_main_00001','doc_ocs_035_2024',paragraphs([1])).
contract_provenance_page('c035_2024_main_00001','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00002','Preambulo','DE A CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM').
clause_of('c035_2024_main_00002','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',2,'Preambulo','DE A CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM').
contract_source_location('doc_ocs_035_2024',2,pages([1])).
contract_provenance('c035_2024_main_00002','doc_ocs_035_2024',paragraphs([2])).
contract_provenance_page('c035_2024_main_00002','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00003','Preambulo','I S O BANCO NACIONAL DE BN P DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E K2A PARTNERS CONSULTORIA LTDA, NA FORMA CÓ ABAIXO:').
clause_of('c035_2024_main_00003','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',3,'Preambulo','I S O BANCO NACIONAL DE BN P DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E K2A PARTNERS CONSULTORIA LTDA, NA FORMA CÓ ABAIXO:').
contract_source_location('doc_ocs_035_2024',3,pages([1])).
contract_provenance('c035_2024_main_00003','doc_ocs_035_2024',paragraphs([3])).
contract_provenance_page('c035_2024_main_00003','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00004','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e K2A PARTNERS CONSULTORIA LTDA., com sede na Av. Cauaxi, nº 350, sala 503, Ed. Cauaxi Emp, Alphaville Centro Industrial e Empresarial, Barueri, São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 27.658.573/0001- 63, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 010/2024 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 23/01/2024, por intermédio da IP ATI/DESET nº 001/2024, de 05/01/2024, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no').
clause_of('c035_2024_main_00004','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',4,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e K2A PARTNERS CONSULTORIA LTDA., com sede na Av. Cauaxi, nº 350, sala 503, Ed. Cauaxi Emp, Alphaville Centro Industrial e Empresarial, Barueri, São Paulo, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 27.658.573/0001- 63, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 010/2024 - BNDES, com fulcro no Art. 29, inciso II, da Lei 13.303/2016. autorizado em 23/01/2024, por intermédio da IP ATI/DESET nº 001/2024, de 05/01/2024, conforme previsão orçamentária sob rubrica n° 3101700040, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no').
contract_source_location('doc_ocs_035_2024',4,pages([1])).
contract_provenance('c035_2024_main_00004','doc_ocs_035_2024',paragraphs([4])).
contract_provenance_page('c035_2024_main_00004','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00005','Preambulo','Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e :0 X').
clause_of('c035_2024_main_00005','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',5,'Preambulo','Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e :0 X').
contract_source_location('doc_ocs_035_2024',5,pages([1])).
contract_provenance('c035_2024_main_00005','doc_ocs_035_2024',paragraphs([5])).
contract_provenance_page('c035_2024_main_00005','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00006','Preambulo','contratado o que se contém nas Cláusulas seguintes: EI').
clause_of('c035_2024_main_00006','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',6,'Preambulo','contratado o que se contém nas Cláusulas seguintes: EI').
contract_source_location('doc_ocs_035_2024',6,pages([1])).
contract_provenance('c035_2024_main_00006','doc_ocs_035_2024',paragraphs([6])).
contract_provenance_page('c035_2024_main_00006','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00007','Preambulo','IT').
clause_of('c035_2024_main_00007','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',7,'Preambulo','IT').
contract_source_location('doc_ocs_035_2024',7,pages([1])).
contract_provenance('c035_2024_main_00007','doc_ocs_035_2024',paragraphs([7])).
contract_provenance_page('c035_2024_main_00007','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00008','1. OBJETO','1. OBJETO: Prestação de serviços de consultoria para elaboração de estudo para a futura contratação de estações de trabalho na modalidade de serviço, para uso interno 2 /2 /0').
clause_of('c035_2024_main_00008','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',8,'1. OBJETO','1. OBJETO: Prestação de serviços de consultoria para elaboração de estudo para a futura contratação de estações de trabalho na modalidade de serviço, para uso interno 2 /2 /0').
contract_source_location('doc_ocs_035_2024',8,pages([1])).
contract_provenance('c035_2024_main_00008','doc_ocs_035_2024',paragraphs([8])).
contract_provenance_page('c035_2024_main_00008','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00009','1. OBJETO','no BNDES nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c035_2024_main_00009','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',9,'1. OBJETO','no BNDES nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_035_2024',9,pages([2])).
contract_provenance('c035_2024_main_00009','doc_ocs_035_2024',paragraphs([9])).
contract_provenance_page('c035_2024_main_00009','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00010','1. OBJETO','DE A').
clause_of('c035_2024_main_00010','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',10,'1. OBJETO','DE A').
contract_source_location('doc_ocs_035_2024',10,pages([2])).
contract_provenance('c035_2024_main_00010','doc_ocs_035_2024',paragraphs([10])).
contract_provenance_page('c035_2024_main_00010','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00011','2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 41.400,00 (quarenta e um mil reais e quatrocentos reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim').
clause_of('c035_2024_main_00011','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',11,'2. PREÇO','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor global de R$ 41.400,00 (quarenta e um mil reais e quatrocentos reais). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim').
contract_source_location('doc_ocs_035_2024',11,pages([2])).
contract_provenance('c035_2024_main_00011','doc_ocs_035_2024',paragraphs([11])).
contract_provenance_page('c035_2024_main_00011','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00012','2. PREÇO','I S como os tributos, inclusive contribuições fiscais e parafiscais. BN P').
clause_of('c035_2024_main_00012','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',12,'2. PREÇO','I S como os tributos, inclusive contribuições fiscais e parafiscais. BN P').
contract_source_location('doc_ocs_035_2024',12,pages([2])).
contract_provenance('c035_2024_main_00012','doc_ocs_035_2024',paragraphs([12])).
contract_provenance_page('c035_2024_main_00012','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00013','3. VIGÊNCIA','3. VIGÊNCIA: CÓ O presente Contrato terá duração de 60 (sessenta) dias, a contar da data de sua assinatura, podendo ser prorrogado, por intermédio de aditivo epistolar, a critério do BNDES, até a completa execução de seu respectivo escopo.').
clause_of('c035_2024_main_00013','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',13,'3. VIGÊNCIA','3. VIGÊNCIA: CÓ O presente Contrato terá duração de 60 (sessenta) dias, a contar da data de sua assinatura, podendo ser prorrogado, por intermédio de aditivo epistolar, a critério do BNDES, até a completa execução de seu respectivo escopo.').
contract_source_location('doc_ocs_035_2024',13,pages([2])).
contract_provenance('c035_2024_main_00013','doc_ocs_035_2024',paragraphs([13])).
contract_provenance_page('c035_2024_main_00013','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00014','4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c035_2024_main_00014','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',14,'4. PAGAMENTO','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_035_2024',14,pages([2])).
contract_provenance('c035_2024_main_00014','doc_ocs_035_2024',paragraphs([14])).
contract_provenance_page('c035_2024_main_00014','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00015','4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento,').
clause_of('c035_2024_main_00015','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',15,'4. PAGAMENTO','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento,').
contract_source_location('doc_ocs_035_2024',15,pages([2])).
contract_provenance('c035_2024_main_00015','doc_ocs_035_2024',paragraphs([15])).
contract_provenance_page('c035_2024_main_00015','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00016','4. PAGAMENTO','pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse :0 X').
clause_of('c035_2024_main_00016','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',16,'4. PAGAMENTO','pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse :0 X').
contract_source_location('doc_ocs_035_2024',16,pages([2])).
contract_provenance('c035_2024_main_00016','doc_ocs_035_2024',paragraphs([16])).
contract_provenance_page('c035_2024_main_00016','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00017','4. PAGAMENTO','CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o EI').
clause_of('c035_2024_main_00017','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',17,'4. PAGAMENTO','CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o EI').
contract_source_location('doc_ocs_035_2024',17,pages([2])).
contract_provenance('c035_2024_main_00017','doc_ocs_035_2024',paragraphs([17])).
contract_provenance_page('c035_2024_main_00017','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00018','4. PAGAMENTO','documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. IT').
clause_of('c035_2024_main_00018','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',18,'4. PAGAMENTO','documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. IT').
contract_source_location('doc_ocs_035_2024',18,pages([2])).
contract_provenance('c035_2024_main_00018','doc_ocs_035_2024',paragraphs([18])).
contract_provenance_page('c035_2024_main_00018','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00019','4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o /2').
clause_of('c035_2024_main_00019','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',19,'4. PAGAMENTO','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o /2').
contract_source_location('doc_ocs_035_2024',19,pages([2])).
contract_provenance('c035_2024_main_00019','doc_ocs_035_2024',paragraphs([19])).
contract_provenance_page('c035_2024_main_00019','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00020','4. PAGAMENTO','documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou /0').
clause_of('c035_2024_main_00020','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',20,'4. PAGAMENTO','documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou /0').
contract_source_location('doc_ocs_035_2024',20,pages([2])).
contract_provenance('c035_2024_main_00020','doc_ocs_035_2024',paragraphs([20])).
contract_provenance_page('c035_2024_main_00020','doc_ocs_035_2024',pages([2])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00021','4. PAGAMENTO','protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c035_2024_main_00021','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',21,'4. PAGAMENTO','protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_035_2024',21,pages([3])).
contract_provenance('c035_2024_main_00021','doc_ocs_035_2024',paragraphs([21])).
contract_provenance_page('c035_2024_main_00021','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00022','4. PAGAMENTO','DE A').
clause_of('c035_2024_main_00022','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',22,'4. PAGAMENTO','DE A').
contract_source_location('doc_ocs_035_2024',22,pages([3])).
contract_provenance('c035_2024_main_00022','doc_ocs_035_2024',paragraphs([22])).
contract_provenance_page('c035_2024_main_00022','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00023','5. PENALIDADES','5. PENALIDADES:').
clause_of('c035_2024_main_00023','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',23,'5. PENALIDADES','5. PENALIDADES:').
contract_source_location('doc_ocs_035_2024',23,pages([3])).
contract_provenance('c035_2024_main_00023','doc_ocs_035_2024',paragraphs([23])).
contract_provenance_page('c035_2024_main_00023','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00024','5. PENALIDADES','I S Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a BN P CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: CÓ').
clause_of('c035_2024_main_00024','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',24,'5. PENALIDADES','I S Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a BN P CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: CÓ').
contract_source_location('doc_ocs_035_2024',24,pages([3])).
contract_provenance('c035_2024_main_00024','doc_ocs_035_2024',paragraphs([24])).
contract_provenance_page('c035_2024_main_00024','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00025','5. PENALIDADES','I. advertência;').
clause_of('c035_2024_main_00025','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',25,'5. PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_035_2024',25,pages([3])).
contract_provenance('c035_2024_main_00025','doc_ocs_035_2024',paragraphs([25])).
contract_provenance_page('c035_2024_main_00025','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00026','5. PENALIDADES','II. multa, no valor de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO; a. o valor total das multas aplicadas não ultrapassará o limite de 30% (trinta por cento) do valor global do CONTRATO; e').
clause_of('c035_2024_main_00026','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',26,'5. PENALIDADES','II. multa, no valor de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor total do CONTRATO; a. o valor total das multas aplicadas não ultrapassará o limite de 30% (trinta por cento) do valor global do CONTRATO; e').
contract_source_location('doc_ocs_035_2024',26,pages([3])).
contract_provenance('c035_2024_main_00026','doc_ocs_035_2024',paragraphs([26])).
contract_provenance_page('c035_2024_main_00026','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00027','5. PENALIDADES','III. suspensão do direito de participar de processo seletivo e de contratar com o BNDES, pelo prazo de até 2 (dois) anos.').
clause_of('c035_2024_main_00027','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',27,'5. PENALIDADES','III. suspensão do direito de participar de processo seletivo e de contratar com o BNDES, pelo prazo de até 2 (dois) anos.').
contract_source_location('doc_ocs_035_2024',27,pages([3])).
contract_provenance('c035_2024_main_00027','doc_ocs_035_2024',paragraphs([27])).
contract_provenance_page('c035_2024_main_00027','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00028','5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c035_2024_main_00028','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',28,'5. PENALIDADES','5.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_035_2024',28,pages([3])).
contract_provenance('c035_2024_main_00028','doc_ocs_035_2024',paragraphs([28])).
contract_provenance_page('c035_2024_main_00028','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00029','5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c035_2024_main_00029','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',29,'5. PENALIDADES','5.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_035_2024',29,pages([3])).
contract_provenance('c035_2024_main_00029','doc_ocs_035_2024',paragraphs([29])).
contract_provenance_page('c035_2024_main_00029','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00030','5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. :0 X').
clause_of('c035_2024_main_00030','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',30,'5. PENALIDADES','5.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. :0 X').
contract_source_location('doc_ocs_035_2024',30,pages([3])).
contract_provenance('c035_2024_main_00030','doc_ocs_035_2024',paragraphs([30])).
contract_provenance_page('c035_2024_main_00030','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00031','5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais EI').
clause_of('c035_2024_main_00031','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',31,'5. PENALIDADES','5.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais EI').
contract_source_location('doc_ocs_035_2024',31,pages([3])).
contract_provenance('c035_2024_main_00031','doc_ocs_035_2024',paragraphs([31])).
contract_provenance_page('c035_2024_main_00031','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00032','5. PENALIDADES','penalidades. IT').
clause_of('c035_2024_main_00032','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',32,'5. PENALIDADES','penalidades. IT').
contract_source_location('doc_ocs_035_2024',32,pages([3])).
contract_provenance('c035_2024_main_00032','doc_ocs_035_2024',paragraphs([32])).
contract_provenance_page('c035_2024_main_00032','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00033','5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança /2').
clause_of('c035_2024_main_00033','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',33,'5. PENALIDADES','5.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança /2').
contract_source_location('doc_ocs_035_2024',33,pages([3])).
contract_provenance('c035_2024_main_00033','doc_ocs_035_2024',paragraphs([33])).
contract_provenance_page('c035_2024_main_00033','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00034','5. PENALIDADES','judicial da diferença eventualmente não coberta pelos mencionados créditos. /0').
clause_of('c035_2024_main_00034','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',34,'5. PENALIDADES','judicial da diferença eventualmente não coberta pelos mencionados créditos. /0').
contract_source_location('doc_ocs_035_2024',34,pages([3])).
contract_provenance('c035_2024_main_00034','doc_ocs_035_2024',paragraphs([34])).
contract_provenance_page('c035_2024_main_00034','doc_ocs_035_2024',pages([3])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00035','5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c035_2024_main_00035','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',35,'5. PENALIDADES','5.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_035_2024',35,pages([4])).
contract_provenance('c035_2024_main_00035','doc_ocs_035_2024',paragraphs([35])).
contract_provenance_page('c035_2024_main_00035','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00036','5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira,').
clause_of('c035_2024_main_00036','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',36,'5. PENALIDADES','5.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira,').
contract_source_location('doc_ocs_035_2024',36,pages([4])).
contract_provenance('c035_2024_main_00036','doc_ocs_035_2024',paragraphs([36])).
contract_provenance_page('c035_2024_main_00036','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00037','5. PENALIDADES','DE A observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c035_2024_main_00037','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',37,'5. PENALIDADES','DE A observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_035_2024',37,pages([4])).
contract_provenance('c035_2024_main_00037','doc_ocs_035_2024',paragraphs([37])).
contract_provenance_page('c035_2024_main_00037','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00038','5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às').
clause_of('c035_2024_main_00038','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',38,'5. PENALIDADES','5.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às').
contract_source_location('doc_ocs_035_2024',38,pages([4])).
contract_provenance('c035_2024_main_00038','doc_ocs_035_2024',paragraphs([38])).
contract_provenance_page('c035_2024_main_00038','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00039','5. PENALIDADES','I S sociedades ou profissionais que: BN P').
clause_of('c035_2024_main_00039','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',39,'5. PENALIDADES','I S sociedades ou profissionais que: BN P').
contract_source_location('doc_ocs_035_2024',39,pages([4])).
contract_provenance('c035_2024_main_00039','doc_ocs_035_2024',paragraphs([39])).
contract_provenance_page('c035_2024_main_00039','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00040','5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c035_2024_main_00040','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',40,'5. PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_035_2024',40,pages([4])).
contract_provenance('c035_2024_main_00040','doc_ocs_035_2024',paragraphs([40])).
contract_provenance_page('c035_2024_main_00040','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00041','5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; CÓ').
clause_of('c035_2024_main_00041','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',41,'5. PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; CÓ').
contract_source_location('doc_ocs_035_2024',41,pages([4])).
contract_provenance('c035_2024_main_00041','doc_ocs_035_2024',paragraphs([41])).
contract_provenance_page('c035_2024_main_00041','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00042','5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c035_2024_main_00042','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',42,'5. PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_035_2024',42,pages([4])).
contract_provenance('c035_2024_main_00042','doc_ocs_035_2024',paragraphs([42])).
contract_provenance_page('c035_2024_main_00042','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00043','6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c035_2024_main_00043','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',43,'6. EXTINÇÃO','6. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_035_2024',43,pages([4])).
contract_provenance('c035_2024_main_00043','doc_ocs_035_2024',paragraphs([43])).
contract_provenance_page('c035_2024_main_00043','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00044','6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c035_2024_main_00044','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',44,'6. EXTINÇÃO','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_035_2024',44,pages([4])).
contract_provenance('c035_2024_main_00044','doc_ocs_035_2024',paragraphs([44])).
contract_provenance_page('c035_2024_main_00044','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00045','6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c035_2024_main_00045','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',45,'6. EXTINÇÃO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_035_2024',45,pages([4])).
contract_provenance('c035_2024_main_00045','doc_ocs_035_2024',paragraphs([45])).
contract_provenance_page('c035_2024_main_00045','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00046','6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c035_2024_main_00046','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',46,'6. EXTINÇÃO','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_035_2024',46,pages([4])).
contract_provenance('c035_2024_main_00046','doc_ocs_035_2024',paragraphs([46])).
contract_provenance_page('c035_2024_main_00046','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00047','6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c035_2024_main_00047','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',47,'6. EXTINÇÃO','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_035_2024',47,pages([4])).
contract_provenance('c035_2024_main_00047','doc_ocs_035_2024',paragraphs([47])).
contract_provenance_page('c035_2024_main_00047','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00048','6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas').
clause_of('c035_2024_main_00048','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',48,'6. EXTINÇÃO','V. caso a CONTRATADA perca uma das condições de habilitação exigidas').
contract_source_location('doc_ocs_035_2024',48,pages([4])).
contract_provenance('c035_2024_main_00048','doc_ocs_035_2024',paragraphs([48])).
contract_provenance_page('c035_2024_main_00048','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00049','6. EXTINÇÃO','quando da contratação; :0 X').
clause_of('c035_2024_main_00049','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',49,'6. EXTINÇÃO','quando da contratação; :0 X').
contract_source_location('doc_ocs_035_2024',49,pages([4])).
contract_provenance('c035_2024_main_00049','doc_ocs_035_2024',paragraphs([49])).
contract_provenance_page('c035_2024_main_00049','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00050','6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou EI').
clause_of('c035_2024_main_00050','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',50,'6. EXTINÇÃO','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou EI').
contract_source_location('doc_ocs_035_2024',50,pages([4])).
contract_provenance('c035_2024_main_00050','doc_ocs_035_2024',paragraphs([50])).
contract_provenance_page('c035_2024_main_00050','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00051','6. EXTINÇÃO','pelo Distrito Federal;').
clause_of('c035_2024_main_00051','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',51,'6. EXTINÇÃO','pelo Distrito Federal;').
contract_source_location('doc_ocs_035_2024',51,pages([4])).
contract_provenance('c035_2024_main_00051','doc_ocs_035_2024',paragraphs([51])).
contract_provenance_page('c035_2024_main_00051','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00052','6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar IT').
clause_of('c035_2024_main_00052','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',52,'6. EXTINÇÃO','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar IT').
contract_source_location('doc_ocs_035_2024',52,pages([4])).
contract_provenance('c035_2024_main_00052','doc_ocs_035_2024',paragraphs([52])).
contract_provenance_page('c035_2024_main_00052','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00053','6. EXTINÇÃO','com o BNDES; 2 /2 /0').
clause_of('c035_2024_main_00053','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',53,'6. EXTINÇÃO','com o BNDES; 2 /2 /0').
contract_source_location('doc_ocs_035_2024',53,pages([4])).
contract_provenance('c035_2024_main_00053','doc_ocs_035_2024',paragraphs([53])).
contract_provenance_page('c035_2024_main_00053','doc_ocs_035_2024',pages([4])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00054','6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c035_2024_main_00054','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',54,'6. EXTINÇÃO','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_035_2024',54,pages([5])).
contract_provenance('c035_2024_main_00054','doc_ocs_035_2024',paragraphs([54])).
contract_provenance_page('c035_2024_main_00054','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00055','6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c035_2024_main_00055','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',55,'6. EXTINÇÃO','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_035_2024',55,pages([5])).
contract_provenance('c035_2024_main_00055','doc_ocs_035_2024',paragraphs([55])).
contract_provenance_page('c035_2024_main_00055','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00056','6. EXTINÇÃO','DE A').
clause_of('c035_2024_main_00056','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',56,'6. EXTINÇÃO','DE A').
contract_source_location('doc_ocs_035_2024',56,pages([5])).
contract_provenance('c035_2024_main_00056','doc_ocs_035_2024',paragraphs([56])).
contract_provenance_page('c035_2024_main_00056','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00057','6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c035_2024_main_00057','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',57,'6. EXTINÇÃO','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_035_2024',57,pages([5])).
contract_provenance('c035_2024_main_00057','doc_ocs_035_2024',paragraphs([57])).
contract_provenance_page('c035_2024_main_00057','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00058','6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da').
clause_of('c035_2024_main_00058','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',58,'6. EXTINÇÃO','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da').
contract_source_location('doc_ocs_035_2024',58,pages([5])).
contract_provenance('c035_2024_main_00058','doc_ocs_035_2024',paragraphs([58])).
contract_provenance_page('c035_2024_main_00058','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00059','6. EXTINÇÃO','I S execução do objeto do CONTRATO, que caracterize a impossibilidade de BN P sua conclusão no prazo pactuado.').
clause_of('c035_2024_main_00059','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',59,'6. EXTINÇÃO','I S execução do objeto do CONTRATO, que caracterize a impossibilidade de BN P sua conclusão no prazo pactuado.').
contract_source_location('doc_ocs_035_2024',59,pages([5])).
contract_provenance('c035_2024_main_00059','doc_ocs_035_2024',paragraphs([59])).
contract_provenance_page('c035_2024_main_00059','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00060','6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CÓ Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c035_2024_main_00060','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',60,'6. EXTINÇÃO','6.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente CÓ Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_035_2024',60,pages([5])).
contract_provenance('c035_2024_main_00060','doc_ocs_035_2024',paragraphs([60])).
contract_provenance_page('c035_2024_main_00060','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00061','6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c035_2024_main_00061','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',61,'6. EXTINÇÃO','6.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_035_2024',61,pages([5])).
contract_provenance('c035_2024_main_00061','doc_ocs_035_2024',paragraphs([61])).
contract_provenance_page('c035_2024_main_00061','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00062','7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c035_2024_main_00062','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',62,'7. OBRIGAÇÕES DA CONTRATADA','7. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_035_2024',62,pages([5])).
contract_provenance('c035_2024_main_00062','doc_ocs_035_2024',paragraphs([62])).
contract_provenance_page('c035_2024_main_00062','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00063','7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c035_2024_main_00063','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',63,'7. OBRIGAÇÕES DA CONTRATADA','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_035_2024',63,pages([5])).
contract_provenance('c035_2024_main_00063','doc_ocs_035_2024',paragraphs([63])).
contract_provenance_page('c035_2024_main_00063','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00064','7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c035_2024_main_00064','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',64,'7. OBRIGAÇÕES DA CONTRATADA','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_035_2024',64,pages([5])).
contract_provenance('c035_2024_main_00064','doc_ocs_035_2024',paragraphs([64])).
contract_provenance_page('c035_2024_main_00064','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00065','7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c035_2024_main_00065','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',65,'7. OBRIGAÇÕES DA CONTRATADA','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_035_2024',65,pages([5])).
contract_provenance('c035_2024_main_00065','doc_ocs_035_2024',paragraphs([65])).
contract_provenance_page('c035_2024_main_00065','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00066','7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não').
clause_of('c035_2024_main_00066','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',66,'7. OBRIGAÇÕES DA CONTRATADA','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não').
contract_source_location('doc_ocs_035_2024',66,pages([5])).
contract_provenance('c035_2024_main_00066','doc_ocs_035_2024',paragraphs([66])).
contract_provenance_page('c035_2024_main_00066','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00067','7. OBRIGAÇÕES DA CONTRATADA','restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou :0 X').
clause_of('c035_2024_main_00067','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',67,'7. OBRIGAÇÕES DA CONTRATADA','restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou :0 X').
contract_source_location('doc_ocs_035_2024',67,pages([5])).
contract_provenance('c035_2024_main_00067','doc_ocs_035_2024',paragraphs([67])).
contract_provenance_page('c035_2024_main_00067','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00068','7. OBRIGAÇÕES DA CONTRATADA','pelo acompanhamento da execução por parte do Gestor do CONTRATO; EI').
clause_of('c035_2024_main_00068','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',68,'7. OBRIGAÇÕES DA CONTRATADA','pelo acompanhamento da execução por parte do Gestor do CONTRATO; EI').
contract_source_location('doc_ocs_035_2024',68,pages([5])).
contract_provenance('c035_2024_main_00068','doc_ocs_035_2024',paragraphs([68])).
contract_provenance_page('c035_2024_main_00068','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00069','7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer IT').
clause_of('c035_2024_main_00069','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',69,'7. OBRIGAÇÕES DA CONTRATADA','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer IT').
contract_source_location('doc_ocs_035_2024',69,pages([5])).
contract_provenance('c035_2024_main_00069','doc_ocs_035_2024',paragraphs([69])).
contract_provenance_page('c035_2024_main_00069','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00070','7. OBRIGAÇÕES DA CONTRATADA','momento, exigir da CONTRATADA a comprovação de sua regularidade; 2 /2 /0').
clause_of('c035_2024_main_00070','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',70,'7. OBRIGAÇÕES DA CONTRATADA','momento, exigir da CONTRATADA a comprovação de sua regularidade; 2 /2 /0').
contract_source_location('doc_ocs_035_2024',70,pages([5])).
contract_provenance('c035_2024_main_00070','doc_ocs_035_2024',paragraphs([70])).
contract_provenance_page('c035_2024_main_00070','doc_ocs_035_2024',pages([5])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00071','7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei').
clause_of('c035_2024_main_00071','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',71,'7. OBRIGAÇÕES DA CONTRATADA','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei').
contract_source_location('doc_ocs_035_2024',71,pages([6])).
contract_provenance('c035_2024_main_00071','doc_ocs_035_2024',paragraphs([71])).
contract_provenance_page('c035_2024_main_00071','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00072','7. OBRIGAÇÕES DA CONTRATADA','DE A Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c035_2024_main_00072','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',72,'7. OBRIGAÇÕES DA CONTRATADA','DE A Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_035_2024',72,pages([6])).
contract_provenance('c035_2024_main_00072','doc_ocs_035_2024',paragraphs([72])).
contract_provenance_page('c035_2024_main_00072','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00073','7. OBRIGAÇÕES DA CONTRATADA','I S').
clause_of('c035_2024_main_00073','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',73,'7. OBRIGAÇÕES DA CONTRATADA','I S').
contract_source_location('doc_ocs_035_2024',73,pages([6])).
contract_provenance('c035_2024_main_00073','doc_ocs_035_2024',paragraphs([73])).
contract_provenance_page('c035_2024_main_00073','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00074','7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do BN P CONTRATO;').
clause_of('c035_2024_main_00074','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',74,'7. OBRIGAÇÕES DA CONTRATADA','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do BN P CONTRATO;').
contract_source_location('doc_ocs_035_2024',74,pages([6])).
contract_provenance('c035_2024_main_00074','doc_ocs_035_2024',paragraphs([74])).
contract_provenance_page('c035_2024_main_00074','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00075','7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; CÓ').
clause_of('c035_2024_main_00075','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',75,'7. OBRIGAÇÕES DA CONTRATADA','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; CÓ').
contract_source_location('doc_ocs_035_2024',75,pages([6])).
contract_provenance('c035_2024_main_00075','doc_ocs_035_2024',paragraphs([75])).
contract_provenance_page('c035_2024_main_00075','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00076','7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c035_2024_main_00076','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',76,'7. OBRIGAÇÕES DA CONTRATADA','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_035_2024',76,pages([6])).
contract_provenance('c035_2024_main_00076','doc_ocs_035_2024',paragraphs([76])).
contract_provenance_page('c035_2024_main_00076','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00077','7. OBRIGAÇÕES DA CONTRATADA','X. caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c035_2024_main_00077','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',77,'7. OBRIGAÇÕES DA CONTRATADA','X. caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_035_2024',77,pages([6])).
contract_provenance('c035_2024_main_00077','doc_ocs_035_2024',paragraphs([77])).
contract_provenance_page('c035_2024_main_00077','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00078','7. OBRIGAÇÕES DA CONTRATADA','XI. observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. :0 X').
clause_of('c035_2024_main_00078','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',78,'7. OBRIGAÇÕES DA CONTRATADA','XI. observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. :0 X').
contract_source_location('doc_ocs_035_2024',78,pages([6])).
contract_provenance('c035_2024_main_00078','doc_ocs_035_2024',paragraphs([78])).
contract_provenance_page('c035_2024_main_00078','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00079','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o EI').
clause_of('c035_2024_main_00079','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',79,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o EI').
contract_source_location('doc_ocs_035_2024',79,pages([6])).
contract_provenance('c035_2024_main_00079','doc_ocs_035_2024',paragraphs([79])).
contract_provenance_page('c035_2024_main_00079','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00080','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da IT').
clause_of('c035_2024_main_00080','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',80,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da IT').
contract_source_location('doc_ocs_035_2024',80,pages([6])).
contract_provenance('c035_2024_main_00080','doc_ocs_035_2024',paragraphs([80])).
contract_provenance_page('c035_2024_main_00080','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00081','8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 2 /2 /0').
clause_of('c035_2024_main_00081','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',81,'8. CONDUTA ÉTICA DA CONTRATADA E DO BNDES','impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 2 /2 /0').
contract_source_location('doc_ocs_035_2024',81,pages([6])).
contract_provenance('c035_2024_main_00081','doc_ocs_035_2024',paragraphs([81])).
contract_provenance_page('c035_2024_main_00081','doc_ocs_035_2024',pages([6])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00082','9. GESTÃO','9. GESTÃO: Fica designado Gestora a Sra. Fernanda Pereira Goulart, Coordenadora de Serviço da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, em').
clause_of('c035_2024_main_00082','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',82,'9. GESTÃO','9. GESTÃO: Fica designado Gestora a Sra. Fernanda Pereira Goulart, Coordenadora de Serviço da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, em').
contract_source_location('doc_ocs_035_2024',82,pages([7])).
contract_provenance('c035_2024_main_00082','doc_ocs_035_2024',paragraphs([82])).
contract_provenance_page('c035_2024_main_00082','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00083','9. GESTÃO','DE A caso de ausência do gestor, o Sr. Bruno Ávila Galvão.').
clause_of('c035_2024_main_00083','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',83,'9. GESTÃO','DE A caso de ausência do gestor, o Sr. Bruno Ávila Galvão.').
contract_source_location('doc_ocs_035_2024',83,pages([7])).
contract_provenance('c035_2024_main_00083','doc_ocs_035_2024',paragraphs([83])).
contract_provenance_page('c035_2024_main_00083','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00084','9. GESTÃO','I S').
clause_of('c035_2024_main_00084','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',84,'9. GESTÃO','I S').
contract_source_location('doc_ocs_035_2024',84,pages([7])).
contract_provenance('c035_2024_main_00084','doc_ocs_035_2024',paragraphs([84])).
contract_provenance_page('c035_2024_main_00084','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00085','10. FORO','10. FORO: Cidade do Rio de Janeiro. BN P').
clause_of('c035_2024_main_00085','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',85,'10. FORO','10. FORO: Cidade do Rio de Janeiro. BN P').
contract_source_location('doc_ocs_035_2024',85,pages([7])).
contract_provenance('c035_2024_main_00085','doc_ocs_035_2024',paragraphs([85])).
contract_provenance_page('c035_2024_main_00085','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00086','11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com CÓ o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento.').
clause_of('c035_2024_main_00086','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',86,'11. DISPOSIÇÕES FINAIS','11. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com CÓ o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA, respectivamente, ANEXOS I e II a este instrumento.').
contract_source_location('doc_ocs_035_2024',86,pages([7])).
contract_provenance('c035_2024_main_00086','doc_ocs_035_2024',paragraphs([86])).
contract_provenance_page('c035_2024_main_00086','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00087','11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
clause_of('c035_2024_main_00087','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',87,'11. DISPOSIÇÕES FINAIS','11.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
contract_source_location('doc_ocs_035_2024',87,pages([7])).
contract_provenance('c035_2024_main_00087','doc_ocs_035_2024',paragraphs([87])).
contract_provenance_page('c035_2024_main_00087','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00088','11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c035_2024_main_00088','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',88,'11. DISPOSIÇÕES FINAIS','11.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_035_2024',88,pages([7])).
contract_provenance('c035_2024_main_00088','doc_ocs_035_2024',paragraphs([88])).
contract_provenance_page('c035_2024_main_00088','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00089','11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES :0 X').
clause_of('c035_2024_main_00089','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',89,'11. DISPOSIÇÕES FINAIS','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES :0 X').
contract_source_location('doc_ocs_035_2024',89,pages([7])).
contract_provenance('c035_2024_main_00089','doc_ocs_035_2024',paragraphs([89])).
contract_provenance_page('c035_2024_main_00089','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00090','11. DISPOSIÇÕES FINAIS','K2A PARTNERS CONSULTORIA LTDA EI').
clause_of('c035_2024_main_00090','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',90,'11. DISPOSIÇÕES FINAIS','K2A PARTNERS CONSULTORIA LTDA EI').
contract_source_location('doc_ocs_035_2024',90,pages([7])).
contract_provenance('c035_2024_main_00090','doc_ocs_035_2024',paragraphs([90])).
contract_provenance_page('c035_2024_main_00090','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00091','11. DISPOSIÇÕES FINAIS','Testemunhas: IT').
clause_of('c035_2024_main_00091','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',91,'11. DISPOSIÇÕES FINAIS','Testemunhas: IT').
contract_source_location('doc_ocs_035_2024',91,pages([7])).
contract_provenance('c035_2024_main_00091','doc_ocs_035_2024',paragraphs([91])).
contract_provenance_page('c035_2024_main_00091','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00092','11. DISPOSIÇÕES FINAIS','2 /2').
clause_of('c035_2024_main_00092','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',92,'11. DISPOSIÇÕES FINAIS','2 /2').
contract_source_location('doc_ocs_035_2024',92,pages([7])).
contract_provenance('c035_2024_main_00092','doc_ocs_035_2024',paragraphs([92])).
contract_provenance_page('c035_2024_main_00092','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_main_00093','11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________ /0').
clause_of('c035_2024_main_00093','contrato_ocs_035_2024').
contract_source_unit('doc_ocs_035_2024',93,'11. DISPOSIÇÕES FINAIS','_________________________________ ________________________________ /0').
contract_source_location('doc_ocs_035_2024',93,pages([7])).
contract_provenance('c035_2024_main_00093','doc_ocs_035_2024',paragraphs([93])).
contract_provenance_page('c035_2024_main_00093','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_et_00001','Preambulo','ANEXO I – PROJETO BÁSICO').
clause_of('c035_2024_et_00001','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',1,'ANEXO I – PROJETO BÁSICO').
et_source_item('et_ocs_035_2024',1,'pagina_8').
et_source_location('et_ocs_035_2024',1,pages([8])).
et_specification('et_ocs_035_2024',1,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ANEXO I – PROJETO BÁSICO').
et_provenance('c035_2024_et_00001','et_ocs_035_2024',paragraphs([1])).
et_provenance_page('c035_2024_et_00001','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00001','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00002','Preambulo','I DE A S BN P CÓ').
clause_of('c035_2024_et_00002','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',2,'I DE A S BN P CÓ').
et_source_item('et_ocs_035_2024',2,'pagina_8').
et_source_location('et_ocs_035_2024',2,pages([8])).
et_specification('et_ocs_035_2024',2,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','I DE A S BN P CÓ').
et_provenance('c035_2024_et_00002','et_ocs_035_2024',paragraphs([2])).
et_provenance_page('c035_2024_et_00002','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00002','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00003','Preambulo',':0 X').
clause_of('c035_2024_et_00003','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',3,':0 X').
et_source_item('et_ocs_035_2024',3,'pagina_8').
et_source_location('et_ocs_035_2024',3,pages([8])).
et_specification('et_ocs_035_2024',3,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item',':0 X').
et_provenance('c035_2024_et_00003','et_ocs_035_2024',paragraphs([3])).
et_provenance_page('c035_2024_et_00003','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00003','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00004','Preambulo','EI').
clause_of('c035_2024_et_00004','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',4,'EI').
et_source_item('et_ocs_035_2024',4,'pagina_8').
et_source_location('et_ocs_035_2024',4,pages([8])).
et_specification('et_ocs_035_2024',4,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','EI').
et_provenance('c035_2024_et_00004','et_ocs_035_2024',paragraphs([4])).
et_provenance_page('c035_2024_et_00004','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00004','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00005','Preambulo','IT').
clause_of('c035_2024_et_00005','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',5,'IT').
et_source_item('et_ocs_035_2024',5,'pagina_8').
et_source_location('et_ocs_035_2024',5,pages([8])).
et_specification('et_ocs_035_2024',5,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','IT').
et_provenance('c035_2024_et_00005','et_ocs_035_2024',paragraphs([5])).
et_provenance_page('c035_2024_et_00005','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00005','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00006','Preambulo','2 /2 /0').
clause_of('c035_2024_et_00006','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',6,'2 /2 /0').
et_source_item('et_ocs_035_2024',6,'pagina_8').
et_source_location('et_ocs_035_2024',6,pages([8])).
et_specification('et_ocs_035_2024',6,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2 /2 /0').
et_provenance('c035_2024_et_00006','et_ocs_035_2024',paragraphs([6])).
et_provenance_page('c035_2024_et_00006','et_ocs_035_2024',pages([8])).
et_clause_scope('c035_2024_et_00006','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00007','Preambulo','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00007','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',7,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',7,'pagina_9').
et_source_location('et_ocs_035_2024',7,pages([9])).
et_specification('et_ocs_035_2024',7,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00007','et_ocs_035_2024',paragraphs([7])).
et_provenance_page('c035_2024_et_00007','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00007','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00008','Preambulo','zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00008','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',8,'zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',8,'pagina_9').
et_source_location('et_ocs_035_2024',8,pages([9])).
et_specification('et_ocs_035_2024',8,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00008','et_ocs_035_2024',paragraphs([8])).
et_provenance_page('c035_2024_et_00008','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00008','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00009','Preambulo','PROJETO BASICO').
clause_of('c035_2024_et_00009','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',9,'PROJETO BASICO').
et_source_item('et_ocs_035_2024',9,'pagina_9').
et_source_location('et_ocs_035_2024',9,pages([9])).
et_specification('et_ocs_035_2024',9,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PROJETO BASICO').
et_provenance('c035_2024_et_00009','et_ocs_035_2024',paragraphs([9])).
et_provenance_page('c035_2024_et_00009','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00009','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00010','Preambulo','OBJETO').
clause_of('c035_2024_et_00010','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',10,'OBJETO').
et_source_item('et_ocs_035_2024',10,'pagina_9').
et_source_location('et_ocs_035_2024',10,pages([9])).
et_specification('et_ocs_035_2024',10,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','OBJETO').
et_provenance('c035_2024_et_00010','et_ocs_035_2024',paragraphs([10])).
et_provenance_page('c035_2024_et_00010','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00010','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00011','Preambulo','Contratagao de prestagao de servicos de consultoria para elaboragao de estudo para a futura contratagao de estacdes de trabalho na modalidade de servico, para uso interno no BNDES, de acordo com as normas legais e regulamentares aplicaveis a espécie e consoante especificagdes a seguir previstas.').
clause_of('c035_2024_et_00011','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',11,'Contratagao de prestagao de servicos de consultoria para elaboragao de estudo para a futura contratagao de estacdes de trabalho na modalidade de servico, para uso interno no BNDES, de acordo com as normas legais e regulamentares aplicaveis a espécie e consoante especificagdes a seguir previstas.').
et_source_item('et_ocs_035_2024',11,'pagina_9').
et_source_location('et_ocs_035_2024',11,pages([9])).
et_specification('et_ocs_035_2024',11,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Contratagao de prestagao de servicos de consultoria para elaboragao de estudo para a futura contratagao de estacdes de trabalho na modalidade de servico, para uso interno no BNDES, de acordo com as normas legais e regulamentares aplicaveis a espécie e consoante especificagdes a seguir previstas.').
et_provenance('c035_2024_et_00011','et_ocs_035_2024',paragraphs([11])).
et_provenance_page('c035_2024_et_00011','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00011','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00012','Preambulo','2 GLOSSARIO').
clause_of('c035_2024_et_00012','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',12,'2 GLOSSARIO').
et_source_item('et_ocs_035_2024',12,'pagina_9').
et_source_location('et_ocs_035_2024',12,pages([9])).
et_specification('et_ocs_035_2024',12,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2 GLOSSARIO').
et_provenance('c035_2024_et_00012','et_ocs_035_2024',paragraphs([12])).
et_provenance_page('c035_2024_et_00012','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00012','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00013','ET 2','2.1').
clause_of('c035_2024_et_00013','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',13,'2.1').
et_source_item('et_ocs_035_2024',13,'2').
et_source_location('et_ocs_035_2024',13,pages([9])).
et_specification('et_ocs_035_2024',13,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.1').
et_provenance('c035_2024_et_00013','et_ocs_035_2024',paragraphs([13])).
et_provenance_page('c035_2024_et_00013','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00013','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00014','ET 2','2.2').
clause_of('c035_2024_et_00014','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',14,'2.2').
et_source_item('et_ocs_035_2024',14,'2').
et_source_location('et_ocs_035_2024',14,pages([9])).
et_specification('et_ocs_035_2024',14,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.2').
et_provenance('c035_2024_et_00014','et_ocs_035_2024',paragraphs([14])).
et_provenance_page('c035_2024_et_00014','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00014','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00015','ET 2','2.3').
clause_of('c035_2024_et_00015','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',15,'2.3').
et_source_item('et_ocs_035_2024',15,'2').
et_source_location('et_ocs_035_2024',15,pages([9])).
et_specification('et_ocs_035_2024',15,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.3').
et_provenance('c035_2024_et_00015','et_ocs_035_2024',paragraphs([15])).
et_provenance_page('c035_2024_et_00015','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00015','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00016','ET 2','2.4').
clause_of('c035_2024_et_00016','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',16,'2.4').
et_source_item('et_ocs_035_2024',16,'2').
et_source_location('et_ocs_035_2024',16,pages([9])).
et_specification('et_ocs_035_2024',16,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.4').
et_provenance('c035_2024_et_00016','et_ocs_035_2024',paragraphs([16])).
et_provenance_page('c035_2024_et_00016','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00016','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00017','ET 2','2.5').
clause_of('c035_2024_et_00017','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',17,'2.5').
et_source_item('et_ocs_035_2024',17,'2').
et_source_location('et_ocs_035_2024',17,pages([9])).
et_specification('et_ocs_035_2024',17,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.5').
et_provenance('c035_2024_et_00017','et_ocs_035_2024',paragraphs([17])).
et_provenance_page('c035_2024_et_00017','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00017','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00018','ET 2','2.6').
clause_of('c035_2024_et_00018','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',18,'2.6').
et_source_item('et_ocs_035_2024',18,'2').
et_source_location('et_ocs_035_2024',18,pages([9])).
et_specification('et_ocs_035_2024',18,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.6').
et_provenance('c035_2024_et_00018','et_ocs_035_2024',paragraphs([18])).
et_provenance_page('c035_2024_et_00018','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00018','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00019','ET 2','2.7').
clause_of('c035_2024_et_00019','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',19,'2.7').
et_source_item('et_ocs_035_2024',19,'2').
et_source_location('et_ocs_035_2024',19,pages([9])).
et_specification('et_ocs_035_2024',19,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.7').
et_provenance('c035_2024_et_00019','et_ocs_035_2024',paragraphs([19])).
et_provenance_page('c035_2024_et_00019','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00019','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00020','ET 2','2.8').
clause_of('c035_2024_et_00020','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',20,'2.8').
et_source_item('et_ocs_035_2024',20,'2').
et_source_location('et_ocs_035_2024',20,pages([9])).
et_specification('et_ocs_035_2024',20,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.8').
et_provenance('c035_2024_et_00020','et_ocs_035_2024',paragraphs([20])).
et_provenance_page('c035_2024_et_00020','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00020','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00021','ET 2','ACEITE: ato formal emitido pelo GESTOR DO CONTRATO que atesta a conformidade dos PRODUTOS entregues pela CONTRATADA com as especificacdes técnicas previstas neste TRMO DE REFERENCIA.').
clause_of('c035_2024_et_00021','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',21,'ACEITE: ato formal emitido pelo GESTOR DO CONTRATO que atesta a conformidade dos PRODUTOS entregues pela CONTRATADA com as especificacdes técnicas previstas neste TRMO DE REFERENCIA.').
et_source_item('et_ocs_035_2024',21,'pagina_9').
et_source_location('et_ocs_035_2024',21,pages([9])).
et_specification('et_ocs_035_2024',21,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ACEITE: ato formal emitido pelo GESTOR DO CONTRATO que atesta a conformidade dos PRODUTOS entregues pela CONTRATADA com as especificacdes técnicas previstas neste TRMO DE REFERENCIA.').
et_provenance('c035_2024_et_00021','et_ocs_035_2024',paragraphs([21])).
et_provenance_page('c035_2024_et_00021','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00021','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00022','ET 2','BNDES: Banco Nacional de Desenvolvimento Econémico e Social - BNDES, empresa ptiblica dotada de personalidade juridica de direito privado e patrim6nio proprio, regida por seu Estatuto Social e pelas disposic6es legais que lhe sao aplicaveis, com sede e foro em Brasilia, Distrito Federal, e escritorio-base para este processo a Avenida Republica do Chile, n° 100, Centro, Rio de Janeiro, RJ, CEP 20.031-917, responsavel pela execucao e acompanhamento do CONTRATO.').
clause_of('c035_2024_et_00022','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',22,'BNDES: Banco Nacional de Desenvolvimento Econémico e Social - BNDES, empresa ptiblica dotada de personalidade juridica de direito privado e patrim6nio proprio, regida por seu Estatuto Social e pelas disposic6es legais que lhe sao aplicaveis, com sede e foro em Brasilia, Distrito Federal, e escritorio-base para este processo a Avenida Republica do Chile, n° 100, Centro, Rio de Janeiro, RJ, CEP 20.031-917, responsavel pela execucao e acompanhamento do CONTRATO.').
et_source_item('et_ocs_035_2024',22,'pagina_9').
et_source_location('et_ocs_035_2024',22,pages([9])).
et_specification('et_ocs_035_2024',22,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','BNDES: Banco Nacional de Desenvolvimento Econémico e Social - BNDES, empresa ptiblica dotada de personalidade juridica de direito privado e patrim6nio proprio, regida por seu Estatuto Social e pelas disposic6es legais que lhe sao aplicaveis, com sede e foro em Brasilia, Distrito Federal, e escritorio-base para este processo a Avenida Republica do Chile, n° 100, Centro, Rio de Janeiro, RJ, CEP 20.031-917, responsavel pela execucao e acompanhamento do CONTRATO.').
et_provenance('c035_2024_et_00022','et_ocs_035_2024',paragraphs([22])).
et_provenance_page('c035_2024_et_00022','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00022','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00023','ET 2','CONTRATADA: é a empresa a ser contratada para executar o servigo de consultoria para a elaboracao de estudo para a aquisigao de estagdes de trabalho para uso interno no BNDES.').
clause_of('c035_2024_et_00023','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',23,'CONTRATADA: é a empresa a ser contratada para executar o servigo de consultoria para a elaboracao de estudo para a aquisigao de estagdes de trabalho para uso interno no BNDES.').
et_source_item('et_ocs_035_2024',23,'pagina_9').
et_source_location('et_ocs_035_2024',23,pages([9])).
et_specification('et_ocs_035_2024',23,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','CONTRATADA: é a empresa a ser contratada para executar o servigo de consultoria para a elaboracao de estudo para a aquisigao de estagdes de trabalho para uso interno no BNDES.').
et_provenance('c035_2024_et_00023','et_ocs_035_2024',paragraphs([23])).
et_provenance_page('c035_2024_et_00023','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00023','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00024','ET 2','CONTRATO: é€ 0 contrato de prestagao de servico de consultoria.').
clause_of('c035_2024_et_00024','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',24,'CONTRATO: é€ 0 contrato de prestagao de servico de consultoria.').
et_source_item('et_ocs_035_2024',24,'pagina_9').
et_source_location('et_ocs_035_2024',24,pages([9])).
et_specification('et_ocs_035_2024',24,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','CONTRATO: é€ 0 contrato de prestagao de servico de consultoria.').
et_provenance('c035_2024_et_00024','et_ocs_035_2024',paragraphs([24])).
et_provenance_page('c035_2024_et_00024','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00024','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00025','ET 2','Desktop como Servico - Desktop as a Service (DaaS): 6 um servigo que fornece aos usuarios um ambiente de desktop virtualizado sob demanda, fornecido a partir de um local hospedado remotamente, em geral virtualizado em ambiente de computagao em nuvem. Este servigo inclui o provisionamento do ambiente, o fornecimento de patches e manutengao dos recursos para suportar a carga de trabalho do usuario. Esse nao é objetivo do estudo em tela.').
clause_of('c035_2024_et_00025','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',25,'Desktop como Servico - Desktop as a Service (DaaS): 6 um servigo que fornece aos usuarios um ambiente de desktop virtualizado sob demanda, fornecido a partir de um local hospedado remotamente, em geral virtualizado em ambiente de computagao em nuvem. Este servigo inclui o provisionamento do ambiente, o fornecimento de patches e manutengao dos recursos para suportar a carga de trabalho do usuario. Esse nao é objetivo do estudo em tela.').
et_source_item('et_ocs_035_2024',25,'pagina_9').
et_source_location('et_ocs_035_2024',25,pages([9])).
et_specification('et_ocs_035_2024',25,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Desktop como Servico - Desktop as a Service (DaaS): 6 um servigo que fornece aos usuarios um ambiente de desktop virtualizado sob demanda, fornecido a partir de um local hospedado remotamente, em geral virtualizado em ambiente de computagao em nuvem. Este servigo inclui o provisionamento do ambiente, o fornecimento de patches e manutengao dos recursos para suportar a carga de trabalho do usuario. Esse nao é objetivo do estudo em tela.').
et_provenance('c035_2024_et_00025','et_ocs_035_2024',paragraphs([25])).
et_provenance_page('c035_2024_et_00025','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00025','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00026','ET 2','GESTOR DO CONTRATO: empregado designado pelo Sistema BNDES, responsavel pelo recebimento dos PRODUTOS, pela comprovagao da adequagao técnica do objeto do CONTRATO e pelo atestado de cumprimento de sua execucao.').
clause_of('c035_2024_et_00026','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',26,'GESTOR DO CONTRATO: empregado designado pelo Sistema BNDES, responsavel pelo recebimento dos PRODUTOS, pela comprovagao da adequagao técnica do objeto do CONTRATO e pelo atestado de cumprimento de sua execucao.').
et_source_item('et_ocs_035_2024',26,'pagina_9').
et_source_location('et_ocs_035_2024',26,pages([9])).
et_specification('et_ocs_035_2024',26,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','GESTOR DO CONTRATO: empregado designado pelo Sistema BNDES, responsavel pelo recebimento dos PRODUTOS, pela comprovagao da adequagao técnica do objeto do CONTRATO e pelo atestado de cumprimento de sua execucao.').
et_provenance('c035_2024_et_00026','et_ocs_035_2024',paragraphs([26])).
et_provenance_page('c035_2024_et_00026','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00026','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00027','ET 2','IPCA: {ndice Nacional de Precos ao Consumidor Amplo, calculado pelo Instituto Brasileiro de Geografia e Estatistica (IBGE).').
clause_of('c035_2024_et_00027','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',27,'IPCA: {ndice Nacional de Precos ao Consumidor Amplo, calculado pelo Instituto Brasileiro de Geografia e Estatistica (IBGE).').
et_source_item('et_ocs_035_2024',27,'pagina_9').
et_source_location('et_ocs_035_2024',27,pages([9])).
et_specification('et_ocs_035_2024',27,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','IPCA: {ndice Nacional de Precos ao Consumidor Amplo, calculado pelo Instituto Brasileiro de Geografia e Estatistica (IBGE).').
et_provenance('c035_2024_et_00027','et_ocs_035_2024',paragraphs([27])).
et_provenance_page('c035_2024_et_00027','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00027','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00028','ET 2','PARTICIPANTE: é a entidade participante do processo seletivo.').
clause_of('c035_2024_et_00028','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',28,'PARTICIPANTE: é a entidade participante do processo seletivo.').
et_source_item('et_ocs_035_2024',28,'pagina_9').
et_source_location('et_ocs_035_2024',28,pages([9])).
et_specification('et_ocs_035_2024',28,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PARTICIPANTE: é a entidade participante do processo seletivo.').
et_provenance('c035_2024_et_00028','et_ocs_035_2024',paragraphs([28])).
et_provenance_page('c035_2024_et_00028','et_ocs_035_2024',pages([9])).
et_clause_scope('c035_2024_et_00028','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00029','ET 2','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00029','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',29,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',29,'pagina_10').
et_source_location('et_ocs_035_2024',29,pages([10])).
et_specification('et_ocs_035_2024',29,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00029','et_ocs_035_2024',paragraphs([29])).
et_provenance_page('c035_2024_et_00029','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00029','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00030','ET 2','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00030','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',30,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',30,'pagina_10').
et_source_location('et_ocs_035_2024',30,pages([10])).
et_specification('et_ocs_035_2024',30,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00030','et_ocs_035_2024',paragraphs([30])).
et_provenance_page('c035_2024_et_00030','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00030','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00031','ET 2','2.9').
clause_of('c035_2024_et_00031','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',31,'2.9').
et_source_item('et_ocs_035_2024',31,'2').
et_source_location('et_ocs_035_2024',31,pages([10])).
et_specification('et_ocs_035_2024',31,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.9').
et_provenance('c035_2024_et_00031','et_ocs_035_2024',paragraphs([31])).
et_provenance_page('c035_2024_et_00031','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00031','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00032','ET 2.1','2.10').
clause_of('c035_2024_et_00032','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',32,'2.10').
et_source_item('et_ocs_035_2024',32,'2.1').
et_source_location('et_ocs_035_2024',32,pages([10])).
et_specification('et_ocs_035_2024',32,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.10').
et_provenance('c035_2024_et_00032','et_ocs_035_2024',paragraphs([32])).
et_provenance_page('c035_2024_et_00032','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00032','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00033','ET 2.1','2.11').
clause_of('c035_2024_et_00033','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',33,'2.11').
et_source_item('et_ocs_035_2024',33,'2.1').
et_source_location('et_ocs_035_2024',33,pages([10])).
et_specification('et_ocs_035_2024',33,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.11').
et_provenance('c035_2024_et_00033','et_ocs_035_2024',paragraphs([33])).
et_provenance_page('c035_2024_et_00033','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00033','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00034','ET 2.1','2.12').
clause_of('c035_2024_et_00034','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',34,'2.12').
et_source_item('et_ocs_035_2024',34,'2.1').
et_source_location('et_ocs_035_2024',34,pages([10])).
et_specification('et_ocs_035_2024',34,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.12').
et_provenance('c035_2024_et_00034','et_ocs_035_2024',paragraphs([34])).
et_provenance_page('c035_2024_et_00034','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00034','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00035','ET 2.1','2.13').
clause_of('c035_2024_et_00035','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',35,'2.13').
et_source_item('et_ocs_035_2024',35,'2.1').
et_source_location('et_ocs_035_2024',35,pages([10])).
et_specification('et_ocs_035_2024',35,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.13').
et_provenance('c035_2024_et_00035','et_ocs_035_2024',paragraphs([35])).
et_provenance_page('c035_2024_et_00035','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00035','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00036','ET 2.1','2.14').
clause_of('c035_2024_et_00036','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',36,'2.14').
et_source_item('et_ocs_035_2024',36,'2.1').
et_source_location('et_ocs_035_2024',36,pages([10])).
et_specification('et_ocs_035_2024',36,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.14').
et_provenance('c035_2024_et_00036','et_ocs_035_2024',paragraphs([36])).
et_provenance_page('c035_2024_et_00036','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00036','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00037','ET 2.1','2.15').
clause_of('c035_2024_et_00037','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',37,'2.15').
et_source_item('et_ocs_035_2024',37,'2.1').
et_source_location('et_ocs_035_2024',37,pages([10])).
et_specification('et_ocs_035_2024',37,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','2.15').
et_provenance('c035_2024_et_00037','et_ocs_035_2024',paragraphs([37])).
et_provenance_page('c035_2024_et_00037','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00037','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00038','ET 2.1','PC as a Service (PCaaS): 6 uma modalidade de contratagéo em que o pagamento da estacao de trabalho disponibilizada é realizado por uma taxa mensal por usudrio para ter acesso a estacao de trabalho configurada e gerenciada. Essa modalidade se baseia no fornecimento do equipamento acrescido da prestagdo do servigo de suporte de configuragdo e outros servigos de suporte ao equipamento. Essa modalidade é diferente do Desktop as a Service (DaaS).').
clause_of('c035_2024_et_00038','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',38,'PC as a Service (PCaaS): 6 uma modalidade de contratagéo em que o pagamento da estacao de trabalho disponibilizada é realizado por uma taxa mensal por usudrio para ter acesso a estacao de trabalho configurada e gerenciada. Essa modalidade se baseia no fornecimento do equipamento acrescido da prestagdo do servigo de suporte de configuragdo e outros servigos de suporte ao equipamento. Essa modalidade é diferente do Desktop as a Service (DaaS).').
et_source_item('et_ocs_035_2024',38,'pagina_10').
et_source_location('et_ocs_035_2024',38,pages([10])).
et_specification('et_ocs_035_2024',38,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PC as a Service (PCaaS): 6 uma modalidade de contratagéo em que o pagamento da estacao de trabalho disponibilizada é realizado por uma taxa mensal por usudrio para ter acesso a estacao de trabalho configurada e gerenciada. Essa modalidade se baseia no fornecimento do equipamento acrescido da prestagdo do servigo de suporte de configuragdo e outros servigos de suporte ao equipamento. Essa modalidade é diferente do Desktop as a Service (DaaS).').
et_provenance('c035_2024_et_00038','et_ocs_035_2024',paragraphs([38])).
et_provenance_page('c035_2024_et_00038','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00038','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00039','ET 2.1','PROJETO: para fins dos servigos contratados, compreende a elaboragao dos PRODUTOS especificados neste TERMO DE REFERENCIA.').
clause_of('c035_2024_et_00039','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',39,'PROJETO: para fins dos servigos contratados, compreende a elaboragao dos PRODUTOS especificados neste TERMO DE REFERENCIA.').
et_source_item('et_ocs_035_2024',39,'pagina_10').
et_source_location('et_ocs_035_2024',39,pages([10])).
et_specification('et_ocs_035_2024',39,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PROJETO: para fins dos servigos contratados, compreende a elaboragao dos PRODUTOS especificados neste TERMO DE REFERENCIA.').
et_provenance('c035_2024_et_00039','et_ocs_035_2024',paragraphs([39])).
et_provenance_page('c035_2024_et_00039','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00039','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00040','ET 2.1','PRODUTOS: sao os resultados dos servigos a serem entregues ao BNDES, sob a forma de relatérios, especificados neste TERMO DE REFERENCIA.').
clause_of('c035_2024_et_00040','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',40,'PRODUTOS: sao os resultados dos servigos a serem entregues ao BNDES, sob a forma de relatérios, especificados neste TERMO DE REFERENCIA.').
et_source_item('et_ocs_035_2024',40,'pagina_10').
et_source_location('et_ocs_035_2024',40,pages([10])).
et_specification('et_ocs_035_2024',40,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PRODUTOS: sao os resultados dos servigos a serem entregues ao BNDES, sob a forma de relatérios, especificados neste TERMO DE REFERENCIA.').
et_provenance('c035_2024_et_00040','et_ocs_035_2024',paragraphs([40])).
et_provenance_page('c035_2024_et_00040','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00040','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00041','ET 2.1','RECEBIMENTO DEFINITIVO: é 0 ateste pelo GESTOR DO CONTRATO, da entrega de todos os PRODUTOS pela CONTRATADA, de acordo com os servicos especificados neste TERMO DE REFERENCIA.').
clause_of('c035_2024_et_00041','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',41,'RECEBIMENTO DEFINITIVO: é 0 ateste pelo GESTOR DO CONTRATO, da entrega de todos os PRODUTOS pela CONTRATADA, de acordo com os servicos especificados neste TERMO DE REFERENCIA.').
et_source_item('et_ocs_035_2024',41,'pagina_10').
et_source_location('et_ocs_035_2024',41,pages([10])).
et_specification('et_ocs_035_2024',41,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','RECEBIMENTO DEFINITIVO: é 0 ateste pelo GESTOR DO CONTRATO, da entrega de todos os PRODUTOS pela CONTRATADA, de acordo com os servicos especificados neste TERMO DE REFERENCIA.').
et_provenance('c035_2024_et_00041','et_ocs_035_2024',paragraphs([41])).
et_provenance_page('c035_2024_et_00041','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00041','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00042','ET 2.1','RECIBO: ato formal emitido pelo GESTOR DO CONTRATO que atesta a entrega do PRODUTO. pela CONTRATADA, para posterior verificagao da sua conformidade com as especificagdes técnicas previstas neste TERMO DE REFERENCIA.').
clause_of('c035_2024_et_00042','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',42,'RECIBO: ato formal emitido pelo GESTOR DO CONTRATO que atesta a entrega do PRODUTO. pela CONTRATADA, para posterior verificagao da sua conformidade com as especificagdes técnicas previstas neste TERMO DE REFERENCIA.').
et_source_item('et_ocs_035_2024',42,'pagina_10').
et_source_location('et_ocs_035_2024',42,pages([10])).
et_specification('et_ocs_035_2024',42,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','RECIBO: ato formal emitido pelo GESTOR DO CONTRATO que atesta a entrega do PRODUTO. pela CONTRATADA, para posterior verificagao da sua conformidade com as especificagdes técnicas previstas neste TERMO DE REFERENCIA.').
et_provenance('c035_2024_et_00042','et_ocs_035_2024',paragraphs([42])).
et_provenance_page('c035_2024_et_00042','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00042','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00043','ET 2.1','TCU: O Tribunal de Contas da Uniao (TCU) 6rgao previsto em Constituigao Federal que exerce a_ fiscalizagao contdbil, financeira, orgamentaria, operacional e patrimonial da Unido e das entidades da administragao direta e administracao indireta.').
clause_of('c035_2024_et_00043','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',43,'TCU: O Tribunal de Contas da Uniao (TCU) 6rgao previsto em Constituigao Federal que exerce a_ fiscalizagao contdbil, financeira, orgamentaria, operacional e patrimonial da Unido e das entidades da administragao direta e administracao indireta.').
et_source_item('et_ocs_035_2024',43,'pagina_10').
et_source_location('et_ocs_035_2024',43,pages([10])).
et_specification('et_ocs_035_2024',43,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','TCU: O Tribunal de Contas da Uniao (TCU) 6rgao previsto em Constituigao Federal que exerce a_ fiscalizagao contdbil, financeira, orgamentaria, operacional e patrimonial da Unido e das entidades da administragao direta e administracao indireta.').
et_provenance('c035_2024_et_00043','et_ocs_035_2024',paragraphs([43])).
et_provenance_page('c035_2024_et_00043','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00043','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00044','ET 2.1','TCE: Tribunal de Contas de Estados Orgdos presentes em cada Unidade da Federagdo responsavel por fiscalizar os aspectos contabil, financeiro, orgamentario, operacional e patrimonial dos Estados e das entidades da administragao direta e administragao indireta vinculados aos Estados.').
clause_of('c035_2024_et_00044','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',44,'TCE: Tribunal de Contas de Estados Orgdos presentes em cada Unidade da Federagdo responsavel por fiscalizar os aspectos contabil, financeiro, orgamentario, operacional e patrimonial dos Estados e das entidades da administragao direta e administragao indireta vinculados aos Estados.').
et_source_item('et_ocs_035_2024',44,'pagina_10').
et_source_location('et_ocs_035_2024',44,pages([10])).
et_specification('et_ocs_035_2024',44,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','TCE: Tribunal de Contas de Estados Orgdos presentes em cada Unidade da Federagdo responsavel por fiscalizar os aspectos contabil, financeiro, orgamentario, operacional e patrimonial dos Estados e das entidades da administragao direta e administragao indireta vinculados aos Estados.').
et_provenance('c035_2024_et_00044','et_ocs_035_2024',paragraphs([44])).
et_provenance_page('c035_2024_et_00044','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00044','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00045','ET 2.1','3 DESCRICAO DO OBJETO').
clause_of('c035_2024_et_00045','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',45,'3 DESCRICAO DO OBJETO').
et_source_item('et_ocs_035_2024',45,'pagina_10').
et_source_location('et_ocs_035_2024',45,pages([10])).
et_specification('et_ocs_035_2024',45,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3 DESCRICAO DO OBJETO').
et_provenance('c035_2024_et_00045','et_ocs_035_2024',paragraphs([45])).
et_provenance_page('c035_2024_et_00045','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00045','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00046','ET 3','3.1').
clause_of('c035_2024_et_00046','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',46,'3.1').
et_source_item('et_ocs_035_2024',46,'3').
et_source_location('et_ocs_035_2024',46,pages([10])).
et_specification('et_ocs_035_2024',46,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1').
et_provenance('c035_2024_et_00046','et_ocs_035_2024',paragraphs([46])).
et_provenance_page('c035_2024_et_00046','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00046','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00047','ET 3','ESPECIFICACAO DO OBJETO').
clause_of('c035_2024_et_00047','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',47,'ESPECIFICACAO DO OBJETO').
et_source_item('et_ocs_035_2024',47,'pagina_10').
et_source_location('et_ocs_035_2024',47,pages([10])).
et_specification('et_ocs_035_2024',47,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ESPECIFICACAO DO OBJETO').
et_provenance('c035_2024_et_00047','et_ocs_035_2024',paragraphs([47])).
et_provenance_page('c035_2024_et_00047','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00047','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00048','ET 3.1.1','3.1.1 Compreendem-se no objeto do processo seletivo ora proposto a elaboragdo e a _ entrega dos seguintes PRODUTOS pela CONTRATADA.').
clause_of('c035_2024_et_00048','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',48,'3.1.1 Compreendem-se no objeto do processo seletivo ora proposto a elaboragdo e a _ entrega dos seguintes PRODUTOS pela CONTRATADA.').
et_source_item('et_ocs_035_2024',48,'3.1.1').
et_source_location('et_ocs_035_2024',48,pages([10])).
et_specification('et_ocs_035_2024',48,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.1 Compreendem-se no objeto do processo seletivo ora proposto a elaboragdo e a _ entrega dos seguintes PRODUTOS pela CONTRATADA.').
et_provenance('c035_2024_et_00048','et_ocs_035_2024',paragraphs([48])).
et_provenance_page('c035_2024_et_00048','et_ocs_035_2024',pages([10])).
et_clause_scope('c035_2024_et_00048','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00049','ET 3.1.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00049','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',49,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',49,'pagina_11').
et_source_location('et_ocs_035_2024',49,pages([11])).
et_specification('et_ocs_035_2024',49,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00049','et_ocs_035_2024',paragraphs([49])).
et_provenance_page('c035_2024_et_00049','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00049','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00050','ET 3.1.1','zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00050','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',50,'zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',50,'pagina_11').
et_source_location('et_ocs_035_2024',50,pages([11])).
et_specification('et_ocs_035_2024',50,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','zr n yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00050','et_ocs_035_2024',paragraphs([50])).
et_provenance_page('c035_2024_et_00050','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00050','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00051','ET 3.1','3.1.2').
clause_of('c035_2024_et_00051','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',51,'3.1.2').
et_source_item('et_ocs_035_2024',51,'3.1').
et_source_location('et_ocs_035_2024',51,pages([11])).
et_specification('et_ocs_035_2024',51,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.2').
et_provenance('c035_2024_et_00051','et_ocs_035_2024',paragraphs([51])).
et_provenance_page('c035_2024_et_00051','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00051','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00052','ET 3.1','vi.').
clause_of('c035_2024_et_00052','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',52,'vi.').
et_source_item('et_ocs_035_2024',52,'pagina_11').
et_source_location('et_ocs_035_2024',52,pages([11])).
et_specification('et_ocs_035_2024',52,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','vi.').
et_provenance('c035_2024_et_00052','et_ocs_035_2024',paragraphs([52])).
et_provenance_page('c035_2024_et_00052','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00052','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00053','ET 3.1','vii.').
clause_of('c035_2024_et_00053','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',53,'vii.').
et_source_item('et_ocs_035_2024',53,'pagina_11').
et_source_location('et_ocs_035_2024',53,pages([11])).
et_specification('et_ocs_035_2024',53,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','vii.').
et_provenance('c035_2024_et_00053','et_ocs_035_2024',paragraphs([53])).
et_provenance_page('c035_2024_et_00053','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00053','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00054','ET 3.1','3.1.3').
clause_of('c035_2024_et_00054','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',54,'3.1.3').
et_source_item('et_ocs_035_2024',54,'3.1').
et_source_location('et_ocs_035_2024',54,pages([11])).
et_specification('et_ocs_035_2024',54,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.3').
et_provenance('c035_2024_et_00054','et_ocs_035_2024',paragraphs([54])).
et_provenance_page('c035_2024_et_00054','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00054','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00055','ET 3.1','Relatorio de mercado, que deve conter, dentre outros, os seguintes').
clause_of('c035_2024_et_00055','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',55,'Relatorio de mercado, que deve conter, dentre outros, os seguintes').
et_source_item('et_ocs_035_2024',55,'pagina_11').
et_source_location('et_ocs_035_2024',55,pages([11])).
et_specification('et_ocs_035_2024',55,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Relatorio de mercado, que deve conter, dentre outros, os seguintes').
et_provenance('c035_2024_et_00055','et_ocs_035_2024',paragraphs([55])).
et_provenance_page('c035_2024_et_00055','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00055','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00056','ET 3.1','topicos:').
clause_of('c035_2024_et_00056','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',56,'topicos:').
et_source_item('et_ocs_035_2024',56,'pagina_11').
et_source_location('et_ocs_035_2024',56,pages([11])).
et_specification('et_ocs_035_2024',56,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','topicos:').
et_provenance('c035_2024_et_00056','et_ocs_035_2024',paragraphs([56])).
et_provenance_page('c035_2024_et_00056','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00056','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00057','ET 3.1','Experiéncias no mercado nacional de empresas privadas, publicas e/ou entes puiblicos e subnacionais na contratagdo de estagdes de trabalho como servigos (PCaaS).').
clause_of('c035_2024_et_00057','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',57,'Experiéncias no mercado nacional de empresas privadas, publicas e/ou entes puiblicos e subnacionais na contratagdo de estagdes de trabalho como servigos (PCaaS).').
et_source_item('et_ocs_035_2024',57,'pagina_11').
et_source_location('et_ocs_035_2024',57,pages([11])).
et_specification('et_ocs_035_2024',57,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Experiéncias no mercado nacional de empresas privadas, publicas e/ou entes puiblicos e subnacionais na contratagdo de estagdes de trabalho como servigos (PCaaS).').
et_provenance('c035_2024_et_00057','et_ocs_035_2024',paragraphs([57])).
et_provenance_page('c035_2024_et_00057','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00057','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00058','ET 3.1','Trazer o status de cada edital bem como possiveis evidéncias de contratagdes (contratos, registros publicos), questionamentos e/ou embargos de 6rgaos de fiscalizacdo, como TCU e TCE ao processo.').
clause_of('c035_2024_et_00058','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',58,'Trazer o status de cada edital bem como possiveis evidéncias de contratagdes (contratos, registros publicos), questionamentos e/ou embargos de 6rgaos de fiscalizacdo, como TCU e TCE ao processo.').
et_source_item('et_ocs_035_2024',58,'pagina_11').
et_source_location('et_ocs_035_2024',58,pages([11])).
et_specification('et_ocs_035_2024',58,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Trazer o status de cada edital bem como possiveis evidéncias de contratagdes (contratos, registros publicos), questionamentos e/ou embargos de 6rgaos de fiscalizacdo, como TCU e TCE ao processo.').
et_provenance('c035_2024_et_00058','et_ocs_035_2024',paragraphs([58])).
et_provenance_page('c035_2024_et_00058','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00058','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00059','ET 3.1','Descrigao de servigos incluidos nos tipos de contratos de PCaaS, como: guarda dos equipamentos, atendimentos de usuarios niveis 1 e 2, seguranga, instalagao das imagens e outros.').
clause_of('c035_2024_et_00059','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',59,'Descrigao de servigos incluidos nos tipos de contratos de PCaaS, como: guarda dos equipamentos, atendimentos de usuarios niveis 1 e 2, seguranga, instalagao das imagens e outros.').
et_source_item('et_ocs_035_2024',59,'pagina_11').
et_source_location('et_ocs_035_2024',59,pages([11])).
et_specification('et_ocs_035_2024',59,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Descrigao de servigos incluidos nos tipos de contratos de PCaaS, como: guarda dos equipamentos, atendimentos de usuarios niveis 1 e 2, seguranga, instalagao das imagens e outros.').
et_provenance('c035_2024_et_00059','et_ocs_035_2024',paragraphs([59])).
et_provenance_page('c035_2024_et_00059','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00059','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00060','ET 3.1','Descrigao dos indicadores contratuais e ajustes de pagamento mediante niveis de SLAs estabelecidos e punigées aplicaveis.').
clause_of('c035_2024_et_00060','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',60,'Descrigao dos indicadores contratuais e ajustes de pagamento mediante niveis de SLAs estabelecidos e punigées aplicaveis.').
et_source_item('et_ocs_035_2024',60,'pagina_11').
et_source_location('et_ocs_035_2024',60,pages([11])).
et_specification('et_ocs_035_2024',60,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Descrigao dos indicadores contratuais e ajustes de pagamento mediante niveis de SLAs estabelecidos e punigées aplicaveis.').
et_provenance('c035_2024_et_00060','et_ocs_035_2024',paragraphs([60])).
et_provenance_page('c035_2024_et_00060','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00060','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00061','ET 3.1','Opgao de trade-in,compra dos equipamentos em uso da contratante pelo fornecedor de PCaaS, em especialem experiéncias de governo, que tenham relatado vantajosidade econémica além do aspecto legal relacionado.').
clause_of('c035_2024_et_00061','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',61,'Opgao de trade-in,compra dos equipamentos em uso da contratante pelo fornecedor de PCaaS, em especialem experiéncias de governo, que tenham relatado vantajosidade econémica além do aspecto legal relacionado.').
et_source_item('et_ocs_035_2024',61,'pagina_11').
et_source_location('et_ocs_035_2024',61,pages([11])).
et_specification('et_ocs_035_2024',61,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Opgao de trade-in,compra dos equipamentos em uso da contratante pelo fornecedor de PCaaS, em especialem experiéncias de governo, que tenham relatado vantajosidade econémica além do aspecto legal relacionado.').
et_provenance('c035_2024_et_00061','et_ocs_035_2024',paragraphs([61])).
et_provenance_page('c035_2024_et_00061','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00061','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00062','ET 3.1','Processo de especificagao de equipamentos, considerando:').
clause_of('c035_2024_et_00062','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',62,'Processo de especificagao de equipamentos, considerando:').
et_source_item('et_ocs_035_2024',62,'pagina_11').
et_source_location('et_ocs_035_2024',62,pages([11])).
et_specification('et_ocs_035_2024',62,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Processo de especificagao de equipamentos, considerando:').
et_provenance('c035_2024_et_00062','et_ocs_035_2024',paragraphs([62])).
et_provenance_page('c035_2024_et_00062','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00062','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00063','ET 3.1','a) Aspectos técnicos: como. especificar capacidade de processamento, armazenamento e desempenho?').
clause_of('c035_2024_et_00063','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',63,'a) Aspectos técnicos: como. especificar capacidade de processamento, armazenamento e desempenho?').
et_source_item('et_ocs_035_2024',63,'pagina_11').
et_source_location('et_ocs_035_2024',63,pages([11])).
et_specification('et_ocs_035_2024',63,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a) Aspectos técnicos: como. especificar capacidade de processamento, armazenamento e desempenho?').
et_provenance('c035_2024_et_00063','et_ocs_035_2024',paragraphs([63])).
et_provenance_page('c035_2024_et_00063','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00063','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00064','ET 3.1','b) Aspectos nao-técnicos: Como garantir que o parque de equipamentos nao seja muito heterogéneo’ de modelos/fabricantes? Quais critérios de aceitagaéo de equipamentos podem ser exigidos? Como definir o que pode ser aceitavel quanto ao estado de conservagao, tempo de uso, higienizagao, aspecto fisico?').
clause_of('c035_2024_et_00064','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',64,'b) Aspectos nao-técnicos: Como garantir que o parque de equipamentos nao seja muito heterogéneo’ de modelos/fabricantes? Quais critérios de aceitagaéo de equipamentos podem ser exigidos? Como definir o que pode ser aceitavel quanto ao estado de conservagao, tempo de uso, higienizagao, aspecto fisico?').
et_source_item('et_ocs_035_2024',64,'pagina_11').
et_source_location('et_ocs_035_2024',64,pages([11])).
et_specification('et_ocs_035_2024',64,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b) Aspectos nao-técnicos: Como garantir que o parque de equipamentos nao seja muito heterogéneo’ de modelos/fabricantes? Quais critérios de aceitagaéo de equipamentos podem ser exigidos? Como definir o que pode ser aceitavel quanto ao estado de conservagao, tempo de uso, higienizagao, aspecto fisico?').
et_provenance('c035_2024_et_00064','et_ocs_035_2024',paragraphs([64])).
et_provenance_page('c035_2024_et_00064','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00064','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00065','ET 3.1','Levantamento dos tipos de equipamentos e acess6rios presentes nas licitagoes, como headsets, dockstations, teclados e mouses, trancas de seguranga para desktops e notebooks.').
clause_of('c035_2024_et_00065','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',65,'Levantamento dos tipos de equipamentos e acess6rios presentes nas licitagoes, como headsets, dockstations, teclados e mouses, trancas de seguranga para desktops e notebooks.').
et_source_item('et_ocs_035_2024',65,'pagina_11').
et_source_location('et_ocs_035_2024',65,pages([11])).
et_specification('et_ocs_035_2024',65,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Levantamento dos tipos de equipamentos e acess6rios presentes nas licitagoes, como headsets, dockstations, teclados e mouses, trancas de seguranga para desktops e notebooks.').
et_provenance('c035_2024_et_00065','et_ocs_035_2024',paragraphs([65])).
et_provenance_page('c035_2024_et_00065','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00065','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00066','ET 3.1','Relatorio de planejamento das estagdes de trabalho no BNDES, considerando, dentre outros, os seguintes t6picos:').
clause_of('c035_2024_et_00066','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',66,'Relatorio de planejamento das estagdes de trabalho no BNDES, considerando, dentre outros, os seguintes t6picos:').
et_source_item('et_ocs_035_2024',66,'pagina_11').
et_source_location('et_ocs_035_2024',66,pages([11])).
et_specification('et_ocs_035_2024',66,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Relatorio de planejamento das estagdes de trabalho no BNDES, considerando, dentre outros, os seguintes t6picos:').
et_provenance('c035_2024_et_00066','et_ocs_035_2024',paragraphs([66])).
et_provenance_page('c035_2024_et_00066','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00066','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00067','ET 3.1','Levantamento das _ necessidades de estagdes de_ trabalho, considerando demanda reprimida, para os proximos 5 anos com base em experiéncias de empresas e entes ptiblicos e privados para definigado de itens que podem fazer parte do escopo de um processo de PCaaS.').
clause_of('c035_2024_et_00067','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',67,'Levantamento das _ necessidades de estagdes de_ trabalho, considerando demanda reprimida, para os proximos 5 anos com base em experiéncias de empresas e entes ptiblicos e privados para definigado de itens que podem fazer parte do escopo de um processo de PCaaS.').
et_source_item('et_ocs_035_2024',67,'pagina_11').
et_source_location('et_ocs_035_2024',67,pages([11])).
et_specification('et_ocs_035_2024',67,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Levantamento das _ necessidades de estagdes de_ trabalho, considerando demanda reprimida, para os proximos 5 anos com base em experiéncias de empresas e entes ptiblicos e privados para definigado de itens que podem fazer parte do escopo de um processo de PCaaS.').
et_provenance('c035_2024_et_00067','et_ocs_035_2024',paragraphs([67])).
et_provenance_page('c035_2024_et_00067','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_et_00067','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00068','ET 3.1','@) BNDES').
clause_of('c035_2024_et_00068','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',68,'@) BNDES').
et_source_item('et_ocs_035_2024',68,'pagina_12').
et_source_location('et_ocs_035_2024',68,pages([12])).
et_specification('et_ocs_035_2024',68,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','@) BNDES').
et_provenance('c035_2024_et_00068','et_ocs_035_2024',paragraphs([68])).
et_provenance_page('c035_2024_et_00068','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00068','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00069','ET 3.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00069','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',69,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',69,'pagina_12').
et_source_location('et_ocs_035_2024',69,pages([12])).
et_specification('et_ocs_035_2024',69,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00069','et_ocs_035_2024',paragraphs([69])).
et_provenance_page('c035_2024_et_00069','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00069','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00070','ET 3.1','ii. Definigao das especificagdes técnicas minimas de desktops, notebooks, monitores e acess6rios (ex: dock station) para as novas estag6es de trabalho.').
clause_of('c035_2024_et_00070','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',70,'ii. Definigao das especificagdes técnicas minimas de desktops, notebooks, monitores e acess6rios (ex: dock station) para as novas estag6es de trabalho.').
et_source_item('et_ocs_035_2024',70,'pagina_12').
et_source_location('et_ocs_035_2024',70,pages([12])).
et_specification('et_ocs_035_2024',70,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ii. Definigao das especificagdes técnicas minimas de desktops, notebooks, monitores e acess6rios (ex: dock station) para as novas estag6es de trabalho.').
et_provenance('c035_2024_et_00070','et_ocs_035_2024',paragraphs([70])).
et_provenance_page('c035_2024_et_00070','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00070','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00071','ET 3.1.4','3.1.4 Relatdrio de Andlise do Custo Total de Propriedade').
clause_of('c035_2024_et_00071','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',71,'3.1.4 Relatdrio de Andlise do Custo Total de Propriedade').
et_source_item('et_ocs_035_2024',71,'3.1.4').
et_source_location('et_ocs_035_2024',71,pages([12])).
et_specification('et_ocs_035_2024',71,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.4 Relatdrio de Andlise do Custo Total de Propriedade').
et_provenance('c035_2024_et_00071','et_ocs_035_2024',paragraphs([71])).
et_provenance_page('c035_2024_et_00071','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00071','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00072','ET 3.1.4','i. O modelo de anialise do custo total de propriedade sera elaborado').
clause_of('c035_2024_et_00072','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',72,'i. O modelo de anialise do custo total de propriedade sera elaborado').
et_source_item('et_ocs_035_2024',72,'pagina_12').
et_source_location('et_ocs_035_2024',72,pages([12])).
et_specification('et_ocs_035_2024',72,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','i. O modelo de anialise do custo total de propriedade sera elaborado').
et_provenance('c035_2024_et_00072','et_ocs_035_2024',paragraphs([72])).
et_provenance_page('c035_2024_et_00072','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00072','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00073','ET 3.1.4','pelo').
clause_of('c035_2024_et_00073','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',73,'pelo').
et_source_item('et_ocs_035_2024',73,'pagina_12').
et_source_location('et_ocs_035_2024',73,pages([12])).
et_specification('et_ocs_035_2024',73,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','pelo').
et_provenance('c035_2024_et_00073','et_ocs_035_2024',paragraphs([73])).
et_provenance_page('c035_2024_et_00073','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00073','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00074','ET 3.1.4','método do Fluxo de Caixa Descontado, e sera disponibilizado').
clause_of('c035_2024_et_00074','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',74,'método do Fluxo de Caixa Descontado, e sera disponibilizado').
et_source_item('et_ocs_035_2024',74,'pagina_12').
et_source_location('et_ocs_035_2024',74,pages([12])).
et_specification('et_ocs_035_2024',74,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','método do Fluxo de Caixa Descontado, e sera disponibilizado').
et_provenance('c035_2024_et_00074','et_ocs_035_2024',paragraphs([74])).
et_provenance_page('c035_2024_et_00074','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00074','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00075','ET 3.1.4','por meio de planilha eletr6nica automatizada e desbloqueada, a qual devera conter:').
clause_of('c035_2024_et_00075','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',75,'por meio de planilha eletr6nica automatizada e desbloqueada, a qual devera conter:').
et_source_item('et_ocs_035_2024',75,'pagina_12').
et_source_location('et_ocs_035_2024',75,pages([12])).
et_specification('et_ocs_035_2024',75,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','por meio de planilha eletr6nica automatizada e desbloqueada, a qual devera conter:').
et_provenance('c035_2024_et_00075','et_ocs_035_2024',paragraphs([75])).
et_provenance_page('c035_2024_et_00075','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00075','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00076','ET 3.1.4','a.').
clause_of('c035_2024_et_00076','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',76,'a.').
et_source_item('et_ocs_035_2024',76,'pagina_12').
et_source_location('et_ocs_035_2024',76,pages([12])).
et_specification('et_ocs_035_2024',76,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a.').
et_provenance('c035_2024_et_00076','et_ocs_035_2024',paragraphs([76])).
et_provenance_page('c035_2024_et_00076','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00076','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00077','ET 3.1.4','as premissas que fundamentam os calculos devem estar devidamente justificadas;').
clause_of('c035_2024_et_00077','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',77,'as premissas que fundamentam os calculos devem estar devidamente justificadas;').
et_source_item('et_ocs_035_2024',77,'pagina_12').
et_source_location('et_ocs_035_2024',77,pages([12])).
et_specification('et_ocs_035_2024',77,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','as premissas que fundamentam os calculos devem estar devidamente justificadas;').
et_provenance('c035_2024_et_00077','et_ocs_035_2024',paragraphs([77])).
et_provenance_page('c035_2024_et_00077','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00077','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00078','ET 3.1.4','sempre que possivel, se basear em medidas de mercado (de fato ou de direito), com a identificagao de quem as estabeleceu e de como a equipe da CONTRATADA teve ciéncia delas; ou').
clause_of('c035_2024_et_00078','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',78,'sempre que possivel, se basear em medidas de mercado (de fato ou de direito), com a identificagao de quem as estabeleceu e de como a equipe da CONTRATADA teve ciéncia delas; ou').
et_source_item('et_ocs_035_2024',78,'pagina_12').
et_source_location('et_ocs_035_2024',78,pages([12])).
et_specification('et_ocs_035_2024',78,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','sempre que possivel, se basear em medidas de mercado (de fato ou de direito), com a identificagao de quem as estabeleceu e de como a equipe da CONTRATADA teve ciéncia delas; ou').
et_provenance('c035_2024_et_00078','et_ocs_035_2024',paragraphs([78])).
et_provenance_page('c035_2024_et_00078','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00078','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00079','ET 3.1.4','Pesquisa de pregos com no minimo 3 fornecedores com base nas especificagdes minimas e nas quantidades necessdrias levantadas;').
clause_of('c035_2024_et_00079','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',79,'Pesquisa de pregos com no minimo 3 fornecedores com base nas especificagdes minimas e nas quantidades necessdrias levantadas;').
et_source_item('et_ocs_035_2024',79,'pagina_12').
et_source_location('et_ocs_035_2024',79,pages([12])).
et_specification('et_ocs_035_2024',79,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Pesquisa de pregos com no minimo 3 fornecedores com base nas especificagdes minimas e nas quantidades necessdrias levantadas;').
et_provenance('c035_2024_et_00079','et_ocs_035_2024',paragraphs([79])).
et_provenance_page('c035_2024_et_00079','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00079','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00080','ET 3.1.4','as formulas de calculo definidas para se chegar as quantidades a contratar;').
clause_of('c035_2024_et_00080','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',80,'as formulas de calculo definidas para se chegar as quantidades a contratar;').
et_source_item('et_ocs_035_2024',80,'pagina_12').
et_source_location('et_ocs_035_2024',80,pages([12])).
et_specification('et_ocs_035_2024',80,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','as formulas de calculo definidas para se chegar as quantidades a contratar;').
et_provenance('c035_2024_et_00080','et_ocs_035_2024',paragraphs([80])).
et_provenance_page('c035_2024_et_00080','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00080','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00081','ET 3.1.4','os parametros de entrada, que sao quantidades usadas nos calculos, com as respectivas fontes dessas informag6es, ou seja, quantidades devidamente evidenciadas;').
clause_of('c035_2024_et_00081','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',81,'os parametros de entrada, que sao quantidades usadas nos calculos, com as respectivas fontes dessas informag6es, ou seja, quantidades devidamente evidenciadas;').
et_source_item('et_ocs_035_2024',81,'pagina_12').
et_source_location('et_ocs_035_2024',81,pages([12])).
et_specification('et_ocs_035_2024',81,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','os parametros de entrada, que sao quantidades usadas nos calculos, com as respectivas fontes dessas informag6es, ou seja, quantidades devidamente evidenciadas;').
et_provenance('c035_2024_et_00081','et_ocs_035_2024',paragraphs([81])).
et_provenance_page('c035_2024_et_00081','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00081','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00082','ET 3.1.4','a explicitagao dos calculos feitos, utilizando-se os elementos anteriores;').
clause_of('c035_2024_et_00082','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',82,'a explicitagao dos calculos feitos, utilizando-se os elementos anteriores;').
et_source_item('et_ocs_035_2024',82,'pagina_12').
et_source_location('et_ocs_035_2024',82,pages([12])).
et_specification('et_ocs_035_2024',82,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a explicitagao dos calculos feitos, utilizando-se os elementos anteriores;').
et_provenance('c035_2024_et_00082','et_ocs_035_2024',paragraphs([82])).
et_provenance_page('c035_2024_et_00082','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00082','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00083','ET 3.1.4','o modelo deve estar em planilha em formato MS Excel editavel, sem links externos, de modo que possa ser auditado pelo BNDES.').
clause_of('c035_2024_et_00083','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',83,'o modelo deve estar em planilha em formato MS Excel editavel, sem links externos, de modo que possa ser auditado pelo BNDES.').
et_source_item('et_ocs_035_2024',83,'pagina_12').
et_source_location('et_ocs_035_2024',83,pages([12])).
et_specification('et_ocs_035_2024',83,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','o modelo deve estar em planilha em formato MS Excel editavel, sem links externos, de modo que possa ser auditado pelo BNDES.').
et_provenance('c035_2024_et_00083','et_ocs_035_2024',paragraphs([83])).
et_provenance_page('c035_2024_et_00083','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00083','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00084','ET 3.1.4','iii. Elaboragéo de ao menos os seguintes cendrios distintos para substituigdo das estagdes de trabalho:').
clause_of('c035_2024_et_00084','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',84,'iii. Elaboragéo de ao menos os seguintes cendrios distintos para substituigdo das estagdes de trabalho:').
et_source_item('et_ocs_035_2024',84,'pagina_12').
et_source_location('et_ocs_035_2024',84,pages([12])).
et_specification('et_ocs_035_2024',84,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','iii. Elaboragéo de ao menos os seguintes cendrios distintos para substituigdo das estagdes de trabalho:').
et_provenance('c035_2024_et_00084','et_ocs_035_2024',paragraphs([84])).
et_provenance_page('c035_2024_et_00084','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00084','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00085','ET 3.1.4','a) Cendrio base/cendario atual: equipamentos adquiridos pelo BNDES e gerenciados pelo contrato de servigo de service desk;').
clause_of('c035_2024_et_00085','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',85,'a) Cendrio base/cendario atual: equipamentos adquiridos pelo BNDES e gerenciados pelo contrato de servigo de service desk;').
et_source_item('et_ocs_035_2024',85,'pagina_12').
et_source_location('et_ocs_035_2024',85,pages([12])).
et_specification('et_ocs_035_2024',85,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a) Cendrio base/cendario atual: equipamentos adquiridos pelo BNDES e gerenciados pelo contrato de servigo de service desk;').
et_provenance('c035_2024_et_00085','et_ocs_035_2024',paragraphs([85])).
et_provenance_page('c035_2024_et_00085','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00085','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00086','ET 3.1.4','b) transigao gradual do parque atual do BNDES para o modelo de servico: nesse cendrio a CONTRATADA deve considerar © quantitativo e as caracteristicas dos equipamentos em uso pelo BNDES até a entrada do contrato por servigo do PCaaS;').
clause_of('c035_2024_et_00086','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',86,'b) transigao gradual do parque atual do BNDES para o modelo de servico: nesse cendrio a CONTRATADA deve considerar © quantitativo e as caracteristicas dos equipamentos em uso pelo BNDES até a entrada do contrato por servigo do PCaaS;').
et_source_item('et_ocs_035_2024',86,'pagina_12').
et_source_location('et_ocs_035_2024',86,pages([12])).
et_specification('et_ocs_035_2024',86,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b) transigao gradual do parque atual do BNDES para o modelo de servico: nesse cendrio a CONTRATADA deve considerar © quantitativo e as caracteristicas dos equipamentos em uso pelo BNDES até a entrada do contrato por servigo do PCaaS;').
et_provenance('c035_2024_et_00086','et_ocs_035_2024',paragraphs([86])).
et_provenance_page('c035_2024_et_00086','et_ocs_035_2024',pages([12])).
et_clause_scope('c035_2024_et_00086','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00087','ET 3.1.4','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00087','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',87,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',87,'pagina_13').
et_source_location('et_ocs_035_2024',87,pages([13])).
et_specification('et_ocs_035_2024',87,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00087','et_ocs_035_2024',paragraphs([87])).
et_provenance_page('c035_2024_et_00087','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00087','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00088','ET 3.1.4','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00088','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',88,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',88,'pagina_13').
et_source_location('et_ocs_035_2024',88,pages([13])).
et_specification('et_ocs_035_2024',88,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00088','et_ocs_035_2024',paragraphs([88])).
et_provenance_page('c035_2024_et_00088','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00088','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00089','ET 3.1.4','vi.').
clause_of('c035_2024_et_00089','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',89,'vi.').
et_source_item('et_ocs_035_2024',89,'pagina_13').
et_source_location('et_ocs_035_2024',89,pages([13])).
et_specification('et_ocs_035_2024',89,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','vi.').
et_provenance('c035_2024_et_00089','et_ocs_035_2024',paragraphs([89])).
et_provenance_page('c035_2024_et_00089','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00089','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00090','ET 3.1.4','vii.').
clause_of('c035_2024_et_00090','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',90,'vii.').
et_source_item('et_ocs_035_2024',90,'pagina_13').
et_source_location('et_ocs_035_2024',90,pages([13])).
et_specification('et_ocs_035_2024',90,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','vii.').
et_provenance('c035_2024_et_00090','et_ocs_035_2024',paragraphs([90])).
et_provenance_page('c035_2024_et_00090','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00090','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00091','ET 3.1.4','c) 0 parque totalmente operado por contrato tipo servigo: nesse cendrio deve-se considerar apenas o contrato por').
clause_of('c035_2024_et_00091','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',91,'c) 0 parque totalmente operado por contrato tipo servigo: nesse cendrio deve-se considerar apenas o contrato por').
et_source_item('et_ocs_035_2024',91,'pagina_13').
et_source_location('et_ocs_035_2024',91,pages([13])).
et_specification('et_ocs_035_2024',91,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','c) 0 parque totalmente operado por contrato tipo servigo: nesse cendrio deve-se considerar apenas o contrato por').
et_provenance('c035_2024_et_00091','et_ocs_035_2024',paragraphs([91])).
et_provenance_page('c035_2024_et_00091','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00091','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00092','ET 3.1.4','servigo de PCaaS;').
clause_of('c035_2024_et_00092','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',92,'servigo de PCaaS;').
et_source_item('et_ocs_035_2024',92,'pagina_13').
et_source_location('et_ocs_035_2024',92,pages([13])).
et_specification('et_ocs_035_2024',92,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','servigo de PCaaS;').
et_provenance('c035_2024_et_00092','et_ocs_035_2024',paragraphs([92])).
et_provenance_page('c035_2024_et_00092','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00092','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00093','ET 3.1.4','d) opgao de trade-in para a contratada mostrar vantajosidade econdmica além do aspecto legal relacionado;').
clause_of('c035_2024_et_00093','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',93,'d) opgao de trade-in para a contratada mostrar vantajosidade econdmica além do aspecto legal relacionado;').
et_source_item('et_ocs_035_2024',93,'pagina_13').
et_source_location('et_ocs_035_2024',93,pages([13])).
et_specification('et_ocs_035_2024',93,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','d) opgao de trade-in para a contratada mostrar vantajosidade econdmica além do aspecto legal relacionado;').
et_provenance('c035_2024_et_00093','et_ocs_035_2024',paragraphs([93])).
et_provenance_page('c035_2024_et_00093','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00093','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00094','ET 3.1.4','e) leasing dos equipamentos;').
clause_of('c035_2024_et_00094','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',94,'e) leasing dos equipamentos;').
et_source_item('et_ocs_035_2024',94,'pagina_13').
et_source_location('et_ocs_035_2024',94,pages([13])).
et_specification('et_ocs_035_2024',94,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','e) leasing dos equipamentos;').
et_provenance('c035_2024_et_00094','et_ocs_035_2024',paragraphs([94])).
et_provenance_page('c035_2024_et_00094','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00094','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00095','ET 3.1.4','f) outro, caso demandado pelo BNDES ao longo do estudo. Para cada cenario, elaborar as alternativas de custo: aquisigao de estagdes de trabalho pelo BNDES - cendrio base; utilizacdo de').
clause_of('c035_2024_et_00095','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',95,'f) outro, caso demandado pelo BNDES ao longo do estudo. Para cada cenario, elaborar as alternativas de custo: aquisigao de estagdes de trabalho pelo BNDES - cendrio base; utilizacdo de').
et_source_item('et_ocs_035_2024',95,'pagina_13').
et_source_location('et_ocs_035_2024',95,pages([13])).
et_specification('et_ocs_035_2024',95,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','f) outro, caso demandado pelo BNDES ao longo do estudo. Para cada cenario, elaborar as alternativas de custo: aquisigao de estagdes de trabalho pelo BNDES - cendrio base; utilizacdo de').
et_provenance('c035_2024_et_00095','et_ocs_035_2024',paragraphs([95])).
et_provenance_page('c035_2024_et_00095','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00095','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00096','ET 3.1.4','estacdes de trabalho como servigo (PCaaS - PC as a Service).').
clause_of('c035_2024_et_00096','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',96,'estacdes de trabalho como servigo (PCaaS - PC as a Service).').
et_source_item('et_ocs_035_2024',96,'pagina_13').
et_source_location('et_ocs_035_2024',96,pages([13])).
et_specification('et_ocs_035_2024',96,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','estacdes de trabalho como servigo (PCaaS - PC as a Service).').
et_provenance('c035_2024_et_00096','et_ocs_035_2024',paragraphs([96])).
et_provenance_page('c035_2024_et_00096','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00096','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00097','ET 3.1.4','Considerar toda a infraestrutura necessdria para que os cendarios possam ser efetivos em termos de desempenho com o cenario base, ie, capacidade de processamento, armazenamento..').
clause_of('c035_2024_et_00097','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',97,'Considerar toda a infraestrutura necessdria para que os cendarios possam ser efetivos em termos de desempenho com o cenario base, ie, capacidade de processamento, armazenamento..').
et_source_item('et_ocs_035_2024',97,'pagina_13').
et_source_location('et_ocs_035_2024',97,pages([13])).
et_specification('et_ocs_035_2024',97,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Considerar toda a infraestrutura necessdria para que os cendarios possam ser efetivos em termos de desempenho com o cenario base, ie, capacidade de processamento, armazenamento..').
et_provenance('c035_2024_et_00097','et_ocs_035_2024',paragraphs([97])).
et_provenance_page('c035_2024_et_00097','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00097','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00098','ET 3.1.4','Para cada cenario, considerar o periodo de analise minimo de 10 anos, ou seja, incluir um ciclo de renovagao de 5 anos do contrato de PCaaS.').
clause_of('c035_2024_et_00098','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',98,'Para cada cenario, considerar o periodo de analise minimo de 10 anos, ou seja, incluir um ciclo de renovagao de 5 anos do contrato de PCaaS.').
et_source_item('et_ocs_035_2024',98,'pagina_13').
et_source_location('et_ocs_035_2024',98,pages([13])).
et_specification('et_ocs_035_2024',98,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Para cada cenario, considerar o periodo de analise minimo de 10 anos, ou seja, incluir um ciclo de renovagao de 5 anos do contrato de PCaaS.').
et_provenance('c035_2024_et_00098','et_ocs_035_2024',paragraphs([98])).
et_provenance_page('c035_2024_et_00098','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00098','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00099','ET 3.1.4','Apresentar memoria de calculo, que deve conter, no minimo, os seguintes elementos:').
clause_of('c035_2024_et_00099','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',99,'Apresentar memoria de calculo, que deve conter, no minimo, os seguintes elementos:').
et_source_item('et_ocs_035_2024',99,'pagina_13').
et_source_location('et_ocs_035_2024',99,pages([13])).
et_specification('et_ocs_035_2024',99,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Apresentar memoria de calculo, que deve conter, no minimo, os seguintes elementos:').
et_provenance('c035_2024_et_00099','et_ocs_035_2024',paragraphs([99])).
et_provenance_page('c035_2024_et_00099','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00099','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00100','ET 3.1.4','h. Ciclo de vida das estagdes de trabalho atuais e futuras;').
clause_of('c035_2024_et_00100','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',100,'h. Ciclo de vida das estagdes de trabalho atuais e futuras;').
et_source_item('et_ocs_035_2024',100,'pagina_13').
et_source_location('et_ocs_035_2024',100,pages([13])).
et_specification('et_ocs_035_2024',100,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','h. Ciclo de vida das estagdes de trabalho atuais e futuras;').
et_provenance('c035_2024_et_00100','et_ocs_035_2024',paragraphs([100])).
et_provenance_page('c035_2024_et_00100','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00100','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00101','ET 3.1.4','i. Eventual supressao de servicos no contrato de service desk atual;').
clause_of('c035_2024_et_00101','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',101,'i. Eventual supressao de servicos no contrato de service desk atual;').
et_source_item('et_ocs_035_2024',101,'pagina_13').
et_source_location('et_ocs_035_2024',101,pages([13])).
et_specification('et_ocs_035_2024',101,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','i. Eventual supressao de servicos no contrato de service desk atual;').
et_provenance('c035_2024_et_00101','et_ocs_035_2024',paragraphs([101])).
et_provenance_page('c035_2024_et_00101','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00101','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00102','ET 3.1.4','j. Custo de reposicao e gestao de estoque;').
clause_of('c035_2024_et_00102','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',102,'j. Custo de reposicao e gestao de estoque;').
et_source_item('et_ocs_035_2024',102,'pagina_13').
et_source_location('et_ocs_035_2024',102,pages([13])).
et_specification('et_ocs_035_2024',102,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','j. Custo de reposicao e gestao de estoque;').
et_provenance('c035_2024_et_00102','et_ocs_035_2024',paragraphs([102])).
et_provenance_page('c035_2024_et_00102','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00102','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00103','ET 3.1.4','k. Anilise tributaria (investimento, depreciacao, custeio, custo de oportunidade e etc);').
clause_of('c035_2024_et_00103','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',103,'k. Anilise tributaria (investimento, depreciacao, custeio, custo de oportunidade e etc);').
et_source_item('et_ocs_035_2024',103,'pagina_13').
et_source_location('et_ocs_035_2024',103,pages([13])).
et_specification('et_ocs_035_2024',103,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','k. Anilise tributaria (investimento, depreciacao, custeio, custo de oportunidade e etc);').
et_provenance('c035_2024_et_00103','et_ocs_035_2024',paragraphs([103])).
et_provenance_page('c035_2024_et_00103','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00103','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00104','ET 3.1.4','|. Estimativas de custos de SLAs e de suporte;').
clause_of('c035_2024_et_00104','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',104,'|. Estimativas de custos de SLAs e de suporte;').
et_source_item('et_ocs_035_2024',104,'pagina_13').
et_source_location('et_ocs_035_2024',104,pages([13])).
et_specification('et_ocs_035_2024',104,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','|. Estimativas de custos de SLAs e de suporte;').
et_provenance('c035_2024_et_00104','et_ocs_035_2024',paragraphs([104])).
et_provenance_page('c035_2024_et_00104','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00104','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00105','ET 3.1.4','m. Outros a serem considerados.').
clause_of('c035_2024_et_00105','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',105,'m. Outros a serem considerados.').
et_source_item('et_ocs_035_2024',105,'pagina_13').
et_source_location('et_ocs_035_2024',105,pages([13])).
et_specification('et_ocs_035_2024',105,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','m. Outros a serem considerados.').
et_provenance('c035_2024_et_00105','et_ocs_035_2024',paragraphs([105])).
et_provenance_page('c035_2024_et_00105','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00105','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00106','ET 3.1.5','3.1.5 Relatério de operagdo das estagdes de trabalho no modelo de').
clause_of('c035_2024_et_00106','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',106,'3.1.5 Relatério de operagdo das estagdes de trabalho no modelo de').
et_source_item('et_ocs_035_2024',106,'3.1.5').
et_source_location('et_ocs_035_2024',106,pages([13])).
et_specification('et_ocs_035_2024',106,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.5 Relatério de operagdo das estagdes de trabalho no modelo de').
et_provenance('c035_2024_et_00106','et_ocs_035_2024',paragraphs([106])).
et_provenance_page('c035_2024_et_00106','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00106','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00107','ET 3.1.5','contrato por servigo, deve descrever, no minimo, os seguintes elementos:').
clause_of('c035_2024_et_00107','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',107,'contrato por servigo, deve descrever, no minimo, os seguintes elementos:').
et_source_item('et_ocs_035_2024',107,'pagina_13').
et_source_location('et_ocs_035_2024',107,pages([13])).
et_specification('et_ocs_035_2024',107,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','contrato por servigo, deve descrever, no minimo, os seguintes elementos:').
et_provenance('c035_2024_et_00107','et_ocs_035_2024',paragraphs([107])).
et_provenance_page('c035_2024_et_00107','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00107','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00108','ET 3.1.5','Melhores praticas da estratégia de substituigao de estagdes, com base nos cenarios elaborados, contemplando inclusive os casos de roubo/extravio;').
clause_of('c035_2024_et_00108','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',108,'Melhores praticas da estratégia de substituigao de estagdes, com base nos cenarios elaborados, contemplando inclusive os casos de roubo/extravio;').
et_source_item('et_ocs_035_2024',108,'pagina_13').
et_source_location('et_ocs_035_2024',108,pages([13])).
et_specification('et_ocs_035_2024',108,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Melhores praticas da estratégia de substituigao de estagdes, com base nos cenarios elaborados, contemplando inclusive os casos de roubo/extravio;').
et_provenance('c035_2024_et_00108','et_ocs_035_2024',paragraphs([108])).
et_provenance_page('c035_2024_et_00108','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00108','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00109','ET 3.1.5','Melhores praticas de garantias e suporte, além de niveis de servicgo para solicitagao e reposigao de estacgdes de trabalho;').
clause_of('c035_2024_et_00109','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',109,'Melhores praticas de garantias e suporte, além de niveis de servicgo para solicitagao e reposigao de estacgdes de trabalho;').
et_source_item('et_ocs_035_2024',109,'pagina_13').
et_source_location('et_ocs_035_2024',109,pages([13])).
et_specification('et_ocs_035_2024',109,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Melhores praticas de garantias e suporte, além de niveis de servicgo para solicitagao e reposigao de estacgdes de trabalho;').
et_provenance('c035_2024_et_00109','et_ocs_035_2024',paragraphs([109])).
et_provenance_page('c035_2024_et_00109','et_ocs_035_2024',pages([13])).
et_clause_scope('c035_2024_et_00109','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00110','ET 3.1.5','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00110','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',110,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',110,'pagina_14').
et_source_location('et_ocs_035_2024',110,pages([14])).
et_specification('et_ocs_035_2024',110,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00110','et_ocs_035_2024',paragraphs([110])).
et_provenance_page('c035_2024_et_00110','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00110','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00111','ET 3.1.5','A ” yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00111','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',111,'A ” yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',111,'pagina_14').
et_source_location('et_ocs_035_2024',111,pages([14])).
et_specification('et_ocs_035_2024',111,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','A ” yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00111','et_ocs_035_2024',paragraphs([111])).
et_provenance_page('c035_2024_et_00111','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00111','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00112','ET 3','3.2').
clause_of('c035_2024_et_00112','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',112,'3.2').
et_source_item('et_ocs_035_2024',112,'3').
et_source_location('et_ocs_035_2024',112,pages([14])).
et_specification('et_ocs_035_2024',112,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.2').
et_provenance('c035_2024_et_00112','et_ocs_035_2024',paragraphs([112])).
et_provenance_page('c035_2024_et_00112','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00112','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00113','ET 3','iii | Melhores praticas detalhadas do processo de solicitagao e reposicgao de estagdes de trabalho através do Service Desk com eventual integragdo com empresa terceira de prestagao de atendimento de Service Desk;').
clause_of('c035_2024_et_00113','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',113,'iii | Melhores praticas detalhadas do processo de solicitagao e reposicgao de estagdes de trabalho através do Service Desk com eventual integragdo com empresa terceira de prestagao de atendimento de Service Desk;').
et_source_item('et_ocs_035_2024',113,'pagina_14').
et_source_location('et_ocs_035_2024',113,pages([14])).
et_specification('et_ocs_035_2024',113,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','iii | Melhores praticas detalhadas do processo de solicitagao e reposicgao de estagdes de trabalho através do Service Desk com eventual integragdo com empresa terceira de prestagao de atendimento de Service Desk;').
et_provenance('c035_2024_et_00113','et_ocs_035_2024',paragraphs([113])).
et_provenance_page('c035_2024_et_00113','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00113','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00114','ET 3','iv. Melhores praticas de requisitos de seguranga com base na PCSI e conversas com o BNDES.').
clause_of('c035_2024_et_00114','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',114,'iv. Melhores praticas de requisitos de seguranga com base na PCSI e conversas com o BNDES.').
et_source_item('et_ocs_035_2024',114,'pagina_14').
et_source_location('et_ocs_035_2024',114,pages([14])).
et_specification('et_ocs_035_2024',114,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','iv. Melhores praticas de requisitos de seguranga com base na PCSI e conversas com o BNDES.').
et_provenance('c035_2024_et_00114','et_ocs_035_2024',paragraphs([114])).
et_provenance_page('c035_2024_et_00114','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00114','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00115','ET 3.1.6','3.1.6 Termo de Referéncia para contracgao de servigo de disponibilizagao de equipamento na modalidade PCaaS, de acordo com o cenario de contratagao a ser decidido pelo BNDES ao longo do estudo.').
clause_of('c035_2024_et_00115','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',115,'3.1.6 Termo de Referéncia para contracgao de servigo de disponibilizagao de equipamento na modalidade PCaaS, de acordo com o cenario de contratagao a ser decidido pelo BNDES ao longo do estudo.').
et_source_item('et_ocs_035_2024',115,'3.1.6').
et_source_location('et_ocs_035_2024',115,pages([14])).
et_specification('et_ocs_035_2024',115,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.6 Termo de Referéncia para contracgao de servigo de disponibilizagao de equipamento na modalidade PCaaS, de acordo com o cenario de contratagao a ser decidido pelo BNDES ao longo do estudo.').
et_provenance('c035_2024_et_00115','et_ocs_035_2024',paragraphs([115])).
et_provenance_page('c035_2024_et_00115','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00115','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00116','ET 3.1.7','3.1.7 Sumario executivo para a contratagao de PCaaS.').
clause_of('c035_2024_et_00116','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',116,'3.1.7 Sumario executivo para a contratagao de PCaaS.').
et_source_item('et_ocs_035_2024',116,'3.1.7').
et_source_location('et_ocs_035_2024',116,pages([14])).
et_specification('et_ocs_035_2024',116,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.1.7 Sumario executivo para a contratagao de PCaaS.').
et_provenance('c035_2024_et_00116','et_ocs_035_2024',paragraphs([116])).
et_provenance_page('c035_2024_et_00116','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00116','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00117','ET 3.1.7','REGIME DE EXECUCAO E SUBCONTRATACAO').
clause_of('c035_2024_et_00117','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',117,'REGIME DE EXECUCAO E SUBCONTRATACAO').
et_source_item('et_ocs_035_2024',117,'pagina_14').
et_source_location('et_ocs_035_2024',117,pages([14])).
et_specification('et_ocs_035_2024',117,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','REGIME DE EXECUCAO E SUBCONTRATACAO').
et_provenance('c035_2024_et_00117','et_ocs_035_2024',paragraphs([117])).
et_provenance_page('c035_2024_et_00117','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00117','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00118','ET 3.2.1','3.2.1 O pagamento dos servicos descritos neste PROJETO BASICO ocorrera conforme discriminado na PROPOSTA COMERCIAL, apés o ACEITE emitido pelo BNDES.').
clause_of('c035_2024_et_00118','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',118,'3.2.1 O pagamento dos servicos descritos neste PROJETO BASICO ocorrera conforme discriminado na PROPOSTA COMERCIAL, apés o ACEITE emitido pelo BNDES.').
et_source_item('et_ocs_035_2024',118,'3.2.1').
et_source_location('et_ocs_035_2024',118,pages([14])).
et_specification('et_ocs_035_2024',118,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.2.1 O pagamento dos servicos descritos neste PROJETO BASICO ocorrera conforme discriminado na PROPOSTA COMERCIAL, apés o ACEITE emitido pelo BNDES.').
et_provenance('c035_2024_et_00118','et_ocs_035_2024',paragraphs([118])).
et_provenance_page('c035_2024_et_00118','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00118','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00119','ET 3.2.2','3.2.2 E vedada a subcontratacao de toda ou de parcela dos servicos pela CONTRATADA.').
clause_of('c035_2024_et_00119','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',119,'3.2.2 E vedada a subcontratacao de toda ou de parcela dos servicos pela CONTRATADA.').
et_source_item('et_ocs_035_2024',119,'3.2.2').
et_source_location('et_ocs_035_2024',119,pages([14])).
et_specification('et_ocs_035_2024',119,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','3.2.2 E vedada a subcontratacao de toda ou de parcela dos servicos pela CONTRATADA.').
et_provenance('c035_2024_et_00119','et_ocs_035_2024',paragraphs([119])).
et_provenance_page('c035_2024_et_00119','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00119','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00120','ET 3.2.2','4 LOCAL E CONDICOES DE ENTREGA E DE PRESTACAO DOS SERVICOS').
clause_of('c035_2024_et_00120','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',120,'4 LOCAL E CONDICOES DE ENTREGA E DE PRESTACAO DOS SERVICOS').
et_source_item('et_ocs_035_2024',120,'pagina_14').
et_source_location('et_ocs_035_2024',120,pages([14])).
et_specification('et_ocs_035_2024',120,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','4 LOCAL E CONDICOES DE ENTREGA E DE PRESTACAO DOS SERVICOS').
et_provenance('c035_2024_et_00120','et_ocs_035_2024',paragraphs([120])).
et_provenance_page('c035_2024_et_00120','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00120','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00121','ET 5.1','5.1.').
clause_of('c035_2024_et_00121','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',121,'5.1.').
et_source_item('et_ocs_035_2024',121,'5.1').
et_source_location('et_ocs_035_2024',121,pages([14])).
et_specification('et_ocs_035_2024',121,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.1.').
et_provenance('c035_2024_et_00121','et_ocs_035_2024',paragraphs([121])).
et_provenance_page('c035_2024_et_00121','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00121','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00122','ET 5.1','5.1.').
clause_of('c035_2024_et_00122','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',122,'5.1.').
et_source_item('et_ocs_035_2024',122,'5.1').
et_source_location('et_ocs_035_2024',122,pages([14])).
et_specification('et_ocs_035_2024',122,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.1.').
et_provenance('c035_2024_et_00122','et_ocs_035_2024',paragraphs([122])).
et_provenance_page('c035_2024_et_00122','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00122','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00123','ET 5.1','5.1.').
clause_of('c035_2024_et_00123','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',123,'5.1.').
et_source_item('et_ocs_035_2024',123,'5.1').
et_source_location('et_ocs_035_2024',123,pages([14])).
et_specification('et_ocs_035_2024',123,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.1.').
et_provenance('c035_2024_et_00123','et_ocs_035_2024',paragraphs([123])).
et_provenance_page('c035_2024_et_00123','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00123','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00124','ET 5.1','5.1.').
clause_of('c035_2024_et_00124','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',124,'5.1.').
et_source_item('et_ocs_035_2024',124,'5.1').
et_source_location('et_ocs_035_2024',124,pages([14])).
et_specification('et_ocs_035_2024',124,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.1.').
et_provenance('c035_2024_et_00124','et_ocs_035_2024',paragraphs([124])).
et_provenance_page('c035_2024_et_00124','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00124','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00125','ET 5.1','Os PRODUTOS a que se refere este PROJETO BASICO serao elaborados nas dependéncias da CONTRATADA, cabendo a esta toda a responsabilidade quanto a infraestrutura e meios necessdrios a plena execugao dos servigos.').
clause_of('c035_2024_et_00125','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',125,'Os PRODUTOS a que se refere este PROJETO BASICO serao elaborados nas dependéncias da CONTRATADA, cabendo a esta toda a responsabilidade quanto a infraestrutura e meios necessdrios a plena execugao dos servigos.').
et_source_item('et_ocs_035_2024',125,'pagina_14').
et_source_location('et_ocs_035_2024',125,pages([14])).
et_specification('et_ocs_035_2024',125,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Os PRODUTOS a que se refere este PROJETO BASICO serao elaborados nas dependéncias da CONTRATADA, cabendo a esta toda a responsabilidade quanto a infraestrutura e meios necessdrios a plena execugao dos servigos.').
et_provenance('c035_2024_et_00125','et_ocs_035_2024',paragraphs([125])).
et_provenance_page('c035_2024_et_00125','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00125','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00126','ET 5.1','Serao realizadas reunides por videoconferéncia.').
clause_of('c035_2024_et_00126','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',126,'Serao realizadas reunides por videoconferéncia.').
et_source_item('et_ocs_035_2024',126,'pagina_14').
et_source_location('et_ocs_035_2024',126,pages([14])).
et_specification('et_ocs_035_2024',126,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Serao realizadas reunides por videoconferéncia.').
et_provenance('c035_2024_et_00126','et_ocs_035_2024',paragraphs([126])).
et_provenance_page('c035_2024_et_00126','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00126','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00127','ET 5.1','A CONTRATADA realizara todas as atividades necessarias, no ambito dos PRODUTOS, para atingir 0 escopo do CONTRATO, mantendo a qualidade e€ o prazo acordados para a execucao dos servicos.').
clause_of('c035_2024_et_00127','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',127,'A CONTRATADA realizara todas as atividades necessarias, no ambito dos PRODUTOS, para atingir 0 escopo do CONTRATO, mantendo a qualidade e€ o prazo acordados para a execucao dos servicos.').
et_source_item('et_ocs_035_2024',127,'pagina_14').
et_source_location('et_ocs_035_2024',127,pages([14])).
et_specification('et_ocs_035_2024',127,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','A CONTRATADA realizara todas as atividades necessarias, no ambito dos PRODUTOS, para atingir 0 escopo do CONTRATO, mantendo a qualidade e€ o prazo acordados para a execucao dos servicos.').
et_provenance('c035_2024_et_00127','et_ocs_035_2024',paragraphs([127])).
et_provenance_page('c035_2024_et_00127','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00127','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00128','ET 5.1','Caso a CONTRATADA necessite de outras informag6des durante a execugao dos servigos, deverd solicitar imediatamente. A pertinéncia desta solicitagdo estara sujeita a avaliagao e aprovagao pelo BNDES.').
clause_of('c035_2024_et_00128','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',128,'Caso a CONTRATADA necessite de outras informag6des durante a execugao dos servigos, deverd solicitar imediatamente. A pertinéncia desta solicitagdo estara sujeita a avaliagao e aprovagao pelo BNDES.').
et_source_item('et_ocs_035_2024',128,'pagina_14').
et_source_location('et_ocs_035_2024',128,pages([14])).
et_specification('et_ocs_035_2024',128,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Caso a CONTRATADA necessite de outras informag6des durante a execugao dos servigos, deverd solicitar imediatamente. A pertinéncia desta solicitagdo estara sujeita a avaliagao e aprovagao pelo BNDES.').
et_provenance('c035_2024_et_00128','et_ocs_035_2024',paragraphs([128])).
et_provenance_page('c035_2024_et_00128','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_et_00128','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00129','ET 5.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00129','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',129,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',129,'pagina_15').
et_source_location('et_ocs_035_2024',129,pages([15])).
et_specification('et_ocs_035_2024',129,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00129','et_ocs_035_2024',paragraphs([129])).
et_provenance_page('c035_2024_et_00129','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00129','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00130','ET 5.1','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00130','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',130,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',130,'pagina_15').
et_source_location('et_ocs_035_2024',130,pages([15])).
et_specification('et_ocs_035_2024',130,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00130','et_ocs_035_2024',paragraphs([130])).
et_provenance_page('c035_2024_et_00130','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00130','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00131','ET 5.1','5 RECEBIMENTO DOS PRODUTOS').
clause_of('c035_2024_et_00131','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',131,'5 RECEBIMENTO DOS PRODUTOS').
et_source_item('et_ocs_035_2024',131,'pagina_15').
et_source_location('et_ocs_035_2024',131,pages([15])).
et_specification('et_ocs_035_2024',131,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5 RECEBIMENTO DOS PRODUTOS').
et_provenance('c035_2024_et_00131','et_ocs_035_2024',paragraphs([131])).
et_provenance_page('c035_2024_et_00131','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00131','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00132','ET 5.1','5.1.').
clause_of('c035_2024_et_00132','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',132,'5.1.').
et_source_item('et_ocs_035_2024',132,'5.1').
et_source_location('et_ocs_035_2024',132,pages([15])).
et_specification('et_ocs_035_2024',132,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.1.').
et_provenance('c035_2024_et_00132','et_ocs_035_2024',paragraphs([132])).
et_provenance_page('c035_2024_et_00132','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00132','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00133','ET 5','5.2').
clause_of('c035_2024_et_00133','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',133,'5.2').
et_source_item('et_ocs_035_2024',133,'5').
et_source_location('et_ocs_035_2024',133,pages([15])).
et_specification('et_ocs_035_2024',133,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.2').
et_provenance('c035_2024_et_00133','et_ocs_035_2024',paragraphs([133])).
et_provenance_page('c035_2024_et_00133','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00133','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00134','ET 5','5.3').
clause_of('c035_2024_et_00134','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',134,'5.3').
et_source_item('et_ocs_035_2024',134,'5').
et_source_location('et_ocs_035_2024',134,pages([15])).
et_specification('et_ocs_035_2024',134,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.3').
et_provenance('c035_2024_et_00134','et_ocs_035_2024',paragraphs([134])).
et_provenance_page('c035_2024_et_00134','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00134','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00135','ET 5','Os PRODUTOS a serem entregues pela CONTRATADA devem estar, obrigatoriamente, em suas verses finais, nado devendo ser entregues, para este fim, em suas versOes preliminares, drafts, rascunhos ou similares.').
clause_of('c035_2024_et_00135','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',135,'Os PRODUTOS a serem entregues pela CONTRATADA devem estar, obrigatoriamente, em suas verses finais, nado devendo ser entregues, para este fim, em suas versOes preliminares, drafts, rascunhos ou similares.').
et_source_item('et_ocs_035_2024',135,'pagina_15').
et_source_location('et_ocs_035_2024',135,pages([15])).
et_specification('et_ocs_035_2024',135,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Os PRODUTOS a serem entregues pela CONTRATADA devem estar, obrigatoriamente, em suas verses finais, nado devendo ser entregues, para este fim, em suas versOes preliminares, drafts, rascunhos ou similares.').
et_provenance('c035_2024_et_00135','et_ocs_035_2024',paragraphs([135])).
et_provenance_page('c035_2024_et_00135','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00135','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00136','ET 5','Entregue o PRODUTO pela CONTRATADA, 0 GESTOR DO CONTRATO emitira o respectivo RECIBO e dara inicio a verificagao da sua conformidade com as especificag6es técnicas previstas neste PROJETO BASICO, no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
clause_of('c035_2024_et_00136','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',136,'Entregue o PRODUTO pela CONTRATADA, 0 GESTOR DO CONTRATO emitira o respectivo RECIBO e dara inicio a verificagao da sua conformidade com as especificag6es técnicas previstas neste PROJETO BASICO, no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
et_source_item('et_ocs_035_2024',136,'pagina_15').
et_source_location('et_ocs_035_2024',136,pages([15])).
et_specification('et_ocs_035_2024',136,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Entregue o PRODUTO pela CONTRATADA, 0 GESTOR DO CONTRATO emitira o respectivo RECIBO e dara inicio a verificagao da sua conformidade com as especificag6es técnicas previstas neste PROJETO BASICO, no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessarios.').
et_provenance('c035_2024_et_00136','et_ocs_035_2024',paragraphs([136])).
et_provenance_page('c035_2024_et_00136','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00136','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00137','ET 5','Verificada a necessidade de ajustes, corregdes e/ou substituigdes, o seguinte procedimento sera adotado:').
clause_of('c035_2024_et_00137','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',137,'Verificada a necessidade de ajustes, corregdes e/ou substituigdes, o seguinte procedimento sera adotado:').
et_source_item('et_ocs_035_2024',137,'pagina_15').
et_source_location('et_ocs_035_2024',137,pages([15])).
et_specification('et_ocs_035_2024',137,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Verificada a necessidade de ajustes, corregdes e/ou substituigdes, o seguinte procedimento sera adotado:').
et_provenance('c035_2024_et_00137','et_ocs_035_2024',paragraphs([137])).
et_provenance_page('c035_2024_et_00137','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00137','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00138','ET 5.3.1','5.3.1. A CONTRATADA sera convocada por escrito, por carta ou e-mail, a efetud- los, as suas expensas, em prazo a ser definido pelo BNDES, ou, na auséncia de acordo, em até 15 (quinze) dias corridos, contados da data da convocagao.').
clause_of('c035_2024_et_00138','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',138,'5.3.1. A CONTRATADA sera convocada por escrito, por carta ou e-mail, a efetud- los, as suas expensas, em prazo a ser definido pelo BNDES, ou, na auséncia de acordo, em até 15 (quinze) dias corridos, contados da data da convocagao.').
et_source_item('et_ocs_035_2024',138,'5.3.1').
et_source_location('et_ocs_035_2024',138,pages([15])).
et_specification('et_ocs_035_2024',138,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.3.1. A CONTRATADA sera convocada por escrito, por carta ou e-mail, a efetud- los, as suas expensas, em prazo a ser definido pelo BNDES, ou, na auséncia de acordo, em até 15 (quinze) dias corridos, contados da data da convocagao.').
et_provenance('c035_2024_et_00138','et_ocs_035_2024',paragraphs([138])).
et_provenance_page('c035_2024_et_00138','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00138','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00139','ET 5.3.2','5.3.2. Realizados os ajustes e/ou as substituigdes solicitadas pelo BNDES, sera realizada nova avaliagao de conformidade pelo BNDES.').
clause_of('c035_2024_et_00139','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',139,'5.3.2. Realizados os ajustes e/ou as substituigdes solicitadas pelo BNDES, sera realizada nova avaliagao de conformidade pelo BNDES.').
et_source_item('et_ocs_035_2024',139,'5.3.2').
et_source_location('et_ocs_035_2024',139,pages([15])).
et_specification('et_ocs_035_2024',139,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.3.2. Realizados os ajustes e/ou as substituigdes solicitadas pelo BNDES, sera realizada nova avaliagao de conformidade pelo BNDES.').
et_provenance('c035_2024_et_00139','et_ocs_035_2024',paragraphs([139])).
et_provenance_page('c035_2024_et_00139','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00139','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00140','ET 5.3.3','5.3.3. Nao realizados os ajustes e/ou as substituigdes solicitadas até a data estabelecida pelo BNDES ou em até 15 (quinze) dias corridos, contados da data da convocagao, nos termos previstos no item 5.3.1, 0 objeto PRODUTO sera rejeitado total ou parcialmente, ficando a CONTRATADA sujeita a aplicagao das penalidades previstas no CONTRATO.').
clause_of('c035_2024_et_00140','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',140,'5.3.3. Nao realizados os ajustes e/ou as substituigdes solicitadas até a data estabelecida pelo BNDES ou em até 15 (quinze) dias corridos, contados da data da convocagao, nos termos previstos no item 5.3.1, 0 objeto PRODUTO sera rejeitado total ou parcialmente, ficando a CONTRATADA sujeita a aplicagao das penalidades previstas no CONTRATO.').
et_source_item('et_ocs_035_2024',140,'5.3.3').
et_source_location('et_ocs_035_2024',140,pages([15])).
et_specification('et_ocs_035_2024',140,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.3.3. Nao realizados os ajustes e/ou as substituigdes solicitadas até a data estabelecida pelo BNDES ou em até 15 (quinze) dias corridos, contados da data da convocagao, nos termos previstos no item 5.3.1, 0 objeto PRODUTO sera rejeitado total ou parcialmente, ficando a CONTRATADA sujeita a aplicagao das penalidades previstas no CONTRATO.').
et_provenance('c035_2024_et_00140','et_ocs_035_2024',paragraphs([140])).
et_provenance_page('c035_2024_et_00140','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00140','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00141','ET 5','5.4').
clause_of('c035_2024_et_00141','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',141,'5.4').
et_source_item('et_ocs_035_2024',141,'5').
et_source_location('et_ocs_035_2024',141,pages([15])).
et_specification('et_ocs_035_2024',141,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.4').
et_provenance('c035_2024_et_00141','et_ocs_035_2024',paragraphs([141])).
et_provenance_page('c035_2024_et_00141','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00141','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00142','ET 5','5.5').
clause_of('c035_2024_et_00142','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',142,'5.5').
et_source_item('et_ocs_035_2024',142,'5').
et_source_location('et_ocs_035_2024',142,pages([15])).
et_specification('et_ocs_035_2024',142,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','5.5').
et_provenance('c035_2024_et_00142','et_ocs_035_2024',paragraphs([142])).
et_provenance_page('c035_2024_et_00142','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00142','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00143','ET 5','Apos a verificagao de conformidade dos PRODUTOS com os critérios de aceitacao especificados no PROJETO BASICO e demais anexos ao CONTRATO, 0 GESTOR DO CONTRATO emitira o ACEITE do PRODUTO.').
clause_of('c035_2024_et_00143','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',143,'Apos a verificagao de conformidade dos PRODUTOS com os critérios de aceitacao especificados no PROJETO BASICO e demais anexos ao CONTRATO, 0 GESTOR DO CONTRATO emitira o ACEITE do PRODUTO.').
et_source_item('et_ocs_035_2024',143,'pagina_15').
et_source_location('et_ocs_035_2024',143,pages([15])).
et_specification('et_ocs_035_2024',143,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Apos a verificagao de conformidade dos PRODUTOS com os critérios de aceitacao especificados no PROJETO BASICO e demais anexos ao CONTRATO, 0 GESTOR DO CONTRATO emitira o ACEITE do PRODUTO.').
et_provenance('c035_2024_et_00143','et_ocs_035_2024',paragraphs([143])).
et_provenance_page('c035_2024_et_00143','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00143','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00144','ET 5','Verificado o atendimento das especificagdes, condigdes e obrigagdes previstas neste PROJETO BASICO, no CONTRATO e em seus anexos, 0 GESTOR DO CONTRATO emitira o ACEITE, observado que este recebimento:').
clause_of('c035_2024_et_00144','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',144,'Verificado o atendimento das especificagdes, condigdes e obrigagdes previstas neste PROJETO BASICO, no CONTRATO e em seus anexos, 0 GESTOR DO CONTRATO emitira o ACEITE, observado que este recebimento:').
et_source_item('et_ocs_035_2024',144,'pagina_15').
et_source_location('et_ocs_035_2024',144,pages([15])).
et_specification('et_ocs_035_2024',144,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Verificado o atendimento das especificagdes, condigdes e obrigagdes previstas neste PROJETO BASICO, no CONTRATO e em seus anexos, 0 GESTOR DO CONTRATO emitira o ACEITE, observado que este recebimento:').
et_provenance('c035_2024_et_00144','et_ocs_035_2024',paragraphs([144])).
et_provenance_page('c035_2024_et_00144','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00144','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00145','ET 5','a) constitui condigdo indispensavel para o pagamento do valor ajustado;').
clause_of('c035_2024_et_00145','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',145,'a) constitui condigdo indispensavel para o pagamento do valor ajustado;').
et_source_item('et_ocs_035_2024',145,'pagina_15').
et_source_location('et_ocs_035_2024',145,pages([15])).
et_specification('et_ocs_035_2024',145,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a) constitui condigdo indispensavel para o pagamento do valor ajustado;').
et_provenance('c035_2024_et_00145','et_ocs_035_2024',paragraphs([145])).
et_provenance_page('c035_2024_et_00145','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00145','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00146','ET 5','b) transfere ao BNDES o contetido, manuseio e disposigdo dos PRODUTOS como seus proprios, mediante a condigdo de que cada copia contenha os avisos e isengdes de responsabilidade da CONTRATADA;').
clause_of('c035_2024_et_00146','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',146,'b) transfere ao BNDES o contetido, manuseio e disposigdo dos PRODUTOS como seus proprios, mediante a condigdo de que cada copia contenha os avisos e isengdes de responsabilidade da CONTRATADA;').
et_source_item('et_ocs_035_2024',146,'pagina_15').
et_source_location('et_ocs_035_2024',146,pages([15])).
et_specification('et_ocs_035_2024',146,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b) transfere ao BNDES o contetido, manuseio e disposigdo dos PRODUTOS como seus proprios, mediante a condigdo de que cada copia contenha os avisos e isengdes de responsabilidade da CONTRATADA;').
et_provenance('c035_2024_et_00146','et_ocs_035_2024',paragraphs([146])).
et_provenance_page('c035_2024_et_00146','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00146','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00147','ET 5','c) nao exclui a_ responsabilidade da CONTRATADA por incorregdes reveladas posteriormente, nem pela garantia dos servigos realizados;').
clause_of('c035_2024_et_00147','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',147,'c) nao exclui a_ responsabilidade da CONTRATADA por incorregdes reveladas posteriormente, nem pela garantia dos servigos realizados;').
et_source_item('et_ocs_035_2024',147,'pagina_15').
et_source_location('et_ocs_035_2024',147,pages([15])).
et_specification('et_ocs_035_2024',147,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','c) nao exclui a_ responsabilidade da CONTRATADA por incorregdes reveladas posteriormente, nem pela garantia dos servigos realizados;').
et_provenance('c035_2024_et_00147','et_ocs_035_2024',paragraphs([147])).
et_provenance_page('c035_2024_et_00147','et_ocs_035_2024',pages([15])).
et_clause_scope('c035_2024_et_00147','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00148','ET 5','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00148','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',148,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',148,'pagina_16').
et_source_location('et_ocs_035_2024',148,pages([16])).
et_specification('et_ocs_035_2024',148,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00148','et_ocs_035_2024',paragraphs([148])).
et_provenance_page('c035_2024_et_00148','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00148','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00149','ET 5','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00149','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',149,'yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',149,'pagina_16').
et_source_location('et_ocs_035_2024',149,pages([16])).
et_specification('et_ocs_035_2024',149,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00149','et_ocs_035_2024',paragraphs([149])).
et_provenance_page('c035_2024_et_00149','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00149','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00150','ET 5','d) nao exclui a responsabilidade ético-profissional pela perfeita execucao contratual, dentro dos limites estabelecidos pela lei ou pelo CONTRATO; e').
clause_of('c035_2024_et_00150','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',150,'d) nao exclui a responsabilidade ético-profissional pela perfeita execucao contratual, dentro dos limites estabelecidos pela lei ou pelo CONTRATO; e').
et_source_item('et_ocs_035_2024',150,'pagina_16').
et_source_location('et_ocs_035_2024',150,pages([16])).
et_specification('et_ocs_035_2024',150,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','d) nao exclui a responsabilidade ético-profissional pela perfeita execucao contratual, dentro dos limites estabelecidos pela lei ou pelo CONTRATO; e').
et_provenance('c035_2024_et_00150','et_ocs_035_2024',paragraphs([150])).
et_provenance_page('c035_2024_et_00150','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00150','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00151','ET 5','e) nao exclui a obrigagdo da CONTRATADA em. efetuar atualizagGes e ajustes posteriores dos PRODUTOS de modo a').
clause_of('c035_2024_et_00151','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',151,'e) nao exclui a obrigagdo da CONTRATADA em. efetuar atualizagGes e ajustes posteriores dos PRODUTOS de modo a').
et_source_item('et_ocs_035_2024',151,'pagina_16').
et_source_location('et_ocs_035_2024',151,pages([16])).
et_specification('et_ocs_035_2024',151,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','e) nao exclui a obrigagdo da CONTRATADA em. efetuar atualizagGes e ajustes posteriores dos PRODUTOS de modo a').
et_provenance('c035_2024_et_00151','et_ocs_035_2024',paragraphs([151])).
et_provenance_page('c035_2024_et_00151','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00151','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00152','ET 5','atender ao processo de desestatizagao, de acordo com este PROJETO BASICO.').
clause_of('c035_2024_et_00152','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',152,'atender ao processo de desestatizagao, de acordo com este PROJETO BASICO.').
et_source_item('et_ocs_035_2024',152,'pagina_16').
et_source_location('et_ocs_035_2024',152,pages([16])).
et_specification('et_ocs_035_2024',152,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','atender ao processo de desestatizagao, de acordo com este PROJETO BASICO.').
et_provenance('c035_2024_et_00152','et_ocs_035_2024',paragraphs([152])).
et_provenance_page('c035_2024_et_00152','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00152','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00153','ET 5','6 EXECUCAO DO OBJETO').
clause_of('c035_2024_et_00153','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',153,'6 EXECUCAO DO OBJETO').
et_source_item('et_ocs_035_2024',153,'pagina_16').
et_source_location('et_ocs_035_2024',153,pages([16])).
et_specification('et_ocs_035_2024',153,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','6 EXECUCAO DO OBJETO').
et_provenance('c035_2024_et_00153','et_ocs_035_2024',paragraphs([153])).
et_provenance_page('c035_2024_et_00153','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00153','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00154','ET 5','O objeto sera executado de acordo com as atividades e procedimentos descritos abaixo:').
clause_of('c035_2024_et_00154','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',154,'O objeto sera executado de acordo com as atividades e procedimentos descritos abaixo:').
et_source_item('et_ocs_035_2024',154,'pagina_16').
et_source_location('et_ocs_035_2024',154,pages([16])).
et_specification('et_ocs_035_2024',154,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','O objeto sera executado de acordo com as atividades e procedimentos descritos abaixo:').
et_provenance('c035_2024_et_00154','et_ocs_035_2024',paragraphs([154])).
et_provenance_page('c035_2024_et_00154','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00154','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00155','ET 6','6.1').
clause_of('c035_2024_et_00155','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',155,'6.1').
et_source_item('et_ocs_035_2024',155,'6').
et_source_location('et_ocs_035_2024',155,pages([16])).
et_specification('et_ocs_035_2024',155,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','6.1').
et_provenance('c035_2024_et_00155','et_ocs_035_2024',paragraphs([155])).
et_provenance_page('c035_2024_et_00155','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00155','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00156','ET 6','6.2').
clause_of('c035_2024_et_00156','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',156,'6.2').
et_source_item('et_ocs_035_2024',156,'6').
et_source_location('et_ocs_035_2024',156,pages([16])).
et_specification('et_ocs_035_2024',156,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','6.2').
et_provenance('c035_2024_et_00156','et_ocs_035_2024',paragraphs([156])).
et_provenance_page('c035_2024_et_00156','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00156','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00157','ET 6','6.3').
clause_of('c035_2024_et_00157','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',157,'6.3').
et_source_item('et_ocs_035_2024',157,'6').
et_source_location('et_ocs_035_2024',157,pages([16])).
et_specification('et_ocs_035_2024',157,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','6.3').
et_provenance('c035_2024_et_00157','et_ocs_035_2024',paragraphs([157])).
et_provenance_page('c035_2024_et_00157','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00157','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00158','ET 6','Todos os PRODUTOS deverao ser entregues em versao digital, utilizando-se, para tanto, do MS-Word e do MS-Excel.').
clause_of('c035_2024_et_00158','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',158,'Todos os PRODUTOS deverao ser entregues em versao digital, utilizando-se, para tanto, do MS-Word e do MS-Excel.').
et_source_item('et_ocs_035_2024',158,'pagina_16').
et_source_location('et_ocs_035_2024',158,pages([16])).
et_specification('et_ocs_035_2024',158,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Todos os PRODUTOS deverao ser entregues em versao digital, utilizando-se, para tanto, do MS-Word e do MS-Excel.').
et_provenance('c035_2024_et_00158','et_ocs_035_2024',paragraphs([158])).
et_provenance_page('c035_2024_et_00158','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00158','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00159','ET 6','O material produzido pela CONTRATADA, a exemplo de planilhas de calculo e outros entregues em meio magnético, devera ser acompanhado de todas as formulas, senhas protetoras e outros mecanismos de seguranga utilizados.').
clause_of('c035_2024_et_00159','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',159,'O material produzido pela CONTRATADA, a exemplo de planilhas de calculo e outros entregues em meio magnético, devera ser acompanhado de todas as formulas, senhas protetoras e outros mecanismos de seguranga utilizados.').
et_source_item('et_ocs_035_2024',159,'pagina_16').
et_source_location('et_ocs_035_2024',159,pages([16])).
et_specification('et_ocs_035_2024',159,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','O material produzido pela CONTRATADA, a exemplo de planilhas de calculo e outros entregues em meio magnético, devera ser acompanhado de todas as formulas, senhas protetoras e outros mecanismos de seguranga utilizados.').
et_provenance('c035_2024_et_00159','et_ocs_035_2024',paragraphs([159])).
et_provenance_page('c035_2024_et_00159','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00159','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00160','ET 6','O procedimento para entrega dos PRODUTOS e execucao das demais atividades poderao ser modificados a critério do BNDES ou por solicitagao da CONTRATADA, mediante aprovagdo do BNDES, sem que lhe seja imputado quaisquer 6nus.').
clause_of('c035_2024_et_00160','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',160,'O procedimento para entrega dos PRODUTOS e execucao das demais atividades poderao ser modificados a critério do BNDES ou por solicitagao da CONTRATADA, mediante aprovagdo do BNDES, sem que lhe seja imputado quaisquer 6nus.').
et_source_item('et_ocs_035_2024',160,'pagina_16').
et_source_location('et_ocs_035_2024',160,pages([16])).
et_specification('et_ocs_035_2024',160,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','O procedimento para entrega dos PRODUTOS e execucao das demais atividades poderao ser modificados a critério do BNDES ou por solicitagao da CONTRATADA, mediante aprovagdo do BNDES, sem que lhe seja imputado quaisquer 6nus.').
et_provenance('c035_2024_et_00160','et_ocs_035_2024',paragraphs([160])).
et_provenance_page('c035_2024_et_00160','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00160','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00161','ET 6','7 CONDICOES PARA ACEITACAO DA PROPOSTA').
clause_of('c035_2024_et_00161','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',161,'7 CONDICOES PARA ACEITACAO DA PROPOSTA').
et_source_item('et_ocs_035_2024',161,'pagina_16').
et_source_location('et_ocs_035_2024',161,pages([16])).
et_specification('et_ocs_035_2024',161,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','7 CONDICOES PARA ACEITACAO DA PROPOSTA').
et_provenance('c035_2024_et_00161','et_ocs_035_2024',paragraphs([161])).
et_provenance_page('c035_2024_et_00161','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00161','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00162','ET 7','7.1').
clause_of('c035_2024_et_00162','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',162,'7.1').
et_source_item('et_ocs_035_2024',162,'7').
et_source_location('et_ocs_035_2024',162,pages([16])).
et_specification('et_ocs_035_2024',162,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','7.1').
et_provenance('c035_2024_et_00162','et_ocs_035_2024',paragraphs([162])).
et_provenance_page('c035_2024_et_00162','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00162','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00163','ET 7','7.2').
clause_of('c035_2024_et_00163','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',163,'7.2').
et_source_item('et_ocs_035_2024',163,'7').
et_source_location('et_ocs_035_2024',163,pages([16])).
et_specification('et_ocs_035_2024',163,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','7.2').
et_provenance('c035_2024_et_00163','et_ocs_035_2024',paragraphs([163])).
et_provenance_page('c035_2024_et_00163','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00163','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00164','ET 7','O PARTICIPANTE devera apresentar, como condigdo para aceitacao da proposta, proposta de prego cotada pelo valor global do objeto do processo seletivo, conforme as especificagdes e demais exigéncias citadas no processo seletivo, no qual ja deverao estar incluidos todos os impostos, taxas e contribuig6es, fiscais ou parafiscais, bem como quaisquer outras despesas necessdrias a execugao do objeto do CONTRATO.').
clause_of('c035_2024_et_00164','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',164,'O PARTICIPANTE devera apresentar, como condigdo para aceitacao da proposta, proposta de prego cotada pelo valor global do objeto do processo seletivo, conforme as especificagdes e demais exigéncias citadas no processo seletivo, no qual ja deverao estar incluidos todos os impostos, taxas e contribuig6es, fiscais ou parafiscais, bem como quaisquer outras despesas necessdrias a execugao do objeto do CONTRATO.').
et_source_item('et_ocs_035_2024',164,'pagina_16').
et_source_location('et_ocs_035_2024',164,pages([16])).
et_specification('et_ocs_035_2024',164,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','O PARTICIPANTE devera apresentar, como condigdo para aceitacao da proposta, proposta de prego cotada pelo valor global do objeto do processo seletivo, conforme as especificagdes e demais exigéncias citadas no processo seletivo, no qual ja deverao estar incluidos todos os impostos, taxas e contribuig6es, fiscais ou parafiscais, bem como quaisquer outras despesas necessdrias a execugao do objeto do CONTRATO.').
et_provenance('c035_2024_et_00164','et_ocs_035_2024',paragraphs([164])).
et_provenance_page('c035_2024_et_00164','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00164','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00165','ET 7','Deverao estar inclufdos no valor ofertado todos os beneficios e os custos diretos e indiretos decorrentes da execugao do objeto do presente processo seletivo, assim entendidas nao s6 as despesas diretas, com a aquisicao de materiais e pagamento de profissionais, como também as indiretas, dentre elas despesas com locomogao de_ seus profissionais (transportes), hospedagem e alimentacgao dos mesmos, despesas financeiras, contribuigdes devidas a Previdéncia Social, encargos sociais e trabalhistas, impostos, taxas, contribuigdes parafiscais e emolumentos incidentes sobre os servicos, ou Outras quaisquer despesas, sejam de que natureza forem, observado o disposto no subitem abaixo.').
clause_of('c035_2024_et_00165','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',165,'Deverao estar inclufdos no valor ofertado todos os beneficios e os custos diretos e indiretos decorrentes da execugao do objeto do presente processo seletivo, assim entendidas nao s6 as despesas diretas, com a aquisicao de materiais e pagamento de profissionais, como também as indiretas, dentre elas despesas com locomogao de_ seus profissionais (transportes), hospedagem e alimentacgao dos mesmos, despesas financeiras, contribuigdes devidas a Previdéncia Social, encargos sociais e trabalhistas, impostos, taxas, contribuigdes parafiscais e emolumentos incidentes sobre os servicos, ou Outras quaisquer despesas, sejam de que natureza forem, observado o disposto no subitem abaixo.').
et_source_item('et_ocs_035_2024',165,'pagina_16').
et_source_location('et_ocs_035_2024',165,pages([16])).
et_specification('et_ocs_035_2024',165,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Deverao estar inclufdos no valor ofertado todos os beneficios e os custos diretos e indiretos decorrentes da execugao do objeto do presente processo seletivo, assim entendidas nao s6 as despesas diretas, com a aquisicao de materiais e pagamento de profissionais, como também as indiretas, dentre elas despesas com locomogao de_ seus profissionais (transportes), hospedagem e alimentacgao dos mesmos, despesas financeiras, contribuigdes devidas a Previdéncia Social, encargos sociais e trabalhistas, impostos, taxas, contribuigdes parafiscais e emolumentos incidentes sobre os servicos, ou Outras quaisquer despesas, sejam de que natureza forem, observado o disposto no subitem abaixo.').
et_provenance('c035_2024_et_00165','et_ocs_035_2024',paragraphs([165])).
et_provenance_page('c035_2024_et_00165','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00165','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00166','ET 7.3.1','7.3.1. O pagamento pelos servigos sera efetuado exclusivamente pelo valor').
clause_of('c035_2024_et_00166','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',166,'7.3.1. O pagamento pelos servigos sera efetuado exclusivamente pelo valor').
et_source_item('et_ocs_035_2024',166,'7.3.1').
et_source_location('et_ocs_035_2024',166,pages([16])).
et_specification('et_ocs_035_2024',166,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','7.3.1. O pagamento pelos servigos sera efetuado exclusivamente pelo valor').
et_provenance('c035_2024_et_00166','et_ocs_035_2024',paragraphs([166])).
et_provenance_page('c035_2024_et_00166','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00166','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00167','ET 7.3.1','integral do CONTRATO.').
clause_of('c035_2024_et_00167','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',167,'integral do CONTRATO.').
et_source_item('et_ocs_035_2024',167,'pagina_16').
et_source_location('et_ocs_035_2024',167,pages([16])).
et_specification('et_ocs_035_2024',167,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','integral do CONTRATO.').
et_provenance('c035_2024_et_00167','et_ocs_035_2024',paragraphs([167])).
et_provenance_page('c035_2024_et_00167','et_ocs_035_2024',pages([16])).
et_clause_scope('c035_2024_et_00167','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00168','ET 7.3.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00168','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',168,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',168,'pagina_17').
et_source_location('et_ocs_035_2024',168,pages([17])).
et_specification('et_ocs_035_2024',168,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00168','et_ocs_035_2024',paragraphs([168])).
et_provenance_page('c035_2024_et_00168','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00168','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00169','ET 7.3.1','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00169','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',169,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',169,'pagina_17').
et_source_location('et_ocs_035_2024',169,pages([17])).
et_specification('et_ocs_035_2024',169,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00169','et_ocs_035_2024',paragraphs([169])).
et_provenance_page('c035_2024_et_00169','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00169','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00170','ET 7.3.1','8 OBRIGACOES DA CONTRATADA').
clause_of('c035_2024_et_00170','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',170,'8 OBRIGACOES DA CONTRATADA').
et_source_item('et_ocs_035_2024',170,'pagina_17').
et_source_location('et_ocs_035_2024',170,pages([17])).
et_specification('et_ocs_035_2024',170,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','8 OBRIGACOES DA CONTRATADA').
et_provenance('c035_2024_et_00170','et_ocs_035_2024',paragraphs([170])).
et_provenance_page('c035_2024_et_00170','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00170','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00171','ET 8.1','8.1.').
clause_of('c035_2024_et_00171','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',171,'8.1.').
et_source_item('et_ocs_035_2024',171,'8.1').
et_source_location('et_ocs_035_2024',171,pages([17])).
et_specification('et_ocs_035_2024',171,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','8.1.').
et_provenance('c035_2024_et_00171','et_ocs_035_2024',paragraphs([171])).
et_provenance_page('c035_2024_et_00171','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00171','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00172','ET 8.2','8.2.').
clause_of('c035_2024_et_00172','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',172,'8.2.').
et_source_item('et_ocs_035_2024',172,'8.2').
et_source_location('et_ocs_035_2024',172,pages([17])).
et_specification('et_ocs_035_2024',172,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','8.2.').
et_provenance('c035_2024_et_00172','et_ocs_035_2024',paragraphs([172])).
et_provenance_page('c035_2024_et_00172','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00172','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00173','ET 8.2','Além de outras obrigacées estipuladas no CONTRATO ou estabelecidas em lei, constituem, ainda, obrigagdes da CONTRATADA aquelas listadas neste PROJETO BASICO, devendo prestar os servicos e entregar os PRODUTOS em alto padrao de qualidade, compativeis com as melhores praticas de mercado.').
clause_of('c035_2024_et_00173','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',173,'Além de outras obrigacées estipuladas no CONTRATO ou estabelecidas em lei, constituem, ainda, obrigagdes da CONTRATADA aquelas listadas neste PROJETO BASICO, devendo prestar os servicos e entregar os PRODUTOS em alto padrao de qualidade, compativeis com as melhores praticas de mercado.').
et_source_item('et_ocs_035_2024',173,'pagina_17').
et_source_location('et_ocs_035_2024',173,pages([17])).
et_specification('et_ocs_035_2024',173,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Além de outras obrigacées estipuladas no CONTRATO ou estabelecidas em lei, constituem, ainda, obrigagdes da CONTRATADA aquelas listadas neste PROJETO BASICO, devendo prestar os servicos e entregar os PRODUTOS em alto padrao de qualidade, compativeis com as melhores praticas de mercado.').
et_provenance('c035_2024_et_00173','et_ocs_035_2024',paragraphs([173])).
et_provenance_page('c035_2024_et_00173','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00173','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00174','ET 8.2','Obriga-se a CONTRATADA a:').
clause_of('c035_2024_et_00174','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',174,'Obriga-se a CONTRATADA a:').
et_source_item('et_ocs_035_2024',174,'pagina_17').
et_source_location('et_ocs_035_2024',174,pages([17])).
et_specification('et_ocs_035_2024',174,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Obriga-se a CONTRATADA a:').
et_provenance('c035_2024_et_00174','et_ocs_035_2024',paragraphs([174])).
et_provenance_page('c035_2024_et_00174','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00174','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00175','ET 8.2','manter, durante a vigéncia do CONTRATO, todas as condigdes exigidas na ocasiao da contratagdo, comprovando, sempre que solicitado pelo BNDES, sua regularidade perante o Fundo de Garantia por Tempo de Servico - FGTS (CRF), a Previdéncia Social (CND), a Receita Federal, a Procuradoria Geral de Fazenda Nacional e demais exigéncias do CONTRATO;').
clause_of('c035_2024_et_00175','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',175,'manter, durante a vigéncia do CONTRATO, todas as condigdes exigidas na ocasiao da contratagdo, comprovando, sempre que solicitado pelo BNDES, sua regularidade perante o Fundo de Garantia por Tempo de Servico - FGTS (CRF), a Previdéncia Social (CND), a Receita Federal, a Procuradoria Geral de Fazenda Nacional e demais exigéncias do CONTRATO;').
et_source_item('et_ocs_035_2024',175,'pagina_17').
et_source_location('et_ocs_035_2024',175,pages([17])).
et_specification('et_ocs_035_2024',175,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','manter, durante a vigéncia do CONTRATO, todas as condigdes exigidas na ocasiao da contratagdo, comprovando, sempre que solicitado pelo BNDES, sua regularidade perante o Fundo de Garantia por Tempo de Servico - FGTS (CRF), a Previdéncia Social (CND), a Receita Federal, a Procuradoria Geral de Fazenda Nacional e demais exigéncias do CONTRATO;').
et_provenance('c035_2024_et_00175','et_ocs_035_2024',paragraphs([175])).
et_provenance_page('c035_2024_et_00175','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00175','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00176','ET 8.2','executar Os servicos objeto do CONTRATO em conformidade com a proposta aprovada, nos exatos moldes estabelecidos no processo seletivo, neste PROJETO BASICO e no CONTRATO, e em conformidade com o respectivo planejamento e instrucGes emitidas pelo BNDES;').
clause_of('c035_2024_et_00176','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',176,'executar Os servicos objeto do CONTRATO em conformidade com a proposta aprovada, nos exatos moldes estabelecidos no processo seletivo, neste PROJETO BASICO e no CONTRATO, e em conformidade com o respectivo planejamento e instrucGes emitidas pelo BNDES;').
et_source_item('et_ocs_035_2024',176,'pagina_17').
et_source_location('et_ocs_035_2024',176,pages([17])).
et_specification('et_ocs_035_2024',176,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','executar Os servicos objeto do CONTRATO em conformidade com a proposta aprovada, nos exatos moldes estabelecidos no processo seletivo, neste PROJETO BASICO e no CONTRATO, e em conformidade com o respectivo planejamento e instrucGes emitidas pelo BNDES;').
et_provenance('c035_2024_et_00176','et_ocs_035_2024',paragraphs([176])).
et_provenance_page('c035_2024_et_00176','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00176','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00177','ET 8.2','conduzir os trabalhos de acordo com as leis, regulamentos, posturas e normas técnicas, vigentes ou que venham a viger em estrita observancia as legislagGes Federal, Estadual e Municipal e a quaisquer ordens ou determinagdes do Poder Publico, incluindo 6rgaos de regulamentagao e fiscalizagao_profissionais, sendo a tinica responsavel pelas infragdes que venham a ser cometidas;').
clause_of('c035_2024_et_00177','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',177,'conduzir os trabalhos de acordo com as leis, regulamentos, posturas e normas técnicas, vigentes ou que venham a viger em estrita observancia as legislagGes Federal, Estadual e Municipal e a quaisquer ordens ou determinagdes do Poder Publico, incluindo 6rgaos de regulamentagao e fiscalizagao_profissionais, sendo a tinica responsavel pelas infragdes que venham a ser cometidas;').
et_source_item('et_ocs_035_2024',177,'pagina_17').
et_source_location('et_ocs_035_2024',177,pages([17])).
et_specification('et_ocs_035_2024',177,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','conduzir os trabalhos de acordo com as leis, regulamentos, posturas e normas técnicas, vigentes ou que venham a viger em estrita observancia as legislagGes Federal, Estadual e Municipal e a quaisquer ordens ou determinagdes do Poder Publico, incluindo 6rgaos de regulamentagao e fiscalizagao_profissionais, sendo a tinica responsavel pelas infragdes que venham a ser cometidas;').
et_provenance('c035_2024_et_00177','et_ocs_035_2024',paragraphs([177])).
et_provenance_page('c035_2024_et_00177','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00177','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00178','ET 8.2','arcar com todos os Onus e obrigagdes concernentes 4 legislagdo social, trabalhista, previdenciaria, tributdaria, fiscal, securitaria, comercial, civil e criminal que se relacionem direta ou indiretamente com a prestagao dos SERVICOS, inclusive no tocante a seus empregados, dirigentes e prepostos, pagando, inclusive, as multas porventura impostas pelas autoridades, de tudo dando ciéncia ao BNDES e cumprindo ao BNDES tao somente o pagamento do preco na forma ajustada;').
clause_of('c035_2024_et_00178','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',178,'arcar com todos os Onus e obrigagdes concernentes 4 legislagdo social, trabalhista, previdenciaria, tributdaria, fiscal, securitaria, comercial, civil e criminal que se relacionem direta ou indiretamente com a prestagao dos SERVICOS, inclusive no tocante a seus empregados, dirigentes e prepostos, pagando, inclusive, as multas porventura impostas pelas autoridades, de tudo dando ciéncia ao BNDES e cumprindo ao BNDES tao somente o pagamento do preco na forma ajustada;').
et_source_item('et_ocs_035_2024',178,'pagina_17').
et_source_location('et_ocs_035_2024',178,pages([17])).
et_specification('et_ocs_035_2024',178,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','arcar com todos os Onus e obrigagdes concernentes 4 legislagdo social, trabalhista, previdenciaria, tributdaria, fiscal, securitaria, comercial, civil e criminal que se relacionem direta ou indiretamente com a prestagao dos SERVICOS, inclusive no tocante a seus empregados, dirigentes e prepostos, pagando, inclusive, as multas porventura impostas pelas autoridades, de tudo dando ciéncia ao BNDES e cumprindo ao BNDES tao somente o pagamento do preco na forma ajustada;').
et_provenance('c035_2024_et_00178','et_ocs_035_2024',paragraphs([178])).
et_provenance_page('c035_2024_et_00178','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00178','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00179','ET 8.2','responsabilizar-se por qualquer 6nus decorrente de possivel chamamento do BNDES em juizo, como litisconsorte, em agao trabalhista ou de reparagao civil em decorréncia da execugdo dos SERVICOS, ficando o BNDES, desde ja, autorizado a glosar, nas faturas, as importancias estimadas com o processo. A inadimpléncia com referéncia aos encargos estabelecidos neste subitem nao transfere ao BNDES a responsabilidade por seu pagamento, nem podera onerar o objeto do contrato;').
clause_of('c035_2024_et_00179','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',179,'responsabilizar-se por qualquer 6nus decorrente de possivel chamamento do BNDES em juizo, como litisconsorte, em agao trabalhista ou de reparagao civil em decorréncia da execugdo dos SERVICOS, ficando o BNDES, desde ja, autorizado a glosar, nas faturas, as importancias estimadas com o processo. A inadimpléncia com referéncia aos encargos estabelecidos neste subitem nao transfere ao BNDES a responsabilidade por seu pagamento, nem podera onerar o objeto do contrato;').
et_source_item('et_ocs_035_2024',179,'pagina_17').
et_source_location('et_ocs_035_2024',179,pages([17])).
et_specification('et_ocs_035_2024',179,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','responsabilizar-se por qualquer 6nus decorrente de possivel chamamento do BNDES em juizo, como litisconsorte, em agao trabalhista ou de reparagao civil em decorréncia da execugdo dos SERVICOS, ficando o BNDES, desde ja, autorizado a glosar, nas faturas, as importancias estimadas com o processo. A inadimpléncia com referéncia aos encargos estabelecidos neste subitem nao transfere ao BNDES a responsabilidade por seu pagamento, nem podera onerar o objeto do contrato;').
et_provenance('c035_2024_et_00179','et_ocs_035_2024',paragraphs([179])).
et_provenance_page('c035_2024_et_00179','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00179','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00180','ET 8.2','responsabilizar-se por todo e qualquer prejuizo financeiro que o BNDES venha a sofrer devido a erros ou incorregdes na execucao dos servigos prestados, nos prazos previstos na legislagdo vigente;').
clause_of('c035_2024_et_00180','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',180,'responsabilizar-se por todo e qualquer prejuizo financeiro que o BNDES venha a sofrer devido a erros ou incorregdes na execucao dos servigos prestados, nos prazos previstos na legislagdo vigente;').
et_source_item('et_ocs_035_2024',180,'pagina_17').
et_source_location('et_ocs_035_2024',180,pages([17])).
et_specification('et_ocs_035_2024',180,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','responsabilizar-se por todo e qualquer prejuizo financeiro que o BNDES venha a sofrer devido a erros ou incorregdes na execucao dos servigos prestados, nos prazos previstos na legislagdo vigente;').
et_provenance('c035_2024_et_00180','et_ocs_035_2024',paragraphs([180])).
et_provenance_page('c035_2024_et_00180','et_ocs_035_2024',pages([17])).
et_clause_scope('c035_2024_et_00180','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00181','ET 8.2','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00181','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',181,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',181,'pagina_18').
et_source_location('et_ocs_035_2024',181,pages([18])).
et_specification('et_ocs_035_2024',181,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00181','et_ocs_035_2024',paragraphs([181])).
et_provenance_page('c035_2024_et_00181','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00181','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00182','ET 8.2','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00182','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',182,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',182,'pagina_18').
et_source_location('et_ocs_035_2024',182,pages([18])).
et_specification('et_ocs_035_2024',182,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00182','et_ocs_035_2024',paragraphs([182])).
et_provenance_page('c035_2024_et_00182','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00182','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00183','ET 8.2','8)').
clause_of('c035_2024_et_00183','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',183,'8)').
et_source_item('et_ocs_035_2024',183,'pagina_18').
et_source_location('et_ocs_035_2024',183,pages([18])).
et_specification('et_ocs_035_2024',183,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','8)').
et_provenance('c035_2024_et_00183','et_ocs_035_2024',paragraphs([183])).
et_provenance_page('c035_2024_et_00183','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00183','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00184','ET 8.2','responsabilizar-se pelas despesas decorrentes da rejeicao dos servicos pelo BNDES, e pelos atrasos acarretados por esta rejeigao, bem como por qualquer multa a que vier a ser imposta pelo BNDES;').
clause_of('c035_2024_et_00184','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',184,'responsabilizar-se pelas despesas decorrentes da rejeicao dos servicos pelo BNDES, e pelos atrasos acarretados por esta rejeigao, bem como por qualquer multa a que vier a ser imposta pelo BNDES;').
et_source_item('et_ocs_035_2024',184,'pagina_18').
et_source_location('et_ocs_035_2024',184,pages([18])).
et_specification('et_ocs_035_2024',184,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','responsabilizar-se pelas despesas decorrentes da rejeicao dos servicos pelo BNDES, e pelos atrasos acarretados por esta rejeigao, bem como por qualquer multa a que vier a ser imposta pelo BNDES;').
et_provenance('c035_2024_et_00184','et_ocs_035_2024',paragraphs([184])).
et_provenance_page('c035_2024_et_00184','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00184','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00185','ET 8.2','comprovar o vinculo juridico entre os integrantes da equipe técnica e a CONTRATADA, sempre que assim solicitado pelo BNDES;').
clause_of('c035_2024_et_00185','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',185,'comprovar o vinculo juridico entre os integrantes da equipe técnica e a CONTRATADA, sempre que assim solicitado pelo BNDES;').
et_source_item('et_ocs_035_2024',185,'pagina_18').
et_source_location('et_ocs_035_2024',185,pages([18])).
et_specification('et_ocs_035_2024',185,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','comprovar o vinculo juridico entre os integrantes da equipe técnica e a CONTRATADA, sempre que assim solicitado pelo BNDES;').
et_provenance('c035_2024_et_00185','et_ocs_035_2024',paragraphs([185])).
et_provenance_page('c035_2024_et_00185','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00185','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00186','ET 8.2','observar as regras do Sistema de Escrituracgao Fiscal Digital das Obrigagoes Fiscais, Previdenciarias e Trabalhistas (eSocial), principalmente no tocante ao envio das informagées exigidas, de acordo com as regulamentag6es vigente;').
clause_of('c035_2024_et_00186','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',186,'observar as regras do Sistema de Escrituracgao Fiscal Digital das Obrigagoes Fiscais, Previdenciarias e Trabalhistas (eSocial), principalmente no tocante ao envio das informagées exigidas, de acordo com as regulamentag6es vigente;').
et_source_item('et_ocs_035_2024',186,'pagina_18').
et_source_location('et_ocs_035_2024',186,pages([18])).
et_specification('et_ocs_035_2024',186,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','observar as regras do Sistema de Escrituracgao Fiscal Digital das Obrigagoes Fiscais, Previdenciarias e Trabalhistas (eSocial), principalmente no tocante ao envio das informagées exigidas, de acordo com as regulamentag6es vigente;').
et_provenance('c035_2024_et_00186','et_ocs_035_2024',paragraphs([186])).
et_provenance_page('c035_2024_et_00186','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00186','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00187','ET 8.2','facilitar o pleno exercicio das fungcées do GESTOR DO CONTRATO, sendo o nao atendimento das solicitagGes feitas pelo BNDES considerado motivo para aplicagao das sang6es contratuais. O exercicio das fung¢des do GESTOR DO CONTRATO nao desobriga a CONTRATADA de sua propria responsabilidade quanto a adequada execucao dos servicos contratados;').
clause_of('c035_2024_et_00187','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',187,'facilitar o pleno exercicio das fungcées do GESTOR DO CONTRATO, sendo o nao atendimento das solicitagGes feitas pelo BNDES considerado motivo para aplicagao das sang6es contratuais. O exercicio das fung¢des do GESTOR DO CONTRATO nao desobriga a CONTRATADA de sua propria responsabilidade quanto a adequada execucao dos servicos contratados;').
et_source_item('et_ocs_035_2024',187,'pagina_18').
et_source_location('et_ocs_035_2024',187,pages([18])).
et_specification('et_ocs_035_2024',187,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','facilitar o pleno exercicio das fungcées do GESTOR DO CONTRATO, sendo o nao atendimento das solicitagGes feitas pelo BNDES considerado motivo para aplicagao das sang6es contratuais. O exercicio das fung¢des do GESTOR DO CONTRATO nao desobriga a CONTRATADA de sua propria responsabilidade quanto a adequada execucao dos servicos contratados;').
et_provenance('c035_2024_et_00187','et_ocs_035_2024',paragraphs([187])).
et_provenance_page('c035_2024_et_00187','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00187','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00188','ET 8.2','assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestacdo dos servigos ou na realizagao de quaisquer ajustes;').
clause_of('c035_2024_et_00188','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',188,'assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestacdo dos servigos ou na realizagao de quaisquer ajustes;').
et_source_item('et_ocs_035_2024',188,'pagina_18').
et_source_location('et_ocs_035_2024',188,pages([18])).
et_specification('et_ocs_035_2024',188,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','assumir inteira responsabilidade técnica e administrativa em relagao ao objeto contratado, nao podendo, sob qualquer hipotese, transferir a outras empresas a responsabilidade por problemas na prestacdo dos servigos ou na realizagao de quaisquer ajustes;').
et_provenance('c035_2024_et_00188','et_ocs_035_2024',paragraphs([188])).
et_provenance_page('c035_2024_et_00188','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00188','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00189','ET 8.2','prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c035_2024_et_00189','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',189,'prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_035_2024',189,'pagina_18').
et_source_location('et_ocs_035_2024',189,pages([18])).
et_specification('et_ocs_035_2024',189,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c035_2024_et_00189','et_ocs_035_2024',paragraphs([189])).
et_provenance_page('c035_2024_et_00189','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00189','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00190','ET 8.2','manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nado tornadas puiblicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagdo dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicacao publicos e/ou privados;').
clause_of('c035_2024_et_00190','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',190,'manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nado tornadas puiblicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagdo dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicacao publicos e/ou privados;').
et_source_item('et_ocs_035_2024',190,'pagina_18').
et_source_location('et_ocs_035_2024',190,pages([18])).
et_specification('et_ocs_035_2024',190,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nado tornadas puiblicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagdo dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicacao publicos e/ou privados;').
et_provenance('c035_2024_et_00190','et_ocs_035_2024',paragraphs([190])).
et_provenance_page('c035_2024_et_00190','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00190','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00191','ET 8.2','cumprir o objeto do CONTRATO, com a equipe técnica bdsica indicada no inicio da execugao contratual, ficando qualquer alteragdo na equipe sujeita a prévia aprovacao pelo BNDES;').
clause_of('c035_2024_et_00191','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',191,'cumprir o objeto do CONTRATO, com a equipe técnica bdsica indicada no inicio da execugao contratual, ficando qualquer alteragdo na equipe sujeita a prévia aprovacao pelo BNDES;').
et_source_item('et_ocs_035_2024',191,'pagina_18').
et_source_location('et_ocs_035_2024',191,pages([18])).
et_specification('et_ocs_035_2024',191,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','cumprir o objeto do CONTRATO, com a equipe técnica bdsica indicada no inicio da execugao contratual, ficando qualquer alteragdo na equipe sujeita a prévia aprovacao pelo BNDES;').
et_provenance('c035_2024_et_00191','et_ocs_035_2024',paragraphs([191])).
et_provenance_page('c035_2024_et_00191','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00191','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00192','ET 8.2','realizar a substituigdo de profissionais, sempre que o BNDES solicitar, em virtude do descumprimento pela CONTRATADA das obrigag6es contratuais previstas neste PROJETO BASICO, em um prazo de 10 (dez) dias titeis, de forma a nao impactar a execugao das atividades objeto do CONTRATO;').
clause_of('c035_2024_et_00192','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',192,'realizar a substituigdo de profissionais, sempre que o BNDES solicitar, em virtude do descumprimento pela CONTRATADA das obrigag6es contratuais previstas neste PROJETO BASICO, em um prazo de 10 (dez) dias titeis, de forma a nao impactar a execugao das atividades objeto do CONTRATO;').
et_source_item('et_ocs_035_2024',192,'pagina_18').
et_source_location('et_ocs_035_2024',192,pages([18])).
et_specification('et_ocs_035_2024',192,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','realizar a substituigdo de profissionais, sempre que o BNDES solicitar, em virtude do descumprimento pela CONTRATADA das obrigag6es contratuais previstas neste PROJETO BASICO, em um prazo de 10 (dez) dias titeis, de forma a nao impactar a execugao das atividades objeto do CONTRATO;').
et_provenance('c035_2024_et_00192','et_ocs_035_2024',paragraphs([192])).
et_provenance_page('c035_2024_et_00192','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00192','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00193','ET 8.2','manter, por seus representantes ou prepostos, sigilo em relacao a terceiros, quanto ao projeto em execucao;').
clause_of('c035_2024_et_00193','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',193,'manter, por seus representantes ou prepostos, sigilo em relacao a terceiros, quanto ao projeto em execucao;').
et_source_item('et_ocs_035_2024',193,'pagina_18').
et_source_location('et_ocs_035_2024',193,pages([18])).
et_specification('et_ocs_035_2024',193,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','manter, por seus representantes ou prepostos, sigilo em relacao a terceiros, quanto ao projeto em execucao;').
et_provenance('c035_2024_et_00193','et_ocs_035_2024',paragraphs([193])).
et_provenance_page('c035_2024_et_00193','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00193','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00194','ET 8.2','notificar imediatamente ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execugao do objeto deste PROJETO BASICO;').
clause_of('c035_2024_et_00194','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',194,'notificar imediatamente ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execugao do objeto deste PROJETO BASICO;').
et_source_item('et_ocs_035_2024',194,'pagina_18').
et_source_location('et_ocs_035_2024',194,pages([18])).
et_specification('et_ocs_035_2024',194,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','notificar imediatamente ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execugao do objeto deste PROJETO BASICO;').
et_provenance('c035_2024_et_00194','et_ocs_035_2024',paragraphs([194])).
et_provenance_page('c035_2024_et_00194','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_et_00194','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00195','ET 8.2','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00195','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',195,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',195,'pagina_19').
et_source_location('et_ocs_035_2024',195,pages([19])).
et_specification('et_ocs_035_2024',195,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00195','et_ocs_035_2024',paragraphs([195])).
et_provenance_page('c035_2024_et_00195','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00195','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00196','ET 8.2','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00196','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',196,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',196,'pagina_19').
et_source_location('et_ocs_035_2024',196,pages([19])).
et_specification('et_ocs_035_2024',196,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00196','et_ocs_035_2024',paragraphs([196])).
et_provenance_page('c035_2024_et_00196','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00196','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00197','ET 8.2','r)').
clause_of('c035_2024_et_00197','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',197,'r)').
et_source_item('et_ocs_035_2024',197,'pagina_19').
et_source_location('et_ocs_035_2024',197,pages([19])).
et_specification('et_ocs_035_2024',197,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','r)').
et_provenance('c035_2024_et_00197','et_ocs_035_2024',paragraphs([197])).
et_provenance_page('c035_2024_et_00197','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00197','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00198','ET 8.2','observar as normas relativas ao sigilo e a confidencialidade de informagGées e dados_ disponibilizados, conforme determinado no TERMO_ DE CONFIDENCIALIDADE (Anexo do Processo Seletivo);').
clause_of('c035_2024_et_00198','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',198,'observar as normas relativas ao sigilo e a confidencialidade de informagGées e dados_ disponibilizados, conforme determinado no TERMO_ DE CONFIDENCIALIDADE (Anexo do Processo Seletivo);').
et_source_item('et_ocs_035_2024',198,'pagina_19').
et_source_location('et_ocs_035_2024',198,pages([19])).
et_specification('et_ocs_035_2024',198,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','observar as normas relativas ao sigilo e a confidencialidade de informagGées e dados_ disponibilizados, conforme determinado no TERMO_ DE CONFIDENCIALIDADE (Anexo do Processo Seletivo);').
et_provenance('c035_2024_et_00198','et_ocs_035_2024',paragraphs([198])).
et_provenance_page('c035_2024_et_00198','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00198','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00199','ET 8.2','apresentar, por ocasiao da realizagao da reuniao preliminar com o GESTOR DO CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo Seletivo), assinados por cada um dos profissionais integrantes da equipe a ser disponibilizada para a execugao dos servicos objeto do CONTRATO;').
clause_of('c035_2024_et_00199','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',199,'apresentar, por ocasiao da realizagao da reuniao preliminar com o GESTOR DO CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo Seletivo), assinados por cada um dos profissionais integrantes da equipe a ser disponibilizada para a execugao dos servicos objeto do CONTRATO;').
et_source_item('et_ocs_035_2024',199,'pagina_19').
et_source_location('et_ocs_035_2024',199,pages([19])).
et_specification('et_ocs_035_2024',199,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','apresentar, por ocasiao da realizagao da reuniao preliminar com o GESTOR DO CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo Seletivo), assinados por cada um dos profissionais integrantes da equipe a ser disponibilizada para a execugao dos servicos objeto do CONTRATO;').
et_provenance('c035_2024_et_00199','et_ocs_035_2024',paragraphs([199])).
et_provenance_page('c035_2024_et_00199','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00199','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00200','ET 8.2','apresentar, como anexo ao CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo_ Seletivo) assinado pelo representante legal da PARTICIPANTE;').
clause_of('c035_2024_et_00200','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',200,'apresentar, como anexo ao CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo_ Seletivo) assinado pelo representante legal da PARTICIPANTE;').
et_source_item('et_ocs_035_2024',200,'pagina_19').
et_source_location('et_ocs_035_2024',200,pages([19])).
et_specification('et_ocs_035_2024',200,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','apresentar, como anexo ao CONTRATO, o TERMO DE CONFIDENCIALIDADE (Anexo ao Processo_ Seletivo) assinado pelo representante legal da PARTICIPANTE;').
et_provenance('c035_2024_et_00200','et_ocs_035_2024',paragraphs([200])).
et_provenance_page('c035_2024_et_00200','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00200','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00201','ET 8.2','cumprir e obedecer as diretrizes e normas da Politica Corporativa de Segurancga da Informacgao do BNDES, a qual deverd ser consultada por intermédio do sitio www.bndes.gov.br ou requisitada ao GESTOR DO CONTRATO, necessarias para resguardar e assegurar que as informag6es sejam preservadas quanto a integridade e confidencialidade, sob pena de responsabilizar-se_ pelo ressarcimento de quaisquer danos, ou_ prejuizos causados ao BNDES, suas subsidiarias ou a terceiros, decorrentes de execucao do CONTRATO, bastando, para tanto, comunicagao por escrito;').
clause_of('c035_2024_et_00201','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',201,'cumprir e obedecer as diretrizes e normas da Politica Corporativa de Segurancga da Informacgao do BNDES, a qual deverd ser consultada por intermédio do sitio www.bndes.gov.br ou requisitada ao GESTOR DO CONTRATO, necessarias para resguardar e assegurar que as informag6es sejam preservadas quanto a integridade e confidencialidade, sob pena de responsabilizar-se_ pelo ressarcimento de quaisquer danos, ou_ prejuizos causados ao BNDES, suas subsidiarias ou a terceiros, decorrentes de execucao do CONTRATO, bastando, para tanto, comunicagao por escrito;').
et_source_item('et_ocs_035_2024',201,'pagina_19').
et_source_location('et_ocs_035_2024',201,pages([19])).
et_specification('et_ocs_035_2024',201,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','cumprir e obedecer as diretrizes e normas da Politica Corporativa de Segurancga da Informacgao do BNDES, a qual deverd ser consultada por intermédio do sitio www.bndes.gov.br ou requisitada ao GESTOR DO CONTRATO, necessarias para resguardar e assegurar que as informag6es sejam preservadas quanto a integridade e confidencialidade, sob pena de responsabilizar-se_ pelo ressarcimento de quaisquer danos, ou_ prejuizos causados ao BNDES, suas subsidiarias ou a terceiros, decorrentes de execucao do CONTRATO, bastando, para tanto, comunicagao por escrito;').
et_provenance('c035_2024_et_00201','et_ocs_035_2024',paragraphs([201])).
et_provenance_page('c035_2024_et_00201','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00201','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00202','ET 8.2','observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual deverd ser consultado por intermédio do _ sitio www.bndes.gov.br ou requisitado ao GESTOR DO CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execucao do objeto pautem seu comportamento e sua atuagdo pelos principios nele constantes;').
clause_of('c035_2024_et_00202','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',202,'observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual deverd ser consultado por intermédio do _ sitio www.bndes.gov.br ou requisitado ao GESTOR DO CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execucao do objeto pautem seu comportamento e sua atuagdo pelos principios nele constantes;').
et_source_item('et_ocs_035_2024',202,'pagina_19').
et_source_location('et_ocs_035_2024',202,pages([19])).
et_specification('et_ocs_035_2024',202,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','observar 0 Codigo de Etica do Sistema BNDES vigente ao tempo da contratagao, o qual deverd ser consultado por intermédio do _ sitio www.bndes.gov.br ou requisitado ao GESTOR DO CONTRATO, assegurando- se de que seus representantes legais e que todos os profissionais envolvidos na execucao do objeto pautem seu comportamento e sua atuagdo pelos principios nele constantes;').
et_provenance('c035_2024_et_00202','et_ocs_035_2024',paragraphs([202])).
et_provenance_page('c035_2024_et_00202','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00202','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00203','ET 8.2','nao participar, direta ou indiretamente, da licitagao de um possivel contrato de equipamentos como servico, que é 0 objetivo desse estudo, a ser considerado pelo BNDES. Considera-se participagao indireta a existéncia de vinculo de natureza técnica, comercial, econémica ou financeira entre a CONTRATADA e algum dos licitantes participantes do certame relacionado ao futuro certame de equipamentos como servigo;').
clause_of('c035_2024_et_00203','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',203,'nao participar, direta ou indiretamente, da licitagao de um possivel contrato de equipamentos como servico, que é 0 objetivo desse estudo, a ser considerado pelo BNDES. Considera-se participagao indireta a existéncia de vinculo de natureza técnica, comercial, econémica ou financeira entre a CONTRATADA e algum dos licitantes participantes do certame relacionado ao futuro certame de equipamentos como servigo;').
et_source_item('et_ocs_035_2024',203,'pagina_19').
et_source_location('et_ocs_035_2024',203,pages([19])).
et_specification('et_ocs_035_2024',203,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','nao participar, direta ou indiretamente, da licitagao de um possivel contrato de equipamentos como servico, que é 0 objetivo desse estudo, a ser considerado pelo BNDES. Considera-se participagao indireta a existéncia de vinculo de natureza técnica, comercial, econémica ou financeira entre a CONTRATADA e algum dos licitantes participantes do certame relacionado ao futuro certame de equipamentos como servigo;').
et_provenance('c035_2024_et_00203','et_ocs_035_2024',paragraphs([203])).
et_provenance_page('c035_2024_et_00203','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00203','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00204','ET 1','1. A restrigao disposta no presente inciso também se aplica:').
clause_of('c035_2024_et_00204','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',204,'1. A restrigao disposta no presente inciso também se aplica:').
et_source_item('et_ocs_035_2024',204,'1').
et_source_location('et_ocs_035_2024',204,pages([19])).
et_specification('et_ocs_035_2024',204,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','1. A restrigao disposta no presente inciso também se aplica:').
et_provenance('c035_2024_et_00204','et_ocs_035_2024',paragraphs([204])).
et_provenance_page('c035_2024_et_00204','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00204','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00205','ET 1','i) aos controladores, controladas, coligadas e entidades sob controle comum da CONTRATADA; e').
clause_of('c035_2024_et_00205','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',205,'i) aos controladores, controladas, coligadas e entidades sob controle comum da CONTRATADA; e').
et_source_item('et_ocs_035_2024',205,'pagina_19').
et_source_location('et_ocs_035_2024',205,pages([19])).
et_specification('et_ocs_035_2024',205,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','i) aos controladores, controladas, coligadas e entidades sob controle comum da CONTRATADA; e').
et_provenance('c035_2024_et_00205','et_ocs_035_2024',paragraphs([205])).
et_provenance_page('c035_2024_et_00205','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00205','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00206','ET 1','ii) as pessoas fisicas e juridicas que atuarao como contratadas ou prepostos da CONTRATADA para a execucado dos servicos técnicos pela CONTRATADA.').
clause_of('c035_2024_et_00206','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',206,'ii) as pessoas fisicas e juridicas que atuarao como contratadas ou prepostos da CONTRATADA para a execucado dos servicos técnicos pela CONTRATADA.').
et_source_item('et_ocs_035_2024',206,'pagina_19').
et_source_location('et_ocs_035_2024',206,pages([19])).
et_specification('et_ocs_035_2024',206,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ii) as pessoas fisicas e juridicas que atuarao como contratadas ou prepostos da CONTRATADA para a execucado dos servicos técnicos pela CONTRATADA.').
et_provenance('c035_2024_et_00206','et_ocs_035_2024',paragraphs([206])).
et_provenance_page('c035_2024_et_00206','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00206','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00207','ET 1','9 OBRIGACOES DO BNDES').
clause_of('c035_2024_et_00207','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',207,'9 OBRIGACOES DO BNDES').
et_source_item('et_ocs_035_2024',207,'pagina_19').
et_source_location('et_ocs_035_2024',207,pages([19])).
et_specification('et_ocs_035_2024',207,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','9 OBRIGACOES DO BNDES').
et_provenance('c035_2024_et_00207','et_ocs_035_2024',paragraphs([207])).
et_provenance_page('c035_2024_et_00207','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00207','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00208','ET 9.1','9.1.').
clause_of('c035_2024_et_00208','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',208,'9.1.').
et_source_item('et_ocs_035_2024',208,'9.1').
et_source_location('et_ocs_035_2024',208,pages([19])).
et_specification('et_ocs_035_2024',208,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','9.1.').
et_provenance('c035_2024_et_00208','et_ocs_035_2024',paragraphs([208])).
et_provenance_page('c035_2024_et_00208','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00208','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00209','ET 9.1','Além de outras obrigacdes estipuladas neste PROJETO BASICO ou estabelecidas em lei, constituem, ainda, obrigagdes do BNDES:').
clause_of('c035_2024_et_00209','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',209,'Além de outras obrigacdes estipuladas neste PROJETO BASICO ou estabelecidas em lei, constituem, ainda, obrigagdes do BNDES:').
et_source_item('et_ocs_035_2024',209,'pagina_19').
et_source_location('et_ocs_035_2024',209,pages([19])).
et_specification('et_ocs_035_2024',209,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Além de outras obrigacdes estipuladas neste PROJETO BASICO ou estabelecidas em lei, constituem, ainda, obrigagdes do BNDES:').
et_provenance('c035_2024_et_00209','et_ocs_035_2024',paragraphs([209])).
et_provenance_page('c035_2024_et_00209','et_ocs_035_2024',pages([19])).
et_clause_scope('c035_2024_et_00209','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00210','ET 9.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00210','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',210,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',210,'pagina_20').
et_source_location('et_ocs_035_2024',210,pages([20])).
et_specification('et_ocs_035_2024',210,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00210','et_ocs_035_2024',paragraphs([210])).
et_provenance_page('c035_2024_et_00210','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00210','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00211','ET 9.1','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00211','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',211,'yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',211,'pagina_20').
et_source_location('et_ocs_035_2024',211,pages([20])).
et_specification('et_ocs_035_2024',211,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restricao de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00211','et_ocs_035_2024',paragraphs([211])).
et_provenance_page('c035_2024_et_00211','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00211','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00212','ET 9.1','a)').
clause_of('c035_2024_et_00212','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',212,'a)').
et_source_item('et_ocs_035_2024',212,'pagina_20').
et_source_location('et_ocs_035_2024',212,pages([20])).
et_specification('et_ocs_035_2024',212,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a)').
et_provenance('c035_2024_et_00212','et_ocs_035_2024',paragraphs([212])).
et_provenance_page('c035_2024_et_00212','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00212','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00213','ET 9.1','b)').
clause_of('c035_2024_et_00213','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',213,'b)').
et_source_item('et_ocs_035_2024',213,'pagina_20').
et_source_location('et_ocs_035_2024',213,pages([20])).
et_specification('et_ocs_035_2024',213,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b)').
et_provenance('c035_2024_et_00213','et_ocs_035_2024',paragraphs([213])).
et_provenance_page('c035_2024_et_00213','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00213','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00214','ET 9.1','c)').
clause_of('c035_2024_et_00214','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',214,'c)').
et_source_item('et_ocs_035_2024',214,'pagina_20').
et_source_location('et_ocs_035_2024',214,pages([20])).
et_specification('et_ocs_035_2024',214,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','c)').
et_provenance('c035_2024_et_00214','et_ocs_035_2024',paragraphs([214])).
et_provenance_page('c035_2024_et_00214','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00214','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00215','ET 9.1','fiscalizar a execucgao do objeto dod CONTRATO;').
clause_of('c035_2024_et_00215','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',215,'fiscalizar a execucgao do objeto dod CONTRATO;').
et_source_item('et_ocs_035_2024',215,'pagina_20').
et_source_location('et_ocs_035_2024',215,pages([20])).
et_specification('et_ocs_035_2024',215,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','fiscalizar a execucgao do objeto dod CONTRATO;').
et_provenance('c035_2024_et_00215','et_ocs_035_2024',paragraphs([215])).
et_provenance_page('c035_2024_et_00215','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00215','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00216','ET 9.1','colaborar no sentido de obter as informagGes necessarias, relacionadas com o').
clause_of('c035_2024_et_00216','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',216,'colaborar no sentido de obter as informagGes necessarias, relacionadas com o').
et_source_item('et_ocs_035_2024',216,'pagina_20').
et_source_location('et_ocs_035_2024',216,pages([20])).
et_specification('et_ocs_035_2024',216,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','colaborar no sentido de obter as informagGes necessarias, relacionadas com o').
et_provenance('c035_2024_et_00216','et_ocs_035_2024',paragraphs([216])).
et_provenance_page('c035_2024_et_00216','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00216','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00217','ET 9.1','processo de desestatizagado, que venham a ser solicitadas pelos representantes').
clause_of('c035_2024_et_00217','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',217,'processo de desestatizagado, que venham a ser solicitadas pelos representantes').
et_source_item('et_ocs_035_2024',217,'pagina_20').
et_source_location('et_ocs_035_2024',217,pages([20])).
et_specification('et_ocs_035_2024',217,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','processo de desestatizagado, que venham a ser solicitadas pelos representantes').
et_provenance('c035_2024_et_00217','et_ocs_035_2024',paragraphs([217])).
et_provenance_page('c035_2024_et_00217','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00217','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00218','ET 9.1','ou prepostos da CONTRATADA;').
clause_of('c035_2024_et_00218','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',218,'ou prepostos da CONTRATADA;').
et_source_item('et_ocs_035_2024',218,'pagina_20').
et_source_location('et_ocs_035_2024',218,pages([20])).
et_specification('et_ocs_035_2024',218,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','ou prepostos da CONTRATADA;').
et_provenance('c035_2024_et_00218','et_ocs_035_2024',paragraphs([218])).
et_provenance_page('c035_2024_et_00218','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00218','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00219','ET 9.1','observar todas as exigéncias, obrigagdes, prazos e condigées previstas neste').
clause_of('c035_2024_et_00219','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',219,'observar todas as exigéncias, obrigagdes, prazos e condigées previstas neste').
et_source_item('et_ocs_035_2024',219,'pagina_20').
et_source_location('et_ocs_035_2024',219,pages([20])).
et_specification('et_ocs_035_2024',219,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','observar todas as exigéncias, obrigagdes, prazos e condigées previstas neste').
et_provenance('c035_2024_et_00219','et_ocs_035_2024',paragraphs([219])).
et_provenance_page('c035_2024_et_00219','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00219','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00220','ET 9.1','PROJETO BASICO;').
clause_of('c035_2024_et_00220','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',220,'PROJETO BASICO;').
et_source_item('et_ocs_035_2024',220,'pagina_20').
et_source_location('et_ocs_035_2024',220,pages([20])).
et_specification('et_ocs_035_2024',220,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PROJETO BASICO;').
et_provenance('c035_2024_et_00220','et_ocs_035_2024',paragraphs([220])).
et_provenance_page('c035_2024_et_00220','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00220','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00221','ET 9.1','realizar o pagamento devido 4 CONTRATADA, nas condigoes estabelecidas').
clause_of('c035_2024_et_00221','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',221,'realizar o pagamento devido 4 CONTRATADA, nas condigoes estabelecidas').
et_source_item('et_ocs_035_2024',221,'pagina_20').
et_source_location('et_ocs_035_2024',221,pages([20])).
et_specification('et_ocs_035_2024',221,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','realizar o pagamento devido 4 CONTRATADA, nas condigoes estabelecidas').
et_provenance('c035_2024_et_00221','et_ocs_035_2024',paragraphs([221])).
et_provenance_page('c035_2024_et_00221','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00221','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00222','ET 9.1','neste PROJETO BASICO;').
clause_of('c035_2024_et_00222','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',222,'neste PROJETO BASICO;').
et_source_item('et_ocs_035_2024',222,'pagina_20').
et_source_location('et_ocs_035_2024',222,pages([20])).
et_specification('et_ocs_035_2024',222,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','neste PROJETO BASICO;').
et_provenance('c035_2024_et_00222','et_ocs_035_2024',paragraphs([222])).
et_provenance_page('c035_2024_et_00222','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00222','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00223','ET 9.1','comunicar a CONTRATADA, por escrito:').
clause_of('c035_2024_et_00223','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',223,'comunicar a CONTRATADA, por escrito:').
et_source_item('et_ocs_035_2024',223,'pagina_20').
et_source_location('et_ocs_035_2024',223,pages([20])).
et_specification('et_ocs_035_2024',223,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','comunicar a CONTRATADA, por escrito:').
et_provenance('c035_2024_et_00223','et_ocs_035_2024',paragraphs([223])).
et_provenance_page('c035_2024_et_00223','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00223','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00224','ET 9.1','i) quaisquer instrugdes ou procedimentos sobre assuntos relacionados com').
clause_of('c035_2024_et_00224','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',224,'i) quaisquer instrugdes ou procedimentos sobre assuntos relacionados com').
et_source_item('et_ocs_035_2024',224,'pagina_20').
et_source_location('et_ocs_035_2024',224,pages([20])).
et_specification('et_ocs_035_2024',224,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','i) quaisquer instrugdes ou procedimentos sobre assuntos relacionados com').
et_provenance('c035_2024_et_00224','et_ocs_035_2024',paragraphs([224])).
et_provenance_page('c035_2024_et_00224','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00224','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00225','ET 9.1','o CONTRATO; ii) a abertura de procedimento administrativo para a apuragao de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e').
clause_of('c035_2024_et_00225','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',225,'o CONTRATO; ii) a abertura de procedimento administrativo para a apuragao de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e').
et_source_item('et_ocs_035_2024',225,'pagina_20').
et_source_location('et_ocs_035_2024',225,pages([20])).
et_specification('et_ocs_035_2024',225,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','o CONTRATO; ii) a abertura de procedimento administrativo para a apuragao de condutas irregulares da CONTRATADA, concedendo-lhe prazo para defesa; e').
et_provenance('c035_2024_et_00225','et_ocs_035_2024',paragraphs([225])).
et_provenance_page('c035_2024_et_00225','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00225','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00226','ET 9.1','iii) a aplicagao de eventual penalidade, nos termos do CONTRATO;').
clause_of('c035_2024_et_00226','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',226,'iii) a aplicagao de eventual penalidade, nos termos do CONTRATO;').
et_source_item('et_ocs_035_2024',226,'pagina_20').
et_source_location('et_ocs_035_2024',226,pages([20])).
et_specification('et_ocs_035_2024',226,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','iii) a aplicagao de eventual penalidade, nos termos do CONTRATO;').
et_provenance('c035_2024_et_00226','et_ocs_035_2024',paragraphs([226])).
et_provenance_page('c035_2024_et_00226','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00226','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00227','ET 9.1','fornecer 4 CONTRATADA, quando solicitado ao GESTOR DO CONTRATO,').
clause_of('c035_2024_et_00227','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',227,'fornecer 4 CONTRATADA, quando solicitado ao GESTOR DO CONTRATO,').
et_source_item('et_ocs_035_2024',227,'pagina_20').
et_source_location('et_ocs_035_2024',227,pages([20])).
et_specification('et_ocs_035_2024',227,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','fornecer 4 CONTRATADA, quando solicitado ao GESTOR DO CONTRATO,').
et_provenance('c035_2024_et_00227','et_ocs_035_2024',paragraphs([227])).
et_provenance_page('c035_2024_et_00227','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00227','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00228','ET 9.1','cépia do Cédigo de Etica do Sistema BNDES e da Politica Corporativa de').
clause_of('c035_2024_et_00228','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',228,'cépia do Cédigo de Etica do Sistema BNDES e da Politica Corporativa de').
et_source_item('et_ocs_035_2024',228,'pagina_20').
et_source_location('et_ocs_035_2024',228,pages([20])).
et_specification('et_ocs_035_2024',228,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','cépia do Cédigo de Etica do Sistema BNDES e da Politica Corporativa de').
et_provenance('c035_2024_et_00228','et_ocs_035_2024',paragraphs([228])).
et_provenance_page('c035_2024_et_00228','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00228','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00229','ET 9.1','Seguranga da Informacgao do BNDES.').
clause_of('c035_2024_et_00229','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',229,'Seguranga da Informacgao do BNDES.').
et_source_item('et_ocs_035_2024',229,'pagina_20').
et_source_location('et_ocs_035_2024',229,pages([20])).
et_specification('et_ocs_035_2024',229,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Seguranga da Informacgao do BNDES.').
et_provenance('c035_2024_et_00229','et_ocs_035_2024',paragraphs([229])).
et_provenance_page('c035_2024_et_00229','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00229','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00230','ET 9.1','PENALIDADES').
clause_of('c035_2024_et_00230','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',230,'PENALIDADES').
et_source_item('et_ocs_035_2024',230,'pagina_20').
et_source_location('et_ocs_035_2024',230,pages([20])).
et_specification('et_ocs_035_2024',230,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','PENALIDADES').
et_provenance('c035_2024_et_00230','et_ocs_035_2024',paragraphs([230])).
et_provenance_page('c035_2024_et_00230','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00230','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00231','ET 10.1','10.1 Em caso de descumprimento das _ exigéncias expressamente').
clause_of('c035_2024_et_00231','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',231,'10.1 Em caso de descumprimento das _ exigéncias expressamente').
et_source_item('et_ocs_035_2024',231,'10.1').
et_source_location('et_ocs_035_2024',231,pages([20])).
et_specification('et_ocs_035_2024',231,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','10.1 Em caso de descumprimento das _ exigéncias expressamente').
et_provenance('c035_2024_et_00231','et_ocs_035_2024',paragraphs([231])).
et_provenance_page('c035_2024_et_00231','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00231','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00232','ET 10.1','formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigag6es contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficara sujeita 4s seguintes penalidades:').
clause_of('c035_2024_et_00232','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',232,'formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigag6es contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficara sujeita 4s seguintes penalidades:').
et_source_item('et_ocs_035_2024',232,'pagina_20').
et_source_location('et_ocs_035_2024',232,pages([20])).
et_specification('et_ocs_035_2024',232,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigag6es contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficara sujeita 4s seguintes penalidades:').
et_provenance('c035_2024_et_00232','et_ocs_035_2024',paragraphs([232])).
et_provenance_page('c035_2024_et_00232','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00232','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00233','ET 10.1','adverténcia;').
clause_of('c035_2024_et_00233','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',233,'adverténcia;').
et_source_item('et_ocs_035_2024',233,'pagina_20').
et_source_location('et_ocs_035_2024',233,pages([20])).
et_specification('et_ocs_035_2024',233,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','adverténcia;').
et_provenance('c035_2024_et_00233','et_ocs_035_2024',paragraphs([233])).
et_provenance_page('c035_2024_et_00233','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00233','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00234','ET 10.1','multa, no valor de até 10% (dez por cento), apurada de acordo com a').
clause_of('c035_2024_et_00234','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',234,'multa, no valor de até 10% (dez por cento), apurada de acordo com a').
et_source_item('et_ocs_035_2024',234,'pagina_20').
et_source_location('et_ocs_035_2024',234,pages([20])).
et_specification('et_ocs_035_2024',234,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','multa, no valor de até 10% (dez por cento), apurada de acordo com a').
et_provenance('c035_2024_et_00234','et_ocs_035_2024',paragraphs([234])).
et_provenance_page('c035_2024_et_00234','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00234','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00235','ET 10.1','gravidade da infragao, incidente sobre o valor total do CONTRATO;').
clause_of('c035_2024_et_00235','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',235,'gravidade da infragao, incidente sobre o valor total do CONTRATO;').
et_source_item('et_ocs_035_2024',235,'pagina_20').
et_source_location('et_ocs_035_2024',235,pages([20])).
et_specification('et_ocs_035_2024',235,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','gravidade da infragao, incidente sobre o valor total do CONTRATO;').
et_provenance('c035_2024_et_00235','et_ocs_035_2024',paragraphs([235])).
et_provenance_page('c035_2024_et_00235','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00235','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00236','ET 10.1','b.1) O valor total das multas aplicadas nao ultrapassara o limite de 30% (trinta').
clause_of('c035_2024_et_00236','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',236,'b.1) O valor total das multas aplicadas nao ultrapassara o limite de 30% (trinta').
et_source_item('et_ocs_035_2024',236,'pagina_20').
et_source_location('et_ocs_035_2024',236,pages([20])).
et_specification('et_ocs_035_2024',236,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b.1) O valor total das multas aplicadas nao ultrapassara o limite de 30% (trinta').
et_provenance('c035_2024_et_00236','et_ocs_035_2024',paragraphs([236])).
et_provenance_page('c035_2024_et_00236','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00236','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00237','ET 10.1','por cento) do valor global do CONTRATO.').
clause_of('c035_2024_et_00237','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',237,'por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_035_2024',237,'pagina_20').
et_source_location('et_ocs_035_2024',237,pages([20])).
et_specification('et_ocs_035_2024',237,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','por cento) do valor global do CONTRATO.').
et_provenance('c035_2024_et_00237','et_ocs_035_2024',paragraphs([237])).
et_provenance_page('c035_2024_et_00237','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00237','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00238','ET 10.1','suspensao do direito de participar de processo seletivo e de contratar com o').
clause_of('c035_2024_et_00238','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',238,'suspensao do direito de participar de processo seletivo e de contratar com o').
et_source_item('et_ocs_035_2024',238,'pagina_20').
et_source_location('et_ocs_035_2024',238,pages([20])).
et_specification('et_ocs_035_2024',238,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','suspensao do direito de participar de processo seletivo e de contratar com o').
et_provenance('c035_2024_et_00238','et_ocs_035_2024',paragraphs([238])).
et_provenance_page('c035_2024_et_00238','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00238','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00239','ET 10.1','BNDES, pelo prazo de até 2 (dois) anos.').
clause_of('c035_2024_et_00239','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',239,'BNDES, pelo prazo de até 2 (dois) anos.').
et_source_item('et_ocs_035_2024',239,'pagina_20').
et_source_location('et_ocs_035_2024',239,pages([20])).
et_specification('et_ocs_035_2024',239,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','BNDES, pelo prazo de até 2 (dois) anos.').
et_provenance('c035_2024_et_00239','et_ocs_035_2024',paragraphs([239])).
et_provenance_page('c035_2024_et_00239','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00239','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00240','ET 10.1','11 CONDICOES DE PAGAMENTO').
clause_of('c035_2024_et_00240','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',240,'11 CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_035_2024',240,'pagina_20').
et_source_location('et_ocs_035_2024',240,pages([20])).
et_specification('et_ocs_035_2024',240,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','11 CONDICOES DE PAGAMENTO').
et_provenance('c035_2024_et_00240','et_ocs_035_2024',paragraphs([240])).
et_provenance_page('c035_2024_et_00240','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00240','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00241','ET 11.1','11.1 Para que o BNDES possa efetuar os pagamentos devidos a CONTRATADA esta devera apresentar Nota Fiscal/Fatura relativa aos servigos/produtos efetivamente prestados, condicionado o pagamento ao ACEITE, pelo GESTOR DO CONTRATO, do cumprimento das obrigagdes contratuais.').
clause_of('c035_2024_et_00241','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',241,'11.1 Para que o BNDES possa efetuar os pagamentos devidos a CONTRATADA esta devera apresentar Nota Fiscal/Fatura relativa aos servigos/produtos efetivamente prestados, condicionado o pagamento ao ACEITE, pelo GESTOR DO CONTRATO, do cumprimento das obrigagdes contratuais.').
et_source_item('et_ocs_035_2024',241,'11.1').
et_source_location('et_ocs_035_2024',241,pages([20])).
et_specification('et_ocs_035_2024',241,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','11.1 Para que o BNDES possa efetuar os pagamentos devidos a CONTRATADA esta devera apresentar Nota Fiscal/Fatura relativa aos servigos/produtos efetivamente prestados, condicionado o pagamento ao ACEITE, pelo GESTOR DO CONTRATO, do cumprimento das obrigagdes contratuais.').
et_provenance('c035_2024_et_00241','et_ocs_035_2024',paragraphs([241])).
et_provenance_page('c035_2024_et_00241','et_ocs_035_2024',pages([20])).
et_clause_scope('c035_2024_et_00241','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00242','ET 11.1','Classificagao: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00242','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',242,'Classificagao: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',242,'pagina_21').
et_source_location('et_ocs_035_2024',242,pages([21])).
et_specification('et_ocs_035_2024',242,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagao: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00242','et_ocs_035_2024',paragraphs([242])).
et_provenance_page('c035_2024_et_00242','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00242','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00243','ET 11.1','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00243','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',243,'yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',243,'pagina_21').
et_source_location('et_ocs_035_2024',243,pages([21])).
et_specification('et_ocs_035_2024',243,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00243','et_ocs_035_2024',paragraphs([243])).
et_provenance_page('c035_2024_et_00243','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00243','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00244','ET 11.2','11.2 Os PRODUTOS deverdo ser validados pelo BNDES com a emissao do ACEITE, conforme item 5 deste PROJETO BASICO. Apos a emissao do ACEITE, a CONTRATADA podera emitir Nota Fiscal/Fatura.').
clause_of('c035_2024_et_00244','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',244,'11.2 Os PRODUTOS deverdo ser validados pelo BNDES com a emissao do ACEITE, conforme item 5 deste PROJETO BASICO. Apos a emissao do ACEITE, a CONTRATADA podera emitir Nota Fiscal/Fatura.').
et_source_item('et_ocs_035_2024',244,'11.2').
et_source_location('et_ocs_035_2024',244,pages([21])).
et_specification('et_ocs_035_2024',244,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','11.2 Os PRODUTOS deverdo ser validados pelo BNDES com a emissao do ACEITE, conforme item 5 deste PROJETO BASICO. Apos a emissao do ACEITE, a CONTRATADA podera emitir Nota Fiscal/Fatura.').
et_provenance('c035_2024_et_00244','et_ocs_035_2024',paragraphs([244])).
et_provenance_page('c035_2024_et_00244','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00244','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00245','ET 11.3','11.3 O BNDES efetuard o pagamento por meio de crédito em conta bancaria em até 10 (dez) dias tteis, a contar da apresentagao da Nota Fiscal/Fatura, desde que tenha sido efetuado o ACEITE pelo GESTOR DO CONTRATO das obrigagGes contratuais assumidas pela CONTRATADA.').
clause_of('c035_2024_et_00245','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',245,'11.3 O BNDES efetuard o pagamento por meio de crédito em conta bancaria em até 10 (dez) dias tteis, a contar da apresentagao da Nota Fiscal/Fatura, desde que tenha sido efetuado o ACEITE pelo GESTOR DO CONTRATO das obrigagGes contratuais assumidas pela CONTRATADA.').
et_source_item('et_ocs_035_2024',245,'11.3').
et_source_location('et_ocs_035_2024',245,pages([21])).
et_specification('et_ocs_035_2024',245,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','11.3 O BNDES efetuard o pagamento por meio de crédito em conta bancaria em até 10 (dez) dias tteis, a contar da apresentagao da Nota Fiscal/Fatura, desde que tenha sido efetuado o ACEITE pelo GESTOR DO CONTRATO das obrigagGes contratuais assumidas pela CONTRATADA.').
et_provenance('c035_2024_et_00245','et_ocs_035_2024',paragraphs([245])).
et_provenance_page('c035_2024_et_00245','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00245','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00246','ET 11.4','11.4 Os valores referentes a todos os PRODUTOS serao pagos 4 CONTRATADA, quando houver a entregar de todos relatérios previstos no item 3 deste PROJETO BASICO.').
clause_of('c035_2024_et_00246','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',246,'11.4 Os valores referentes a todos os PRODUTOS serao pagos 4 CONTRATADA, quando houver a entregar de todos relatérios previstos no item 3 deste PROJETO BASICO.').
et_source_item('et_ocs_035_2024',246,'11.4').
et_source_location('et_ocs_035_2024',246,pages([21])).
et_specification('et_ocs_035_2024',246,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','11.4 Os valores referentes a todos os PRODUTOS serao pagos 4 CONTRATADA, quando houver a entregar de todos relatérios previstos no item 3 deste PROJETO BASICO.').
et_provenance('c035_2024_et_00246','et_ocs_035_2024',paragraphs([246])).
et_provenance_page('c035_2024_et_00246','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00246','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00247','ET 11.4','12 GARANTIA CONTRATUAL').
clause_of('c035_2024_et_00247','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',247,'12 GARANTIA CONTRATUAL').
et_source_item('et_ocs_035_2024',247,'pagina_21').
et_source_location('et_ocs_035_2024',247,pages([21])).
et_specification('et_ocs_035_2024',247,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','12 GARANTIA CONTRATUAL').
et_provenance('c035_2024_et_00247','et_ocs_035_2024',paragraphs([247])).
et_provenance_page('c035_2024_et_00247','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00247','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00248','ET 12.1','12.1 A CONTRATADA prestara garantia contratual de 5% (cinco por cento) sobre o valor global do CONTRATO, na forma prevista no art. 70 da Lei n°').
clause_of('c035_2024_et_00248','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',248,'12.1 A CONTRATADA prestara garantia contratual de 5% (cinco por cento) sobre o valor global do CONTRATO, na forma prevista no art. 70 da Lei n°').
et_source_item('et_ocs_035_2024',248,'12.1').
et_source_location('et_ocs_035_2024',248,pages([21])).
et_specification('et_ocs_035_2024',248,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','12.1 A CONTRATADA prestara garantia contratual de 5% (cinco por cento) sobre o valor global do CONTRATO, na forma prevista no art. 70 da Lei n°').
et_provenance('c035_2024_et_00248','et_ocs_035_2024',paragraphs([248])).
et_provenance_page('c035_2024_et_00248','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00248','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00249','ET 13.303','13.303/2016, no prazo de até 10 (dez) dias titeis, a contar da convocagao pelo GESTOR DO CONTRATO, prorrogaveis por igual periodo a critério do BNDES.').
clause_of('c035_2024_et_00249','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',249,'13.303/2016, no prazo de até 10 (dez) dias titeis, a contar da convocagao pelo GESTOR DO CONTRATO, prorrogaveis por igual periodo a critério do BNDES.').
et_source_item('et_ocs_035_2024',249,'13.303').
et_source_location('et_ocs_035_2024',249,pages([21])).
et_specification('et_ocs_035_2024',249,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','13.303/2016, no prazo de até 10 (dez) dias titeis, a contar da convocagao pelo GESTOR DO CONTRATO, prorrogaveis por igual periodo a critério do BNDES.').
et_provenance('c035_2024_et_00249','et_ocs_035_2024',paragraphs([249])).
et_provenance_page('c035_2024_et_00249','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00249','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00250','ET 13.303','13 VIGENCIA_CONTRATUAL_E DATA DE INICIO DA PRESTACAO DOS SERVICOS').
clause_of('c035_2024_et_00250','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',250,'13 VIGENCIA_CONTRATUAL_E DATA DE INICIO DA PRESTACAO DOS SERVICOS').
et_source_item('et_ocs_035_2024',250,'pagina_21').
et_source_location('et_ocs_035_2024',250,pages([21])).
et_specification('et_ocs_035_2024',250,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','13 VIGENCIA_CONTRATUAL_E DATA DE INICIO DA PRESTACAO DOS SERVICOS').
et_provenance('c035_2024_et_00250','et_ocs_035_2024',paragraphs([250])).
et_provenance_page('c035_2024_et_00250','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00250','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00251','ET 13.1','13.1 O CONTRATO tera duragao de 60 (sessenta) dias, a contar da sua assinatura, podendo ser prorrogado, a critério do BNDES, até a completa execucao de seu respectivo escopo, por ocasiao da continuidade do processo de desestatizacao.').
clause_of('c035_2024_et_00251','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',251,'13.1 O CONTRATO tera duragao de 60 (sessenta) dias, a contar da sua assinatura, podendo ser prorrogado, a critério do BNDES, até a completa execucao de seu respectivo escopo, por ocasiao da continuidade do processo de desestatizacao.').
et_source_item('et_ocs_035_2024',251,'13.1').
et_source_location('et_ocs_035_2024',251,pages([21])).
et_specification('et_ocs_035_2024',251,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','13.1 O CONTRATO tera duragao de 60 (sessenta) dias, a contar da sua assinatura, podendo ser prorrogado, a critério do BNDES, até a completa execucao de seu respectivo escopo, por ocasiao da continuidade do processo de desestatizacao.').
et_provenance('c035_2024_et_00251','et_ocs_035_2024',paragraphs([251])).
et_provenance_page('c035_2024_et_00251','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00251','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00252','ET 13.1','14 PROPRIEDADE INTELECTUAL').
clause_of('c035_2024_et_00252','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',252,'14 PROPRIEDADE INTELECTUAL').
et_source_item('et_ocs_035_2024',252,'pagina_21').
et_source_location('et_ocs_035_2024',252,pages([21])).
et_specification('et_ocs_035_2024',252,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','14 PROPRIEDADE INTELECTUAL').
et_provenance('c035_2024_et_00252','et_ocs_035_2024',paragraphs([252])).
et_provenance_page('c035_2024_et_00252','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00252','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00253','ET 14.1','14.1 A CONTRATADA, na forma do artigo 49 da Lei n° 9.610/98 e demais normativos aplicdveis, cederaé ao BNDES os direitos autorais patrimoniais relativos a produtos resultantes da prestagao do servico objeto deste PROJETO BASICO. O BNDES podera utilizar estes direitos autorais patrimoniais em novos projetos, independentemente da participagao da CONTRATADA, sem que haja necessidade de qualquer remuneragao, restando o BNDES inteiramente responsavel civil e criminalmente pela utilizagdo do seu contetido.').
clause_of('c035_2024_et_00253','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',253,'14.1 A CONTRATADA, na forma do artigo 49 da Lei n° 9.610/98 e demais normativos aplicdveis, cederaé ao BNDES os direitos autorais patrimoniais relativos a produtos resultantes da prestagao do servico objeto deste PROJETO BASICO. O BNDES podera utilizar estes direitos autorais patrimoniais em novos projetos, independentemente da participagao da CONTRATADA, sem que haja necessidade de qualquer remuneragao, restando o BNDES inteiramente responsavel civil e criminalmente pela utilizagdo do seu contetido.').
et_source_item('et_ocs_035_2024',253,'14.1').
et_source_location('et_ocs_035_2024',253,pages([21])).
et_specification('et_ocs_035_2024',253,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','14.1 A CONTRATADA, na forma do artigo 49 da Lei n° 9.610/98 e demais normativos aplicdveis, cederaé ao BNDES os direitos autorais patrimoniais relativos a produtos resultantes da prestagao do servico objeto deste PROJETO BASICO. O BNDES podera utilizar estes direitos autorais patrimoniais em novos projetos, independentemente da participagao da CONTRATADA, sem que haja necessidade de qualquer remuneragao, restando o BNDES inteiramente responsavel civil e criminalmente pela utilizagdo do seu contetido.').
et_provenance('c035_2024_et_00253','et_ocs_035_2024',paragraphs([253])).
et_provenance_page('c035_2024_et_00253','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00253','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00254','ET 14.2','14.2 A CONTRATADA nao podera utilizar, divulgar ou comercializar tais produtos, salvo prévia e expressa autorizagao do BNDES.').
clause_of('c035_2024_et_00254','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',254,'14.2 A CONTRATADA nao podera utilizar, divulgar ou comercializar tais produtos, salvo prévia e expressa autorizagao do BNDES.').
et_source_item('et_ocs_035_2024',254,'14.2').
et_source_location('et_ocs_035_2024',254,pages([21])).
et_specification('et_ocs_035_2024',254,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','14.2 A CONTRATADA nao podera utilizar, divulgar ou comercializar tais produtos, salvo prévia e expressa autorizagao do BNDES.').
et_provenance('c035_2024_et_00254','et_ocs_035_2024',paragraphs([254])).
et_provenance_page('c035_2024_et_00254','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00254','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00255','ET 14.3','14.3 A CONTRATADA deverd renunciar expressamente aos direitos sobre as planilhas, modelos e demais materiais elaborados no ambito da desestatizacao.').
clause_of('c035_2024_et_00255','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',255,'14.3 A CONTRATADA deverd renunciar expressamente aos direitos sobre as planilhas, modelos e demais materiais elaborados no ambito da desestatizacao.').
et_source_item('et_ocs_035_2024',255,'14.3').
et_source_location('et_ocs_035_2024',255,pages([21])).
et_specification('et_ocs_035_2024',255,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','14.3 A CONTRATADA deverd renunciar expressamente aos direitos sobre as planilhas, modelos e demais materiais elaborados no ambito da desestatizacao.').
et_provenance('c035_2024_et_00255','et_ocs_035_2024',paragraphs([255])).
et_provenance_page('c035_2024_et_00255','et_ocs_035_2024',pages([21])).
et_clause_scope('c035_2024_et_00255','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00256','ET 14.3','Classificagdo: Documento Reservado até aprovacao').
clause_of('c035_2024_et_00256','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',256,'Classificagdo: Documento Reservado até aprovacao').
et_source_item('et_ocs_035_2024',256,'pagina_22').
et_source_location('et_ocs_035_2024',256,pages([22])).
et_specification('et_ocs_035_2024',256,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','Classificagdo: Documento Reservado até aprovacao').
et_provenance('c035_2024_et_00256','et_ocs_035_2024',paragraphs([256])).
et_provenance_page('c035_2024_et_00256','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00256','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00257','ET 14.3','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
clause_of('c035_2024_et_00257','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',257,'yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_source_item('et_ocs_035_2024',257,'pagina_22').
et_source_location('et_ocs_035_2024',257,pages([22])).
et_specification('et_ocs_035_2024',257,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','yy BNDES Restrigdo de Acesso: Empresas do Sistema BNDES - Uso no Ambito Interno').
et_provenance('c035_2024_et_00257','et_ocs_035_2024',paragraphs([257])).
et_provenance_page('c035_2024_et_00257','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00257','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00258','ET 14.3','15 VALOR ESTIMADO E MAXIMO DA CONTRATACAO').
clause_of('c035_2024_et_00258','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',258,'15 VALOR ESTIMADO E MAXIMO DA CONTRATACAO').
et_source_item('et_ocs_035_2024',258,'pagina_22').
et_source_location('et_ocs_035_2024',258,pages([22])).
et_specification('et_ocs_035_2024',258,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','15 VALOR ESTIMADO E MAXIMO DA CONTRATACAO').
et_provenance('c035_2024_et_00258','et_ocs_035_2024',paragraphs([258])).
et_provenance_page('c035_2024_et_00258','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00258','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00259','ET 15.1','15.1 EM DEFINICAO').
clause_of('c035_2024_et_00259','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',259,'15.1 EM DEFINICAO').
et_source_item('et_ocs_035_2024',259,'15.1').
et_source_location('et_ocs_035_2024',259,pages([22])).
et_specification('et_ocs_035_2024',259,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','15.1 EM DEFINICAO').
et_provenance('c035_2024_et_00259','et_ocs_035_2024',paragraphs([259])).
et_provenance_page('c035_2024_et_00259','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00259','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00260','ET 15.1','16 REAJUSTE CONTRATUAL').
clause_of('c035_2024_et_00260','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',260,'16 REAJUSTE CONTRATUAL').
et_source_item('et_ocs_035_2024',260,'pagina_22').
et_source_location('et_ocs_035_2024',260,pages([22])).
et_specification('et_ocs_035_2024',260,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','16 REAJUSTE CONTRATUAL').
et_provenance('c035_2024_et_00260','et_ocs_035_2024',paragraphs([260])).
et_provenance_page('c035_2024_et_00260','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00260','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00261','ET 16.1','16.1 O reajuste de precos, na forma prevista na Minuta de CONTRATO anexa ao Processo Seletivo, poderd ser requerido pela CONTRATADA a cada perfodo de 12 (doze) meses, adotando-se para tanto a aplicacao do IPCA acumulado no respectivo periodo.').
clause_of('c035_2024_et_00261','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',261,'16.1 O reajuste de precos, na forma prevista na Minuta de CONTRATO anexa ao Processo Seletivo, poderd ser requerido pela CONTRATADA a cada perfodo de 12 (doze) meses, adotando-se para tanto a aplicacao do IPCA acumulado no respectivo periodo.').
et_source_item('et_ocs_035_2024',261,'16.1').
et_source_location('et_ocs_035_2024',261,pages([22])).
et_specification('et_ocs_035_2024',261,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','16.1 O reajuste de precos, na forma prevista na Minuta de CONTRATO anexa ao Processo Seletivo, poderd ser requerido pela CONTRATADA a cada perfodo de 12 (doze) meses, adotando-se para tanto a aplicacao do IPCA acumulado no respectivo periodo.').
et_provenance('c035_2024_et_00261','et_ocs_035_2024',paragraphs([261])).
et_provenance_page('c035_2024_et_00261','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00261','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00262','ET 16.1','17 GESTAO DO CONTRATO E EQUIPE DE APOIO AO PROCESSO SELETIVO').
clause_of('c035_2024_et_00262','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',262,'17 GESTAO DO CONTRATO E EQUIPE DE APOIO AO PROCESSO SELETIVO').
et_source_item('et_ocs_035_2024',262,'pagina_22').
et_source_location('et_ocs_035_2024',262,pages([22])).
et_specification('et_ocs_035_2024',262,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','17 GESTAO DO CONTRATO E EQUIPE DE APOIO AO PROCESSO SELETIVO').
et_provenance('c035_2024_et_00262','et_ocs_035_2024',paragraphs([262])).
et_provenance_page('c035_2024_et_00262','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00262','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00263','ET 17.1','17.1 O GESTOR DO CONTRATO, bem como a EQUIPE DE APOIO AO PROCESSO SELETIVO serao designados oportunamente pelo BNDES.').
clause_of('c035_2024_et_00263','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',263,'17.1 O GESTOR DO CONTRATO, bem como a EQUIPE DE APOIO AO PROCESSO SELETIVO serao designados oportunamente pelo BNDES.').
et_source_item('et_ocs_035_2024',263,'17.1').
et_source_location('et_ocs_035_2024',263,pages([22])).
et_specification('et_ocs_035_2024',263,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','17.1 O GESTOR DO CONTRATO, bem como a EQUIPE DE APOIO AO PROCESSO SELETIVO serao designados oportunamente pelo BNDES.').
et_provenance('c035_2024_et_00263','et_ocs_035_2024',paragraphs([263])).
et_provenance_page('c035_2024_et_00263','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00263','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00264','ET 17.1','18 REUNIAO PRELIMINAR').
clause_of('c035_2024_et_00264','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',264,'18 REUNIAO PRELIMINAR').
et_source_item('et_ocs_035_2024',264,'pagina_22').
et_source_location('et_ocs_035_2024',264,pages([22])).
et_specification('et_ocs_035_2024',264,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','18 REUNIAO PRELIMINAR').
et_provenance('c035_2024_et_00264','et_ocs_035_2024',paragraphs([264])).
et_provenance_page('c035_2024_et_00264','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00264','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00265','ET 18.1','18.1 Em até 5 (cinco) dias Uteis, a partir da convocagdo do GESTOR DO CONTRATO, devera ser realizada reuniao preliminar para cumprimento do disposto a seguir:').
clause_of('c035_2024_et_00265','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',265,'18.1 Em até 5 (cinco) dias Uteis, a partir da convocagdo do GESTOR DO CONTRATO, devera ser realizada reuniao preliminar para cumprimento do disposto a seguir:').
et_source_item('et_ocs_035_2024',265,'18.1').
et_source_location('et_ocs_035_2024',265,pages([22])).
et_specification('et_ocs_035_2024',265,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','18.1 Em até 5 (cinco) dias Uteis, a partir da convocagdo do GESTOR DO CONTRATO, devera ser realizada reuniao preliminar para cumprimento do disposto a seguir:').
et_provenance('c035_2024_et_00265','et_ocs_035_2024',paragraphs([265])).
et_provenance_page('c035_2024_et_00265','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00265','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00266','ET 18.1','a) o BNDES deve disponibilizar a CONTRATADA as informagGes necessarias ao inicio da execucao do servigo; e').
clause_of('c035_2024_et_00266','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',266,'a) o BNDES deve disponibilizar a CONTRATADA as informagGes necessarias ao inicio da execucao do servigo; e').
et_source_item('et_ocs_035_2024',266,'pagina_22').
et_source_location('et_ocs_035_2024',266,pages([22])).
et_specification('et_ocs_035_2024',266,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','a) o BNDES deve disponibilizar a CONTRATADA as informagGes necessarias ao inicio da execucao do servigo; e').
et_provenance('c035_2024_et_00266','et_ocs_035_2024',paragraphs([266])).
et_provenance_page('c035_2024_et_00266','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00266','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00267','ET 18.1','b) a CONTRATADA deve apresentar a sua equipe e os TERMOS DE CONFIDENCIALIDADE (Anexos ao Processo Seletivo) assinados pela equipe indicada pela CONTRATADA e€ pelos representantes legais.').
clause_of('c035_2024_et_00267','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',267,'b) a CONTRATADA deve apresentar a sua equipe e os TERMOS DE CONFIDENCIALIDADE (Anexos ao Processo Seletivo) assinados pela equipe indicada pela CONTRATADA e€ pelos representantes legais.').
et_source_item('et_ocs_035_2024',267,'pagina_22').
et_source_location('et_ocs_035_2024',267,pages([22])).
et_specification('et_ocs_035_2024',267,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','b) a CONTRATADA deve apresentar a sua equipe e os TERMOS DE CONFIDENCIALIDADE (Anexos ao Processo Seletivo) assinados pela equipe indicada pela CONTRATADA e€ pelos representantes legais.').
et_provenance('c035_2024_et_00267','et_ocs_035_2024',paragraphs([267])).
et_provenance_page('c035_2024_et_00267','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00267','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00268','ET 18.1','19 DOTACAO ORCAMENTARIA').
clause_of('c035_2024_et_00268','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',268,'19 DOTACAO ORCAMENTARIA').
et_source_item('et_ocs_035_2024',268,'pagina_22').
et_source_location('et_ocs_035_2024',268,pages([22])).
et_specification('et_ocs_035_2024',268,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','19 DOTACAO ORCAMENTARIA').
et_provenance('c035_2024_et_00268','et_ocs_035_2024',paragraphs([268])).
et_provenance_page('c035_2024_et_00268','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00268','general').
contract_clause('contrato_ocs_035_2024','c035_2024_et_00269','ET 19.1','19.1 Ha recursos financeiros para o pagamento a CONTRATADA.').
clause_of('c035_2024_et_00269','contrato_ocs_035_2024').
et_source_paragraph('et_ocs_035_2024',269,'19.1 Ha recursos financeiros para o pagamento a CONTRATADA.').
et_source_item('et_ocs_035_2024',269,'19.1').
et_source_location('et_ocs_035_2024',269,pages([22])).
et_specification('et_ocs_035_2024',269,'consultancy_study_for_future_pc_as_a_service_procurement','documented_item','19.1 Ha recursos financeiros para o pagamento a CONTRATADA.').
et_provenance('c035_2024_et_00269','et_ocs_035_2024',paragraphs([269])).
et_provenance_page('c035_2024_et_00269','et_ocs_035_2024',pages([22])).
et_clause_scope('c035_2024_et_00269','general').
et_document('et_ocs_035_2024','Contrato_OCS_035_2024.pdf','58d107afe648e12f7a0d9ddde7dd3821ae2fd47b78bc79751187c8b19e7d89f5').
et_document_for_contract('et_ocs_035_2024','contrato_ocs_035_2024').
et_document_pdf_pages('et_ocs_035_2024',[8,9,10,11,12,13,14,15,16,17,18,19,20,21,22]).
et_document_link('et_ocs_035_2024','contrato_ocs_035_2024','c035_2024_main_00008').
annex_document_status('contrato_ocs_035_2024',1,'contract_annex_document').
annex_source_unit('doc_ocs_035_2024',1,'page_23',[23],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES E yK//ʹDdZ/ Z/^K^ A. Riscos atinentes ao tempo da execução DE A Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras I S Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na BN P contratual Contratada. por culpa da serviços de suporte e orientação técnica e aplicação de execução contratual. 02. Penalidade (Ajuste de penalidades. pagamento). CÓ Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo 8 BNDES, que comprovadamente :0 repercuta no preço contratado, X observada a disciplina 16 EI contratual. 4 IT 02 2 /2 ATI/DESET Página 1 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
annex_source_unit('doc_ocs_035_2024',1,'page_24',[24],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada DE A Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. I tributário, em razão do resultado da Contratada. S ou de mudança da atividade BN P empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. CÓ e/ou do serviço. 8 :0 X 16 EI 4 IT 02 2 /2 ATI/DESET Página 2 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
annex_source_unit('doc_ocs_035_2024',1,'page_25',[25],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras DE A Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. I 02. Convocação do segundo S colocado no certame. BN P Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. CÓ custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras 8 :0 Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela X por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de 16 EI valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da 4 IT ausência de recolhimento, quantia despendida pelo 02 quando devido, sem que haja BNDES. culpa do BNDES. 2 /2 ATI/DESET Página 3 de 4 /0 Elaborado por: Revisado por: Ingrid Teixeira Leo Leal Setta 08 ATI/DESET/GEAT Gerente ATI/DESET/GEAT Matr. 0012486-9 Matr. 0007770-4').
annex_document_status('contrato_ocs_035_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_035_2024',2,'page_26',[26],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ASN/DEPAD ANEXO II – PROPOSTA I DE A S BN P CÓ 8 :0 X 16 EI 4 IT 02 2 /2 /0 08 26').
annex_source_unit('doc_ocs_035_2024',2,'page_27',[27],'7 Melhor solução para Gestão de Contratos & Redução de Custos - Telecom & TI 4 Nossa Proposta Valor Unitario Valor TTL DE A PROPOSTA COMERCIAL QTD Comentários Estudo para Aquisição de estações Tempo estimado do Projeto: 230 hrs executados durante I de Trabalho modelo HaaS 1 R$ 41.400,00 R$ 41.400,00 um periodo de 60 dias. S BN P IMPORTANTE: Para execução deste projeto estamos estimando CÓ aproximadamente 230 hrs (executadas durante um perido de 60 dias a partir da data da assinatura do contrato), com time sendo composto pelo CEO da K2A (Ex-CFO e Controller), da Diretora de Operações da K2A e de um Gerente de Projeto - PMO. 5 Condições Gerais ª Prazo de Pagamento o Os valores devidos a K2A Partners deverão ser pagos 30 dias após a entrega do projeto. ª Reajuste de Valores o Sem Reajuste ª Validade da Proposta o Esta proposta é válida por um período de 30 dias após a data da sua emissão. 8 :0 X 16 EI 4 IT 02 2 /2 /0 Av. Cauaxi, 350 5º. andar Alphaville www.k2apartners.com.br 08').
document_unit_parent('c035_2024_norm_0001','c035_2024_main_00008').
contract_provenance('c035_2024_norm_0001','doc_ocs_035_2024',paragraphs([8])).
contract_provenance_page('c035_2024_norm_0001','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0001','1. OBJETO','1. OBJETO: Prestação de serviços de consultoria para elaboração de estudo para a futura contratação de estações de trabalho na modalidade de serviço, para uso interno 2 /2 /0').
clause_of('c035_2024_norm_0001','contrato_ocs_035_2024').
contract_legal_relation('c035_2024_norm_0001','duty_to_act','c035_2024_provider','perform_contracted_service','none','general').
contract_action_target('c035_2024_norm_0001','perform_contracted_service','consultancy_study_for_future_pc_as_a_service_procurement').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c035_2024_lm_0001','duty_to_act').
instance_of('c035_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0001','c035_2024_norm_0001').
legal_moment_bearer('c035_2024_lm_0001','c035_2024_provider').
legal_moment_action('c035_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c035_2024_lm_0001','none').
legal_moment_part_of_agreement('c035_2024_lm_0001','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0001','duty_to_act','c035_2024_provider','perform_contracted_service').
document_unit_parent('c035_2024_norm_0002','c035_2024_main_00082').
contract_provenance('c035_2024_norm_0002','doc_ocs_035_2024',paragraphs([82])).
contract_provenance_page('c035_2024_norm_0002','doc_ocs_035_2024',pages([7])).
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0002','9. GESTÃO','9. GESTÃO: Fica designado Gestora a Sra. Fernanda Pereira Goulart, Coordenadora de Serviço da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, em').
clause_of('c035_2024_norm_0002','contrato_ocs_035_2024').
contract_legal_relation('c035_2024_norm_0002','right_to_action','c035_2024_customer','audit_contract_execution','none','general').
contract_action_target('c035_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c035_2024_lm_0002','right_to_action').
instance_of('c035_2024_lm_0002','sc_entitlement').
legal_moment_source('c035_2024_lm_0002','c035_2024_norm_0002').
legal_moment_bearer('c035_2024_lm_0002','c035_2024_customer').
legal_moment_action('c035_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c035_2024_lm_0002','none').
legal_moment_part_of_agreement('c035_2024_lm_0002','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0002','right_to_action','c035_2024_customer','audit_contract_execution').
document_unit_parent('c035_2024_norm_0003','c035_2024_main_00008').
contract_provenance('c035_2024_norm_0003','doc_ocs_035_2024',paragraphs([8])).
contract_provenance_page('c035_2024_norm_0003','doc_ocs_035_2024',pages([1])).
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0003','1. OBJETO','1. OBJETO: Prestação de serviços de consultoria para elaboração de estudo para a futura contratação de estações de trabalho na modalidade de serviço, para uso interno 2 /2 /0').
clause_of('c035_2024_norm_0003','contrato_ocs_035_2024').
contract_legal_relation('c035_2024_norm_0003','duty_to_act','c035_2024_provider','provide_consultancy_study','none','general').
contract_action_target('c035_2024_norm_0003','provide_consultancy_study','future_pc_as_a_service_procurement').
action_type('provide_consultancy_study').
action_label('provide_consultancy_study','provide consultancy study').
instance_of('c035_2024_lm_0003','duty_to_act').
instance_of('c035_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0003','c035_2024_norm_0003').
legal_moment_bearer('c035_2024_lm_0003','c035_2024_provider').
legal_moment_action('c035_2024_lm_0003','provide_consultancy_study').
legal_moment_condition('c035_2024_lm_0003','none').
legal_moment_part_of_agreement('c035_2024_lm_0003','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0003','duty_to_act','c035_2024_provider','provide_consultancy_study').
document_unit_parent('c035_2024_norm_0004','c035_2024_et_00055').
et_provenance('c035_2024_norm_0004','et_ocs_035_2024',paragraphs([55])).
et_provenance_page('c035_2024_norm_0004','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_norm_0004','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0004','Projeto Básico 3.1.2','Relatorio de mercado, que deve conter, dentre outros, os seguintes').
clause_of('c035_2024_norm_0004','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0004','duty_to_act','c035_2024_provider','deliver_market_study','none','general').
et_action_target('c035_2024_norm_0004','deliver_market_study','pc_as_a_service_market').
action_type('deliver_market_study').
action_label('deliver_market_study','deliver market study').
instance_of('c035_2024_lm_0004','duty_to_act').
instance_of('c035_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0004','c035_2024_norm_0004').
legal_moment_bearer('c035_2024_lm_0004','c035_2024_provider').
legal_moment_action('c035_2024_lm_0004','deliver_market_study').
legal_moment_condition('c035_2024_lm_0004','none').
legal_moment_part_of_agreement('c035_2024_lm_0004','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0004','duty_to_act','c035_2024_provider','deliver_market_study').
document_unit_parent('c035_2024_norm_0005','c035_2024_et_00066').
et_provenance('c035_2024_norm_0005','et_ocs_035_2024',paragraphs([66])).
et_provenance_page('c035_2024_norm_0005','et_ocs_035_2024',pages([11])).
et_clause_scope('c035_2024_norm_0005','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0005','Projeto Básico 3.1.3','Relatorio de planejamento das estagdes de trabalho no BNDES, considerando, dentre outros, os seguintes t6picos:').
clause_of('c035_2024_norm_0005','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0005','duty_to_act','c035_2024_provider','deliver_workstation_planning_report','none','general').
et_action_target('c035_2024_norm_0005','deliver_workstation_planning_report','customer_workstation_planning').
action_type('deliver_workstation_planning_report').
action_label('deliver_workstation_planning_report','deliver workstation planning report').
instance_of('c035_2024_lm_0005','duty_to_act').
instance_of('c035_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0005','c035_2024_norm_0005').
legal_moment_bearer('c035_2024_lm_0005','c035_2024_provider').
legal_moment_action('c035_2024_lm_0005','deliver_workstation_planning_report').
legal_moment_condition('c035_2024_lm_0005','none').
legal_moment_part_of_agreement('c035_2024_lm_0005','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0005','duty_to_act','c035_2024_provider','deliver_workstation_planning_report').
document_unit_parent('c035_2024_norm_0006','c035_2024_et_00115').
et_provenance('c035_2024_norm_0006','et_ocs_035_2024',paragraphs([115])).
et_provenance_page('c035_2024_norm_0006','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_norm_0006','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0006','Projeto Básico 3.1.6','3.1.6 Termo de Referéncia para contracgao de servigo de disponibilizagao de equipamento na modalidade PCaaS, de acordo com o cenario de contratagao a ser decidido pelo BNDES ao longo do estudo.').
clause_of('c035_2024_norm_0006','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0006','duty_to_act','c035_2024_provider','deliver_procurement_terms_of_reference','none','general').
et_action_target('c035_2024_norm_0006','deliver_procurement_terms_of_reference','future_pc_as_a_service_procurement').
action_type('deliver_procurement_terms_of_reference').
action_label('deliver_procurement_terms_of_reference','deliver procurement terms of reference').
instance_of('c035_2024_lm_0006','duty_to_act').
instance_of('c035_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0006','c035_2024_norm_0006').
legal_moment_bearer('c035_2024_lm_0006','c035_2024_provider').
legal_moment_action('c035_2024_lm_0006','deliver_procurement_terms_of_reference').
legal_moment_condition('c035_2024_lm_0006','none').
legal_moment_part_of_agreement('c035_2024_lm_0006','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0006','duty_to_act','c035_2024_provider','deliver_procurement_terms_of_reference').
document_unit_parent('c035_2024_norm_0007','c035_2024_et_00116').
et_provenance('c035_2024_norm_0007','et_ocs_035_2024',paragraphs([116])).
et_provenance_page('c035_2024_norm_0007','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_norm_0007','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0007','Projeto Básico 3.1.7','3.1.7 Sumario executivo para a contratagao de PCaaS.').
clause_of('c035_2024_norm_0007','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0007','duty_to_act','c035_2024_provider','deliver_executive_summary','none','general').
et_action_target('c035_2024_norm_0007','deliver_executive_summary','future_pc_as_a_service_procurement').
action_type('deliver_executive_summary').
action_label('deliver_executive_summary','deliver executive summary').
instance_of('c035_2024_lm_0007','duty_to_act').
instance_of('c035_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0007','c035_2024_norm_0007').
legal_moment_bearer('c035_2024_lm_0007','c035_2024_provider').
legal_moment_action('c035_2024_lm_0007','deliver_executive_summary').
legal_moment_condition('c035_2024_lm_0007','none').
legal_moment_part_of_agreement('c035_2024_lm_0007','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0007','duty_to_act','c035_2024_provider','deliver_executive_summary').
document_unit_parent('c035_2024_norm_0008','c035_2024_et_00119').
et_provenance('c035_2024_norm_0008','et_ocs_035_2024',paragraphs([119])).
et_provenance_page('c035_2024_norm_0008','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_norm_0008','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0008','Projeto Básico 3.2.2','3.2.2 E vedada a subcontratacao de toda ou de parcela dos servicos pela CONTRATADA.').
clause_of('c035_2024_norm_0008','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0008','duty_to_omit','c035_2024_provider','subcontract_contracted_services','none','general').
et_action_target('c035_2024_norm_0008','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c035_2024_lm_0008','duty_to_omit').
instance_of('c035_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0008','c035_2024_norm_0008').
legal_moment_bearer('c035_2024_lm_0008','c035_2024_provider').
legal_moment_action('c035_2024_lm_0008','subcontract_contracted_services').
legal_moment_condition('c035_2024_lm_0008','none').
legal_moment_part_of_agreement('c035_2024_lm_0008','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0008','duty_to_omit','c035_2024_provider','subcontract_contracted_services').
document_unit_parent('c035_2024_norm_0009','c035_2024_et_00125').
et_provenance('c035_2024_norm_0009','et_ocs_035_2024',paragraphs([125])).
et_provenance_page('c035_2024_norm_0009','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_norm_0009','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0009','Projeto Básico 4','Os PRODUTOS a que se refere este PROJETO BASICO serao elaborados nas dependéncias da CONTRATADA, cabendo a esta toda a responsabilidade quanto a infraestrutura e meios necessdrios a plena execugao dos servigos.').
clause_of('c035_2024_norm_0009','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0009','duty_to_act','c035_2024_provider','prepare_deliverables_at_provider_facilities','none','general').
et_action_target('c035_2024_norm_0009','prepare_deliverables_at_provider_facilities','consultancy_deliverables').
action_type('prepare_deliverables_at_provider_facilities').
action_label('prepare_deliverables_at_provider_facilities','prepare deliverables at provider facilities').
instance_of('c035_2024_lm_0009','duty_to_act').
instance_of('c035_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0009','c035_2024_norm_0009').
legal_moment_bearer('c035_2024_lm_0009','c035_2024_provider').
legal_moment_action('c035_2024_lm_0009','prepare_deliverables_at_provider_facilities').
legal_moment_condition('c035_2024_lm_0009','none').
legal_moment_part_of_agreement('c035_2024_lm_0009','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0009','duty_to_act','c035_2024_provider','prepare_deliverables_at_provider_facilities').
document_unit_parent('c035_2024_norm_0010','c035_2024_et_00126').
et_provenance('c035_2024_norm_0010','et_ocs_035_2024',paragraphs([126])).
et_provenance_page('c035_2024_norm_0010','et_ocs_035_2024',pages([14])).
et_clause_scope('c035_2024_norm_0010','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0010','Projeto Básico 4','Serao realizadas reunides por videoconferéncia.').
clause_of('c035_2024_norm_0010','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0010','duty_to_act','c035_2024_provider','hold_videoconference_meetings','none','general').
et_action_target('c035_2024_norm_0010','hold_videoconference_meetings','consultancy_project').
action_type('hold_videoconference_meetings').
action_label('hold_videoconference_meetings','hold videoconference meetings').
instance_of('c035_2024_lm_0010','duty_to_act').
instance_of('c035_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0010','c035_2024_norm_0010').
legal_moment_bearer('c035_2024_lm_0010','c035_2024_provider').
legal_moment_action('c035_2024_lm_0010','hold_videoconference_meetings').
legal_moment_condition('c035_2024_lm_0010','none').
legal_moment_part_of_agreement('c035_2024_lm_0010','contrato_ocs_035_2024').
legal_relation_instance('c035_2024_norm_0010','duty_to_act','c035_2024_provider','hold_videoconference_meetings').
document_unit_parent('c035_2024_norm_0011','c035_2024_et_00190').
et_provenance('c035_2024_norm_0011','et_ocs_035_2024',paragraphs([190])).
et_provenance_page('c035_2024_norm_0011','et_ocs_035_2024',pages([18])).
et_clause_scope('c035_2024_norm_0011','general').
contract_clause('contrato_ocs_035_2024','c035_2024_norm_0011','ET 8.2','manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nado tornadas puiblicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execugao e resultados obtidos na prestagao de servicgos, inclusive apds o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagdo dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicacao publicos e/ou privados;').
clause_of('c035_2024_norm_0011','contrato_ocs_035_2024').
et_legal_relation('c035_2024_norm_0011','duty_to_act','c035_2024_provider','maintain_confidentiality_of_information','if_information_known_due_to_contract','general').
et_action_target('c035_2024_norm_0011','maintain_confidentiality_of_information','customer_information').
action_type('maintain_confidentiality_of_information').
action_label('maintain_confidentiality_of_information','maintain confidentiality of information').
instance_of('c035_2024_lm_0011','duty_to_act').
instance_of('c035_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c035_2024_lm_0011','c035_2024_norm_0011').
legal_moment_bearer('c035_2024_lm_0011','c035_2024_provider').
legal_moment_action('c035_2024_lm_0011','maintain_confidentiality_of_information').
legal_moment_condition('c035_2024_lm_0011','if_information_known_due_to_contract').
legal_moment_part_of_agreement('c035_2024_lm_0011','contrato_ocs_035_2024').
