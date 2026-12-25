% FKM – Contrato OCS 371/2025 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_371_2025.pdf; SHA-256 a63692518e0bce012a6a966d09e4e12f8d8a52b4878367292e456ee5db261dea
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% Cada indivíduo jurídico é identificado a partir da unidade documental do próprio PDF.
% Escopo: suporte_nas. Texto nativo extraído e, onde indicado, OCR.
% A representação preserva obrigações, permissões e condições; não afirma sua execução.
% TBox integral, sem extensão; abaixo, ABox independente.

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

% ===== ABox documental =====
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_371_2025','Contrato_OCS_371_2025.pdf','a63692518e0bce012a6a966d09e4e12f8d8a52b4878367292e456ee5db261dea',27).
fkm_document_for_contract('doc_ocs_371_2025','contrato_ocs_371_2025').
source_page('doc_ocs_371_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET CONTRATO OCS Nº 371/2025 CONTRATO SAP Nº 4400006653 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Rua Visconde de Sepetiba, 935, sala 1301, Centro, Niterói/RJ, CEP 24020-206, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 164/2025 - BNDES, com fulcro no Art. 29, inciso II da Lei 13.303/2016, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 031/2025, de 09/10/2025, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1. OBJETO: Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO). 2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 58.958,16 (cinquenta e oito mil, novecentos e cinquenta e oito reais e dezesseis centavos). Neste valor, estão incluídas todas as despesas necessárias 1').
source_page('doc_ocs_371_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente CONTRATO terá duração de 12 (doze) meses, a contar de 19/01/2026 ou da data de assinatura do Contrato, o que ocorrer por último, podendo ser prorrogado, por intermédio de aditivo epistolar, por sucessivos períodos até o limite total de 60 (sessenta) meses. 3.1 Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. 4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES. 4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 2').
source_page('doc_ocs_371_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços. 5.1. O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. 5.2. A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste. 6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016: I. advertência; II. multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas (Anexo I deste Contrato); 3').
source_page('doc_ocs_371_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET III. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 das Especificações Técnicas (Anexo I deste Contrato); e IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. 6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO. 6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades. 6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012. 6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. 6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 4').
source_page('doc_ocs_371_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência da CONTRATADA; V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação; VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES; VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual; IX. em razão [da dissolução / do falecimento] da CONTRATADA; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado. 7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a: 5').
source_page('doc_ocs_371_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006. VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO; VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO; IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. 6').
source_page('doc_ocs_371_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais. XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo; e XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 10. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, atual Coordenador de Serviços da ATI/DESET/GINGF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, ficam designados como substitutos do Gestor os Srs. Carlos Frederico Liberato Lopes e Danilo Michalczuk Taveira. 11. FORO: Cidade do Rio de Janeiro. 12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento. 7').
source_page('doc_ocs_371_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET 12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo. 12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. ____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CELERIT SERVIÇOS DE INFORMÁTICA LTDA Testemunhas: _________________________________ ________________________________ 8').
source_page('doc_ocs_371_2025',9,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 12 (doze) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: Takoda RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ 2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. 3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO 3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica: 3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 9').
source_page('doc_ocs_371_2025',10,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES; 3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB 4. CONDIÇÕES GERAIS 4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados. 4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso. 4.2.1. Na eventualidade da inexistência no mercado de peças iguais às dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. 4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5. SERVIÇO DE SUPORTE TÉCNICO 5.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2026, ou da data de assinatura do Contrato, o que ocorrer por último. 5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 10').
source_page('doc_ocs_371_2025',11,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6. 5.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto. 5.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento. 5.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. 5.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação. 5.5. A contratada arcará com todas as despesas com seus técnicos. 5.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: 5.6.1. Manutenção preventiva e corretiva dos componentes da solução; 5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.; 5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES; 5.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução; 5.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução. 5.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 11').
source_page('doc_ocs_371_2025',12,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos. 5.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado. 5.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução. 5.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação; 5.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade; 5.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. 5.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. 5.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores. 5.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído. 5.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 12').
source_page('doc_ocs_371_2025',13,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 5.12.1. Caso não seja possível remover os dados que estejam no disco, esse será destruído pelo BNDES e não poderá ser levado pela CONTRATADA. 5.13. A CONTRATADA será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição. 5.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: 5.14.1. Número do chamado; 5.14.2. Data e hora do chamado; 5.14.3. Data e hora do início e do término do atendimento; 5.14.4. Identificação do defeito; 5.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou; 5.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. 5.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 5.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 5.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 6. 5.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir. 5.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 13').
source_page('doc_ocs_371_2025',14,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada. 5.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 6. 6. ACORDO DE NÍVEIS DE SERVIÇO (ANS) 6.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 6.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico. 6.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado. 6.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2 1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de Disponibilidade: 24x7 armazenamento de dados em NAS 2.Alta incorrendo em: Início de atendimento: 6 • Falha de componente horas (Presencial). redundante crítico (exceto disco) resultando na Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 14').
source_page('doc_ocs_371_2025',15,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET formação de ponto único Resolução: 24 horas de falha. corridas a partir do início • Desempenho abaixo do do atendimento. esperado. • Utilização de disco sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 (horário comercial) Outras falhas com impacto mínimo Início de atendimento ao equipamento, incluindo serviços 4. Baixa remoto: 1 dia útil. de configuração. Resolução de dúvidas e informações adicionais. Resolução: 7 dias úteis a partir do dia seguinte ao atendimento 6.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. 6.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento. 6.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 15').
source_page('doc_ocs_371_2025',16,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 6.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 6.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada. 6.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 6.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 6.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 6.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 6.4 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 6.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. 6.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 10.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 16').
source_page('doc_ocs_371_2025',17,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 6.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 6.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 6.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 7. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO 7.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos: 7.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; e 7.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. 7.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários. 7.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte. 8. PROPOSTA DE PREÇOS 8.1. O PARTICIPANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências deste termo de referência. 8.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 17').
source_page('doc_ocs_371_2025',18,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET referência, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo participante. 8.3. As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados. 8.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 12 (doze) meses, conforme a planilha de formação de preços. 8.5. Os PARTICIPANTES não poderão alterar a estrutura das planilhas de formação de preços. 9. PAGAMENTOS 9.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado: 9.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 6.9 e 6.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 9.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 9.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 9.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 18').
source_page('doc_ocs_371_2025',19,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 10. PENALIDADES 10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 10.1.1. Advertência; 10.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas; 10.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 destas Especificações Técnicas. 10.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. 10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 10.3. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 10.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 10.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 11. VIGÊNCIA CONTRATUAL 11.1. A vigência do Contrato será de até 12 (doze) meses, contados a partir de 19/01/2026 ou da data de assinatura do contrato, o que ocorrer por último, prorrogáveis até 60 (sessenta) meses. 11.2. Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 19').
source_page('doc_ocs_371_2025',20,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. 12. REAJUSTE 12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 13. OBRIGAÇÕES DA CONTRATADA 13.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). 13.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). 13.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). 13.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 13.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 13.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 20').
source_page('doc_ocs_371_2025',21,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET 13.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; 13.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 13.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 13.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 13.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4); 13.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 13.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF 21').
source_page('doc_ocs_371_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO II – PROPOSTA 22').
source_page('doc_ocs_371_2025',23,'CELEPiT///////// = = >?======= @ABC?=DACE?BAF=GH=IHJHBK?FKELHBM?=NC?BOLEC?=H=P?CEAF==Q==@DINP= Ao Banco Nacional de Desenvolvimento Econômico e Social - BNDES RSTUVWXYZ[\\]^U_`Uab\\[WUcdUeffUgUV\\`U_WUh^cW\\i`jVhU Av. República do Chile nº 100 — Rio de Janeiro/R)J U U = 8kl 573 7técnico Suporte m 6 3em no8 NAS = pPROPOSTA qrprPs>=tCOMERCIAL ruNqtv>w= tCELERIT NwNqvs=PSERVIÇOS NqxvyrP=IN DE = vINFORMÁTICA Dzrqu{svt>=wLTDA sI>=Q- =NEPPpp=== Dp|}==~ tCNPJ: ~~~ Q = 02.298.314/0001-48 NENDEREÇO: DINqNyr}==VRua ^U Visconde \\ ]`c_WU_deWU Sepetiba, WXW \\Z^ U 935 UU - UU Salas ^[^ Ue1301 feUWe Ue1302 f UU \\ Wi \\ VhUUaCEP: U 24020-206 Niterói-RJ f f f = sTELEFONE: NwNzrDN}= (21) e U 2613.6484 e T UU======= E-MAIL: ¡}=-chlerit.com.br ABA F¢CEA£CHFH¤EM C?L ¥¤= = ¦¦¦ CHFH¤EM C?L ¥¤= wwWw.celerit.com.br vLE: N}==§78.749.687 § ¨ §=====================================v1L.M: u}== 146867-7 ¨ ¨§Q§= = ©ª«©ª8ªn¬on¬ª REPRESENTANTE ª o LEGAL: ® 9 '')02 0 Carlos 4 '' 0 Visser Roberto ( 22 '' 3 '')02°̄ 22 ''±3celerit.com.br ) '' 3̄0,4̄'' ²'' — 2 ) ''0 9 2 &0 .; 3 0³́ '' 0'' 90 Sócio/Diretor , ''3 ) — © ® Comercial RG: "5µµ#¶¶1¶ ´·¸ ¹:1 < 2«º® CPF: ##µ¯"#"¯##1¶5 — = NEstabelecimento JMA¥HFHCELHBM?=Kvinculado EBC¢FAG?=»à =Hexecução ¼HC¢½¾?=Ccontratual: ?BM¤AM¢AF}= tNwNqvs=PNqxvyrP=IN=vDzrqu{svt>=wsI>=Q=Npp========tDp|}==~ ~~~ Q = CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNP!J: 02.298.314/0001-48 NENDEREÇO: DINqNyr}==VRua ^U Visconde \\ ]`c_WU_deWU Sepetiba, WXW \\Z^ U 935 UU - UU Salas ^[^ Ue1301 feUWe Ue1302 f UU \\ Wi \\ VhUUaCEP: U 24020-206 Niterói-RJ f f f U ¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿U = À3 56Á do ÂÃ Descrição Ä37 Â Objeto 357 ® 90 Ofertado: % '' Å/0 &de 2serviços Contratação ''° Å02 &de . -0'' ¸Æ Suporte 3% 30 -para Técnico '' 0os2 2subsistemas 42 2 , 2 &de armazenamento '', Ç % , % 0 em, :¹. NAS, &da , ''3 È“DELL/EMC”, marca ´·77³·É9Ê -pelo )0 -período ''+0&0 &de !12 Ë(doze) &0Ç Ì , 2 2¯ meses. = vInício BÍCE?=GdaA=xVigência: EÎÏBCEA}====e19/01/2026 UjUfeUjU f = 2343567 83596 3 5 76 7 !" #$ %& '' ( ) *)+,- ./0 )0 1 ( 230%& & . - 4 56" .7!68!1!68 9 % ''0 : ''; 0 & < % ''0').
source_page('doc_ocs_371_2025',24,'CELERIT////////] = >Planilha ?@AB?C@=DdeE=>Preços FEGHI= = 8JK 673 de3 armazenamento Subsistemas 5 L3 3 7 3em MN8 NAS da 5 O“Del/EMC” marca P344QRS2T U- modelo34 VNX5600 VMWXYZZ [ 3 números5 de3 série \\563 2]SZ Z^Y__Z^_`Y 3e 2]SZ CKMO00162201236 Z^Y_^Z^ab_ CKMO00162101872 c % & & Quantidade _2 ( )0'' unitário Valor % d'' 0 3 4 e(A2) mensal N_f g R$ 2.456,59 hi"j "5 c % & & &de , Quantidade 2 2 k(A3) meses N`l !12 V 45 m4 Valor K 4 da n5 Global o 7 k(A)Nl p Proposta = 8JK^ Sub1 qr R$ X58.958,16 astXau^Y 26 wJ3 7 3 67 64u 93 3 7 3 V Valor45 m4 K 4 da n5 Global o 7 opor5 3extenso Proposta v73 de3 k(A)Nl lal 6 wJ3 7 3GE 67B 53E 6EN 3 e 3TAL3SE36 3 7 9 Cinquenta e oito mil, novecentos centavos e = * 7 3 % 2R Rq O Licitante CELERITx 8RqV SERVIÇOS yz8 PR M{zqS|x 2N x DE INFORMÁTICA PN &declara LTDA 3) '' ter '' 3ciência }%3 &das 2 3condições 0%& ~ 2 &de execução 3 ~/0 &do0 0objeto, 4 0 -propondo ''0-0%&0 2sua execução 3 ~/0 -pelo )0 valor )0'' global)04 ) &de qr R$ X58.958,16 astXau^Y e(Cinquenta 26 wJ3 7 3e oito67 6 mil,4 u novecentos 93 3 7 3e cinquenta 6 wJ3 7 3e oito67 5reais 3 6 3e dezesseis 3 7 9 f 0 3L3 36 centavos), 42 '' &02 0os2 valores Observados )0'' 2 unitários % d'' 02 3cobrados 04'' &02 %na -planilha ) % ) acima, 3 , -pelo )0 -período ''+0&0 &de !12 e(doze) &0 f , 2 2h meses. 9; & 0 7LC-116/03 Código: 91!!j 86 801.07 !h8# . -0'' Suporte 3% 30 em, Informática Técnico % 0'',d 3 3) '' ,02 que %nos02 -preços Declaramos '' ~02 -propostos ''0-02 02 estão 2 /0 incluídos %3) +&02 todos 0&02 0os2 3custos 2 02 e &despesas, 2- 2 2 inclusive %3) 2 taxas, 2 impostos, ,-02 02 3contribuições, 0% '' 4 ~ 2 encargos %3 '' 02 2sociais 03 2 e trabalhistas, '' 4 ) 2 2 transportes, '' %2-0'' 2 %2 viagens, 2seguros, ''02 insumos %2 ,02 e quaisquer 2 '' tributos '' 4 02 inerentes % '' % 2 ao0 0objeto4 0 ''relativo ) 0 a este2 -processo. ''03 220h 2 Esta -proposta ''0-02 tem , validade ) & & &de j608 e(sessenta) 2 22 % f &dias. 2h : ''; !15" &de 2setembro Niterói, ,4''0 &de 2025.8 "h == = = ========== @F?HI= H EF H= BIIEF= Carlos Roberto Visser =========== Sócio/Dir. Comercial ¡ ¢£ ¤ne:¥¦ §RE¨©©ª««¬« ®¤¯°¬¤±= 2343567 83596 3 5 76 7 !" #$ %& '' ( ) *)+,- ./0 )0 1 ( 230%& & . - 4 56" .7!68!1!68 9 % ''0 : ''; 0 & < % ''0').
source_page('doc_ocs_371_2025',25,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET ANEXO III – Matriz de Riscos Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual por Período sem Diligência da Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execução serviços de execução suporte e contratual. aplicação de penalidades. Fatos retardadores ou impeditivos da execução Período sem Planejamento Contratada do Contrato próprios do risco ordinário da cobertura dos empresarial. atividade empresarial ou da execução. serviços de suporte. Atraso na execução do objeto contratual por Período sem Cumprimento BNDES culpa do BNDES cobertura dos pelo BNDES das serviços de atividades suporte. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução Aumento do custo Revisão de BNDES do Contrato que não estejam na sua álea do produto e/ou do preço. ordinária, tais como fatos do príncipe, caso serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, em Aumento ou Planejamento Contratada Atividade razão do resultado ou de mudança da atividade diminuição do tributário. Empresarial empresarial, bem como por erro da Contratada lucro da na avaliação da hipótese de incidência Contratada. tributária. Variação da taxa de câmbio Aumento do custo Instrumentos Contratada do produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual BNDES desenvolvimento da atividade empresarial em do produto e/ou do de preço. geral e para a execução do objeto em serviço. particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Serviço ATI/DESET/GINF Gerente ATI/DESET/GINF 25').
source_page('doc_ocs_371_2025',26,'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET Elevação dos custos operacionais definidos na Planejamento Contratado linha anterior, quando superior ao índice de empresarial. reajuste previsto na Cláusula de Equilíbrio Aumento do custo Econômico- Financeiro do Contrato. do produto e/ou do serviço. Riscos Responsabilização do BNDES por verbas Geração de custos Ressarcimento, Contratada Trabalhista e trabalhistas e previdenciárias dos profissionais trabalhistas e/ou pela Contratada, Previdenciário da Contratada alocados na execução do objeto previdenciários ou retenção de contratual. para o BNDES, pagamento e além de eventuais compensação honorários com valores a advocatícios, esta devidos, da multas e verbas quantia sucumbenciais. despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor ou maior crédito tributário pela Contratada, e Fiscal (não que o necessário, ou ainda de ausência de ou fiscal (não ou retenção de tributário). recolhimento, quando devido, sem que haja tributário). pagamento e culpa do BNDES. compensação com valores a esta devidos, da quantia despendida pelo BNDES. Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Serviço ATI/DESET/GINF Gerente ATI/DESET/GINF 26').
source_page('doc_ocs_371_2025',27,'Lista de Assinaturas Sistema SMD / Trâmite: 190283').
instance_of('contrato_ocs_371_2025','legal_service_agreement').
contract('contrato_ocs_371_2025').
instance_of('c371_2025_provider','agent').
plays_role('c371_2025_provider','hired_service_provider_role','contrato_ocs_371_2025').
instance_of('c371_2025_customer','agent').
plays_role('c371_2025_customer','service_customer_role','contrato_ocs_371_2025').
contract_metadata('contrato_ocs_371_2025','numero_ocs','371/2025').
contract_metadata_source('contrato_ocs_371_2025','numero_ocs','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','numero_sap','4400006653').
contract_metadata_source('contrato_ocs_371_2025','numero_sap','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_371_2025','contratante','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','contratado','CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_371_2025','contratado','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_371_2025','tipo_contrato','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','escopo','suporte_nas').
contract_metadata_source('contrato_ocs_371_2025','escopo','doc_ocs_371_2025',1).
contract_metadata('contrato_ocs_371_2025','valor_maximo_centavos_brl',5895816).
contract_metadata_source('contrato_ocs_371_2025','valor_maximo_centavos_brl','doc_ocs_371_2025',1).
onboarding_scope('doc_ocs_371_2025',pages(1,8),'contract_body').
onboarding_scope('doc_ocs_371_2025',pages(9,21),'technical_specification').
et_document('et_ocs_371_2025','Contrato_OCS_371_2025.pdf','a63692518e0bce012a6a966d09e4e12f8d8a52b4878367292e456ee5db261dea').
et_document_title('et_ocs_371_2025','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_371_2025','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_371_2025','contrato_ocs_371_2025').
et_document_pdf_pages('et_ocs_371_2025',[9,10,11,12,13,14,15,16,17,18,19,20,21]).
contract_source_unit('doc_ocs_371_2025',1,'preamble','CONTRATO SAP Nº 4400006653 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Rua Visconde de Sepetiba, 935, sala 1301, Centro, Niterói/RJ, CEP 24020-206, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 164/2025 - BNDES, com fulcro no Art. 29, inciso II da Lei 13.303/2016, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 031/2025, de 09/10/2025, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_371_2025',1,[1]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0001','Preâmbulo','CONTRATO SAP Nº 4400006653 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Rua Visconde de Sepetiba, 935, sala 1301, Centro, Niterói/RJ, CEP 24020-206, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominada simplesmente CONTRATADA, neste ato representada na forma de seus atos constitutivos, em conformidade com o procedimento do Dispensa de Licitação nº 164/2025 - BNDES, com fulcro no Art. 29, inciso II da Lei 13.303/2016, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 031/2025, de 09/10/2025, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento de Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c371_2025_body_0001','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0001','doc_ocs_371_2025',paragraphs([1])).
contract_provenance_page('c371_2025_body_0001','doc_ocs_371_2025',pages([1])).
contract_source_unit('doc_ocs_371_2025',2,'1.cap','1. OBJETO: Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
contract_source_location('doc_ocs_371_2025',2,[1]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0002','Cláusula 1.cap','1. OBJETO: Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c371_2025_body_0002','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0002','doc_ocs_371_2025',paragraphs([2])).
contract_provenance_page('c371_2025_body_0002','doc_ocs_371_2025',pages([1])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0001','Cláusula 1.cap','1. OBJETO: Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, nas condições discriminadas no Termo de Referência e na proposta apresentada pela CONTRATADA (ANEXOS I e II deste CONTRATO).').
clause_of('c371_2025_norm_0001','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0001','doc_ocs_371_2025',paragraphs([2])).
contract_provenance_page('c371_2025_norm_0001','doc_ocs_371_2025',pages([1])).
document_unit_parent('c371_2025_norm_0001','c371_2025_body_0002').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
contract_legal_relation('c371_2025_norm_0001','duty_to_act','c371_2025_provider','provide_technical_support','none','general').
contract_action_target('c371_2025_norm_0001','provide_technical_support','customer_it_equipment').
instance_of('c371_2025_lm_0001','duty_to_act').
instance_of('c371_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0001','c371_2025_norm_0001').
legal_moment_bearer('c371_2025_lm_0001','c371_2025_provider').
legal_moment_action('c371_2025_lm_0001','provide_technical_support').
legal_moment_condition('c371_2025_lm_0001','none').
legal_moment_part_of_agreement('c371_2025_lm_0001','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0001','duty_to_act','c371_2025_provider','provide_technical_support').
contract_source_unit('doc_ocs_371_2025',3,'2.cap','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 58.958,16 (cinquenta e oito mil, novecentos e cinquenta e oito reais e dezesseis centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente CONTRATO terá duração de 12 (doze) meses, a contar de 19/01/2026 ou da data de assinatura do Contrato, o que ocorrer por último, podendo ser prorrogado, por intermédio de aditivo epistolar, por sucessivos períodos até o limite total de 60 (sessenta) meses. 3.1 Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
contract_source_location('doc_ocs_371_2025',3,[1,2]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0003','Cláusula 2.cap','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 58.958,16 (cinquenta e oito mil, novecentos e cinquenta e oito reais e dezesseis centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente CONTRATO terá duração de 12 (doze) meses, a contar de 19/01/2026 ou da data de assinatura do Contrato, o que ocorrer por último, podendo ser prorrogado, por intermédio de aditivo epistolar, por sucessivos períodos até o limite total de 60 (sessenta) meses. 3.1 Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
clause_of('c371_2025_body_0003','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0003','doc_ocs_371_2025',paragraphs([3])).
contract_provenance_page('c371_2025_body_0003','doc_ocs_371_2025',pages([1,2])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0002','Cláusula 2.cap','2. PREÇO: O BNDES pagará à CONTRATADA, pela execução do objeto contratado, o valor de até R$ 58.958,16 (cinquenta e oito mil, novecentos e cinquenta e oito reais e dezesseis centavos). Neste valor, estão incluídas todas as despesas necessárias para execução do objeto, assim como os tributos, inclusive contribuições fiscais e parafiscais. 3. VIGÊNCIA: O presente CONTRATO terá duração de 12 (doze) meses, a contar de 19/01/2026 ou da data de assinatura do Contrato, o que ocorrer por último, podendo ser prorrogado, por intermédio de aditivo epistolar, por sucessivos períodos até o limite total de 60 (sessenta) meses. 3.1 Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
clause_of('c371_2025_norm_0002','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0002','doc_ocs_371_2025',paragraphs([3])).
contract_provenance_page('c371_2025_norm_0002','doc_ocs_371_2025',pages([1,2])).
document_unit_parent('c371_2025_norm_0002','c371_2025_body_0003').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c371_2025_norm_0002','duty_to_act','c371_2025_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c371_2025_norm_0002','pay_contract_price','contract_price').
instance_of('c371_2025_lm_0002','duty_to_act').
instance_of('c371_2025_lm_0002','sc_burden_or_lack').
legal_moment_source('c371_2025_lm_0002','c371_2025_norm_0002').
legal_moment_bearer('c371_2025_lm_0002','c371_2025_customer').
legal_moment_action('c371_2025_lm_0002','pay_contract_price').
legal_moment_condition('c371_2025_lm_0002','after_contract_performance').
legal_moment_part_of_agreement('c371_2025_lm_0002','contrato_ocs_371_2025').
contract_source_unit('doc_ocs_371_2025',4,'4.cap','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_371_2025',4,[2]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0004','Cláusula 4.cap','4. PAGAMENTO: O BNDES efetuará o pagamento referente ao objeto deste CONTRATO, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (como nota fiscal, fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pela CONTRATADA, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c371_2025_body_0004','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0004','doc_ocs_371_2025',paragraphs([4])).
contract_provenance_page('c371_2025_body_0004','doc_ocs_371_2025',pages([2])).
contract_source_unit('doc_ocs_371_2025',5,'4.1','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
contract_source_location('doc_ocs_371_2025',5,[2]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0005','Cláusula 4.1','4.1 Em se tratando de contratação de serviço, o documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes desse CONTRATO. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte, mediante prévia autorização do BNDES.').
clause_of('c371_2025_body_0005','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0005','doc_ocs_371_2025',paragraphs([5])).
contract_provenance_page('c371_2025_body_0005','doc_ocs_371_2025',pages([2])).
contract_source_unit('doc_ocs_371_2025',6,'4.2','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços. 5.1. O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. 5.2. A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_371_2025',6,[2,3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0006','Cláusula 4.2','4.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 5. EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e a CONTRATADA têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste de preços. 5.1. O reajuste de preços, na forma prevista na legislação, poderá ser requerido pela CONTRATADA a cada período de 12 (doze) meses, sendo o primeiro contado do dia 15/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. 5.2. A CONTRATADA deverá solicitar o reajuste até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c371_2025_body_0006','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0006','doc_ocs_371_2025',paragraphs([6])).
contract_provenance_page('c371_2025_body_0006','doc_ocs_371_2025',pages([2,3])).
contract_source_unit('doc_ocs_371_2025',7,'4.cap.I','I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_371_2025',7,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0007','Cláusula 4.cap.I','I. caso o fato gerador do reajuste ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c371_2025_body_0007','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0007','doc_ocs_371_2025',paragraphs([7])).
contract_provenance_page('c371_2025_body_0007','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',8,'4.cap.II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_371_2025',8,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0008','Cláusula 4.cap.II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, a CONTRATADA terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c371_2025_body_0008','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0008','doc_ocs_371_2025',paragraphs([8])).
contract_provenance_page('c371_2025_body_0008','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',9,'4.cap.III','III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_371_2025',9,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0009','Cláusula 4.cap.III','III. o BNDES deverá analisar o pedido de reajuste de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pela CONTRATADA dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto a CONTRATADA não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c371_2025_body_0009','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0009','doc_ocs_371_2025',paragraphs([9])).
contract_provenance_page('c371_2025_body_0009','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',10,'4.cap.IV','IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste.').
contract_source_location('doc_ocs_371_2025',10,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0010','Cláusula 4.cap.IV','IV. caso a CONTRATADA não solicite o reajuste nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste.').
clause_of('c371_2025_body_0010','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0010','doc_ocs_371_2025',paragraphs([10])).
contract_provenance_page('c371_2025_body_0010','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',11,'6.cap','6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
contract_source_location('doc_ocs_371_2025',11,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0011','Cláusula 6.cap','6. PENALIDADES: Em caso de atraso injustificado no fornecimento ou de inexecução total ou parcial, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto nos artigos 82, 83 e 84 da Lei 13.303/2016:').
clause_of('c371_2025_body_0011','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0011','doc_ocs_371_2025',paragraphs([11])).
contract_provenance_page('c371_2025_body_0011','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',12,'6.cap.I','I. advertência;').
contract_source_location('doc_ocs_371_2025',12,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0012','Cláusula 6.cap.I','I. advertência;').
clause_of('c371_2025_body_0012','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0012','doc_ocs_371_2025',paragraphs([12])).
contract_provenance_page('c371_2025_body_0012','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',13,'6.cap.II','II. multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas (Anexo I deste Contrato);').
contract_source_location('doc_ocs_371_2025',13,[3]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0013','Cláusula 6.cap.II','II. multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas (Anexo I deste Contrato);').
clause_of('c371_2025_body_0013','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0013','doc_ocs_371_2025',paragraphs([13])).
contract_provenance_page('c371_2025_body_0013','doc_ocs_371_2025',pages([3])).
contract_source_unit('doc_ocs_371_2025',14,'6.cap.III','III. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 das Especificações Técnicas (Anexo I deste Contrato); e').
contract_source_location('doc_ocs_371_2025',14,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0014','Cláusula 6.cap.III','III. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 das Especificações Técnicas (Anexo I deste Contrato); e').
clause_of('c371_2025_body_0014','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0014','doc_ocs_371_2025',paragraphs([14])).
contract_provenance_page('c371_2025_body_0014','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',15,'6.cap.IV','IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_371_2025',15,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0015','Cláusula 6.cap.IV','IV. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c371_2025_body_0015','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0015','doc_ocs_371_2025',paragraphs([15])).
contract_provenance_page('c371_2025_body_0015','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',16,'6.1','6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_371_2025',16,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0016','Cláusula 6.1','6.1. As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c371_2025_body_0016','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0016','doc_ocs_371_2025',paragraphs([16])).
contract_provenance_page('c371_2025_body_0016','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',17,'6.2','6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_371_2025',17,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0017','Cláusula 6.2','6.2. Contra a decisão de aplicação de penalidade, o CONTRATADO poderá interpor o pedido de reconsideração para a decisão de advertência e o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c371_2025_body_0017','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0017','doc_ocs_371_2025',paragraphs([17])).
contract_provenance_page('c371_2025_body_0017','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',18,'6.3','6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
contract_source_location('doc_ocs_371_2025',18,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0018','Cláusula 6.3','6.3. A imposição de penalidade prevista nesta Cláusula não impede a extinção deste CONTRATO pelo BNDES, nos termos da legislação aplicável e deste CONTRATO.').
clause_of('c371_2025_body_0018','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0018','doc_ocs_371_2025',paragraphs([18])).
contract_provenance_page('c371_2025_body_0018','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',19,'6.4','6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_371_2025',19,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0019','Cláusula 6.4','6.4. A multa prevista nesta Cláusula poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c371_2025_body_0019','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0019','doc_ocs_371_2025',paragraphs([19])).
contract_provenance_page('c371_2025_body_0019','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',20,'6.5','6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_371_2025',20,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0020','Cláusula 6.5','6.5. A multa aplicada à CONTRATADA e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c371_2025_body_0020','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0020','doc_ocs_371_2025',paragraphs([20])).
contract_provenance_page('c371_2025_body_0020','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',21,'6.6','6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
contract_source_location('doc_ocs_371_2025',21,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0021','Cláusula 6.6','6.6. No caso de uso indevido de informações sigilosas, observar-se-ão, no que couber, os termos da Lei nº 12.527/2011 e do Decreto nº 7.724/2012.').
clause_of('c371_2025_body_0021','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0021','doc_ocs_371_2025',paragraphs([21])).
contract_provenance_page('c371_2025_body_0021','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',22,'6.7','6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_371_2025',22,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0022','Cláusula 6.7','6.7. No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c371_2025_body_0022','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0022','doc_ocs_371_2025',paragraphs([22])).
contract_provenance_page('c371_2025_body_0022','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',23,'6.8','6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_371_2025',23,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0023','Cláusula 6.8','6.8. A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c371_2025_body_0023','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0023','doc_ocs_371_2025',paragraphs([23])).
contract_provenance_page('c371_2025_body_0023','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',24,'6.cap.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_371_2025',24,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0024','Cláusula 6.cap.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c371_2025_body_0024','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0024','doc_ocs_371_2025',paragraphs([24])).
contract_provenance_page('c371_2025_body_0024','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',25,'6.cap.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_371_2025',25,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0025','Cláusula 6.cap.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c371_2025_body_0025','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0025','doc_ocs_371_2025',paragraphs([25])).
contract_provenance_page('c371_2025_body_0025','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',26,'6.cap.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_371_2025',26,[4]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0026','Cláusula 6.cap.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c371_2025_body_0026','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0026','doc_ocs_371_2025',paragraphs([26])).
contract_provenance_page('c371_2025_body_0026','doc_ocs_371_2025',pages([4])).
contract_source_unit('doc_ocs_371_2025',27,'7.cap','7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_source_location('doc_ocs_371_2025',27,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0027','Cláusula 7.cap','7. EXTINÇÃO: O presente CONTRATO poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c371_2025_body_0027','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0027','doc_ocs_371_2025',paragraphs([27])).
contract_provenance_page('c371_2025_body_0027','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',28,'7.cap.I','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_371_2025',28,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0028','Cláusula 7.cap.I','I. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c371_2025_body_0028','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0028','doc_ocs_371_2025',paragraphs([28])).
contract_provenance_page('c371_2025_body_0028','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',29,'7.cap.II','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_371_2025',29,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0029','Cláusula 7.cap.II','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c371_2025_body_0029','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0029','doc_ocs_371_2025',paragraphs([29])).
contract_provenance_page('c371_2025_body_0029','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',30,'7.cap.III','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_371_2025',30,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0030','Cláusula 7.cap.III','III. em virtude da suspensão da execução do CONTRATO, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c371_2025_body_0030','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0030','doc_ocs_371_2025',paragraphs([30])).
contract_provenance_page('c371_2025_body_0030','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',31,'7.cap.IV','IV. quando for decretada a falência da CONTRATADA;').
contract_source_location('doc_ocs_371_2025',31,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0031','Cláusula 7.cap.IV','IV. quando for decretada a falência da CONTRATADA;').
clause_of('c371_2025_body_0031','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0031','doc_ocs_371_2025',paragraphs([31])).
contract_provenance_page('c371_2025_body_0031','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',32,'7.cap.V','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_371_2025',32,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0032','Cláusula 7.cap.V','V. caso a CONTRATADA perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c371_2025_body_0032','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0032','doc_ocs_371_2025',paragraphs([32])).
contract_provenance_page('c371_2025_body_0032','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',33,'7.cap.VI','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_371_2025',33,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0033','Cláusula 7.cap.VI','VI. caso a CONTRATADA seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c371_2025_body_0033','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0033','doc_ocs_371_2025',paragraphs([33])).
contract_provenance_page('c371_2025_body_0033','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',34,'7.cap.VII','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_371_2025',34,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0034','Cláusula 7.cap.VII','VII. em função da suspensão do direito de a CONTRATADA licitar ou contratar com o BNDES;').
clause_of('c371_2025_body_0034','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0034','doc_ocs_371_2025',paragraphs([34])).
contract_provenance_page('c371_2025_body_0034','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',35,'7.cap.VIII','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_371_2025',35,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0035','Cláusula 7.cap.VIII','VIII. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pela CONTRATADA no processo de contratação ou por ocasião da execução contratual;').
clause_of('c371_2025_body_0035','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0035','doc_ocs_371_2025',paragraphs([35])).
contract_provenance_page('c371_2025_body_0035','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',36,'7.cap.IX','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
contract_source_location('doc_ocs_371_2025',36,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0036','Cláusula 7.cap.IX','IX. em razão [da dissolução / do falecimento] da CONTRATADA;').
clause_of('c371_2025_body_0036','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0036','doc_ocs_371_2025',paragraphs([36])).
contract_provenance_page('c371_2025_body_0036','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',37,'7.cap.X','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
contract_source_location('doc_ocs_371_2025',37,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0037','Cláusula 7.cap.X','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do CONTRATO; e').
clause_of('c371_2025_body_0037','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0037','doc_ocs_371_2025',paragraphs([37])).
contract_provenance_page('c371_2025_body_0037','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',38,'7.cap.XI','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
contract_source_location('doc_ocs_371_2025',38,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0038','Cláusula 7.cap.XI','XI. em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do CONTRATO, que caracterize a impossibilidade de sua conclusão no prazo pactuado.').
clause_of('c371_2025_body_0038','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0038','doc_ocs_371_2025',paragraphs([38])).
contract_provenance_page('c371_2025_body_0038','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',39,'7.1','7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_371_2025',39,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0039','Cláusula 7.1','7.1. Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c371_2025_body_0039','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0039','doc_ocs_371_2025',paragraphs([39])).
contract_provenance_page('c371_2025_body_0039','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',40,'7.2','7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_371_2025',40,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0040','Cláusula 7.2','7.2. Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do CONTRATO, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c371_2025_body_0040','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0040','doc_ocs_371_2025',paragraphs([40])).
contract_provenance_page('c371_2025_body_0040','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',41,'8.cap','8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
contract_source_location('doc_ocs_371_2025',41,[5]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0041','Cláusula 8.cap','8. OBRIGAÇÕES DA CONTRATADA: A CONTRATADA, além das obrigações estipuladas neste instrumento ou definidas em Lei, obriga-se a:').
clause_of('c371_2025_body_0041','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0041','doc_ocs_371_2025',paragraphs([41])).
contract_provenance_page('c371_2025_body_0041','doc_ocs_371_2025',pages([5])).
contract_source_unit('doc_ocs_371_2025',42,'8.cap.I','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_371_2025',42,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0042','Cláusula 8.cap.I','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c371_2025_body_0042','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0042','doc_ocs_371_2025',paragraphs([42])).
contract_provenance_page('c371_2025_body_0042','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0003','Cláusula 8.cap.I','I. manter durante a vigência deste CONTRATO todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c371_2025_norm_0003','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0003','doc_ocs_371_2025',paragraphs([42])).
contract_provenance_page('c371_2025_norm_0003','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0003','c371_2025_body_0042').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c371_2025_norm_0003','duty_to_act','c371_2025_provider','maintain_qualification_requirements','none','general').
contract_action_target('c371_2025_norm_0003','maintain_qualification_requirements','contract_qualification').
instance_of('c371_2025_lm_0003','duty_to_act').
instance_of('c371_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0003','c371_2025_norm_0003').
legal_moment_bearer('c371_2025_lm_0003','c371_2025_provider').
legal_moment_action('c371_2025_lm_0003','maintain_qualification_requirements').
legal_moment_condition('c371_2025_lm_0003','none').
legal_moment_part_of_agreement('c371_2025_lm_0003','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0003','duty_to_act','c371_2025_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_371_2025',43,'8.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_371_2025',43,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0043','Cláusula 8.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c371_2025_body_0043','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0043','doc_ocs_371_2025',paragraphs([43])).
contract_provenance_page('c371_2025_body_0043','doc_ocs_371_2025',pages([6])).
contract_source_unit('doc_ocs_371_2025',44,'8.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_371_2025',44,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0044','Cláusula 8.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c371_2025_body_0044','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0044','doc_ocs_371_2025',paragraphs([44])).
contract_provenance_page('c371_2025_body_0044','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0004','Cláusula 8.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto deste CONTRATO em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c371_2025_norm_0004','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0004','doc_ocs_371_2025',paragraphs([44])).
contract_provenance_page('c371_2025_norm_0004','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0004','c371_2025_body_0044').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c371_2025_norm_0004','duty_to_act','c371_2025_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c371_2025_norm_0004','remedy_defective_contract_object','contracted_scope').
instance_of('c371_2025_lm_0004','duty_to_act').
instance_of('c371_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0004','c371_2025_norm_0004').
legal_moment_bearer('c371_2025_lm_0004','c371_2025_provider').
legal_moment_action('c371_2025_lm_0004','remedy_defective_contract_object').
legal_moment_condition('c371_2025_lm_0004','if_defect_found').
legal_moment_part_of_agreement('c371_2025_lm_0004','contrato_ocs_371_2025').
contract_source_unit('doc_ocs_371_2025',45,'8.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
contract_source_location('doc_ocs_371_2025',45,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0045','Cláusula 8.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c371_2025_body_0045','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0045','doc_ocs_371_2025',paragraphs([45])).
contract_provenance_page('c371_2025_body_0045','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0005','Cláusula 8.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do CONTRATO;').
clause_of('c371_2025_norm_0005','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0005','doc_ocs_371_2025',paragraphs([45])).
contract_provenance_page('c371_2025_norm_0005','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0005','c371_2025_body_0045').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c371_2025_norm_0005','duty_to_act','c371_2025_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c371_2025_norm_0005','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c371_2025_lm_0005','duty_to_act').
instance_of('c371_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0005','c371_2025_norm_0005').
legal_moment_bearer('c371_2025_lm_0005','c371_2025_provider').
legal_moment_action('c371_2025_lm_0005','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c371_2025_lm_0005','if_damage_caused').
legal_moment_part_of_agreement('c371_2025_lm_0005','contrato_ocs_371_2025').
contract_source_unit('doc_ocs_371_2025',46,'8.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
contract_source_location('doc_ocs_371_2025',46,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0046','Cláusula 8.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c371_2025_body_0046','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0046','doc_ocs_371_2025',paragraphs([46])).
contract_provenance_page('c371_2025_body_0046','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0006','Cláusula 8.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste CONTRATO, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c371_2025_norm_0006','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0006','doc_ocs_371_2025',paragraphs([46])).
contract_provenance_page('c371_2025_norm_0006','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0006','c371_2025_body_0046').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c371_2025_norm_0006','duty_to_act','c371_2025_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c371_2025_norm_0006','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c371_2025_lm_0006','duty_to_act').
instance_of('c371_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0006','c371_2025_norm_0006').
legal_moment_bearer('c371_2025_lm_0006','c371_2025_provider').
legal_moment_action('c371_2025_lm_0006','pay_applicable_taxes_and_charges').
legal_moment_condition('c371_2025_lm_0006','none').
legal_moment_part_of_agreement('c371_2025_lm_0006','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0006','duty_to_act','c371_2025_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_371_2025',47,'8.cap.VI','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante:').
contract_source_location('doc_ocs_371_2025',47,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0047','Cláusula 8.cap.VI','VI. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se a CONTRATADA, quando optante:').
clause_of('c371_2025_body_0047','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0047','doc_ocs_371_2025',paragraphs([47])).
contract_provenance_page('c371_2025_body_0047','doc_ocs_371_2025',pages([6])).
contract_source_unit('doc_ocs_371_2025',48,'8.cap.VI.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou').
contract_source_location('doc_ocs_371_2025',48,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0048','Cláusula 8.cap.VI.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste CONTRATO; ou').
clause_of('c371_2025_body_0048','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0048','doc_ocs_371_2025',paragraphs([48])).
contract_provenance_page('c371_2025_body_0048','doc_ocs_371_2025',pages([6])).
contract_source_unit('doc_ocs_371_2025',49,'8.cap.VI.a).b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
contract_source_location('doc_ocs_371_2025',49,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0049','Cláusula 8.cap.VI.a).b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006.').
clause_of('c371_2025_body_0049','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0049','doc_ocs_371_2025',paragraphs([49])).
contract_provenance_page('c371_2025_body_0049','doc_ocs_371_2025',pages([6])).
contract_source_unit('doc_ocs_371_2025',50,'8.cap.VII','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
contract_source_location('doc_ocs_371_2025',50,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0050','Cláusula 8.cap.VII','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c371_2025_body_0050','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0050','doc_ocs_371_2025',paragraphs([50])).
contract_provenance_page('c371_2025_body_0050','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0007','Cláusula 8.cap.VII','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c371_2025_norm_0007','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0007','doc_ocs_371_2025',paragraphs([50])).
contract_provenance_page('c371_2025_norm_0007','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0007','c371_2025_body_0050').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c371_2025_norm_0007','duty_to_act','c371_2025_provider','allow_customer_inspection','none','general').
contract_action_target('c371_2025_norm_0007','allow_customer_inspection','contract_execution').
instance_of('c371_2025_lm_0007','duty_to_act').
instance_of('c371_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0007','c371_2025_norm_0007').
legal_moment_bearer('c371_2025_lm_0007','c371_2025_provider').
legal_moment_action('c371_2025_lm_0007','allow_customer_inspection').
legal_moment_condition('c371_2025_lm_0007','none').
legal_moment_part_of_agreement('c371_2025_lm_0007','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0007','duty_to_act','c371_2025_provider','allow_customer_inspection').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0008','Cláusula 8.cap.VII','VII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do CONTRATO;').
clause_of('c371_2025_norm_0008','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0008','doc_ocs_371_2025',paragraphs([50])).
contract_provenance_page('c371_2025_norm_0008','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0008','c371_2025_body_0050').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c371_2025_norm_0008','right_to_action','c371_2025_customer','audit_contract_execution','none','general').
contract_action_target('c371_2025_norm_0008','audit_contract_execution','contract_execution').
instance_of('c371_2025_lm_0008','right_to_action').
instance_of('c371_2025_lm_0008','sc_entitlement').
legal_moment_source('c371_2025_lm_0008','c371_2025_norm_0008').
legal_moment_bearer('c371_2025_lm_0008','c371_2025_customer').
legal_moment_action('c371_2025_lm_0008','audit_contract_execution').
legal_moment_condition('c371_2025_lm_0008','none').
legal_moment_part_of_agreement('c371_2025_lm_0008','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0008','right_to_action','c371_2025_customer','audit_contract_execution').
contract_source_unit('doc_ocs_371_2025',51,'8.cap.VIII','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
contract_source_location('doc_ocs_371_2025',51,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0051','Cláusula 8.cap.VIII','VIII. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do CONTRATO;').
clause_of('c371_2025_body_0051','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0051','doc_ocs_371_2025',paragraphs([51])).
contract_provenance_page('c371_2025_body_0051','doc_ocs_371_2025',pages([6])).
contract_source_unit('doc_ocs_371_2025',52,'8.cap.IX','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_371_2025',52,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0052','Cláusula 8.cap.IX','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c371_2025_body_0052','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0052','doc_ocs_371_2025',paragraphs([52])).
contract_provenance_page('c371_2025_body_0052','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0009','Cláusula 8.cap.IX','IX. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c371_2025_norm_0009','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0009','doc_ocs_371_2025',paragraphs([52])).
contract_provenance_page('c371_2025_norm_0009','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0009','c371_2025_body_0052').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c371_2025_norm_0009','duty_to_act','c371_2025_provider','appoint_contract_representative','none','general').
contract_action_target('c371_2025_norm_0009','appoint_contract_representative','contract_management').
instance_of('c371_2025_lm_0009','duty_to_act').
instance_of('c371_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0009','c371_2025_norm_0009').
legal_moment_bearer('c371_2025_lm_0009','c371_2025_provider').
legal_moment_action('c371_2025_lm_0009','appoint_contract_representative').
legal_moment_condition('c371_2025_lm_0009','none').
legal_moment_part_of_agreement('c371_2025_lm_0009','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0009','duty_to_act','c371_2025_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_371_2025',53,'8.cap.X','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_371_2025',53,[6]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0053','Cláusula 8.cap.X','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c371_2025_body_0053','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0053','doc_ocs_371_2025',paragraphs([53])).
contract_provenance_page('c371_2025_body_0053','doc_ocs_371_2025',pages([6])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0010','Cláusula 8.cap.X','X. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Neste caso, assim que solicitado pelo Gestor do Contrato, a CONTRATADA deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c371_2025_norm_0010','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0010','doc_ocs_371_2025',paragraphs([53])).
contract_provenance_page('c371_2025_norm_0010','doc_ocs_371_2025',pages([6])).
document_unit_parent('c371_2025_norm_0010','c371_2025_body_0053').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c371_2025_norm_0010','duty_to_act','c371_2025_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c371_2025_norm_0010','maintain_confidentiality','customer_confidential_data').
instance_of('c371_2025_lm_0010','duty_to_act').
instance_of('c371_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0010','c371_2025_norm_0010').
legal_moment_bearer('c371_2025_lm_0010','c371_2025_provider').
legal_moment_action('c371_2025_lm_0010','maintain_confidentiality').
legal_moment_condition('c371_2025_lm_0010','if_accessed').
legal_moment_part_of_agreement('c371_2025_lm_0010','contrato_ocs_371_2025').
contract_source_unit('doc_ocs_371_2025',54,'8.cap.XI','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
contract_source_location('doc_ocs_371_2025',54,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0054','Cláusula 8.cap.XI','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
clause_of('c371_2025_body_0054','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0054','doc_ocs_371_2025',paragraphs([54])).
contract_provenance_page('c371_2025_body_0054','doc_ocs_371_2025',pages([7])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0011','Cláusula 8.cap.XI','XI. Observar os ditames fixados na Lei n° 13.709/2018, se, para a execução do objeto da contratação, for necessário o tratamento de dados pessoais, devendo a CONTRATADA realizar todas as ações que sejam de sua responsabilidade para a preservação dos respectivos dados e o atendimento dos direitos de seus titulares e das demais obrigações legais.').
clause_of('c371_2025_norm_0011','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0011','doc_ocs_371_2025',paragraphs([54])).
contract_provenance_page('c371_2025_norm_0011','doc_ocs_371_2025',pages([7])).
document_unit_parent('c371_2025_norm_0011','c371_2025_body_0054').
action_type('comply_with_personal_data_protection_requirements').
action_label('comply_with_personal_data_protection_requirements','comply with personal data protection requirements').
contract_legal_relation('c371_2025_norm_0011','duty_to_act','c371_2025_provider','comply_with_personal_data_protection_requirements','if_processing_needed','general').
contract_action_target('c371_2025_norm_0011','comply_with_personal_data_protection_requirements','personal_data').
instance_of('c371_2025_lm_0011','duty_to_act').
instance_of('c371_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0011','c371_2025_norm_0011').
legal_moment_bearer('c371_2025_lm_0011','c371_2025_provider').
legal_moment_action('c371_2025_lm_0011','comply_with_personal_data_protection_requirements').
legal_moment_condition('c371_2025_lm_0011','if_processing_needed').
legal_moment_part_of_agreement('c371_2025_lm_0011','contrato_ocs_371_2025').
contract_source_unit('doc_ocs_371_2025',55,'8.cap.XII','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo; e').
contract_source_location('doc_ocs_371_2025',55,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0055','Cláusula 8.cap.XII','XII. garantir que o objeto deste CONTRATO não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instado a intervir no processo; e').
clause_of('c371_2025_body_0055','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0055','doc_ocs_371_2025',paragraphs([55])).
contract_provenance_page('c371_2025_body_0055','doc_ocs_371_2025',pages([7])).
contract_source_unit('doc_ocs_371_2025',56,'8.cap.XIII','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
contract_source_location('doc_ocs_371_2025',56,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0056','Cláusula 8.cap.XIII','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c371_2025_body_0056','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0056','doc_ocs_371_2025',paragraphs([56])).
contract_provenance_page('c371_2025_body_0056','doc_ocs_371_2025',pages([7])).
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0012','Cláusula 8.cap.XIII','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c371_2025_norm_0012','contrato_ocs_371_2025').
contract_provenance('c371_2025_norm_0012','doc_ocs_371_2025',paragraphs([56])).
contract_provenance_page('c371_2025_norm_0012','doc_ocs_371_2025',pages([7])).
document_unit_parent('c371_2025_norm_0012','c371_2025_body_0056').
action_type('ensure_staff_compliance_with_facility_security_rules').
action_label('ensure_staff_compliance_with_facility_security_rules','ensure staff compliance with facility security rules').
contract_legal_relation('c371_2025_norm_0012','duty_to_act','c371_2025_provider','ensure_staff_compliance_with_facility_security_rules','none','general').
contract_action_target('c371_2025_norm_0012','ensure_staff_compliance_with_facility_security_rules','bndes_facilities').
instance_of('c371_2025_lm_0012','duty_to_act').
instance_of('c371_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0012','c371_2025_norm_0012').
legal_moment_bearer('c371_2025_lm_0012','c371_2025_provider').
legal_moment_action('c371_2025_lm_0012','ensure_staff_compliance_with_facility_security_rules').
legal_moment_condition('c371_2025_lm_0012','none').
legal_moment_part_of_agreement('c371_2025_lm_0012','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0012','duty_to_act','c371_2025_provider','ensure_staff_compliance_with_facility_security_rules').
contract_source_unit('doc_ocs_371_2025',57,'9.cap','9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_371_2025',57,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0057','Cláusula 9.cap','9. CONDUTA ÉTICA DA CONTRATADA E DO BNDES: A CONTRATADA e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c371_2025_body_0057','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0057','doc_ocs_371_2025',paragraphs([57])).
contract_provenance_page('c371_2025_body_0057','doc_ocs_371_2025',pages([7])).
contract_source_unit('doc_ocs_371_2025',58,'10.cap','10. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, atual Coordenador de Serviços da ATI/DESET/GINGF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, ficam designados como substitutos do Gestor os Srs. Carlos Frederico Liberato Lopes e Danilo Michalczuk Taveira.').
contract_source_location('doc_ocs_371_2025',58,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0058','Cláusula 10.cap','10. GESTÃO: Fica designado Gestor o Sr. Eduardo Carneiro da Cunha, atual Coordenador de Serviços da ATI/DESET/GINGF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços e/ou do objeto contratado, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas. E, para atuar em sua eventual ausência, ficam designados como substitutos do Gestor os Srs. Carlos Frederico Liberato Lopes e Danilo Michalczuk Taveira.').
clause_of('c371_2025_body_0058','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0058','doc_ocs_371_2025',paragraphs([58])).
contract_provenance_page('c371_2025_body_0058','doc_ocs_371_2025',pages([7])).
contract_source_unit('doc_ocs_371_2025',59,'11.cap','11. FORO: Cidade do Rio de Janeiro.').
contract_source_location('doc_ocs_371_2025',59,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0059','Cláusula 11.cap','11. FORO: Cidade do Rio de Janeiro.').
clause_of('c371_2025_body_0059','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0059','doc_ocs_371_2025',paragraphs([59])).
contract_provenance_page('c371_2025_body_0059','doc_ocs_371_2025',pages([7])).
contract_source_unit('doc_ocs_371_2025',60,'12.cap','12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
contract_source_location('doc_ocs_371_2025',60,[7]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0060','Cláusula 12.cap','12. DISPOSIÇÕES FINAIS: O presente CONTRATO é emitido em conformidade com o art. 68 da Lei nº 13.303/2016, estando sujeito às disposições desse diploma legal. Integram o presente CONTRATO o Termo de Referência, a Proposta apresentada pela CONTRATADA e a Matriz de Riscos, respectivamente, ANEXOS I, II e III a este instrumento.').
clause_of('c371_2025_body_0060','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0060','doc_ocs_371_2025',paragraphs([60])).
contract_provenance_page('c371_2025_body_0060','doc_ocs_371_2025',pages([7])).
contract_source_unit('doc_ocs_371_2025',61,'12.1','12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
contract_source_location('doc_ocs_371_2025',61,[8]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0061','Cláusula 12.1','12.1 A omissão ou tolerância quanto às obrigações contratuais ou ao exercício de prerrogativa do CONTRATO não constituirá renúncia ou novação, nem impedirá a parte de exercer seu direito a qualquer tempo.').
clause_of('c371_2025_body_0061','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0061','doc_ocs_371_2025',paragraphs([61])).
contract_provenance_page('c371_2025_body_0061','doc_ocs_371_2025',pages([8])).
contract_source_unit('doc_ocs_371_2025',62,'12.2','12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. ____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CELERIT SERVIÇOS DE INFORMÁTICA LTDA Testemunhas: _________________________________ ________________________________').
contract_source_location('doc_ocs_371_2025',62,[8]).
contract_clause('contrato_ocs_371_2025','c371_2025_body_0062','Cláusula 12.2','12.2 Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. ____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CELERIT SERVIÇOS DE INFORMÁTICA LTDA Testemunhas: _________________________________ ________________________________').
clause_of('c371_2025_body_0062','contrato_ocs_371_2025').
contract_provenance('c371_2025_body_0062','doc_ocs_371_2025',paragraphs([62])).
contract_provenance_page('c371_2025_body_0062','doc_ocs_371_2025',pages([8])).
et_document_link('et_ocs_371_2025','contrato_ocs_371_2025','c371_2025_body_0002').
et_source_paragraph('et_ocs_371_2025',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_371_2025',1,'preamble').
et_source_location('et_ocs_371_2025',1,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0001','Anexo I – título','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c371_2025_et_0001','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0001','et_ocs_371_2025',paragraphs([1])).
et_provenance_page('c371_2025_et_0001','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',1,'suporte_nas','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_source_paragraph('et_ocs_371_2025',2,'1. OBJETO').
et_source_item('et_ocs_371_2025',2,'1').
et_source_location('et_ocs_371_2025',2,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c371_2025_et_0002','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0002','et_ocs_371_2025',paragraphs([2])).
et_provenance_page('c371_2025_et_0002','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',2,'suporte_nas','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_371_2025',3,'1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 12 (doze) meses.').
et_source_item('et_ocs_371_2025',3,'1.1').
et_source_location('et_ocs_371_2025',3,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0003','Anexo I – item 1.1','1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 12 (doze) meses.').
clause_of('c371_2025_et_0003','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0003','et_ocs_371_2025',paragraphs([3])).
et_provenance_page('c371_2025_et_0003','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',3,'suporte_nas','documented_item','1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 12 (doze) meses.').
et_source_paragraph('et_ocs_371_2025',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_371_2025',4,'2').
et_source_location('et_ocs_371_2025',4,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0004','Anexo I – item 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c371_2025_et_0004','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0004','et_ocs_371_2025',paragraphs([4])).
et_provenance_page('c371_2025_et_0004','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',4,'suporte_nas','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_source_paragraph('et_ocs_371_2025',5,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: Takoda RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
et_source_item('et_ocs_371_2025',5,'2.1').
et_source_location('et_ocs_371_2025',5,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0005','Anexo I – item 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: Takoda RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
clause_of('c371_2025_et_0005','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0005','et_ocs_371_2025',paragraphs([5])).
et_provenance_page('c371_2025_et_0005','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',5,'suporte_nas','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: Takoda RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
et_source_paragraph('et_ocs_371_2025',6,'2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_371_2025',6,'2.2').
et_source_location('et_ocs_371_2025',6,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0006','Anexo I – item 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c371_2025_et_0006','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0006','et_ocs_371_2025',paragraphs([6])).
et_provenance_page('c371_2025_et_0006','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',6,'suporte_nas','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0013','Anexo I – item 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c371_2025_norm_0013','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0013','et_ocs_371_2025',paragraphs([6])).
et_provenance_page('c371_2025_norm_0013','et_ocs_371_2025',pages([9])).
document_unit_parent('c371_2025_norm_0013','c371_2025_et_0006').
action_type('maintain_support_after_customer_moves_solution').
action_label('maintain_support_after_customer_moves_solution','maintain support after customer moves solution').
et_legal_relation('c371_2025_norm_0013','duty_to_act','c371_2025_provider','maintain_support_after_customer_moves_solution','if_customer_moves_solution','general').
et_action_target('c371_2025_norm_0013','maintain_support_after_customer_moves_solution','storage_solution').
et_clause_scope('c371_2025_norm_0013','general').
instance_of('c371_2025_lm_0013','duty_to_act').
instance_of('c371_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0013','c371_2025_norm_0013').
legal_moment_bearer('c371_2025_lm_0013','c371_2025_provider').
legal_moment_action('c371_2025_lm_0013','maintain_support_after_customer_moves_solution').
legal_moment_condition('c371_2025_lm_0013','if_customer_moves_solution').
legal_moment_part_of_agreement('c371_2025_lm_0013','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',7,'2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_371_2025',7,'2.3').
et_source_location('et_ocs_371_2025',7,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0007','Anexo I – item 2.3','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c371_2025_et_0007','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0007','et_ocs_371_2025',paragraphs([7])).
et_provenance_page('c371_2025_et_0007','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',7,'suporte_nas','documented_item','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0014','Anexo I – item 2.3','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c371_2025_norm_0014','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0014','et_ocs_371_2025',paragraphs([7])).
et_provenance_page('c371_2025_norm_0014','et_ocs_371_2025',pages([9])).
document_unit_parent('c371_2025_norm_0014','c371_2025_et_0007').
action_type('maintain_support_after_address_change').
action_label('maintain_support_after_address_change','maintain support after address change').
et_legal_relation('c371_2025_norm_0014','duty_to_act','c371_2025_provider','maintain_support_after_address_change','if_address_changes','general').
et_action_target('c371_2025_norm_0014','maintain_support_after_address_change','storage_solution').
et_clause_scope('c371_2025_norm_0014','general').
instance_of('c371_2025_lm_0014','duty_to_act').
instance_of('c371_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0014','c371_2025_norm_0014').
legal_moment_bearer('c371_2025_lm_0014','c371_2025_provider').
legal_moment_action('c371_2025_lm_0014','maintain_support_after_address_change').
legal_moment_condition('c371_2025_lm_0014','if_address_changes').
legal_moment_part_of_agreement('c371_2025_lm_0014','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',8,'3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
et_source_item('et_ocs_371_2025',8,'3').
et_source_location('et_ocs_371_2025',8,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0008','Anexo I – item 3','3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
clause_of('c371_2025_et_0008','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0008','et_ocs_371_2025',paragraphs([8])).
et_provenance_page('c371_2025_et_0008','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',8,'suporte_nas','documented_item','3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
et_source_paragraph('et_ocs_371_2025',9,'3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
et_source_item('et_ocs_371_2025',9,'3.1').
et_source_location('et_ocs_371_2025',9,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0009','Anexo I – item 3.1','3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
clause_of('c371_2025_et_0009','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0009','et_ocs_371_2025',paragraphs([9])).
et_provenance_page('c371_2025_et_0009','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',9,'suporte_nas','documented_item','3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
et_source_paragraph('et_ocs_371_2025',10,'3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',10,'3.1.1').
et_source_location('et_ocs_371_2025',10,pages([9])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0010','Anexo I – item 3.1.1','3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0010','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0010','et_ocs_371_2025',paragraphs([10])).
et_provenance_page('c371_2025_et_0010','et_ocs_371_2025',pages([9])).
et_specification('et_ocs_371_2025',10,'suporte_nas','documented_item','3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_paragraph('et_ocs_371_2025',11,'3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
et_source_item('et_ocs_371_2025',11,'3.1.2').
et_source_location('et_ocs_371_2025',11,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0011','Anexo I – item 3.1.2','3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
clause_of('c371_2025_et_0011','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0011','et_ocs_371_2025',paragraphs([11])).
et_provenance_page('c371_2025_et_0011','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',11,'suporte_nas','documented_item','3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
et_source_paragraph('et_ocs_371_2025',12,'3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
et_source_item('et_ocs_371_2025',12,'3.1.3').
et_source_location('et_ocs_371_2025',12,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0012','Anexo I – item 3.1.3','3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
clause_of('c371_2025_et_0012','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0012','et_ocs_371_2025',paragraphs([12])).
et_provenance_page('c371_2025_et_0012','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',12,'suporte_nas','documented_item','3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
et_source_paragraph('et_ocs_371_2025',13,'4. CONDIÇÕES GERAIS').
et_source_item('et_ocs_371_2025',13,'4').
et_source_location('et_ocs_371_2025',13,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0013','Anexo I – item 4','4. CONDIÇÕES GERAIS').
clause_of('c371_2025_et_0013','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0013','et_ocs_371_2025',paragraphs([13])).
et_provenance_page('c371_2025_et_0013','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',13,'suporte_nas','documented_item','4. CONDIÇÕES GERAIS').
et_source_paragraph('et_ocs_371_2025',14,'4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
et_source_item('et_ocs_371_2025',14,'4.1').
et_source_location('et_ocs_371_2025',14,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0014','Anexo I – item 4.1','4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
clause_of('c371_2025_et_0014','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0014','et_ocs_371_2025',paragraphs([14])).
et_provenance_page('c371_2025_et_0014','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',14,'suporte_nas','documented_item','4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
et_source_paragraph('et_ocs_371_2025',15,'4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_source_item('et_ocs_371_2025',15,'4.2').
et_source_location('et_ocs_371_2025',15,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0015','Anexo I – item 4.2','4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
clause_of('c371_2025_et_0015','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0015','et_ocs_371_2025',paragraphs([15])).
et_provenance_page('c371_2025_et_0015','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',15,'suporte_nas','documented_item','4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_source_paragraph('et_ocs_371_2025',16,'4.2.1. Na eventualidade da inexistência no mercado de peças iguais às dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
et_source_item('et_ocs_371_2025',16,'4.2.1').
et_source_location('et_ocs_371_2025',16,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0016','Anexo I – item 4.2.1','4.2.1. Na eventualidade da inexistência no mercado de peças iguais às dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
clause_of('c371_2025_et_0016','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0016','et_ocs_371_2025',paragraphs([16])).
et_provenance_page('c371_2025_et_0016','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',16,'suporte_nas','documented_item','4.2.1. Na eventualidade da inexistência no mercado de peças iguais às dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0015','Anexo I – item 4.2.1','4.2.1. Na eventualidade da inexistência no mercado de peças iguais às dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
clause_of('c371_2025_norm_0015','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0015','et_ocs_371_2025',paragraphs([16])).
et_provenance_page('c371_2025_norm_0015','et_ocs_371_2025',pages([10])).
document_unit_parent('c371_2025_norm_0015','c371_2025_et_0016').
action_type('replace_part_with_equivalent_available_part').
action_label('replace_part_with_equivalent_available_part','replace part with equivalent available part').
et_legal_relation('c371_2025_norm_0015','duty_to_act','c371_2025_provider','replace_part_with_equivalent_available_part','if_original_part_unavailable_and_customer_approves','general').
et_action_target('c371_2025_norm_0015','replace_part_with_equivalent_available_part','storage_equipment').
et_clause_scope('c371_2025_norm_0015','general').
instance_of('c371_2025_lm_0015','duty_to_act').
instance_of('c371_2025_lm_0015','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0015','c371_2025_norm_0015').
legal_moment_bearer('c371_2025_lm_0015','c371_2025_provider').
legal_moment_action('c371_2025_lm_0015','replace_part_with_equivalent_available_part').
legal_moment_condition('c371_2025_lm_0015','if_original_part_unavailable_and_customer_approves').
legal_moment_part_of_agreement('c371_2025_lm_0015','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',17,'4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_371_2025',17,'4.3').
et_source_location('et_ocs_371_2025',17,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0017','Anexo I – item 4.3','4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c371_2025_et_0017','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0017','et_ocs_371_2025',paragraphs([17])).
et_provenance_page('c371_2025_et_0017','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',17,'suporte_nas','documented_item','4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_paragraph('et_ocs_371_2025',18,'5. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_371_2025',18,'5').
et_source_location('et_ocs_371_2025',18,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0018','Anexo I – item 5','5. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c371_2025_et_0018','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0018','et_ocs_371_2025',paragraphs([18])).
et_provenance_page('c371_2025_et_0018','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',18,'suporte_nas','documented_item','5. SERVIÇO DE SUPORTE TÉCNICO').
et_source_paragraph('et_ocs_371_2025',19,'5.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2026, ou da data de assinatura do Contrato, o que ocorrer por último.').
et_source_item('et_ocs_371_2025',19,'5.1').
et_source_location('et_ocs_371_2025',19,pages([10])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0019','Anexo I – item 5.1','5.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2026, ou da data de assinatura do Contrato, o que ocorrer por último.').
clause_of('c371_2025_et_0019','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0019','et_ocs_371_2025',paragraphs([19])).
et_provenance_page('c371_2025_et_0019','et_ocs_371_2025',pages([10])).
et_specification('et_ocs_371_2025',19,'suporte_nas','documented_item','5.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2026, ou da data de assinatura do Contrato, o que ocorrer por último.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0016','Anexo I – item 5.1','5.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2026, ou da data de assinatura do Contrato, o que ocorrer por último.').
clause_of('c371_2025_norm_0016','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0016','et_ocs_371_2025',paragraphs([19])).
et_provenance_page('c371_2025_norm_0016','et_ocs_371_2025',pages([10])).
document_unit_parent('c371_2025_norm_0016','c371_2025_et_0019').
action_type('start_technical_support').
action_label('start_technical_support','start technical support').
et_legal_relation('c371_2025_norm_0016','duty_to_act','c371_2025_provider','start_technical_support','none','general').
et_action_target('c371_2025_norm_0016','start_technical_support','storage_solution').
et_clause_scope('c371_2025_norm_0016','general').
instance_of('c371_2025_lm_0016','duty_to_act').
instance_of('c371_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0016','c371_2025_norm_0016').
legal_moment_bearer('c371_2025_lm_0016','c371_2025_provider').
legal_moment_action('c371_2025_lm_0016','start_technical_support').
legal_moment_condition('c371_2025_lm_0016','none').
legal_moment_part_of_agreement('c371_2025_lm_0016','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0016','duty_to_act','c371_2025_provider','start_technical_support').
et_source_paragraph('et_ocs_371_2025',20,'5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6.').
et_source_item('et_ocs_371_2025',20,'5.2').
et_source_location('et_ocs_371_2025',20,pages([10,11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0020','Anexo I – item 5.2','5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6.').
clause_of('c371_2025_et_0020','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0020','et_ocs_371_2025',paragraphs([20])).
et_provenance_page('c371_2025_et_0020','et_ocs_371_2025',pages([10,11])).
et_specification('et_ocs_371_2025',20,'suporte_nas','documented_item','5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0017','Anexo I – item 5.2','5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6.').
clause_of('c371_2025_norm_0017','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0017','et_ocs_371_2025',paragraphs([20])).
et_provenance_page('c371_2025_norm_0017','et_ocs_371_2025',pages([10,11])).
document_unit_parent('c371_2025_norm_0017','c371_2025_et_0020').
action_type('provide_on_site_technical_support').
action_label('provide_on_site_technical_support','provide on site technical support').
et_legal_relation('c371_2025_norm_0017','duty_to_act','c371_2025_provider','provide_on_site_technical_support','none','general').
et_action_target('c371_2025_norm_0017','provide_on_site_technical_support','customer_it_equipment').
et_clause_scope('c371_2025_norm_0017','general').
instance_of('c371_2025_lm_0017','duty_to_act').
instance_of('c371_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0017','c371_2025_norm_0017').
legal_moment_bearer('c371_2025_lm_0017','c371_2025_provider').
legal_moment_action('c371_2025_lm_0017','provide_on_site_technical_support').
legal_moment_condition('c371_2025_lm_0017','none').
legal_moment_part_of_agreement('c371_2025_lm_0017','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0017','duty_to_act','c371_2025_provider','provide_on_site_technical_support').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0018','Anexo I – item 5.2','5.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 6.').
clause_of('c371_2025_norm_0018','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0018','et_ocs_371_2025',paragraphs([20])).
et_provenance_page('c371_2025_norm_0018','et_ocs_371_2025',pages([10,11])).
document_unit_parent('c371_2025_norm_0018','c371_2025_et_0020').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
et_legal_relation('c371_2025_norm_0018','duty_to_act','c371_2025_provider','perform_on_site_service','none','general').
et_action_target('c371_2025_norm_0018','perform_on_site_service','bndes_facilities').
et_clause_scope('c371_2025_norm_0018','general').
instance_of('c371_2025_lm_0018','duty_to_act').
instance_of('c371_2025_lm_0018','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0018','c371_2025_norm_0018').
legal_moment_bearer('c371_2025_lm_0018','c371_2025_provider').
legal_moment_action('c371_2025_lm_0018','perform_on_site_service').
legal_moment_condition('c371_2025_lm_0018','none').
legal_moment_part_of_agreement('c371_2025_lm_0018','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0018','duty_to_act','c371_2025_provider','perform_on_site_service').
et_source_paragraph('et_ocs_371_2025',21,'5.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_source_item('et_ocs_371_2025',21,'5.2.1').
et_source_location('et_ocs_371_2025',21,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0021','Anexo I – item 5.2.1','5.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c371_2025_et_0021','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0021','et_ocs_371_2025',paragraphs([21])).
et_provenance_page('c371_2025_et_0021','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',21,'suporte_nas','documented_item','5.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0019','Anexo I – item 5.2.1','5.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c371_2025_norm_0019','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0019','et_ocs_371_2025',paragraphs([21])).
et_provenance_page('c371_2025_norm_0019','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0019','c371_2025_et_0021').
action_type('provide_remote_technical_support').
action_label('provide_remote_technical_support','provide remote technical support').
et_legal_relation('c371_2025_norm_0019','permission_to_act','c371_2025_provider','provide_remote_technical_support','subject_to_customer_approval','general').
et_action_target('c371_2025_norm_0019','provide_remote_technical_support','storage_solution').
et_clause_scope('c371_2025_norm_0019','general').
instance_of('c371_2025_lm_0019','permission_to_act').
instance_of('c371_2025_lm_0019','hsp_entitlement').
legal_moment_source('c371_2025_lm_0019','c371_2025_norm_0019').
legal_moment_bearer('c371_2025_lm_0019','c371_2025_provider').
legal_moment_action('c371_2025_lm_0019','provide_remote_technical_support').
legal_moment_condition('c371_2025_lm_0019','subject_to_customer_approval').
legal_moment_part_of_agreement('c371_2025_lm_0019','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',22,'5.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
et_source_item('et_ocs_371_2025',22,'5.2.2').
et_source_location('et_ocs_371_2025',22,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0022','Anexo I – item 5.2.2','5.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
clause_of('c371_2025_et_0022','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0022','et_ocs_371_2025',paragraphs([22])).
et_provenance_page('c371_2025_et_0022','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',22,'suporte_nas','documented_item','5.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
et_source_paragraph('et_ocs_371_2025',23,'5.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_item('et_ocs_371_2025',23,'5.3').
et_source_location('et_ocs_371_2025',23,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0023','Anexo I – item 5.3','5.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c371_2025_et_0023','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0023','et_ocs_371_2025',paragraphs([23])).
et_provenance_page('c371_2025_et_0023','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',23,'suporte_nas','documented_item','5.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0020','Anexo I – item 5.3','5.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c371_2025_norm_0020','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0020','et_ocs_371_2025',paragraphs([23])).
et_provenance_page('c371_2025_norm_0020','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0020','c371_2025_et_0023').
action_type('provide_phone_and_email_support_channels_24x7').
action_label('provide_phone_and_email_support_channels_24x7','provide phone and email support channels 24x7').
et_legal_relation('c371_2025_norm_0020','duty_to_act','c371_2025_provider','provide_phone_and_email_support_channels_24x7','none','general').
et_action_target('c371_2025_norm_0020','provide_phone_and_email_support_channels_24x7','contracted_technical_support').
et_clause_scope('c371_2025_norm_0020','general').
instance_of('c371_2025_lm_0020','duty_to_act').
instance_of('c371_2025_lm_0020','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0020','c371_2025_norm_0020').
legal_moment_bearer('c371_2025_lm_0020','c371_2025_provider').
legal_moment_action('c371_2025_lm_0020','provide_phone_and_email_support_channels_24x7').
legal_moment_condition('c371_2025_lm_0020','none').
legal_moment_part_of_agreement('c371_2025_lm_0020','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0020','duty_to_act','c371_2025_provider','provide_phone_and_email_support_channels_24x7').
et_source_paragraph('et_ocs_371_2025',24,'5.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_source_item('et_ocs_371_2025',24,'5.4').
et_source_location('et_ocs_371_2025',24,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0024','Anexo I – item 5.4','5.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
clause_of('c371_2025_et_0024','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0024','et_ocs_371_2025',paragraphs([24])).
et_provenance_page('c371_2025_et_0024','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',24,'suporte_nas','documented_item','5.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0021','Anexo I – item 5.4','5.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
clause_of('c371_2025_norm_0021','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0021','et_ocs_371_2025',paragraphs([24])).
et_provenance_page('c371_2025_norm_0021','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0021','c371_2025_et_0024').
action_type('provide_technical_assistance_24x7').
action_label('provide_technical_assistance_24x7','provide technical assistance 24x7').
et_legal_relation('c371_2025_norm_0021','duty_to_act','c371_2025_provider','provide_technical_assistance_24x7','none','general').
et_action_target('c371_2025_norm_0021','provide_technical_assistance_24x7','storage_solution').
et_clause_scope('c371_2025_norm_0021','general').
instance_of('c371_2025_lm_0021','duty_to_act').
instance_of('c371_2025_lm_0021','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0021','c371_2025_norm_0021').
legal_moment_bearer('c371_2025_lm_0021','c371_2025_provider').
legal_moment_action('c371_2025_lm_0021','provide_technical_assistance_24x7').
legal_moment_condition('c371_2025_lm_0021','none').
legal_moment_part_of_agreement('c371_2025_lm_0021','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0021','duty_to_act','c371_2025_provider','provide_technical_assistance_24x7').
et_source_paragraph('et_ocs_371_2025',25,'5.5. A contratada arcará com todas as despesas com seus técnicos.').
et_source_item('et_ocs_371_2025',25,'5.5').
et_source_location('et_ocs_371_2025',25,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0025','Anexo I – item 5.5','5.5. A contratada arcará com todas as despesas com seus técnicos.').
clause_of('c371_2025_et_0025','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0025','et_ocs_371_2025',paragraphs([25])).
et_provenance_page('c371_2025_et_0025','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',25,'suporte_nas','documented_item','5.5. A contratada arcará com todas as despesas com seus técnicos.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0022','Anexo I – item 5.5','5.5. A contratada arcará com todas as despesas com seus técnicos.').
clause_of('c371_2025_norm_0022','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0022','et_ocs_371_2025',paragraphs([25])).
et_provenance_page('c371_2025_norm_0022','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0022','c371_2025_et_0025').
action_type('bear_technician_expenses').
action_label('bear_technician_expenses','bear technician expenses').
et_legal_relation('c371_2025_norm_0022','duty_to_act','c371_2025_provider','bear_technician_expenses','none','general').
et_action_target('c371_2025_norm_0022','bear_technician_expenses','technical_support').
et_clause_scope('c371_2025_norm_0022','general').
instance_of('c371_2025_lm_0022','duty_to_act').
instance_of('c371_2025_lm_0022','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0022','c371_2025_norm_0022').
legal_moment_bearer('c371_2025_lm_0022','c371_2025_provider').
legal_moment_action('c371_2025_lm_0022','bear_technician_expenses').
legal_moment_condition('c371_2025_lm_0022','none').
legal_moment_part_of_agreement('c371_2025_lm_0022','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0022','duty_to_act','c371_2025_provider','bear_technician_expenses').
et_source_paragraph('et_ocs_371_2025',26,'5.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_item('et_ocs_371_2025',26,'5.6').
et_source_location('et_ocs_371_2025',26,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0026','Anexo I – item 5.6','5.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
clause_of('c371_2025_et_0026','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0026','et_ocs_371_2025',paragraphs([26])).
et_provenance_page('c371_2025_et_0026','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',26,'suporte_nas','documented_item','5.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_paragraph('et_ocs_371_2025',27,'5.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
et_source_item('et_ocs_371_2025',27,'5.6.1').
et_source_location('et_ocs_371_2025',27,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0027','Anexo I – item 5.6.1','5.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c371_2025_et_0027','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0027','et_ocs_371_2025',paragraphs([27])).
et_provenance_page('c371_2025_et_0027','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',27,'suporte_nas','documented_item','5.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0023','Anexo I – item 5.6.1','5.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c371_2025_norm_0023','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0023','et_ocs_371_2025',paragraphs([27])).
et_provenance_page('c371_2025_norm_0023','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0023','c371_2025_et_0027').
action_type('perform_preventive_and_corrective_maintenance').
action_label('perform_preventive_and_corrective_maintenance','perform preventive and corrective maintenance').
et_legal_relation('c371_2025_norm_0023','duty_to_act','c371_2025_provider','perform_preventive_and_corrective_maintenance','none','general').
et_action_target('c371_2025_norm_0023','perform_preventive_and_corrective_maintenance','storage_solution').
et_clause_scope('c371_2025_norm_0023','general').
instance_of('c371_2025_lm_0023','duty_to_act').
instance_of('c371_2025_lm_0023','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0023','c371_2025_norm_0023').
legal_moment_bearer('c371_2025_lm_0023','c371_2025_provider').
legal_moment_action('c371_2025_lm_0023','perform_preventive_and_corrective_maintenance').
legal_moment_condition('c371_2025_lm_0023','none').
legal_moment_part_of_agreement('c371_2025_lm_0023','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0023','duty_to_act','c371_2025_provider','perform_preventive_and_corrective_maintenance').
et_source_paragraph('et_ocs_371_2025',28,'5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
et_source_item('et_ocs_371_2025',28,'5.6.2').
et_source_location('et_ocs_371_2025',28,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0028','Anexo I – item 5.6.2','5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c371_2025_et_0028','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0028','et_ocs_371_2025',paragraphs([28])).
et_provenance_page('c371_2025_et_0028','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',28,'suporte_nas','documented_item','5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0024','Anexo I – item 5.6.2','5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c371_2025_norm_0024','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0024','et_ocs_371_2025',paragraphs([28])).
et_provenance_page('c371_2025_norm_0024','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0024','c371_2025_et_0028').
et_legal_relation('c371_2025_norm_0024','duty_to_act','c371_2025_provider','perform_on_site_service','none','general').
et_action_target('c371_2025_norm_0024','perform_on_site_service','bndes_facilities').
et_clause_scope('c371_2025_norm_0024','general').
instance_of('c371_2025_lm_0024','duty_to_act').
instance_of('c371_2025_lm_0024','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0024','c371_2025_norm_0024').
legal_moment_bearer('c371_2025_lm_0024','c371_2025_provider').
legal_moment_action('c371_2025_lm_0024','perform_on_site_service').
legal_moment_condition('c371_2025_lm_0024','none').
legal_moment_part_of_agreement('c371_2025_lm_0024','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0024','duty_to_act','c371_2025_provider','perform_on_site_service').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0025','Anexo I – item 5.6.2','5.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c371_2025_norm_0025','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0025','et_ocs_371_2025',paragraphs([28])).
et_provenance_page('c371_2025_norm_0025','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0025','c371_2025_et_0028').
action_type('reconfigure_and_optimize_storage_solution').
action_label('reconfigure_and_optimize_storage_solution','reconfigure and optimize storage solution').
et_legal_relation('c371_2025_norm_0025','duty_to_act','c371_2025_provider','reconfigure_and_optimize_storage_solution','none','general').
et_action_target('c371_2025_norm_0025','reconfigure_and_optimize_storage_solution','storage_solution').
et_clause_scope('c371_2025_norm_0025','general').
instance_of('c371_2025_lm_0025','duty_to_act').
instance_of('c371_2025_lm_0025','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0025','c371_2025_norm_0025').
legal_moment_bearer('c371_2025_lm_0025','c371_2025_provider').
legal_moment_action('c371_2025_lm_0025','reconfigure_and_optimize_storage_solution').
legal_moment_condition('c371_2025_lm_0025','none').
legal_moment_part_of_agreement('c371_2025_lm_0025','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0025','duty_to_act','c371_2025_provider','reconfigure_and_optimize_storage_solution').
et_source_paragraph('et_ocs_371_2025',29,'5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES;').
et_source_item('et_ocs_371_2025',29,'5.6.3').
et_source_location('et_ocs_371_2025',29,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0029','Anexo I – item 5.6.3','5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES;').
clause_of('c371_2025_et_0029','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0029','et_ocs_371_2025',paragraphs([29])).
et_provenance_page('c371_2025_et_0029','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',29,'suporte_nas','documented_item','5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES;').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0026','Anexo I – item 5.6.3','5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES;').
clause_of('c371_2025_norm_0026','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0026','et_ocs_371_2025',paragraphs([29])).
et_provenance_page('c371_2025_norm_0026','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0026','c371_2025_et_0029').
action_type('provide_and_install_firmware_updates').
action_label('provide_and_install_firmware_updates','provide and install firmware updates').
et_legal_relation('c371_2025_norm_0026','duty_to_act','c371_2025_provider','provide_and_install_firmware_updates','if_publicly_available_from_manufacturer','general').
et_action_target('c371_2025_norm_0026','provide_and_install_firmware_updates','storage_firmware').
et_clause_scope('c371_2025_norm_0026','general').
instance_of('c371_2025_lm_0026','duty_to_act').
instance_of('c371_2025_lm_0026','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0026','c371_2025_norm_0026').
legal_moment_bearer('c371_2025_lm_0026','c371_2025_provider').
legal_moment_action('c371_2025_lm_0026','provide_and_install_firmware_updates').
legal_moment_condition('c371_2025_lm_0026','if_publicly_available_from_manufacturer').
legal_moment_part_of_agreement('c371_2025_lm_0026','contrato_ocs_371_2025').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0027','Anexo I – item 5.6.3','5.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES;').
clause_of('c371_2025_norm_0027','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0027','et_ocs_371_2025',paragraphs([29])).
et_provenance_page('c371_2025_norm_0027','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0027','c371_2025_et_0029').
action_type('install_and_update_storage_software').
action_label('install_and_update_storage_software','install and update storage software').
et_legal_relation('c371_2025_norm_0027','duty_to_act','c371_2025_provider','install_and_update_storage_software','if_publicly_available_from_manufacturer','general').
et_action_target('c371_2025_norm_0027','install_and_update_storage_software','storage_solution').
et_clause_scope('c371_2025_norm_0027','general').
instance_of('c371_2025_lm_0027','duty_to_act').
instance_of('c371_2025_lm_0027','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0027','c371_2025_norm_0027').
legal_moment_bearer('c371_2025_lm_0027','c371_2025_provider').
legal_moment_action('c371_2025_lm_0027','install_and_update_storage_software').
legal_moment_condition('c371_2025_lm_0027','if_publicly_available_from_manufacturer').
legal_moment_part_of_agreement('c371_2025_lm_0027','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',30,'5.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução;').
et_source_item('et_ocs_371_2025',30,'5.6.4').
et_source_location('et_ocs_371_2025',30,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0030','Anexo I – item 5.6.4','5.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução;').
clause_of('c371_2025_et_0030','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0030','et_ocs_371_2025',paragraphs([30])).
et_provenance_page('c371_2025_et_0030','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',30,'suporte_nas','documented_item','5.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução;').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0028','Anexo I – item 5.6.4','5.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução;').
clause_of('c371_2025_norm_0028','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0028','et_ocs_371_2025',paragraphs([30])).
et_provenance_page('c371_2025_norm_0028','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0028','c371_2025_et_0030').
action_type('clarify_use_and_configuration').
action_label('clarify_use_and_configuration','clarify use and configuration').
et_legal_relation('c371_2025_norm_0028','duty_to_act','c371_2025_provider','clarify_use_and_configuration','none','general').
et_action_target('c371_2025_norm_0028','clarify_use_and_configuration','storage_solution').
et_clause_scope('c371_2025_norm_0028','general').
instance_of('c371_2025_lm_0028','duty_to_act').
instance_of('c371_2025_lm_0028','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0028','c371_2025_norm_0028').
legal_moment_bearer('c371_2025_lm_0028','c371_2025_provider').
legal_moment_action('c371_2025_lm_0028','clarify_use_and_configuration').
legal_moment_condition('c371_2025_lm_0028','none').
legal_moment_part_of_agreement('c371_2025_lm_0028','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0028','duty_to_act','c371_2025_provider','clarify_use_and_configuration').
et_source_paragraph('et_ocs_371_2025',31,'5.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
et_source_item('et_ocs_371_2025',31,'5.6.5').
et_source_location('et_ocs_371_2025',31,pages([11])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0031','Anexo I – item 5.6.5','5.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
clause_of('c371_2025_et_0031','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0031','et_ocs_371_2025',paragraphs([31])).
et_provenance_page('c371_2025_et_0031','et_ocs_371_2025',pages([11])).
et_specification('et_ocs_371_2025',31,'suporte_nas','documented_item','5.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0029','Anexo I – item 5.6.5','5.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
clause_of('c371_2025_norm_0029','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0029','et_ocs_371_2025',paragraphs([31])).
et_provenance_page('c371_2025_norm_0029','et_ocs_371_2025',pages([11])).
document_unit_parent('c371_2025_norm_0029','c371_2025_et_0031').
action_type('resolve_component_performance_problems').
action_label('resolve_component_performance_problems','resolve component performance problems').
et_legal_relation('c371_2025_norm_0029','duty_to_act','c371_2025_provider','resolve_component_performance_problems','none','general').
et_action_target('c371_2025_norm_0029','resolve_component_performance_problems','storage_solution').
et_clause_scope('c371_2025_norm_0029','general').
instance_of('c371_2025_lm_0029','duty_to_act').
instance_of('c371_2025_lm_0029','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0029','c371_2025_norm_0029').
legal_moment_bearer('c371_2025_lm_0029','c371_2025_provider').
legal_moment_action('c371_2025_lm_0029','resolve_component_performance_problems').
legal_moment_condition('c371_2025_lm_0029','none').
legal_moment_part_of_agreement('c371_2025_lm_0029','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0029','duty_to_act','c371_2025_provider','resolve_component_performance_problems').
et_source_paragraph('et_ocs_371_2025',32,'5.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
et_source_item('et_ocs_371_2025',32,'5.7').
et_source_location('et_ocs_371_2025',32,pages([11,12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0032','Anexo I – item 5.7','5.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
clause_of('c371_2025_et_0032','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0032','et_ocs_371_2025',paragraphs([32])).
et_provenance_page('c371_2025_et_0032','et_ocs_371_2025',pages([11,12])).
et_specification('et_ocs_371_2025',32,'suporte_nas','documented_item','5.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0030','Anexo I – item 5.7','5.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
clause_of('c371_2025_norm_0030','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0030','et_ocs_371_2025',paragraphs([32])).
et_provenance_page('c371_2025_norm_0030','et_ocs_371_2025',pages([11,12])).
document_unit_parent('c371_2025_norm_0030','c371_2025_et_0032').
action_type('permanently_erase_storage_data_and_provide_report').
action_label('permanently_erase_storage_data_and_provide_report','permanently erase storage data and provide report').
et_legal_relation('c371_2025_norm_0030','duty_to_act','c371_2025_provider','permanently_erase_storage_data_and_provide_report','at_contract_end_and_bndes_request','general').
et_action_target('c371_2025_norm_0030','permanently_erase_storage_data_and_provide_report','bndes_storage_data').
et_clause_scope('c371_2025_norm_0030','general').
instance_of('c371_2025_lm_0030','duty_to_act').
instance_of('c371_2025_lm_0030','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0030','c371_2025_norm_0030').
legal_moment_bearer('c371_2025_lm_0030','c371_2025_provider').
legal_moment_action('c371_2025_lm_0030','permanently_erase_storage_data_and_provide_report').
legal_moment_condition('c371_2025_lm_0030','at_contract_end_and_bndes_request').
legal_moment_part_of_agreement('c371_2025_lm_0030','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',33,'5.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
et_source_item('et_ocs_371_2025',33,'5.7.1').
et_source_location('et_ocs_371_2025',33,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0033','Anexo I – item 5.7.1','5.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
clause_of('c371_2025_et_0033','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0033','et_ocs_371_2025',paragraphs([33])).
et_provenance_page('c371_2025_et_0033','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',33,'suporte_nas','documented_item','5.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0031','Anexo I – item 5.7.1','5.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
clause_of('c371_2025_norm_0031','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0031','et_ocs_371_2025',paragraphs([33])).
et_provenance_page('c371_2025_norm_0031','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0031','c371_2025_et_0033').
action_type('securely_erase_removed_disk_data_and_provide_report').
action_label('securely_erase_removed_disk_data_and_provide_report','securely erase removed disk data and provide report').
et_legal_relation('c371_2025_norm_0031','duty_to_act','c371_2025_provider','securely_erase_removed_disk_data_and_provide_report','if_disk_replaced','general').
et_action_target('c371_2025_norm_0031','securely_erase_removed_disk_data_and_provide_report','bndes_storage_data').
et_clause_scope('c371_2025_norm_0031','general').
instance_of('c371_2025_lm_0031','duty_to_act').
instance_of('c371_2025_lm_0031','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0031','c371_2025_norm_0031').
legal_moment_bearer('c371_2025_lm_0031','c371_2025_provider').
legal_moment_action('c371_2025_lm_0031','securely_erase_removed_disk_data_and_provide_report').
legal_moment_condition('c371_2025_lm_0031','if_disk_replaced').
legal_moment_part_of_agreement('c371_2025_lm_0031','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',34,'5.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_source_item('et_ocs_371_2025',34,'5.8').
et_source_location('et_ocs_371_2025',34,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0034','Anexo I – item 5.8','5.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
clause_of('c371_2025_et_0034','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0034','et_ocs_371_2025',paragraphs([34])).
et_provenance_page('c371_2025_et_0034','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',34,'suporte_nas','documented_item','5.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0032','Anexo I – item 5.8','5.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
clause_of('c371_2025_norm_0032','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0032','et_ocs_371_2025',paragraphs([34])).
et_provenance_page('c371_2025_norm_0032','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0032','c371_2025_et_0034').
action_type('maintain_support_during_customer_equipment_move').
action_label('maintain_support_during_customer_equipment_move','maintain support during customer equipment move').
et_legal_relation('c371_2025_norm_0032','duty_to_act','c371_2025_provider','maintain_support_during_customer_equipment_move','if_customer_moves_equipment','general').
et_action_target('c371_2025_norm_0032','maintain_support_during_customer_equipment_move','storage_solution').
et_clause_scope('c371_2025_norm_0032','general').
instance_of('c371_2025_lm_0032','duty_to_act').
instance_of('c371_2025_lm_0032','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0032','c371_2025_norm_0032').
legal_moment_bearer('c371_2025_lm_0032','c371_2025_provider').
legal_moment_action('c371_2025_lm_0032','maintain_support_during_customer_equipment_move').
legal_moment_condition('c371_2025_lm_0032','if_customer_moves_equipment').
legal_moment_part_of_agreement('c371_2025_lm_0032','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',35,'5.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação;').
et_source_item('et_ocs_371_2025',35,'5.8.1').
et_source_location('et_ocs_371_2025',35,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0035','Anexo I – item 5.8.1','5.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação;').
clause_of('c371_2025_et_0035','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0035','et_ocs_371_2025',paragraphs([35])).
et_provenance_page('c371_2025_et_0035','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',35,'suporte_nas','documented_item','5.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação;').
et_source_paragraph('et_ocs_371_2025',36,'5.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade;').
et_source_item('et_ocs_371_2025',36,'5.8.2').
et_source_location('et_ocs_371_2025',36,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0036','Anexo I – item 5.8.2','5.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade;').
clause_of('c371_2025_et_0036','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0036','et_ocs_371_2025',paragraphs([36])).
et_provenance_page('c371_2025_et_0036','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',36,'suporte_nas','documented_item','5.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade;').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0033','Anexo I – item 5.8.2','5.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade;').
clause_of('c371_2025_norm_0033','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0033','et_ocs_371_2025',paragraphs([36])).
et_provenance_page('c371_2025_norm_0033','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0033','c371_2025_et_0036').
action_type('verify_equipment_integrity_before_and_after_move').
action_label('verify_equipment_integrity_before_and_after_move','verify equipment integrity before and after move').
et_legal_relation('c371_2025_norm_0033','duty_to_act','c371_2025_provider','verify_equipment_integrity_before_and_after_move','if_customer_moves_equipment','general').
et_action_target('c371_2025_norm_0033','verify_equipment_integrity_before_and_after_move','storage_equipment').
et_clause_scope('c371_2025_norm_0033','general').
instance_of('c371_2025_lm_0033','duty_to_act').
instance_of('c371_2025_lm_0033','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0033','c371_2025_norm_0033').
legal_moment_bearer('c371_2025_lm_0033','c371_2025_provider').
legal_moment_action('c371_2025_lm_0033','verify_equipment_integrity_before_and_after_move').
legal_moment_condition('c371_2025_lm_0033','if_customer_moves_equipment').
legal_moment_part_of_agreement('c371_2025_lm_0033','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',37,'5.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_item('et_ocs_371_2025',37,'5.8.3').
et_source_location('et_ocs_371_2025',37,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0037','Anexo I – item 5.8.3','5.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
clause_of('c371_2025_et_0037','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0037','et_ocs_371_2025',paragraphs([37])).
et_provenance_page('c371_2025_et_0037','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',37,'suporte_nas','documented_item','5.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_paragraph('et_ocs_371_2025',38,'5.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_source_item('et_ocs_371_2025',38,'5.9').
et_source_location('et_ocs_371_2025',38,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0038','Anexo I – item 5.9','5.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c371_2025_et_0038','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0038','et_ocs_371_2025',paragraphs([38])).
et_provenance_page('c371_2025_et_0038','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',38,'suporte_nas','documented_item','5.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0034','Anexo I – item 5.9','5.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c371_2025_norm_0034','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0034','et_ocs_371_2025',paragraphs([38])).
et_provenance_page('c371_2025_norm_0034','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0034','c371_2025_et_0038').
action_type('issue_signed_diagnostic_report').
action_label('issue_signed_diagnostic_report','issue signed diagnostic report').
et_legal_relation('c371_2025_norm_0034','duty_to_act','c371_2025_provider','issue_signed_diagnostic_report','if_customer_requests','general').
et_action_target('c371_2025_norm_0034','issue_signed_diagnostic_report','storage_solution').
et_clause_scope('c371_2025_norm_0034','general').
instance_of('c371_2025_lm_0034','duty_to_act').
instance_of('c371_2025_lm_0034','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0034','c371_2025_norm_0034').
legal_moment_bearer('c371_2025_lm_0034','c371_2025_provider').
legal_moment_action('c371_2025_lm_0034','issue_signed_diagnostic_report').
legal_moment_condition('c371_2025_lm_0034','if_customer_requests').
legal_moment_part_of_agreement('c371_2025_lm_0034','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',39,'5.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores.').
et_source_item('et_ocs_371_2025',39,'5.10').
et_source_location('et_ocs_371_2025',39,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0039','Anexo I – item 5.10','5.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores.').
clause_of('c371_2025_et_0039','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0039','et_ocs_371_2025',paragraphs([39])).
et_provenance_page('c371_2025_et_0039','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',39,'suporte_nas','documented_item','5.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0035','Anexo I – item 5.10','5.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores.').
clause_of('c371_2025_norm_0035','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0035','et_ocs_371_2025',paragraphs([39])).
et_provenance_page('c371_2025_norm_0035','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0035','c371_2025_et_0039').
action_type('supply_equivalent_or_better_replacement_part').
action_label('supply_equivalent_or_better_replacement_part','supply equivalent or better replacement part').
et_legal_relation('c371_2025_norm_0035','duty_to_act','c371_2025_provider','supply_equivalent_or_better_replacement_part','if_replacement_needed','general').
et_action_target('c371_2025_norm_0035','supply_equivalent_or_better_replacement_part','storage_equipment').
et_clause_scope('c371_2025_norm_0035','general').
instance_of('c371_2025_lm_0035','duty_to_act').
instance_of('c371_2025_lm_0035','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0035','c371_2025_norm_0035').
legal_moment_bearer('c371_2025_lm_0035','c371_2025_provider').
legal_moment_action('c371_2025_lm_0035','supply_equivalent_or_better_replacement_part').
legal_moment_condition('c371_2025_lm_0035','if_replacement_needed').
legal_moment_part_of_agreement('c371_2025_lm_0035','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',40,'5.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído.').
et_source_item('et_ocs_371_2025',40,'5.11').
et_source_location('et_ocs_371_2025',40,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0040','Anexo I – item 5.11','5.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído.').
clause_of('c371_2025_et_0040','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0040','et_ocs_371_2025',paragraphs([40])).
et_provenance_page('c371_2025_et_0040','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',40,'suporte_nas','documented_item','5.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0036','Anexo I – item 5.11','5.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído.').
clause_of('c371_2025_norm_0036','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0036','et_ocs_371_2025',paragraphs([40])).
et_provenance_page('c371_2025_norm_0036','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0036','c371_2025_et_0040').
action_type('maintain_assistance_for_replacement_equipment').
action_label('maintain_assistance_for_replacement_equipment','maintain assistance for replacement equipment').
et_legal_relation('c371_2025_norm_0036','duty_to_act','c371_2025_provider','maintain_assistance_for_replacement_equipment','if_equipment_replaced','general').
et_action_target('c371_2025_norm_0036','maintain_assistance_for_replacement_equipment','storage_equipment').
et_clause_scope('c371_2025_norm_0036','general').
instance_of('c371_2025_lm_0036','duty_to_act').
instance_of('c371_2025_lm_0036','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0036','c371_2025_norm_0036').
legal_moment_bearer('c371_2025_lm_0036','c371_2025_provider').
legal_moment_action('c371_2025_lm_0036','maintain_assistance_for_replacement_equipment').
legal_moment_condition('c371_2025_lm_0036','if_equipment_replaced').
legal_moment_part_of_agreement('c371_2025_lm_0036','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',41,'5.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',41,'5.12').
et_source_location('et_ocs_371_2025',41,pages([12])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0041','Anexo I – item 5.12','5.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0041','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0041','et_ocs_371_2025',paragraphs([41])).
et_provenance_page('c371_2025_et_0041','et_ocs_371_2025',pages([12])).
et_specification('et_ocs_371_2025',41,'suporte_nas','documented_item','5.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0037','Anexo I – item 5.12','5.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_norm_0037','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0037','et_ocs_371_2025',paragraphs([41])).
et_provenance_page('c371_2025_norm_0037','et_ocs_371_2025',pages([12])).
document_unit_parent('c371_2025_norm_0037','c371_2025_et_0041').
action_type('collect_disks_only_after_customer_erases_data').
action_label('collect_disks_only_after_customer_erases_data','collect disks only after customer erases data').
et_legal_relation('c371_2025_norm_0037','permission_to_act','c371_2025_provider','collect_disks_only_after_customer_erases_data','after_customer_erases_data','general').
et_action_target('c371_2025_norm_0037','collect_disks_only_after_customer_erases_data','removed_disks').
et_clause_scope('c371_2025_norm_0037','general').
instance_of('c371_2025_lm_0037','permission_to_act').
instance_of('c371_2025_lm_0037','hsp_entitlement').
legal_moment_source('c371_2025_lm_0037','c371_2025_norm_0037').
legal_moment_bearer('c371_2025_lm_0037','c371_2025_provider').
legal_moment_action('c371_2025_lm_0037','collect_disks_only_after_customer_erases_data').
legal_moment_condition('c371_2025_lm_0037','after_customer_erases_data').
legal_moment_part_of_agreement('c371_2025_lm_0037','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',42,'5.12.1. Caso não seja possível remover os dados que estejam no disco, esse será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_source_item('et_ocs_371_2025',42,'5.12.1').
et_source_location('et_ocs_371_2025',42,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0042','Anexo I – item 5.12.1','5.12.1. Caso não seja possível remover os dados que estejam no disco, esse será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c371_2025_et_0042','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0042','et_ocs_371_2025',paragraphs([42])).
et_provenance_page('c371_2025_et_0042','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',42,'suporte_nas','documented_item','5.12.1. Caso não seja possível remover os dados que estejam no disco, esse será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0038','Anexo I – item 5.12.1','5.12.1. Caso não seja possível remover os dados que estejam no disco, esse será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c371_2025_norm_0038','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0038','et_ocs_371_2025',paragraphs([42])).
et_provenance_page('c371_2025_norm_0038','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0038','c371_2025_et_0042').
action_type('remove_disk_that_cannot_be_erased').
action_label('remove_disk_that_cannot_be_erased','remove disk that cannot be erased').
et_legal_relation('c371_2025_norm_0038','duty_to_omit','c371_2025_provider','remove_disk_that_cannot_be_erased','if_data_cannot_be_erased','general').
et_action_target('c371_2025_norm_0038','remove_disk_that_cannot_be_erased','removed_disks').
et_clause_scope('c371_2025_norm_0038','general').
instance_of('c371_2025_lm_0038','duty_to_omit').
instance_of('c371_2025_lm_0038','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0038','c371_2025_norm_0038').
legal_moment_bearer('c371_2025_lm_0038','c371_2025_provider').
legal_moment_action('c371_2025_lm_0038','remove_disk_that_cannot_be_erased').
legal_moment_condition('c371_2025_lm_0038','if_data_cannot_be_erased').
legal_moment_part_of_agreement('c371_2025_lm_0038','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',43,'5.13. A CONTRATADA será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição.').
et_source_item('et_ocs_371_2025',43,'5.13').
et_source_location('et_ocs_371_2025',43,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0043','Anexo I – item 5.13','5.13. A CONTRATADA será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição.').
clause_of('c371_2025_et_0043','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0043','et_ocs_371_2025',paragraphs([43])).
et_provenance_page('c371_2025_et_0043','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',43,'suporte_nas','documented_item','5.13. A CONTRATADA será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0039','Anexo I – item 5.13','5.13. A CONTRATADA será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição.').
clause_of('c371_2025_norm_0039','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0039','et_ocs_371_2025',paragraphs([43])).
et_provenance_page('c371_2025_norm_0039','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0039','c371_2025_et_0043').
action_type('provide_transport_and_shipping_for_replacements').
action_label('provide_transport_and_shipping_for_replacements','provide transport and shipping for replacements').
et_legal_relation('c371_2025_norm_0039','duty_to_act','c371_2025_provider','provide_transport_and_shipping_for_replacements','none','general').
et_action_target('c371_2025_norm_0039','provide_transport_and_shipping_for_replacements','storage_equipment').
et_clause_scope('c371_2025_norm_0039','general').
instance_of('c371_2025_lm_0039','duty_to_act').
instance_of('c371_2025_lm_0039','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0039','c371_2025_norm_0039').
legal_moment_bearer('c371_2025_lm_0039','c371_2025_provider').
legal_moment_action('c371_2025_lm_0039','provide_transport_and_shipping_for_replacements').
legal_moment_condition('c371_2025_lm_0039','none').
legal_moment_part_of_agreement('c371_2025_lm_0039','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0039','duty_to_act','c371_2025_provider','provide_transport_and_shipping_for_replacements').
et_source_paragraph('et_ocs_371_2025',44,'5.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_source_item('et_ocs_371_2025',44,'5.14').
et_source_location('et_ocs_371_2025',44,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0044','Anexo I – item 5.14','5.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c371_2025_et_0044','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0044','et_ocs_371_2025',paragraphs([44])).
et_provenance_page('c371_2025_et_0044','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',44,'suporte_nas','documented_item','5.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0040','Anexo I – item 5.14','5.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c371_2025_norm_0040','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0040','et_ocs_371_2025',paragraphs([44])).
et_provenance_page('c371_2025_norm_0040','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0040','c371_2025_et_0044').
action_type('issue_service_report').
action_label('issue_service_report','issue service report').
et_legal_relation('c371_2025_norm_0040','duty_to_act','c371_2025_provider','issue_service_report','if_customer_requests','general').
et_action_target('c371_2025_norm_0040','issue_service_report','contracted_technical_support').
et_clause_scope('c371_2025_norm_0040','general').
instance_of('c371_2025_lm_0040','duty_to_act').
instance_of('c371_2025_lm_0040','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0040','c371_2025_norm_0040').
legal_moment_bearer('c371_2025_lm_0040','c371_2025_provider').
legal_moment_action('c371_2025_lm_0040','issue_service_report').
legal_moment_condition('c371_2025_lm_0040','if_customer_requests').
legal_moment_part_of_agreement('c371_2025_lm_0040','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',45,'5.14.1. Número do chamado;').
et_source_item('et_ocs_371_2025',45,'5.14.1').
et_source_location('et_ocs_371_2025',45,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0045','Anexo I – item 5.14.1','5.14.1. Número do chamado;').
clause_of('c371_2025_et_0045','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0045','et_ocs_371_2025',paragraphs([45])).
et_provenance_page('c371_2025_et_0045','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',45,'suporte_nas','documented_item','5.14.1. Número do chamado;').
et_source_paragraph('et_ocs_371_2025',46,'5.14.2. Data e hora do chamado;').
et_source_item('et_ocs_371_2025',46,'5.14.2').
et_source_location('et_ocs_371_2025',46,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0046','Anexo I – item 5.14.2','5.14.2. Data e hora do chamado;').
clause_of('c371_2025_et_0046','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0046','et_ocs_371_2025',paragraphs([46])).
et_provenance_page('c371_2025_et_0046','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',46,'suporte_nas','documented_item','5.14.2. Data e hora do chamado;').
et_source_paragraph('et_ocs_371_2025',47,'5.14.3. Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_371_2025',47,'5.14.3').
et_source_location('et_ocs_371_2025',47,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0047','Anexo I – item 5.14.3','5.14.3. Data e hora do início e do término do atendimento;').
clause_of('c371_2025_et_0047','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0047','et_ocs_371_2025',paragraphs([47])).
et_provenance_page('c371_2025_et_0047','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',47,'suporte_nas','documented_item','5.14.3. Data e hora do início e do término do atendimento;').
et_source_paragraph('et_ocs_371_2025',48,'5.14.4. Identificação do defeito;').
et_source_item('et_ocs_371_2025',48,'5.14.4').
et_source_location('et_ocs_371_2025',48,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0048','Anexo I – item 5.14.4','5.14.4. Identificação do defeito;').
clause_of('c371_2025_et_0048','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0048','et_ocs_371_2025',paragraphs([48])).
et_provenance_page('c371_2025_et_0048','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',48,'suporte_nas','documented_item','5.14.4. Identificação do defeito;').
et_source_paragraph('et_ocs_371_2025',49,'5.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_item('et_ocs_371_2025',49,'5.14.5').
et_source_location('et_ocs_371_2025',49,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0049','Anexo I – item 5.14.5','5.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
clause_of('c371_2025_et_0049','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0049','et_ocs_371_2025',paragraphs([49])).
et_provenance_page('c371_2025_et_0049','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',49,'suporte_nas','documented_item','5.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_paragraph('et_ocs_371_2025',50,'5.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_item('et_ocs_371_2025',50,'5.14.6').
et_source_location('et_ocs_371_2025',50,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0050','Anexo I – item 5.14.6','5.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
clause_of('c371_2025_et_0050','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0050','et_ocs_371_2025',paragraphs([50])).
et_provenance_page('c371_2025_et_0050','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',50,'suporte_nas','documented_item','5.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_paragraph('et_ocs_371_2025',51,'5.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_371_2025',51,'5.15').
et_source_location('et_ocs_371_2025',51,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0051','Anexo I – item 5.15','5.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c371_2025_et_0051','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0051','et_ocs_371_2025',paragraphs([51])).
et_provenance_page('c371_2025_et_0051','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',51,'suporte_nas','documented_item','5.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0041','Anexo I – item 5.15','5.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c371_2025_norm_0041','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0041','et_ocs_371_2025',paragraphs([51])).
et_provenance_page('c371_2025_norm_0041','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0041','c371_2025_et_0051').
action_type('appoint_support_supervisor_and_official_contact').
action_label('appoint_support_supervisor_and_official_contact','appoint support supervisor and official contact').
et_legal_relation('c371_2025_norm_0041','duty_to_act','c371_2025_provider','appoint_support_supervisor_and_official_contact','none','general').
et_action_target('c371_2025_norm_0041','appoint_support_supervisor_and_official_contact','contracted_technical_support').
et_clause_scope('c371_2025_norm_0041','general').
instance_of('c371_2025_lm_0041','duty_to_act').
instance_of('c371_2025_lm_0041','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0041','c371_2025_norm_0041').
legal_moment_bearer('c371_2025_lm_0041','c371_2025_provider').
legal_moment_action('c371_2025_lm_0041','appoint_support_supervisor_and_official_contact').
legal_moment_condition('c371_2025_lm_0041','none').
legal_moment_part_of_agreement('c371_2025_lm_0041','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0041','duty_to_act','c371_2025_provider','appoint_support_supervisor_and_official_contact').
et_source_paragraph('et_ocs_371_2025',52,'5.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_371_2025',52,'5.16').
et_source_location('et_ocs_371_2025',52,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0052','Anexo I – item 5.16','5.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c371_2025_et_0052','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0052','et_ocs_371_2025',paragraphs([52])).
et_provenance_page('c371_2025_et_0052','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',52,'suporte_nas','documented_item','5.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0042','Anexo I – item 5.16','5.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c371_2025_norm_0042','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0042','et_ocs_371_2025',paragraphs([52])).
et_provenance_page('c371_2025_norm_0042','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0042','c371_2025_et_0052').
action_type('close_ticket_only_with_customer_formal_approval').
action_label('close_ticket_only_with_customer_formal_approval','close ticket only with customer formal approval').
et_legal_relation('c371_2025_norm_0042','duty_to_act','c371_2025_provider','close_ticket_only_with_customer_formal_approval','subject_to_customer_approval','general').
et_action_target('c371_2025_norm_0042','close_ticket_only_with_customer_formal_approval','contracted_technical_support').
et_clause_scope('c371_2025_norm_0042','general').
instance_of('c371_2025_lm_0042','duty_to_act').
instance_of('c371_2025_lm_0042','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0042','c371_2025_norm_0042').
legal_moment_bearer('c371_2025_lm_0042','c371_2025_provider').
legal_moment_action('c371_2025_lm_0042','close_ticket_only_with_customer_formal_approval').
legal_moment_condition('c371_2025_lm_0042','subject_to_customer_approval').
legal_moment_part_of_agreement('c371_2025_lm_0042','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',53,'5.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 6.').
et_source_item('et_ocs_371_2025',53,'5.17').
et_source_location('et_ocs_371_2025',53,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0053','Anexo I – item 5.17','5.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 6.').
clause_of('c371_2025_et_0053','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0053','et_ocs_371_2025',paragraphs([53])).
et_provenance_page('c371_2025_et_0053','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',53,'suporte_nas','documented_item','5.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 6.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0043','Anexo I – item 5.17','5.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 6.').
clause_of('c371_2025_norm_0043','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0043','et_ocs_371_2025',paragraphs([53])).
et_provenance_page('c371_2025_norm_0043','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0043','c371_2025_et_0053').
action_type('meet_service_levels').
action_label('meet_service_levels','meet service levels').
et_legal_relation('c371_2025_norm_0043','duty_to_act','c371_2025_provider','meet_service_levels','none','general').
et_action_target('c371_2025_norm_0043','meet_service_levels','contracted_technical_support').
et_clause_scope('c371_2025_norm_0043','general').
instance_of('c371_2025_lm_0043','duty_to_act').
instance_of('c371_2025_lm_0043','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0043','c371_2025_norm_0043').
legal_moment_bearer('c371_2025_lm_0043','c371_2025_provider').
legal_moment_action('c371_2025_lm_0043','meet_service_levels').
legal_moment_condition('c371_2025_lm_0043','none').
legal_moment_part_of_agreement('c371_2025_lm_0043','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0043','duty_to_act','c371_2025_provider','meet_service_levels').
et_source_paragraph('et_ocs_371_2025',54,'5.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_371_2025',54,'5.18').
et_source_location('et_ocs_371_2025',54,pages([13])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0054','Anexo I – item 5.18','5.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
clause_of('c371_2025_et_0054','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0054','et_ocs_371_2025',paragraphs([54])).
et_provenance_page('c371_2025_et_0054','et_ocs_371_2025',pages([13])).
et_specification('et_ocs_371_2025',54,'suporte_nas','documented_item','5.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0044','Anexo I – item 5.18','5.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
clause_of('c371_2025_norm_0044','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0044','et_ocs_371_2025',paragraphs([54])).
et_provenance_page('c371_2025_norm_0044','et_ocs_371_2025',pages([13])).
document_unit_parent('c371_2025_norm_0044','c371_2025_et_0054').
action_type('provide_automated_support_for_call_home_equipment').
action_label('provide_automated_support_for_call_home_equipment','provide automated support for call home equipment').
et_legal_relation('c371_2025_norm_0044','duty_to_act','c371_2025_provider','provide_automated_support_for_call_home_equipment','none','general').
et_action_target('c371_2025_norm_0044','provide_automated_support_for_call_home_equipment','storage_solution').
et_clause_scope('c371_2025_norm_0044','general').
instance_of('c371_2025_lm_0044','duty_to_act').
instance_of('c371_2025_lm_0044','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0044','c371_2025_norm_0044').
legal_moment_bearer('c371_2025_lm_0044','c371_2025_provider').
legal_moment_action('c371_2025_lm_0044','provide_automated_support_for_call_home_equipment').
legal_moment_condition('c371_2025_lm_0044','none').
legal_moment_part_of_agreement('c371_2025_lm_0044','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0044','duty_to_act','c371_2025_provider','provide_automated_support_for_call_home_equipment').
et_source_paragraph('et_ocs_371_2025',55,'5.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_source_item('et_ocs_371_2025',55,'5.19').
et_source_location('et_ocs_371_2025',55,pages([13,14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0055','Anexo I – item 5.19','5.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
clause_of('c371_2025_et_0055','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0055','et_ocs_371_2025',paragraphs([55])).
et_provenance_page('c371_2025_et_0055','et_ocs_371_2025',pages([13,14])).
et_specification('et_ocs_371_2025',55,'suporte_nas','documented_item','5.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0045','Anexo I – item 5.19','5.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
clause_of('c371_2025_norm_0045','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0045','et_ocs_371_2025',paragraphs([55])).
et_provenance_page('c371_2025_norm_0045','et_ocs_371_2025',pages([13,14])).
document_unit_parent('c371_2025_norm_0045','c371_2025_et_0055').
action_type('configure_call_home_with_customer').
action_label('configure_call_home_with_customer','configure call home with customer').
et_legal_relation('c371_2025_norm_0045','duty_to_act','c371_2025_provider','configure_call_home_with_customer','none','general').
et_action_target('c371_2025_norm_0045','configure_call_home_with_customer','storage_solution').
et_clause_scope('c371_2025_norm_0045','general').
instance_of('c371_2025_lm_0045','duty_to_act').
instance_of('c371_2025_lm_0045','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0045','c371_2025_norm_0045').
legal_moment_bearer('c371_2025_lm_0045','c371_2025_provider').
legal_moment_action('c371_2025_lm_0045','configure_call_home_with_customer').
legal_moment_condition('c371_2025_lm_0045','none').
legal_moment_part_of_agreement('c371_2025_lm_0045','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0045','duty_to_act','c371_2025_provider','configure_call_home_with_customer').
et_source_paragraph('et_ocs_371_2025',56,'5.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 6.').
et_source_item('et_ocs_371_2025',56,'5.20').
et_source_location('et_ocs_371_2025',56,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0056','Anexo I – item 5.20','5.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 6.').
clause_of('c371_2025_et_0056','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0056','et_ocs_371_2025',paragraphs([56])).
et_provenance_page('c371_2025_et_0056','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',56,'suporte_nas','documented_item','5.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 6.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0046','Anexo I – item 5.20','5.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 6.').
clause_of('c371_2025_norm_0046','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0046','et_ocs_371_2025',paragraphs([56])).
et_provenance_page('c371_2025_norm_0046','et_ocs_371_2025',pages([14])).
document_unit_parent('c371_2025_norm_0046','c371_2025_et_0056').
action_type('meet_automated_support_response_levels').
action_label('meet_automated_support_response_levels','meet automated support response levels').
et_legal_relation('c371_2025_norm_0046','duty_to_act','c371_2025_provider','meet_automated_support_response_levels','none','general').
et_action_target('c371_2025_norm_0046','meet_automated_support_response_levels','contracted_technical_support').
et_clause_scope('c371_2025_norm_0046','general').
instance_of('c371_2025_lm_0046','duty_to_act').
instance_of('c371_2025_lm_0046','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0046','c371_2025_norm_0046').
legal_moment_bearer('c371_2025_lm_0046','c371_2025_provider').
legal_moment_action('c371_2025_lm_0046','meet_automated_support_response_levels').
legal_moment_condition('c371_2025_lm_0046','none').
legal_moment_part_of_agreement('c371_2025_lm_0046','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0046','duty_to_act','c371_2025_provider','meet_automated_support_response_levels').
et_source_paragraph('et_ocs_371_2025',57,'6. ACORDO DE NÍVEIS DE SERVIÇO (ANS)').
et_source_item('et_ocs_371_2025',57,'6').
et_source_location('et_ocs_371_2025',57,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0057','Anexo I – item 6','6. ACORDO DE NÍVEIS DE SERVIÇO (ANS)').
clause_of('c371_2025_et_0057','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0057','et_ocs_371_2025',paragraphs([57])).
et_provenance_page('c371_2025_et_0057','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',57,'suporte_nas','documented_item','6. ACORDO DE NÍVEIS DE SERVIÇO (ANS)').
et_source_paragraph('et_ocs_371_2025',58,'6.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_371_2025',58,'6.1').
et_source_location('et_ocs_371_2025',58,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0058','Anexo I – item 6.1','6.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c371_2025_et_0058','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0058','et_ocs_371_2025',paragraphs([58])).
et_provenance_page('c371_2025_et_0058','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',58,'suporte_nas','documented_item','6.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_paragraph('et_ocs_371_2025',59,'6.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
et_source_item('et_ocs_371_2025',59,'6.2').
et_source_location('et_ocs_371_2025',59,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0059','Anexo I – item 6.2','6.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
clause_of('c371_2025_et_0059','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0059','et_ocs_371_2025',paragraphs([59])).
et_provenance_page('c371_2025_et_0059','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',59,'suporte_nas','documented_item','6.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
et_source_paragraph('et_ocs_371_2025',60,'6.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
et_source_item('et_ocs_371_2025',60,'6.3').
et_source_location('et_ocs_371_2025',60,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0060','Anexo I – item 6.3','6.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
clause_of('c371_2025_et_0060','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0060','et_ocs_371_2025',paragraphs([60])).
et_provenance_page('c371_2025_et_0060','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',60,'suporte_nas','documented_item','6.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
et_source_paragraph('et_ocs_371_2025',61,'6.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
et_source_item('et_ocs_371_2025',61,'6.4').
et_source_location('et_ocs_371_2025',61,pages([14])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0061','Anexo I – item 6.4','6.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
clause_of('c371_2025_et_0061','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0061','et_ocs_371_2025',paragraphs([61])).
et_provenance_page('c371_2025_et_0061','et_ocs_371_2025',pages([14])).
et_specification('et_ocs_371_2025',61,'suporte_nas','documented_item','6.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
et_source_paragraph('et_ocs_371_2025',62,'1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de Disponibilidade: 24x7 armazenamento de dados em NAS 2.Alta incorrendo em: Início de atendimento: 6 • Falha de componente horas (Presencial). redundante crítico (exceto disco) resultando na Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF formação de ponto único Resolução: 24 horas de falha. corridas a partir do início • Desempenho abaixo do do atendimento. esperado. • Utilização de disco sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 (horário comercial) Outras falhas com impacto mínimo Início de atendimento ao equipamento, incluindo serviços').
et_source_item('et_ocs_371_2025',62,'1').
et_source_location('et_ocs_371_2025',62,pages([14,15])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0062','Anexo I – item 1','1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de Disponibilidade: 24x7 armazenamento de dados em NAS 2.Alta incorrendo em: Início de atendimento: 6 • Falha de componente horas (Presencial). redundante crítico (exceto disco) resultando na Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF formação de ponto único Resolução: 24 horas de falha. corridas a partir do início • Desempenho abaixo do do atendimento. esperado. • Utilização de disco sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 (horário comercial) Outras falhas com impacto mínimo Início de atendimento ao equipamento, incluindo serviços').
clause_of('c371_2025_et_0062','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0062','et_ocs_371_2025',paragraphs([62])).
et_provenance_page('c371_2025_et_0062','et_ocs_371_2025',pages([14,15])).
et_specification('et_ocs_371_2025',62,'suporte_nas','documented_item','1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de Disponibilidade: 24x7 armazenamento de dados em NAS 2.Alta incorrendo em: Início de atendimento: 6 • Falha de componente horas (Presencial). redundante crítico (exceto disco) resultando na Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF formação de ponto único Resolução: 24 horas de falha. corridas a partir do início • Desempenho abaixo do do atendimento. esperado. • Utilização de disco sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 (horário comercial) Outras falhas com impacto mínimo Início de atendimento ao equipamento, incluindo serviços').
et_source_paragraph('et_ocs_371_2025',63,'4. Baixa remoto: 1 dia útil. de configuração. Resolução de dúvidas e informações adicionais. Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
et_source_item('et_ocs_371_2025',63,'4').
et_source_location('et_ocs_371_2025',63,pages([15])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0063','Anexo I – item 4','4. Baixa remoto: 1 dia útil. de configuração. Resolução de dúvidas e informações adicionais. Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
clause_of('c371_2025_et_0063','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0063','et_ocs_371_2025',paragraphs([63])).
et_provenance_page('c371_2025_et_0063','et_ocs_371_2025',pages([15])).
et_specification('et_ocs_371_2025',63,'suporte_nas','documented_item','4. Baixa remoto: 1 dia útil. de configuração. Resolução de dúvidas e informações adicionais. Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
et_source_paragraph('et_ocs_371_2025',64,'6.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
et_source_item('et_ocs_371_2025',64,'6.5').
et_source_location('et_ocs_371_2025',64,pages([15])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0064','Anexo I – item 6.5','6.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
clause_of('c371_2025_et_0064','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0064','et_ocs_371_2025',paragraphs([64])).
et_provenance_page('c371_2025_et_0064','et_ocs_371_2025',pages([15])).
et_specification('et_ocs_371_2025',64,'suporte_nas','documented_item','6.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
et_source_paragraph('et_ocs_371_2025',65,'6.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
et_source_item('et_ocs_371_2025',65,'6.6').
et_source_location('et_ocs_371_2025',65,pages([15])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0065','Anexo I – item 6.6','6.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
clause_of('c371_2025_et_0065','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0065','et_ocs_371_2025',paragraphs([65])).
et_provenance_page('c371_2025_et_0065','et_ocs_371_2025',pages([15])).
et_specification('et_ocs_371_2025',65,'suporte_nas','documented_item','6.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
et_source_paragraph('et_ocs_371_2025',66,'6.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',66,'6.7').
et_source_location('et_ocs_371_2025',66,pages([15])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0066','Anexo I – item 6.7','6.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0066','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0066','et_ocs_371_2025',paragraphs([66])).
et_provenance_page('c371_2025_et_0066','et_ocs_371_2025',pages([15])).
et_specification('et_ocs_371_2025',66,'suporte_nas','documented_item','6.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_paragraph('et_ocs_371_2025',67,'6.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 6.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_371_2025',67,'6.8').
et_source_location('et_ocs_371_2025',67,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0067','Anexo I – item 6.8','6.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 6.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
clause_of('c371_2025_et_0067','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0067','et_ocs_371_2025',paragraphs([67])).
et_provenance_page('c371_2025_et_0067','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',67,'suporte_nas','documented_item','6.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 6.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0047','Anexo I – item 6.8','6.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 6.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
clause_of('c371_2025_norm_0047','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0047','et_ocs_371_2025',paragraphs([67])).
et_provenance_page('c371_2025_norm_0047','et_ocs_371_2025',pages([16])).
document_unit_parent('c371_2025_norm_0047','c371_2025_et_0067').
action_type('observe_customer_ticket_priority_resolution_time').
action_label('observe_customer_ticket_priority_resolution_time','observe customer ticket priority resolution time').
et_legal_relation('c371_2025_norm_0047','duty_to_act','c371_2025_provider','observe_customer_ticket_priority_resolution_time','none','general').
et_action_target('c371_2025_norm_0047','observe_customer_ticket_priority_resolution_time','contracted_technical_support').
et_clause_scope('c371_2025_norm_0047','general').
instance_of('c371_2025_lm_0047','duty_to_act').
instance_of('c371_2025_lm_0047','hsp_burden_or_lack').
legal_moment_source('c371_2025_lm_0047','c371_2025_norm_0047').
legal_moment_bearer('c371_2025_lm_0047','c371_2025_provider').
legal_moment_action('c371_2025_lm_0047','observe_customer_ticket_priority_resolution_time').
legal_moment_condition('c371_2025_lm_0047','none').
legal_moment_part_of_agreement('c371_2025_lm_0047','contrato_ocs_371_2025').
legal_relation_instance('c371_2025_norm_0047','duty_to_act','c371_2025_provider','observe_customer_ticket_priority_resolution_time').
et_source_paragraph('et_ocs_371_2025',68,'6.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_371_2025',68,'6.8.1').
et_source_location('et_ocs_371_2025',68,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0068','Anexo I – item 6.8.1','6.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c371_2025_et_0068','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0068','et_ocs_371_2025',paragraphs([68])).
et_provenance_page('c371_2025_et_0068','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',68,'suporte_nas','documented_item','6.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0048','Anexo I – item 6.8.1','6.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c371_2025_norm_0048','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0048','et_ocs_371_2025',paragraphs([68])).
et_provenance_page('c371_2025_norm_0048','et_ocs_371_2025',pages([16])).
document_unit_parent('c371_2025_norm_0048','c371_2025_et_0068').
action_type('request_suspension_of_resolution_clock').
action_label('request_suspension_of_resolution_clock','request suspension of resolution clock').
et_legal_relation('c371_2025_norm_0048','permission_to_act','c371_2025_provider','request_suspension_of_resolution_clock','subject_to_customer_approval','general').
et_action_target('c371_2025_norm_0048','request_suspension_of_resolution_clock','contracted_technical_support').
et_clause_scope('c371_2025_norm_0048','general').
instance_of('c371_2025_lm_0048','permission_to_act').
instance_of('c371_2025_lm_0048','hsp_entitlement').
legal_moment_source('c371_2025_lm_0048','c371_2025_norm_0048').
legal_moment_bearer('c371_2025_lm_0048','c371_2025_provider').
legal_moment_action('c371_2025_lm_0048','request_suspension_of_resolution_clock').
legal_moment_condition('c371_2025_lm_0048','subject_to_customer_approval').
legal_moment_part_of_agreement('c371_2025_lm_0048','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',69,'6.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_371_2025',69,'6.8.2').
et_source_location('et_ocs_371_2025',69,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0069','Anexo I – item 6.8.2','6.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c371_2025_et_0069','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0069','et_ocs_371_2025',paragraphs([69])).
et_provenance_page('c371_2025_et_0069','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',69,'suporte_nas','documented_item','6.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0049','Anexo I – item 6.8.2','6.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c371_2025_norm_0049','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0049','et_ocs_371_2025',paragraphs([69])).
et_provenance_page('c371_2025_norm_0049','et_ocs_371_2025',pages([16])).
document_unit_parent('c371_2025_norm_0049','c371_2025_et_0069').
action_type('authorize_extension_of_resolution_time').
action_label('authorize_extension_of_resolution_time','authorize extension of resolution time').
et_legal_relation('c371_2025_norm_0049','power','c371_2025_customer','authorize_extension_of_resolution_time','after_formal_justification','general').
et_action_target('c371_2025_norm_0049','authorize_extension_of_resolution_time','contracted_technical_support').
et_clause_scope('c371_2025_norm_0049','general').
instance_of('c371_2025_lm_0049','power').
instance_of('c371_2025_lm_0049','sc_entitlement').
legal_moment_source('c371_2025_lm_0049','c371_2025_norm_0049').
legal_moment_bearer('c371_2025_lm_0049','c371_2025_customer').
legal_moment_action('c371_2025_lm_0049','authorize_extension_of_resolution_time').
legal_moment_condition('c371_2025_lm_0049','after_formal_justification').
legal_moment_part_of_agreement('c371_2025_lm_0049','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',70,'6.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_371_2025',70,'6.8.3').
et_source_location('et_ocs_371_2025',70,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0070','Anexo I – item 6.8.3','6.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c371_2025_et_0070','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0070','et_ocs_371_2025',paragraphs([70])).
et_provenance_page('c371_2025_et_0070','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',70,'suporte_nas','documented_item','6.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
contract_clause('contrato_ocs_371_2025','c371_2025_norm_0050','Anexo I – item 6.8.3','6.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c371_2025_norm_0050','contrato_ocs_371_2025').
et_provenance('c371_2025_norm_0050','et_ocs_371_2025',paragraphs([70])).
et_provenance_page('c371_2025_norm_0050','et_ocs_371_2025',pages([16])).
document_unit_parent('c371_2025_norm_0050','c371_2025_et_0070').
action_type('change_ticket_priority_or_suspend_deadline').
action_label('change_ticket_priority_or_suspend_deadline','change ticket priority or suspend deadline').
et_legal_relation('c371_2025_norm_0050','power','c371_2025_customer','change_ticket_priority_or_suspend_deadline','if_service_not_degraded','general').
et_action_target('c371_2025_norm_0050','change_ticket_priority_or_suspend_deadline','contracted_technical_support').
et_clause_scope('c371_2025_norm_0050','general').
instance_of('c371_2025_lm_0050','power').
instance_of('c371_2025_lm_0050','sc_entitlement').
legal_moment_source('c371_2025_lm_0050','c371_2025_norm_0050').
legal_moment_bearer('c371_2025_lm_0050','c371_2025_customer').
legal_moment_action('c371_2025_lm_0050','change_ticket_priority_or_suspend_deadline').
legal_moment_condition('c371_2025_lm_0050','if_service_not_degraded').
legal_moment_part_of_agreement('c371_2025_lm_0050','contrato_ocs_371_2025').
et_source_paragraph('et_ocs_371_2025',71,'6.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 6.4 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 6.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
et_source_item('et_ocs_371_2025',71,'6.9').
et_source_location('et_ocs_371_2025',71,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0071','Anexo I – item 6.9','6.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 6.4 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 6.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
clause_of('c371_2025_et_0071','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0071','et_ocs_371_2025',paragraphs([71])).
et_provenance_page('c371_2025_et_0071','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',71,'suporte_nas','documented_item','6.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 6.4 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 6.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
et_source_paragraph('et_ocs_371_2025',72,'6.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 10.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',72,'6.10').
et_source_location('et_ocs_371_2025',72,pages([16])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0072','Anexo I – item 6.10','6.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 10.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0072','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0072','et_ocs_371_2025',paragraphs([72])).
et_provenance_page('c371_2025_et_0072','et_ocs_371_2025',pages([16])).
et_specification('et_ocs_371_2025',72,'suporte_nas','documented_item','6.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 10.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_paragraph('et_ocs_371_2025',73,'6.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_371_2025',73,'6.10.1').
et_source_location('et_ocs_371_2025',73,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0073','Anexo I – item 6.10.1','6.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c371_2025_et_0073','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0073','et_ocs_371_2025',paragraphs([73])).
et_provenance_page('c371_2025_et_0073','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',73,'suporte_nas','documented_item','6.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_paragraph('et_ocs_371_2025',74,'6.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_371_2025',74,'6.10.2').
et_source_location('et_ocs_371_2025',74,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0074','Anexo I – item 6.10.2','6.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c371_2025_et_0074','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0074','et_ocs_371_2025',paragraphs([74])).
et_provenance_page('c371_2025_et_0074','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',74,'suporte_nas','documented_item','6.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_paragraph('et_ocs_371_2025',75,'6.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_371_2025',75,'6.11').
et_source_location('et_ocs_371_2025',75,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0075','Anexo I – item 6.11','6.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c371_2025_et_0075','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0075','et_ocs_371_2025',paragraphs([75])).
et_provenance_page('c371_2025_et_0075','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',75,'suporte_nas','documented_item','6.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_paragraph('et_ocs_371_2025',76,'7. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_source_item('et_ocs_371_2025',76,'7').
et_source_location('et_ocs_371_2025',76,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0076','Anexo I – item 7','7. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
clause_of('c371_2025_et_0076','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0076','et_ocs_371_2025',paragraphs([76])).
et_provenance_page('c371_2025_et_0076','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',76,'suporte_nas','documented_item','7. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_source_paragraph('et_ocs_371_2025',77,'7.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_source_item('et_ocs_371_2025',77,'7.1').
et_source_location('et_ocs_371_2025',77,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0077','Anexo I – item 7.1','7.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
clause_of('c371_2025_et_0077','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0077','et_ocs_371_2025',paragraphs([77])).
et_provenance_page('c371_2025_et_0077','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',77,'suporte_nas','documented_item','7.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_source_paragraph('et_ocs_371_2025',78,'7.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; e').
et_source_item('et_ocs_371_2025',78,'7.1.1').
et_source_location('et_ocs_371_2025',78,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0078','Anexo I – item 7.1.1','7.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; e').
clause_of('c371_2025_et_0078','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0078','et_ocs_371_2025',paragraphs([78])).
et_provenance_page('c371_2025_et_0078','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',78,'suporte_nas','documented_item','7.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; e').
et_source_paragraph('et_ocs_371_2025',79,'7.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
et_source_item('et_ocs_371_2025',79,'7.1.2').
et_source_location('et_ocs_371_2025',79,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0079','Anexo I – item 7.1.2','7.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
clause_of('c371_2025_et_0079','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0079','et_ocs_371_2025',paragraphs([79])).
et_provenance_page('c371_2025_et_0079','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',79,'suporte_nas','documented_item','7.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
et_source_paragraph('et_ocs_371_2025',80,'7.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_source_item('et_ocs_371_2025',80,'7.2').
et_source_location('et_ocs_371_2025',80,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0080','Anexo I – item 7.2','7.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
clause_of('c371_2025_et_0080','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0080','et_ocs_371_2025',paragraphs([80])).
et_provenance_page('c371_2025_et_0080','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',80,'suporte_nas','documented_item','7.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_source_paragraph('et_ocs_371_2025',81,'7.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_source_item('et_ocs_371_2025',81,'7.3').
et_source_location('et_ocs_371_2025',81,pages([17])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0081','Anexo I – item 7.3','7.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
clause_of('c371_2025_et_0081','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0081','et_ocs_371_2025',paragraphs([81])).
et_provenance_page('c371_2025_et_0081','et_ocs_371_2025',pages([17])).
et_specification('et_ocs_371_2025',81,'suporte_nas','documented_item','7.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_source_paragraph('et_ocs_371_2025',82,'8. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_371_2025',82,'8').
et_source_location('et_ocs_371_2025',82,pages([17])).
et_tender_requirement('et_ocs_371_2025',82,'8. PROPOSTA DE PREÇOS').
et_source_paragraph('et_ocs_371_2025',83,'8.1. O PARTICIPANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências deste termo de referência.').
et_source_item('et_ocs_371_2025',83,'8.1').
et_source_location('et_ocs_371_2025',83,pages([17])).
et_tender_requirement('et_ocs_371_2025',83,'8.1. O PARTICIPANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências deste termo de referência.').
et_source_paragraph('et_ocs_371_2025',84,'8.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF referência, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo participante.').
et_source_item('et_ocs_371_2025',84,'8.2').
et_source_location('et_ocs_371_2025',84,pages([17,18])).
et_tender_requirement('et_ocs_371_2025',84,'8.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o termo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF referência, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo participante.').
et_source_paragraph('et_ocs_371_2025',85,'8.3. As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_source_item('et_ocs_371_2025',85,'8.3').
et_source_location('et_ocs_371_2025',85,pages([18])).
et_tender_requirement('et_ocs_371_2025',85,'8.3. As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_source_paragraph('et_ocs_371_2025',86,'8.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 12 (doze) meses, conforme a planilha de formação de preços.').
et_source_item('et_ocs_371_2025',86,'8.4').
et_source_location('et_ocs_371_2025',86,pages([18])).
et_tender_requirement('et_ocs_371_2025',86,'8.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 12 (doze) meses, conforme a planilha de formação de preços.').
et_source_paragraph('et_ocs_371_2025',87,'8.5. Os PARTICIPANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_source_item('et_ocs_371_2025',87,'8.5').
et_source_location('et_ocs_371_2025',87,pages([18])).
et_tender_requirement('et_ocs_371_2025',87,'8.5. Os PARTICIPANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_source_paragraph('et_ocs_371_2025',88,'9. PAGAMENTOS').
et_source_item('et_ocs_371_2025',88,'9').
et_source_location('et_ocs_371_2025',88,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0088','Anexo I – item 9','9. PAGAMENTOS').
clause_of('c371_2025_et_0088','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0088','et_ocs_371_2025',paragraphs([88])).
et_provenance_page('c371_2025_et_0088','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',88,'suporte_nas','documented_item','9. PAGAMENTOS').
et_source_paragraph('et_ocs_371_2025',89,'9.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_source_item('et_ocs_371_2025',89,'9.1').
et_source_location('et_ocs_371_2025',89,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0089','Anexo I – item 9.1','9.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
clause_of('c371_2025_et_0089','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0089','et_ocs_371_2025',paragraphs([89])).
et_provenance_page('c371_2025_et_0089','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',89,'suporte_nas','documented_item','9.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_source_paragraph('et_ocs_371_2025',90,'9.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 6.9 e 6.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_371_2025',90,'9.1.1').
et_source_location('et_ocs_371_2025',90,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0090','Anexo I – item 9.1.1','9.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 6.9 e 6.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c371_2025_et_0090','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0090','et_ocs_371_2025',paragraphs([90])).
et_provenance_page('c371_2025_et_0090','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',90,'suporte_nas','documented_item','9.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 6.9 e 6.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_paragraph('et_ocs_371_2025',91,'9.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_371_2025',91,'9.1.1.1').
et_source_location('et_ocs_371_2025',91,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0091','Anexo I – item 9.1.1.1','9.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c371_2025_et_0091','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0091','et_ocs_371_2025',paragraphs([91])).
et_provenance_page('c371_2025_et_0091','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',91,'suporte_nas','documented_item','9.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_paragraph('et_ocs_371_2025',92,'9.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_371_2025',92,'9.1.2').
et_source_location('et_ocs_371_2025',92,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0092','Anexo I – item 9.1.2','9.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c371_2025_et_0092','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0092','et_ocs_371_2025',paragraphs([92])).
et_provenance_page('c371_2025_et_0092','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',92,'suporte_nas','documented_item','9.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_paragraph('et_ocs_371_2025',93,'9.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',93,'9.1.3').
et_source_location('et_ocs_371_2025',93,pages([18])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0093','Anexo I – item 9.1.3','9.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0093','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0093','et_ocs_371_2025',paragraphs([93])).
et_provenance_page('c371_2025_et_0093','et_ocs_371_2025',pages([18])).
et_specification('et_ocs_371_2025',93,'suporte_nas','documented_item','9.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_paragraph('et_ocs_371_2025',94,'10. PENALIDADES').
et_source_item('et_ocs_371_2025',94,'10').
et_source_location('et_ocs_371_2025',94,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0094','Anexo I – item 10','10. PENALIDADES').
clause_of('c371_2025_et_0094','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0094','et_ocs_371_2025',paragraphs([94])).
et_provenance_page('c371_2025_et_0094','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',94,'suporte_nas','documented_item','10. PENALIDADES').
et_source_paragraph('et_ocs_371_2025',95,'10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_371_2025',95,'10.1').
et_source_location('et_ocs_371_2025',95,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0095','Anexo I – item 10.1','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c371_2025_et_0095','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0095','et_ocs_371_2025',paragraphs([95])).
et_provenance_page('c371_2025_et_0095','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',95,'suporte_nas','documented_item','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_paragraph('et_ocs_371_2025',96,'10.1.1. Advertência;').
et_source_item('et_ocs_371_2025',96,'10.1.1').
et_source_location('et_ocs_371_2025',96,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0096','Anexo I – item 10.1.1','10.1.1. Advertência;').
clause_of('c371_2025_et_0096','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0096','et_ocs_371_2025',paragraphs([96])).
et_provenance_page('c371_2025_et_0096','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',96,'suporte_nas','documented_item','10.1.1. Advertência;').
et_source_paragraph('et_ocs_371_2025',97,'10.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas;').
et_source_item('et_ocs_371_2025',97,'10.1.2').
et_source_location('et_ocs_371_2025',97,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0097','Anexo I – item 10.1.2','10.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas;').
clause_of('c371_2025_et_0097','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0097','et_ocs_371_2025',paragraphs([97])).
et_provenance_page('c371_2025_et_0097','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',97,'suporte_nas','documented_item','10.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 6.10 das Especificações Técnicas;').
et_source_paragraph('et_ocs_371_2025',98,'10.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 destas Especificações Técnicas.').
et_source_item('et_ocs_371_2025',98,'10.1.3').
et_source_location('et_ocs_371_2025',98,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0098','Anexo I – item 10.1.3','10.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 destas Especificações Técnicas.').
clause_of('c371_2025_et_0098','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0098','et_ocs_371_2025',paragraphs([98])).
et_provenance_page('c371_2025_et_0098','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',98,'suporte_nas','documented_item','10.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 10.1.2 destas Especificações Técnicas.').
et_source_paragraph('et_ocs_371_2025',99,'10.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_371_2025',99,'10.1.4').
et_source_location('et_ocs_371_2025',99,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0099','Anexo I – item 10.1.4','10.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
clause_of('c371_2025_et_0099','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0099','et_ocs_371_2025',paragraphs([99])).
et_provenance_page('c371_2025_et_0099','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',99,'suporte_nas','documented_item','10.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_paragraph('et_ocs_371_2025',100,'10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_371_2025',100,'10.2').
et_source_location('et_ocs_371_2025',100,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0100','Anexo I – item 10.2','10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c371_2025_et_0100','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0100','et_ocs_371_2025',paragraphs([100])).
et_provenance_page('c371_2025_et_0100','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',100,'suporte_nas','documented_item','10.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_paragraph('et_ocs_371_2025',101,'10.3. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_371_2025',101,'10.3').
et_source_location('et_ocs_371_2025',101,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0101','Anexo I – item 10.3','10.3. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c371_2025_et_0101','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0101','et_ocs_371_2025',paragraphs([101])).
et_provenance_page('c371_2025_et_0101','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',101,'suporte_nas','documented_item','10.3. O somatório de todas as penalidades aplicadas em razão do item 10.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_paragraph('et_ocs_371_2025',102,'10.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_371_2025',102,'10.4').
et_source_location('et_ocs_371_2025',102,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0102','Anexo I – item 10.4','10.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c371_2025_et_0102','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0102','et_ocs_371_2025',paragraphs([102])).
et_provenance_page('c371_2025_et_0102','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',102,'suporte_nas','documented_item','10.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_paragraph('et_ocs_371_2025',103,'10.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_371_2025',103,'10.5').
et_source_location('et_ocs_371_2025',103,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0103','Anexo I – item 10.5','10.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c371_2025_et_0103','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0103','et_ocs_371_2025',paragraphs([103])).
et_provenance_page('c371_2025_et_0103','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',103,'suporte_nas','documented_item','10.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_paragraph('et_ocs_371_2025',104,'11. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_371_2025',104,'11').
et_source_location('et_ocs_371_2025',104,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0104','Anexo I – item 11','11. VIGÊNCIA CONTRATUAL').
clause_of('c371_2025_et_0104','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0104','et_ocs_371_2025',paragraphs([104])).
et_provenance_page('c371_2025_et_0104','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',104,'suporte_nas','documented_item','11. VIGÊNCIA CONTRATUAL').
et_source_paragraph('et_ocs_371_2025',105,'11.1. A vigência do Contrato será de até 12 (doze) meses, contados a partir de 19/01/2026 ou da data de assinatura do contrato, o que ocorrer por último, prorrogáveis até 60 (sessenta) meses.').
et_source_item('et_ocs_371_2025',105,'11.1').
et_source_location('et_ocs_371_2025',105,pages([19])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0105','Anexo I – item 11.1','11.1. A vigência do Contrato será de até 12 (doze) meses, contados a partir de 19/01/2026 ou da data de assinatura do contrato, o que ocorrer por último, prorrogáveis até 60 (sessenta) meses.').
clause_of('c371_2025_et_0105','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0105','et_ocs_371_2025',paragraphs([105])).
et_provenance_page('c371_2025_et_0105','et_ocs_371_2025',pages([19])).
et_specification('et_ocs_371_2025',105,'suporte_nas','documented_item','11.1. A vigência do Contrato será de até 12 (doze) meses, contados a partir de 19/01/2026 ou da data de assinatura do contrato, o que ocorrer por último, prorrogáveis até 60 (sessenta) meses.').
et_source_paragraph('et_ocs_371_2025',106,'11.2. Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
et_source_item('et_ocs_371_2025',106,'11.2').
et_source_location('et_ocs_371_2025',106,pages([19,20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0106','Anexo I – item 11.2','11.2. Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
clause_of('c371_2025_et_0106','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0106','et_ocs_371_2025',paragraphs([106])).
et_provenance_page('c371_2025_et_0106','et_ocs_371_2025',pages([19,20])).
et_specification('et_ocs_371_2025',106,'suporte_nas','documented_item','11.2. Após os 6 (seis) primeiros meses, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato.').
et_source_paragraph('et_ocs_371_2025',107,'12. REAJUSTE').
et_source_item('et_ocs_371_2025',107,'12').
et_source_location('et_ocs_371_2025',107,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0107','Anexo I – item 12','12. REAJUSTE').
clause_of('c371_2025_et_0107','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0107','et_ocs_371_2025',paragraphs([107])).
et_provenance_page('c371_2025_et_0107','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',107,'suporte_nas','documented_item','12. REAJUSTE').
et_source_paragraph('et_ocs_371_2025',108,'12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_371_2025',108,'12.1').
et_source_location('et_ocs_371_2025',108,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0108','Anexo I – item 12.1','12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c371_2025_et_0108','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0108','et_ocs_371_2025',paragraphs([108])).
et_provenance_page('c371_2025_et_0108','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',108,'suporte_nas','documented_item','12.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_paragraph('et_ocs_371_2025',109,'13. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_371_2025',109,'13').
et_source_location('et_ocs_371_2025',109,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0109','Anexo I – item 13','13. OBRIGAÇÕES DA CONTRATADA').
clause_of('c371_2025_et_0109','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0109','et_ocs_371_2025',paragraphs([109])).
et_provenance_page('c371_2025_et_0109','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',109,'suporte_nas','documented_item','13. OBRIGAÇÕES DA CONTRATADA').
et_source_paragraph('et_ocs_371_2025',110,'13.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_item('et_ocs_371_2025',110,'13.1').
et_source_location('et_ocs_371_2025',110,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0110','Anexo I – item 13.1','13.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
clause_of('c371_2025_et_0110','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0110','et_ocs_371_2025',paragraphs([110])).
et_provenance_page('c371_2025_et_0110','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',110,'suporte_nas','documented_item','13.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_paragraph('et_ocs_371_2025',111,'13.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_item('et_ocs_371_2025',111,'13.2').
et_source_location('et_ocs_371_2025',111,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0111','Anexo I – item 13.2','13.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
clause_of('c371_2025_et_0111','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0111','et_ocs_371_2025',paragraphs([111])).
et_provenance_page('c371_2025_et_0111','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',111,'suporte_nas','documented_item','13.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_paragraph('et_ocs_371_2025',112,'13.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_item('et_ocs_371_2025',112,'13.3').
et_source_location('et_ocs_371_2025',112,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0112','Anexo I – item 13.3','13.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
clause_of('c371_2025_et_0112','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0112','et_ocs_371_2025',paragraphs([112])).
et_provenance_page('c371_2025_et_0112','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',112,'suporte_nas','documented_item','13.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4).').
et_source_paragraph('et_ocs_371_2025',113,'13.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_371_2025',113,'13.4').
et_source_location('et_ocs_371_2025',113,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0113','Anexo I – item 13.4','13.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c371_2025_et_0113','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0113','et_ocs_371_2025',paragraphs([113])).
et_provenance_page('c371_2025_et_0113','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',113,'suporte_nas','documented_item','13.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_paragraph('et_ocs_371_2025',114,'13.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_371_2025',114,'13.5').
et_source_location('et_ocs_371_2025',114,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0114','Anexo I – item 13.5','13.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c371_2025_et_0114','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0114','et_ocs_371_2025',paragraphs([114])).
et_provenance_page('c371_2025_et_0114','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',114,'suporte_nas','documented_item','13.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_paragraph('et_ocs_371_2025',115,'13.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',115,'13.6').
et_source_location('et_ocs_371_2025',115,pages([20])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0115','Anexo I – item 13.6','13.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0115','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0115','et_ocs_371_2025',paragraphs([115])).
et_provenance_page('c371_2025_et_0115','et_ocs_371_2025',pages([20])).
et_specification('et_ocs_371_2025',115,'suporte_nas','documented_item','13.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_paragraph('et_ocs_371_2025',116,'13.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_source_item('et_ocs_371_2025',116,'13.7').
et_source_location('et_ocs_371_2025',116,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0116','Anexo I – item 13.7','13.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
clause_of('c371_2025_et_0116','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0116','et_ocs_371_2025',paragraphs([116])).
et_provenance_page('c371_2025_et_0116','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',116,'suporte_nas','documented_item','13.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_source_paragraph('et_ocs_371_2025',117,'13.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_371_2025',117,'13.8').
et_source_location('et_ocs_371_2025',117,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0117','Anexo I – item 13.8','13.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c371_2025_et_0117','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0117','et_ocs_371_2025',paragraphs([117])).
et_provenance_page('c371_2025_et_0117','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',117,'suporte_nas','documented_item','13.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_paragraph('et_ocs_371_2025',118,'13.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_371_2025',118,'13.9').
et_source_location('et_ocs_371_2025',118,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0118','Anexo I – item 13.9','13.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c371_2025_et_0118','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0118','et_ocs_371_2025',paragraphs([118])).
et_provenance_page('c371_2025_et_0118','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',118,'suporte_nas','documented_item','13.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_paragraph('et_ocs_371_2025',119,'13.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_371_2025',119,'13.10').
et_source_location('et_ocs_371_2025',119,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0119','Anexo I – item 13.10','13.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c371_2025_et_0119','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0119','et_ocs_371_2025',paragraphs([119])).
et_provenance_page('c371_2025_et_0119','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',119,'suporte_nas','documented_item','13.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_paragraph('et_ocs_371_2025',120,'13.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4);').
et_source_item('et_ocs_371_2025',120,'13.11').
et_source_location('et_ocs_371_2025',120,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0120','Anexo I – item 13.11','13.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4);').
clause_of('c371_2025_et_0120','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0120','et_ocs_371_2025',paragraphs([120])).
et_provenance_page('c371_2025_et_0120','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',120,'suporte_nas','documented_item','13.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 6.4);').
et_source_paragraph('et_ocs_371_2025',121,'13.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_371_2025',121,'13.12').
et_source_location('et_ocs_371_2025',121,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0121','Anexo I – item 13.12','13.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c371_2025_et_0121','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0121','et_ocs_371_2025',paragraphs([121])).
et_provenance_page('c371_2025_et_0121','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',121,'suporte_nas','documented_item','13.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_paragraph('et_ocs_371_2025',122,'13.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
et_source_item('et_ocs_371_2025',122,'13.13').
et_source_location('et_ocs_371_2025',122,pages([21])).
contract_clause('contrato_ocs_371_2025','c371_2025_et_0122','Anexo I – item 13.13','13.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
clause_of('c371_2025_et_0122','contrato_ocs_371_2025').
et_provenance('c371_2025_et_0122','et_ocs_371_2025',paragraphs([122])).
et_provenance_page('c371_2025_et_0122','et_ocs_371_2025',pages([21])).
et_specification('et_ocs_371_2025',122,'suporte_nas','documented_item','13.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. Elaborado por: Revisado por: Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF').
contract_annex('contrato_ocs_371_2025',1,'Termo de Referência / Especificações Técnicas',pages(9,21),'onboarded').
contract_annex('contrato_ocs_371_2025',2,'Proposta',pages(22,24),'supplementary_onboarding').
onboarding_scope('doc_ocs_371_2025',pages(22,24),'commercial_proposal').
annex_document_status('contrato_ocs_371_2025',2,'executed_contract_annex').
annex_source_unit('doc_ocs_371_2025',2,'pagina_22',[22],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: ATI/DESET ANEXO II – PROPOSTA 22').
annex_source_unit('doc_ocs_371_2025',2,'pagina_23',[23],'CELEPiT///////// = = >?======= @ABC?=DACE?BAF=GH=IHJHBK?FKELHBM?=NC?BOLEC?=H=P?CEAF==Q==@DINP= Ao Banco Nacional de Desenvolvimento Econômico e Social - BNDES RSTUVWXYZ[\\]^U_`Uab\\[WUcdUeffUgUV\\`U_WUh^cW\\i`jVhU Av. República do Chile nº 100 — Rio de Janeiro/R)J U U = 8kl 573 7técnico Suporte m 6 3em no8 NAS = pPROPOSTA qrprPs>=tCOMERCIAL ruNqtv>w= tCELERIT NwNqvs=PSERVIÇOS NqxvyrP=IN DE = vINFORMÁTICA Dzrqu{svt>=wLTDA sI>=Q- =NEPPpp=== Dp|}==~ tCNPJ: ~~~ Q = 02.298.314/0001-48 NENDEREÇO: DINqNyr}==VRua ^U Visconde \\ ]`c_WU_deWU Sepetiba, WXW \\Z^ U 935 UU - UU Salas ^[^ Ue1301 feUWe Ue1302 f UU \\ Wi \\ VhUUaCEP: U 24020-206 Niterói-RJ f f f = sTELEFONE: NwNzrDN}= (21) e U 2613.6484 e T UU======= E-MAIL: ¡}=-chlerit.com.br ABA F¢CEA£CHFH¤EM C?L ¥¤= = ¦¦¦ CHFH¤EM C?L ¥¤= wwWw.celerit.com.br vLE: N}==§78.749.687 § ¨ §=====================================v1L.M: u}== 146867-7 ¨ ¨§Q§= = ©ª«©ª8ªn¬on¬ª REPRESENTANTE ª o LEGAL: ® 9 '')02 0 Carlos 4 '' 0 Visser Roberto ( 22 '' 3 '')02°̄ 22 ''±3celerit.com.br ) '' 3̄0,4̄'' ²'' — 2 ) ''0 9 2 &0 .; 3 0³́ '' 0'' 90 Sócio/Diretor , ''3 ) — © ® Comercial RG: "5µµ#¶¶1¶ ´·¸ ¹:1 < 2«º® CPF: ##µ¯"#"¯##1¶5 — = NEstabelecimento JMA¥HFHCELHBM?=Kvinculado EBC¢FAG?=»à =Hexecução ¼HC¢½¾?=Ccontratual: ?BM¤AM¢AF}= tNwNqvs=PNqxvyrP=IN=vDzrqu{svt>=wsI>=Q=Npp========tDp|}==~ ~~~ Q = CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNP!J: 02.298.314/0001-48 NENDEREÇO: DINqNyr}==VRua ^U Visconde \\ ]`c_WU_deWU Sepetiba, WXW \\Z^ U 935 UU - UU Salas ^[^ Ue1301 feUWe Ue1302 f UU \\ Wi \\ VhUUaCEP: U 24020-206 Niterói-RJ f f f U ¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿¿U = À3 56Á do ÂÃ Descrição Ä37 Â Objeto 357 ® 90 Ofertado: % '' Å/0 &de 2serviços Contratação ''° Å02 &de . -0'' ¸Æ Suporte 3% 30 -para Técnico '' 0os2 2subsistemas 42 2 , 2 &de armazenamento '', Ç % , % 0 em, :¹. NAS, &da , ''3 È“DELL/EMC”, marca ´·77³·É9Ê -pelo )0 -período ''+0&0 &de !12 Ë(doze) &0Ç Ì , 2 2¯ meses. = vInício BÍCE?=GdaA=xVigência: EÎÏBCEA}====e19/01/2026 UjUfeUjU f = 2343567 83596 3 5 76 7 !" #$ %& '' ( ) *)+,- ./0 )0 1 ( 230%& & . - 4 56" .7!68!1!68 9 % ''0 : ''; 0 & < % ''0').
annex_source_unit('doc_ocs_371_2025',2,'pagina_24',[24],'CELERIT////////] = >Planilha ?@AB?C@=DdeE=>Preços FEGHI= = 8JK 673 de3 armazenamento Subsistemas 5 L3 3 7 3em MN8 NAS da 5 O“Del/EMC” marca P344QRS2T U- modelo34 VNX5600 VMWXYZZ [ 3 números5 de3 série \\563 2]SZ Z^Y__Z^_`Y 3e 2]SZ CKMO00162201236 Z^Y_^Z^ab_ CKMO00162101872 c % & & Quantidade _2 ( )0'' unitário Valor % d'' 0 3 4 e(A2) mensal N_f g R$ 2.456,59 hi"j "5 c % & & &de , Quantidade 2 2 k(A3) meses N`l !12 V 45 m4 Valor K 4 da n5 Global o 7 k(A)Nl p Proposta = 8JK^ Sub1 qr R$ X58.958,16 astXau^Y 26 wJ3 7 3 67 64u 93 3 7 3 V Valor45 m4 K 4 da n5 Global o 7 opor5 3extenso Proposta v73 de3 k(A)Nl lal 6 wJ3 7 3GE 67B 53E 6EN 3 e 3TAL3SE36 3 7 9 Cinquenta e oito mil, novecentos centavos e = * 7 3 % 2R Rq O Licitante CELERITx 8RqV SERVIÇOS yz8 PR M{zqS|x 2N x DE INFORMÁTICA PN &declara LTDA 3) '' ter '' 3ciência }%3 &das 2 3condições 0%& ~ 2 &de execução 3 ~/0 &do0 0objeto, 4 0 -propondo ''0-0%&0 2sua execução 3 ~/0 -pelo )0 valor )0'' global)04 ) &de qr R$ X58.958,16 astXau^Y e(Cinquenta 26 wJ3 7 3e oito67 6 mil,4 u novecentos 93 3 7 3e cinquenta 6 wJ3 7 3e oito67 5reais 3 6 3e dezesseis 3 7 9 f 0 3L3 36 centavos), 42 '' &02 0os2 valores Observados )0'' 2 unitários % d'' 02 3cobrados 04'' &02 %na -planilha ) % ) acima, 3 , -pelo )0 -período ''+0&0 &de !12 e(doze) &0 f , 2 2h meses. 9; & 0 7LC-116/03 Código: 91!!j 86 801.07 !h8# . -0'' Suporte 3% 30 em, Informática Técnico % 0'',d 3 3) '' ,02 que %nos02 -preços Declaramos '' ~02 -propostos ''0-02 02 estão 2 /0 incluídos %3) +&02 todos 0&02 0os2 3custos 2 02 e &despesas, 2- 2 2 inclusive %3) 2 taxas, 2 impostos, ,-02 02 3contribuições, 0% '' 4 ~ 2 encargos %3 '' 02 2sociais 03 2 e trabalhistas, '' 4 ) 2 2 transportes, '' %2-0'' 2 %2 viagens, 2seguros, ''02 insumos %2 ,02 e quaisquer 2 '' tributos '' 4 02 inerentes % '' % 2 ao0 0objeto4 0 ''relativo ) 0 a este2 -processo. ''03 220h 2 Esta -proposta ''0-02 tem , validade ) & & &de j608 e(sessenta) 2 22 % f &dias. 2h : ''; !15" &de 2setembro Niterói, ,4''0 &de 2025.8 "h == = = ========== @F?HI= H EF H= BIIEF= Carlos Roberto Visser =========== Sócio/Dir. Comercial ¡ ¢£ ¤ne:¥¦ §RE¨©©ª««¬« ®¤¯°¬¤±= 2343567 83596 3 5 76 7 !" #$ %& '' ( ) *)+,- ./0 )0 1 ( 230%& & . - 4 56" .7!68!1!68 9 % ''0 : ''; 0 & < % ''0').
contract_annex('contrato_ocs_371_2025',3,'Matriz de Riscos',pages(25,26),'supplementary_onboarding').
onboarding_scope('doc_ocs_371_2025',pages(25,26),'risk_matrix').
annex_document_status('contrato_ocs_371_2025',3,'executed_contract_annex').
annex_source_unit('doc_ocs_371_2025',3,'pagina_25',[25],'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET ANEXO III – Matriz de Riscos Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual por Período sem Diligência da Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execução serviços de execução suporte e contratual. aplicação de penalidades. Fatos retardadores ou impeditivos da execução Período sem Planejamento Contratada do Contrato próprios do risco ordinário da cobertura dos empresarial. atividade empresarial ou da execução. serviços de suporte. Atraso na execução do objeto contratual por Período sem Cumprimento BNDES culpa do BNDES cobertura dos pelo BNDES das serviços de atividades suporte. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução Aumento do custo Revisão de BNDES do Contrato que não estejam na sua álea do produto e/ou do preço. ordinária, tais como fatos do príncipe, caso serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, em Aumento ou Planejamento Contratada Atividade razão do resultado ou de mudança da atividade diminuição do tributário. Empresarial empresarial, bem como por erro da Contratada lucro da na avaliação da hipótese de incidência Contratada. tributária. Variação da taxa de câmbio Aumento do custo Instrumentos Contratada do produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual BNDES desenvolvimento da atividade empresarial em do produto e/ou do de preço. geral e para a execução do objeto em serviço. particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Serviço ATI/DESET/GINF Gerente ATI/DESET/GINF 25').
annex_source_unit('doc_ocs_371_2025',3,'pagina_26',[26],'Classificação: Documento Ostensivo Unidade Gestora: ATI/DESET Elevação dos custos operacionais definidos na Planejamento Contratado linha anterior, quando superior ao índice de empresarial. reajuste previsto na Cláusula de Equilíbrio Aumento do custo Econômico- Financeiro do Contrato. do produto e/ou do serviço. Riscos Responsabilização do BNDES por verbas Geração de custos Ressarcimento, Contratada Trabalhista e trabalhistas e previdenciárias dos profissionais trabalhistas e/ou pela Contratada, Previdenciário da Contratada alocados na execução do objeto previdenciários ou retenção de contratual. para o BNDES, pagamento e além de eventuais compensação honorários com valores a advocatícios, esta devidos, da multas e verbas quantia sucumbenciais. despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor ou maior crédito tributário pela Contratada, e Fiscal (não que o necessário, ou ainda de ausência de ou fiscal (não ou retenção de tributário). recolhimento, quando devido, sem que haja tributário). pagamento e culpa do BNDES. compensação com valores a esta devidos, da quantia despendida pelo BNDES. Elaborado por: Revisado por: Eduardo Carneiro da Cunha David Silva Boechat Coordenador de Serviço ATI/DESET/GINF Gerente ATI/DESET/GINF 26').
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_4','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c371_2025_risk_25_4','doc_ocs_371_2025',25,4).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_8','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c371_2025_risk_25_8','doc_ocs_371_2025',25,8).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_9','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c371_2025_risk_25_9','doc_ocs_371_2025',25,9).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_10','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c371_2025_risk_25_10','doc_ocs_371_2025',25,10).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_11','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('c371_2025_risk_25_11','doc_ocs_371_2025',25,11).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_15','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('c371_2025_risk_25_15','doc_ocs_371_2025',25,15).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_25_16','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('c371_2025_risk_25_16','doc_ocs_371_2025',25,16).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_26_1','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('c371_2025_risk_26_1','doc_ocs_371_2025',26,1).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_26_2','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c371_2025_risk_26_2','doc_ocs_371_2025',26,2).
contract_risk_allocation('contrato_ocs_371_2025','c371_2025_risk_26_6','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c371_2025_risk_26_6','doc_ocs_371_2025',26,6).
% Não há fatos derivados do DM ou do SBM; não se afirma execução efetiva de obrigações.
% Texto integral extraído por página; propostas preservadas como unidades documentais; matriz de riscos representada por cenários prospectivos, não ocorrências.
