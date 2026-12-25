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

% === ABox: OCS 132/2023 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_132_2023','Contrato_OCS_132_2023.pdf','8727d5eba8e094661614ef0894d7c0b426887474ae8a341594343c5751ec52e0',45).
fkm_document_for_contract('doc_ocs_132_2023','contrato_ocs_132_2023').
source_page('doc_ocs_132_2023',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 132/2023 CONTRATO SAP Nº 4400005463 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede em Rua Mediterrâneo 27, Sala 11, Jardim Do Mar, CEP 09750-420, 7075 - SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 006/2023 - BNDES, autorizado em 09/03/2023, por intermédio da IP ATI/DESET nº 001/2023, de 28/02/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_132_2023',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de Subscrição para Atualização e Suporte Técnico da solução de filtro de conteúdo web McAfee Web Gateway, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 006/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 25/04/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2').
source_page('doc_ocs_132_2023',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 104.160,00 (cento e quatro mil, cento e sessenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3').
source_page('doc_ocs_132_2023',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 4').
source_page('doc_ocs_132_2023',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; 5').
source_page('doc_ocs_132_2023',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item 6').
source_page('doc_ocs_132_2023',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão 7').
source_page('doc_ocs_132_2023',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 24/04/2023, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição 8').
source_page('doc_ocs_132_2023',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. 9').
source_page('doc_ocs_132_2023',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 10').
source_page('doc_ocs_132_2023',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de 11').
source_page('doc_ocs_132_2023',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o 12').
source_page('doc_ocs_132_2023',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). 13').
source_page('doc_ocs_132_2023',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: 14').
source_page('doc_ocs_132_2023',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das 15').
source_page('doc_ocs_132_2023',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a 16').
source_page('doc_ocs_132_2023',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 17').
source_page('doc_ocs_132_2023',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substitutos do Gestor do Contrato, para atuarem em sua eventual ausência, Danilo Michalczuk Taveira e Gedir Fabiano de Moraes Goncalves; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou 18').
source_page('doc_ocs_132_2023',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. 19').
source_page('doc_ocs_132_2023',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 20').
source_page('doc_ocs_132_2023',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem 21').
source_page('doc_ocs_132_2023',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por 22').
source_page('doc_ocs_132_2023',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 23').
source_page('doc_ocs_132_2023',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data abaixo como a data de formalização jurídica deste instrumento. Rio de Janeiro, 11 de maio de 2023 _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA Testemunhas: __________________________________ __________________________________ 24').
source_page('doc_ocs_132_2023',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação de serviço de subscrição para atualização e suporte da solução McAfee Web Gateway de filtro de conteúdo web, anti-malware, inspeção de tráfego criptografado, e autenticação para acesso à internet para 4.000 (quatro mil) usuários, pelo prazo de 12 meses, de acordo com as especificações constantes deste documento. 1.1.1. SKUs que compõem a solução: SKU Descrição WSGYCM-AA-HI Business Software Support GAMECE-AA-HI McAfee Gateway Anti-Malware Trellix Virtual Advanced Threat Defense AT1ECE-AB-AI Appliance - ATD-VM1008 1.1.2. O conjunto de SKUs que compõem a ferramenta McAfee Web Gateway listado na tabela acima serão denominados, doravante, para simplificar, como “solução”. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. O BNDES possui sede operacional no Rio de Janeiro e representações em Brasília, São Paulo e Recife, além de um site de contingência no Rio de Janeiro. 2.2. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais E. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100 Centro – CEP: 20031-917 – Rio de Janeiro – RJ 25').
source_page('doc_ocs_132_2023',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena – CEP: 22783-111- Rio de Janeiro – RJ C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição – CEP: 04543-906 – São Paulo – SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul – SCS B, Quadra 09, Lote C – CEP: 70308-200 – Brasília – DF E. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE 2.3. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte prestado pela CONTRATADA. 3. CONDIÇÕES GERAIS 3.1. As características técnicas descritas para todos os softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso. 3.2. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos 26').
source_page('doc_ocs_132_2023',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 exigidos. 4. REQUISITOS DA PROPOSTA 4.1. Cada LICITANTE deverá cotar em valores unitários mensais e globais, os serviços do objeto da licitação, acrescidas de todas as subscrições de acordo com as exigências do edital e seus anexos. 4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 4.2.1. Descrição do OBJETO. 4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 4.2.3. Identificação do responsável, com seu CPF e e-mail. 4.2.4. Data e assinatura do responsável. 4.2.5. Prazo de validade da proposta. 4.2.6. Descrição das características do licenciamento do software proposto. 4.2.7. Planilhas com as cotações, conforme modelo e arquivo digital em formato Excel disponibilizado junto ao edital. 4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 4.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 4.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de 27').
source_page('doc_ocs_132_2023',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Preços disponibilizada em arquivo digital no formato Excel. 4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 4.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 4.10.1. Planilha de preços, conforme modelo de planilha fornecido no Edital; 4.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital. 4.10.3. Declaração que não exerceu práticas que cerceiam o caráter competitivo do certame e que não realizou registro de oportunidade junto ao fabricante. 4.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 4.12. Estar listado no site do fabricante como autorizado a revender serviço de subscrição para atualização e suporte da solução McAfee Web Gateway. 5. REQUISITOS PARA HABILITAÇÃO 5.1. Deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa de maneira satisfatória a prestação de serviço de suporte por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Web Gateway. 5.2. Apresentar atestado de capacidade técnica contendo minimamente as seguintes informações: 5.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 5.2.2. Identificação (Nome, cargo/função) e forma de contato ((telefone ou e- mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato; 5.2.3. O período de execução do serviço; 5.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 5.2.5. Data da emissão do atestado; e 5.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s). 5.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações 28').
source_page('doc_ocs_132_2023',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 6. ESPECIFICAÇÕES TÉCNICAS 6.1. O BNDES possui 3 (três) ambientes McAfee Web Gateway, conforme pode ser visto na Tabela 1- Ambientes Web Gateway: Tabela 1- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 2 4 16 Produção - PRD 2 12 32 Rede Wifi - PRD Wifi 2 4 4 6.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão 10.2.9. 6.1.2. A autenticação do ambiente PRD Wi-fi é configurado como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory. 6.2. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 e uma máquina virtual McAfee Advanced Threat Defense (ATD) que compõem a solução e que são integrantes do serviço de suporte técnico. A funcionalidade McAfee Advanced Threat Defense (ATD) é considerada parte integrante da solução McAfee Web Gateway contratada e devem ser renovados todos os licenciamentos necessários para o correto funcionamento da solução. 6.3. Os SKUs que constam no cadastro do fabricante da conta do BNDES e são objetos dessa contratação de subscrição para atualização e suporte técnico estão listados no item 1.1.1: 7. SERVIÇO DE SUPORTE TÉCNICO E DIREITO DE ATUALIZAÇÃO 7.1. A prestação do serviço de atualização e suporte técnico abrangerá todos os componentes da solução e deve incluir serviço de suporte técnico oficial da FABRICANTE e o serviço que dá direito a atualização da ferramenta, bem como 29').
source_page('doc_ocs_132_2023',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 acesso às bases de conhecimento do produto. É obrigatória a contratação do serviço de suporte técnico e direito de atualizações oficial junto ao FABRICANTE para todos os componentes da solução. 7.2. São obrigações do serviço de suporte técnico: 7.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades de todos os softwares envolvidos; 7.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente da solução; 7.2.3. resolver quaisquer problemas que limitem ou impeçam o funcionamento; 7.2.4. orientar e acompanhar a execução de procedimentos de instalação, reinstalação e atualização de software do item ofertado; 7.2.5. auxiliar no processo de migração do componente ATD para a nuvem; 7.3. O serviço de suporte técnico contempla que a CONTRATADA deverá acompanhar e orientar a atualização todos os ambientes Web Gateway, ePolicy e ATD. 7.3.1. Excetuando-se o ambiente TST o processo de atualização será realizado fora dos horários de expediente, após às 20h nos dias úteis, aos sábados, domingos e feriados. 7.3.2. O procedimento de atualização deve ser documentado pela CONTRATADA e disponibilizado ao BNDES. 7.4. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana. 7.5. O serviço de suporte técnico poderá ser on site ou remoto, ou seja, deve ser possível, de acordo com a necessidade do BNDES, que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 8, a qualquer hora do dia. 7.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação das máquinas virtuais, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico. 7.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, e e-mail para a abertura dos chamados de suporte técnico. 7.8. Todos os chamados abertos como parte desse serviço deverão ser registrados 30').
source_page('doc_ocs_132_2023',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo: 7.8.1. data e hora em que ocorreu o problema; 7.8.2. data e hora da abertura do chamado; 7.8.3. classificação da gravidade do problema; 7.8.4. descrição do problema; 7.8.5. componentes afetados (quantidade e descrição); 7.8.6. data e hora da resolução do problema (fechamento do chamado). 7.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha. 7.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 7.11. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto da Contratada, para uma estação de trabalho do BNDES, acompanhado por um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico da Contratada para coleta de informações e aplicação de soluções. Esse acesso pode substituir o atendimento presencial em chamados de severidade Crítica (1). 8. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 8.1. O Serviço de suporte técnico deve observar os critérios de níveis de serviço especificados na Tabela 2 - Níveis de serviço: Tabela 2 - Níveis de serviço Tempo para início de Severidade Descrição atendimento Problema grave ou impacto em toda a Crítica (1) 30 minutos empresa. Média (2) Problema com grande impacto. 60 minutos. Baixa (3) Problema menor ou impacto pequeno. 8 horas. 8.2. O cálculo do tempo decorrido dos chamados de severidade crítica (1) é por hora corrida a partir da abertura do chamado, já para os chamados de severidade 31').
source_page('doc_ocs_132_2023',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Média (2) e Baixa (3) é utilizado o horário comercial. 8.2.1. Considera-se horário comercial, aquele compreendido nos dias úteis entre 9h00 e 18h00, no horário de Brasília. Serão considerados apenas feriados nacionais e do estado e município do Rio de Janeiro. 8.3. A Tabela 2 - Níveis de serviço prevê os prazos limites para o início do atendimento. Nos casos de severidade Crítica (1), o atendimento deve ser presencial (on site) ou através de acesso remoto, conforme descrito no item 7.11. No caso de severidade Média (2) e Baixa (3), o atendimento também poderá ser feito via telefone ou e-mail. 8.4. O descumprimento dos prazos estabelecidos para a prestação dos serviços de suporte técnico sujeitará a CONTRATADA a descontos no respectivo valor mensal, por hora que exceda os prazos especificados na Tabela 2 - Níveis de serviço, conforme especificado na Tabela 3 - Percentual de ajuste por hora: Tabela 3 - Percentual de ajuste por hora Severidade Percentual de ajuste Crítica (1) de 5,0% (cinco por cento) Média (2) de 3% (três por cento) Baixa (3) de 1% (um por cento) 8.5. O ajuste estabelecido no item 8.4 será comunicado à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 8.6. Os prazos máximos estipulados na Tabela 2 - Níveis de serviço poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 8.7. A contagem do tempo para início de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 8.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 8.9. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço 32').
source_page('doc_ocs_132_2023',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 não se encontra degradado ou prejudicando as atividades do BNDES. 8.9.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 9. PENALIDADES 9.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 9.1.1. Advertência; 9.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 9.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 9.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 9.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 9.4. O somatório de todas as penalidades aplicadas em razão do item 9.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 9.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 10. PRAZO DE VIGÊNCIA DO CONTRATO 10.1. A vigência do Contrato será de 12 (doze) meses, contados a partir de 25/04/2023 33').
source_page('doc_ocs_132_2023',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses. 11. REAJUSTE 11.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização; 12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 34').
source_page('doc_ocs_132_2023',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 13. ESTIMATIVA DE PREÇOS Suporte Webgateway McAfee Quantidade de usuários (A1) 4.000 Valor mensal unitário do suporte da solução (A2) R$ 2,17 Período em meses 12 R$ Subtotal (A) A = (A1 * A2 )*24 104.160,00 R$ Valor Global da Proposta (A) 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais 35').
source_page('doc_ocs_132_2023',36,'@) BNDES Classificagéo: Documento Ostensivo (Lei n® 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 36').
source_page('doc_ocs_132_2023',37,'n t 0 UT AsouTNet INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 et Fone/Fax: 11 5612 8200 PREGAO ELETRONICO N° 003/2023 - BNDES ANEXO II - PROPOSTA PREGAO ELETRONICO N° 003/2023 — BNDES LICITANTE: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREGO: Rua Mediterraneo, 27, Conj. 11 - Jardim do Mar - Sao Bernardo do Campo/ SP TELEFONE: (11) 5612-8200 E-MAIL: aboutnet@aboutnet.com.br REPRESENTANTE LEGAL: Delson Athayde Alves NACIONALIDADE: Brasileiro ESTADO CIVIL: Pe PROFISSAO: Empresario FUNGAO NA SOCIEDADE: Diretor Financeiro RG: i CPF: ESTABELECIMENTOS VINCULADOS A EXECUCGAO CONTRATUAL (MATRIZ/FILIAL): RAZAO SOCIAL: ABOUTNET INFORMATICA LTDA CNP4J: 07.751.724/0001-16 ENDERECO: Rua Mediterraneo, 27, Conj. 11 - Jardim do Mar - Sao Bernardo do Campo/ SP DESCRICAO DO OBJETO OFERTADO: contratacdo de servicos de subscricao para atualizagao e suporte técnico da solugao de filtro de conteudo web McAfee Web Gateway. porte Webgateway Ex-McAfee (atual Sky Quantidade de usuarios (A1) 4.000 Valor mensal unitario do suporte da solugao (A2) RS 2,17 Perfodo em meses 12 (doze) 12 (doze) Subtotal (A) A = (A1 * A2)*12 RS 104.160,00 Valor Global da Proposta (A) RS- RS 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais O Licitante ABOUTNET INFORMATICA LTDA decliara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condicdes de execugao do objeto, propondo sua execugao pelo valor global de R$ 104.160,00 (Cento e quatro mil, cento e sessenta reais), observado(s) 0(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n° 01/2019, baseada no Acdrdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. RUA MEDITERRANEO, 27, C3. 11 - JD. Do Mar - CEP: 09750-420 - SAo BERNARDO Do Campo - SP').
source_page('doc_ocs_132_2023',38,'aGOUT AsouTNeT INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 \\ I.E. 799.118.325.112 per Fone/Fax: 11 5612 8200 Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante ABOUTNET INFORMATICA LTDA informa que a validade da presente proposta é de 60 (Sessenta) dias. Rio de Janeiro, 24 de abril de 2023. Documento assinado digitalmente br DELSON ATHAYDE ALVES Verifique em https://validar iti. gov.br Delson Athayde Alves CPF: ****Empresa Optante Pelo Simples Nacional***** RUA MEDITERRANEO, 27, C3. 11 - JD. Do Mar - CEP: 09750-420 - SAo BERNARDO Do Campo - SP').
source_page('doc_ocs_132_2023',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem cobertura dos Diligência da Atraso na execução do serviços de Contratada na objeto contratual por Contratada suporte e execução culpa da Contratada. aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato cobertura dos Planejamento próprios do risco Contratada serviços de empresarial. ordinário da atividade suporte. empresarial ou da execução. Cumprimento Risco Atinente pelo BNDES Período sem Ao Tempo da Atraso na execução do das atividades cobertura dos Execução objeto contratual por necessárias a BNDES serviços de culpa do BNDES regular suporte. execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais Aumento do Revisão de como fatos do príncipe, custo do produto BNDES preço. caso fortuito ou de e/ou do serviço. força maior, bem como o retardamento determinado pelo BNDES, que 39').
source_page('doc_ocs_132_2023',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada Contratada. na avaliação da hipótese de incidência tributária. Instrumentos Aumento do financeiros Variação da taxa de custo do produto de proteção Contratada câmbio e/ou do serviço. cambial (hedge). Risco da Elevação dos custos Atividade operacionais para o Empresarial desenvolvimento da atividade empresarial em geral e para a Aumento do Reajuste anual execução do objeto em custo do produto BNDES de preço. particular, tais como e/ou do serviço. aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos Planejamento Contratado na linha anterior, Aumento do empresarial. quando superior ao custo do produto índice de reajuste e/ou do serviço. 40').
source_page('doc_ocs_132_2023',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Geração de Ressarcimento custos , pela Responsabilização do trabalhistas e/ou Contratada, ou BNDES por verbas previdenciários retenção de trabalhistas e Riscos para o BNDES, pagamento e previdenciárias dos Trabalhista e além de compensação Contratada profissionais da Previdenciário eventuais com valores a Contratada alocados na honorários esta devidos, execução do objeto advocatícios, da quantia contratual. multas e verbas despendida sucumbenciais. pelo BNDES. Ressarcimento , Responsabilização do pela BNDES por Contratada, recolhimento indevido ou retenção de Risco em valor menor ou Débito ou pagamento e Tributário maior que o crédito tributário compensação Contratada e Fiscal (não necessário, ou ainda de ou fiscal (não com valores a tributário). ausência de tributário). esta devidos, recolhimento, quando da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 41').
source_page('doc_ocs_132_2023',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ABOUTNET INFORMÁTICA LTDA, com sede em Rua Mediterrâneo 27, Sala 11, Jardim Do Mar, CEP 09750-420, 7075 - SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 132/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
source_page('doc_ocs_132_2023',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 132/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 132/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 132/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 132/2023, a observância do presente Termo, adotando todas 43').
source_page('doc_ocs_132_2023',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 132/2023. DE ACORDO, _______________________________________ RESPONSÁVEL 44').
source_page('doc_ocs_132_2023',45,'Lista de Assinaturas Sistema SMD / Trâmite: 101943').
source_page_extraction_method('doc_ocs_132_2023',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_132_2023',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_132_2023',38,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_132_2023','legal_service_agreement').
instance_of('c132_2023_provider','agent').
instance_of('c132_2023_customer','agent').
contract('contrato_ocs_132_2023').
plays_role('c132_2023_provider','hired_service_provider_role','contrato_ocs_132_2023').
plays_role('c132_2023_customer','service_customer_role','contrato_ocs_132_2023').
contract_metadata('contrato_ocs_132_2023','numero_ocs','132/2023').
contract_metadata_source('contrato_ocs_132_2023','numero_ocs','doc_ocs_132_2023',1).
contract_metadata('contrato_ocs_132_2023','numero_sap','4400005463').
contract_metadata_source('contrato_ocs_132_2023','numero_sap','doc_ocs_132_2023',1).
contract_metadata('contrato_ocs_132_2023','contratado','ABOUTNET INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_132_2023','contratado','doc_ocs_132_2023',1).
contract_metadata('contrato_ocs_132_2023','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_132_2023','contratante','doc_ocs_132_2023',1).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00001','Preambulo','CONTRATO SAP Nº 4400005463').
clause_of('c132_2023_main_00001','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',1,'Preambulo','CONTRATO SAP Nº 4400005463').
contract_source_location('doc_ocs_132_2023',1,pages([1])).
contract_provenance('c132_2023_main_00001','doc_ocs_132_2023',paragraphs([1])).
contract_provenance_page('c132_2023_main_00001','doc_ocs_132_2023',pages([1])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c132_2023_main_00002','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_132_2023',2,pages([1])).
contract_provenance('c132_2023_main_00002','doc_ocs_132_2023',paragraphs([2])).
contract_provenance_page('c132_2023_main_00002','doc_ocs_132_2023',pages([1])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede em Rua Mediterrâneo 27, Sala 11, Jardim Do Mar, CEP 09750-420, 7075 - SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 006/2023 - BNDES, autorizado em 09/03/2023, por intermédio da IP ATI/DESET nº 001/2023, de 28/02/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c132_2023_main_00003','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede em Rua Mediterrâneo 27, Sala 11, Jardim Do Mar, CEP 09750-420, 7075 - SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 006/2023 - BNDES, autorizado em 09/03/2023, por intermédio da IP ATI/DESET nº 001/2023, de 28/02/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_132_2023',3,pages([1])).
contract_provenance('c132_2023_main_00003','doc_ocs_132_2023',paragraphs([3])).
contract_provenance_page('c132_2023_main_00003','doc_ocs_132_2023',pages([1])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de Subscrição para Atualização e Suporte Técnico da solução de filtro de conteúdo web McAfee Web Gateway, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 006/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c132_2023_main_00004','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de Subscrição para Atualização e Suporte Técnico da solução de filtro de conteúdo web McAfee Web Gateway, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 006/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_132_2023',4,pages([2])).
contract_provenance('c132_2023_main_00004','doc_ocs_132_2023',paragraphs([4])).
contract_provenance_page('c132_2023_main_00004','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 25/04/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c132_2023_main_00005','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 25/04/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_132_2023',5,pages([2])).
contract_provenance('c132_2023_main_00005','doc_ocs_132_2023',paragraphs([5])).
contract_provenance_page('c132_2023_main_00005','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c132_2023_main_00006','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_132_2023',6,pages([2])).
contract_provenance('c132_2023_main_00006','doc_ocs_132_2023',paragraphs([6])).
contract_provenance_page('c132_2023_main_00006','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c132_2023_main_00007','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_132_2023',7,pages([2])).
contract_provenance('c132_2023_main_00007','doc_ocs_132_2023',paragraphs([7])).
contract_provenance_page('c132_2023_main_00007','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c132_2023_main_00008','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_132_2023',8,pages([2])).
contract_provenance('c132_2023_main_00008','doc_ocs_132_2023',paragraphs([8])).
contract_provenance_page('c132_2023_main_00008','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c132_2023_main_00009','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_132_2023',9,pages([2])).
contract_provenance('c132_2023_main_00009','doc_ocs_132_2023',paragraphs([9])).
contract_provenance_page('c132_2023_main_00009','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c132_2023_main_00010','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_132_2023',10,pages([3])).
contract_provenance('c132_2023_main_00010','doc_ocs_132_2023',paragraphs([10])).
contract_provenance_page('c132_2023_main_00010','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c132_2023_main_00011','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_132_2023',11,pages([3])).
contract_provenance('c132_2023_main_00011','doc_ocs_132_2023',paragraphs([11])).
contract_provenance_page('c132_2023_main_00011','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c132_2023_main_00012','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_132_2023',12,pages([3])).
contract_provenance('c132_2023_main_00012','doc_ocs_132_2023',paragraphs([12])).
contract_provenance_page('c132_2023_main_00012','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c132_2023_main_00013','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_132_2023',13,pages([3])).
contract_provenance('c132_2023_main_00013','doc_ocs_132_2023',paragraphs([13])).
contract_provenance_page('c132_2023_main_00013','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 104.160,00 (cento e quatro mil, cento e sessenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c132_2023_main_00014','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 104.160,00 (cento e quatro mil, cento e sessenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_132_2023',14,pages([3])).
contract_provenance('c132_2023_main_00014','doc_ocs_132_2023',paragraphs([14])).
contract_provenance_page('c132_2023_main_00014','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c132_2023_main_00015','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_132_2023',15,pages([3])).
contract_provenance('c132_2023_main_00015','doc_ocs_132_2023',paragraphs([15])).
contract_provenance_page('c132_2023_main_00015','doc_ocs_132_2023',pages([3])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c132_2023_main_00016','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_132_2023',16,pages([4])).
contract_provenance('c132_2023_main_00016','doc_ocs_132_2023',paragraphs([16])).
contract_provenance_page('c132_2023_main_00016','doc_ocs_132_2023',pages([4])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c132_2023_main_00017','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_132_2023',17,pages([4])).
contract_provenance('c132_2023_main_00017','doc_ocs_132_2023',paragraphs([17])).
contract_provenance_page('c132_2023_main_00017','doc_ocs_132_2023',pages([4])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c132_2023_main_00018','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_132_2023',18,pages([4])).
contract_provenance('c132_2023_main_00018','doc_ocs_132_2023',paragraphs([18])).
contract_provenance_page('c132_2023_main_00018','doc_ocs_132_2023',pages([4])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c132_2023_main_00019','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_132_2023',19,pages([4])).
contract_provenance('c132_2023_main_00019','doc_ocs_132_2023',paragraphs([19])).
contract_provenance_page('c132_2023_main_00019','doc_ocs_132_2023',pages([4])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c132_2023_main_00020','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_132_2023',20,pages([4])).
contract_provenance('c132_2023_main_00020','doc_ocs_132_2023',paragraphs([20])).
contract_provenance_page('c132_2023_main_00020','doc_ocs_132_2023',pages([4])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c132_2023_main_00021','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_132_2023',21,pages([5])).
contract_provenance('c132_2023_main_00021','doc_ocs_132_2023',paragraphs([21])).
contract_provenance_page('c132_2023_main_00021','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c132_2023_main_00022','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_132_2023',22,pages([5])).
contract_provenance('c132_2023_main_00022','doc_ocs_132_2023',paragraphs([22])).
contract_provenance_page('c132_2023_main_00022','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c132_2023_main_00023','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_132_2023',23,pages([5])).
contract_provenance('c132_2023_main_00023','doc_ocs_132_2023',paragraphs([23])).
contract_provenance_page('c132_2023_main_00023','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c132_2023_main_00024','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_132_2023',24,pages([5])).
contract_provenance('c132_2023_main_00024','doc_ocs_132_2023',paragraphs([24])).
contract_provenance_page('c132_2023_main_00024','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c132_2023_main_00025','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_132_2023',25,pages([5])).
contract_provenance('c132_2023_main_00025','doc_ocs_132_2023',paragraphs([25])).
contract_provenance_page('c132_2023_main_00025','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c132_2023_main_00026','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_132_2023',26,pages([5])).
contract_provenance('c132_2023_main_00026','doc_ocs_132_2023',paragraphs([26])).
contract_provenance_page('c132_2023_main_00026','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c132_2023_main_00027','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_132_2023',27,pages([5])).
contract_provenance('c132_2023_main_00027','doc_ocs_132_2023',paragraphs([27])).
contract_provenance_page('c132_2023_main_00027','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c132_2023_main_00028','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_132_2023',28,pages([5])).
contract_provenance('c132_2023_main_00028','doc_ocs_132_2023',paragraphs([28])).
contract_provenance_page('c132_2023_main_00028','doc_ocs_132_2023',pages([5])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c132_2023_main_00029','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_132_2023',29,pages([6])).
contract_provenance('c132_2023_main_00029','doc_ocs_132_2023',paragraphs([29])).
contract_provenance_page('c132_2023_main_00029','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c132_2023_main_00030','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_132_2023',30,pages([6])).
contract_provenance('c132_2023_main_00030','doc_ocs_132_2023',paragraphs([30])).
contract_provenance_page('c132_2023_main_00030','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c132_2023_main_00031','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_132_2023',31,pages([6])).
contract_provenance('c132_2023_main_00031','doc_ocs_132_2023',paragraphs([31])).
contract_provenance_page('c132_2023_main_00031','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c132_2023_main_00032','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_132_2023',32,pages([6])).
contract_provenance('c132_2023_main_00032','doc_ocs_132_2023',paragraphs([32])).
contract_provenance_page('c132_2023_main_00032','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c132_2023_main_00033','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_132_2023',33,pages([6])).
contract_provenance('c132_2023_main_00033','doc_ocs_132_2023',paragraphs([33])).
contract_provenance_page('c132_2023_main_00033','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c132_2023_main_00034','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_132_2023',34,pages([6])).
contract_provenance('c132_2023_main_00034','doc_ocs_132_2023',paragraphs([34])).
contract_provenance_page('c132_2023_main_00034','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c132_2023_main_00035','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_132_2023',35,pages([6])).
contract_provenance('c132_2023_main_00035','doc_ocs_132_2023',paragraphs([35])).
contract_provenance_page('c132_2023_main_00035','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c132_2023_main_00036','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_132_2023',36,pages([6])).
contract_provenance('c132_2023_main_00036','doc_ocs_132_2023',paragraphs([36])).
contract_provenance_page('c132_2023_main_00036','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c132_2023_main_00037','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_132_2023',37,pages([6])).
contract_provenance('c132_2023_main_00037','doc_ocs_132_2023',paragraphs([37])).
contract_provenance_page('c132_2023_main_00037','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c132_2023_main_00038','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_132_2023',38,pages([6])).
contract_provenance('c132_2023_main_00038','doc_ocs_132_2023',paragraphs([38])).
contract_provenance_page('c132_2023_main_00038','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c132_2023_main_00039','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_132_2023',39,pages([6])).
contract_provenance('c132_2023_main_00039','doc_ocs_132_2023',paragraphs([39])).
contract_provenance_page('c132_2023_main_00039','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c132_2023_main_00040','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_132_2023',40,pages([6])).
contract_provenance('c132_2023_main_00040','doc_ocs_132_2023',paragraphs([40])).
contract_provenance_page('c132_2023_main_00040','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c132_2023_main_00041','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_132_2023',41,pages([6])).
contract_provenance('c132_2023_main_00041','doc_ocs_132_2023',paragraphs([41])).
contract_provenance_page('c132_2023_main_00041','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
clause_of('c132_2023_main_00042','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
contract_source_location('doc_ocs_132_2023',42,pages([6])).
contract_provenance('c132_2023_main_00042','doc_ocs_132_2023',paragraphs([42])).
contract_provenance_page('c132_2023_main_00042','doc_ocs_132_2023',pages([6])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c132_2023_main_00043','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',43,'CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_132_2023',43,pages([7])).
contract_provenance('c132_2023_main_00043','doc_ocs_132_2023',paragraphs([43])).
contract_provenance_page('c132_2023_main_00043','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c132_2023_main_00044','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_132_2023',44,pages([7])).
contract_provenance('c132_2023_main_00044','doc_ocs_132_2023',paragraphs([44])).
contract_provenance_page('c132_2023_main_00044','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c132_2023_main_00045','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_132_2023',45,pages([7])).
contract_provenance('c132_2023_main_00045','doc_ocs_132_2023',paragraphs([45])).
contract_provenance_page('c132_2023_main_00045','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c132_2023_main_00046','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_132_2023',46,pages([7])).
contract_provenance('c132_2023_main_00046','doc_ocs_132_2023',paragraphs([46])).
contract_provenance_page('c132_2023_main_00046','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c132_2023_main_00047','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_132_2023',47,pages([7])).
contract_provenance('c132_2023_main_00047','doc_ocs_132_2023',paragraphs([47])).
contract_provenance_page('c132_2023_main_00047','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c132_2023_main_00048','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_132_2023',48,pages([7])).
contract_provenance('c132_2023_main_00048','doc_ocs_132_2023',paragraphs([48])).
contract_provenance_page('c132_2023_main_00048','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c132_2023_main_00049','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_132_2023',49,pages([7])).
contract_provenance('c132_2023_main_00049','doc_ocs_132_2023',paragraphs([49])).
contract_provenance_page('c132_2023_main_00049','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c132_2023_main_00050','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_132_2023',50,pages([7])).
contract_provenance('c132_2023_main_00050','doc_ocs_132_2023',paragraphs([50])).
contract_provenance_page('c132_2023_main_00050','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c132_2023_main_00051','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_132_2023',51,pages([7])).
contract_provenance('c132_2023_main_00051','doc_ocs_132_2023',paragraphs([51])).
contract_provenance_page('c132_2023_main_00051','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
clause_of('c132_2023_main_00052','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
contract_source_location('doc_ocs_132_2023',52,pages([7])).
contract_provenance('c132_2023_main_00052','doc_ocs_132_2023',paragraphs([52])).
contract_provenance_page('c132_2023_main_00052','doc_ocs_132_2023',pages([7])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c132_2023_main_00053','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',53,'CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_132_2023',53,pages([8])).
contract_provenance('c132_2023_main_00053','doc_ocs_132_2023',paragraphs([53])).
contract_provenance_page('c132_2023_main_00053','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c132_2023_main_00054','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_132_2023',54,pages([8])).
contract_provenance('c132_2023_main_00054','doc_ocs_132_2023',paragraphs([54])).
contract_provenance_page('c132_2023_main_00054','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c132_2023_main_00055','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_132_2023',55,pages([8])).
contract_provenance('c132_2023_main_00055','doc_ocs_132_2023',paragraphs([55])).
contract_provenance_page('c132_2023_main_00055','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 24/04/2023, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c132_2023_main_00056','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 24/04/2023, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_132_2023',56,pages([8])).
contract_provenance('c132_2023_main_00056','doc_ocs_132_2023',paragraphs([56])).
contract_provenance_page('c132_2023_main_00056','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c132_2023_main_00057','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_132_2023',57,pages([8])).
contract_provenance('c132_2023_main_00057','doc_ocs_132_2023',paragraphs([57])).
contract_provenance_page('c132_2023_main_00057','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c132_2023_main_00058','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_132_2023',58,pages([8])).
contract_provenance('c132_2023_main_00058','doc_ocs_132_2023',paragraphs([58])).
contract_provenance_page('c132_2023_main_00058','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
clause_of('c132_2023_main_00059','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
contract_source_location('doc_ocs_132_2023',59,pages([8])).
contract_provenance('c132_2023_main_00059','doc_ocs_132_2023',paragraphs([59])).
contract_provenance_page('c132_2023_main_00059','doc_ocs_132_2023',pages([8])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c132_2023_main_00060','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_132_2023',60,pages([9])).
contract_provenance('c132_2023_main_00060','doc_ocs_132_2023',paragraphs([60])).
contract_provenance_page('c132_2023_main_00060','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c132_2023_main_00061','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_132_2023',61,pages([9])).
contract_provenance('c132_2023_main_00061','doc_ocs_132_2023',paragraphs([61])).
contract_provenance_page('c132_2023_main_00061','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c132_2023_main_00062','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_132_2023',62,pages([9])).
contract_provenance('c132_2023_main_00062','doc_ocs_132_2023',paragraphs([62])).
contract_provenance_page('c132_2023_main_00062','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c132_2023_main_00063','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_132_2023',63,pages([9])).
contract_provenance('c132_2023_main_00063','doc_ocs_132_2023',paragraphs([63])).
contract_provenance_page('c132_2023_main_00063','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c132_2023_main_00064','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_132_2023',64,pages([9])).
contract_provenance('c132_2023_main_00064','doc_ocs_132_2023',paragraphs([64])).
contract_provenance_page('c132_2023_main_00064','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c132_2023_main_00065','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_132_2023',65,pages([9])).
contract_provenance('c132_2023_main_00065','doc_ocs_132_2023',paragraphs([65])).
contract_provenance_page('c132_2023_main_00065','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c132_2023_main_00066','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_132_2023',66,pages([9])).
contract_provenance('c132_2023_main_00066','doc_ocs_132_2023',paragraphs([66])).
contract_provenance_page('c132_2023_main_00066','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c132_2023_main_00067','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_132_2023',67,pages([9])).
contract_provenance('c132_2023_main_00067','doc_ocs_132_2023',paragraphs([67])).
contract_provenance_page('c132_2023_main_00067','doc_ocs_132_2023',pages([9])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c132_2023_main_00068','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_132_2023',68,pages([10])).
contract_provenance('c132_2023_main_00068','doc_ocs_132_2023',paragraphs([68])).
contract_provenance_page('c132_2023_main_00068','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c132_2023_main_00069','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_132_2023',69,pages([10])).
contract_provenance('c132_2023_main_00069','doc_ocs_132_2023',paragraphs([69])).
contract_provenance_page('c132_2023_main_00069','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c132_2023_main_00070','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_132_2023',70,pages([10])).
contract_provenance('c132_2023_main_00070','doc_ocs_132_2023',paragraphs([70])).
contract_provenance_page('c132_2023_main_00070','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c132_2023_main_00071','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_132_2023',71,pages([10])).
contract_provenance('c132_2023_main_00071','doc_ocs_132_2023',paragraphs([71])).
contract_provenance_page('c132_2023_main_00071','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c132_2023_main_00072','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_132_2023',72,pages([10])).
contract_provenance('c132_2023_main_00072','doc_ocs_132_2023',paragraphs([72])).
contract_provenance_page('c132_2023_main_00072','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c132_2023_main_00073','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_132_2023',73,pages([10])).
contract_provenance('c132_2023_main_00073','doc_ocs_132_2023',paragraphs([73])).
contract_provenance_page('c132_2023_main_00073','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c132_2023_main_00074','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_132_2023',74,pages([10])).
contract_provenance('c132_2023_main_00074','doc_ocs_132_2023',paragraphs([74])).
contract_provenance_page('c132_2023_main_00074','doc_ocs_132_2023',pages([10])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c132_2023_main_00075','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_132_2023',75,pages([11])).
contract_provenance('c132_2023_main_00075','doc_ocs_132_2023',paragraphs([75])).
contract_provenance_page('c132_2023_main_00075','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c132_2023_main_00076','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_132_2023',76,pages([11])).
contract_provenance('c132_2023_main_00076','doc_ocs_132_2023',paragraphs([76])).
contract_provenance_page('c132_2023_main_00076','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c132_2023_main_00077','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_132_2023',77,pages([11])).
contract_provenance('c132_2023_main_00077','doc_ocs_132_2023',paragraphs([77])).
contract_provenance_page('c132_2023_main_00077','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c132_2023_main_00078','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_132_2023',78,pages([11])).
contract_provenance('c132_2023_main_00078','doc_ocs_132_2023',paragraphs([78])).
contract_provenance_page('c132_2023_main_00078','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c132_2023_main_00079','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_132_2023',79,pages([11])).
contract_provenance('c132_2023_main_00079','doc_ocs_132_2023',paragraphs([79])).
contract_provenance_page('c132_2023_main_00079','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c132_2023_main_00080','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_132_2023',80,pages([11])).
contract_provenance('c132_2023_main_00080','doc_ocs_132_2023',paragraphs([80])).
contract_provenance_page('c132_2023_main_00080','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c132_2023_main_00081','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_132_2023',81,pages([11])).
contract_provenance('c132_2023_main_00081','doc_ocs_132_2023',paragraphs([81])).
contract_provenance_page('c132_2023_main_00081','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c132_2023_main_00082','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_132_2023',82,pages([11])).
contract_provenance('c132_2023_main_00082','doc_ocs_132_2023',paragraphs([82])).
contract_provenance_page('c132_2023_main_00082','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c132_2023_main_00083','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_132_2023',83,pages([11])).
contract_provenance('c132_2023_main_00083','doc_ocs_132_2023',paragraphs([83])).
contract_provenance_page('c132_2023_main_00083','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c132_2023_main_00084','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_132_2023',84,pages([11])).
contract_provenance('c132_2023_main_00084','doc_ocs_132_2023',paragraphs([84])).
contract_provenance_page('c132_2023_main_00084','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c132_2023_main_00085','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_132_2023',85,pages([11])).
contract_provenance('c132_2023_main_00085','doc_ocs_132_2023',paragraphs([85])).
contract_provenance_page('c132_2023_main_00085','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de').
clause_of('c132_2023_main_00086','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de').
contract_source_location('doc_ocs_132_2023',86,pages([11])).
contract_provenance('c132_2023_main_00086','doc_ocs_132_2023',paragraphs([86])).
contract_provenance_page('c132_2023_main_00086','doc_ocs_132_2023',pages([11])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c132_2023_main_00087','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_132_2023',87,pages([12])).
contract_provenance('c132_2023_main_00087','doc_ocs_132_2023',paragraphs([87])).
contract_provenance_page('c132_2023_main_00087','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c132_2023_main_00088','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_132_2023',88,pages([12])).
contract_provenance('c132_2023_main_00088','doc_ocs_132_2023',paragraphs([88])).
contract_provenance_page('c132_2023_main_00088','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c132_2023_main_00089','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_132_2023',89,pages([12])).
contract_provenance('c132_2023_main_00089','doc_ocs_132_2023',paragraphs([89])).
contract_provenance_page('c132_2023_main_00089','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c132_2023_main_00090','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_132_2023',90,pages([12])).
contract_provenance('c132_2023_main_00090','doc_ocs_132_2023',paragraphs([90])).
contract_provenance_page('c132_2023_main_00090','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00091','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c132_2023_main_00091','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',91,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_132_2023',91,pages([12])).
contract_provenance('c132_2023_main_00091','doc_ocs_132_2023',paragraphs([91])).
contract_provenance_page('c132_2023_main_00091','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00092','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c132_2023_main_00092','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',92,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_132_2023',92,pages([12])).
contract_provenance('c132_2023_main_00092','doc_ocs_132_2023',paragraphs([92])).
contract_provenance_page('c132_2023_main_00092','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00093','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c132_2023_main_00093','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',93,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_132_2023',93,pages([12])).
contract_provenance('c132_2023_main_00093','doc_ocs_132_2023',paragraphs([93])).
contract_provenance_page('c132_2023_main_00093','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00094','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c132_2023_main_00094','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',94,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_132_2023',94,pages([12])).
contract_provenance('c132_2023_main_00094','doc_ocs_132_2023',paragraphs([94])).
contract_provenance_page('c132_2023_main_00094','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00095','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o').
clause_of('c132_2023_main_00095','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',95,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o').
contract_source_location('doc_ocs_132_2023',95,pages([12])).
contract_provenance('c132_2023_main_00095','doc_ocs_132_2023',paragraphs([95])).
contract_provenance_page('c132_2023_main_00095','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00096','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c132_2023_main_00096','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',96,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_132_2023',96,pages([13])).
contract_provenance('c132_2023_main_00096','doc_ocs_132_2023',paragraphs([96])).
contract_provenance_page('c132_2023_main_00096','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00097','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c132_2023_main_00097','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',97,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_132_2023',97,pages([13])).
contract_provenance('c132_2023_main_00097','doc_ocs_132_2023',paragraphs([97])).
contract_provenance_page('c132_2023_main_00097','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00098','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c132_2023_main_00098','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',98,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_132_2023',98,pages([13])).
contract_provenance('c132_2023_main_00098','doc_ocs_132_2023',paragraphs([98])).
contract_provenance_page('c132_2023_main_00098','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00099','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c132_2023_main_00099','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',99,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_132_2023',99,pages([13])).
contract_provenance('c132_2023_main_00099','doc_ocs_132_2023',paragraphs([99])).
contract_provenance_page('c132_2023_main_00099','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00100','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c132_2023_main_00100','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',100,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_132_2023',100,pages([13])).
contract_provenance('c132_2023_main_00100','doc_ocs_132_2023',paragraphs([100])).
contract_provenance_page('c132_2023_main_00100','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00101','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c132_2023_main_00101','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',101,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_132_2023',101,pages([13])).
contract_provenance('c132_2023_main_00101','doc_ocs_132_2023',paragraphs([101])).
contract_provenance_page('c132_2023_main_00101','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00102','CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c132_2023_main_00102','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',102,'CLÁUSULA DÉCIMA PRIMEIRA– CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_132_2023',102,pages([13])).
contract_provenance('c132_2023_main_00102','doc_ocs_132_2023',paragraphs([102])).
contract_provenance_page('c132_2023_main_00102','doc_ocs_132_2023',pages([13])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00103','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c132_2023_main_00103','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',103,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_132_2023',103,pages([14])).
contract_provenance('c132_2023_main_00103','doc_ocs_132_2023',paragraphs([103])).
contract_provenance_page('c132_2023_main_00103','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c132_2023_main_00104','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_132_2023',104,pages([14])).
contract_provenance('c132_2023_main_00104','doc_ocs_132_2023',paragraphs([104])).
contract_provenance_page('c132_2023_main_00104','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00105','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c132_2023_main_00105','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',105,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_132_2023',105,pages([14])).
contract_provenance('c132_2023_main_00105','doc_ocs_132_2023',paragraphs([105])).
contract_provenance_page('c132_2023_main_00105','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c132_2023_main_00106','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_132_2023',106,pages([14])).
contract_provenance('c132_2023_main_00106','doc_ocs_132_2023',paragraphs([106])).
contract_provenance_page('c132_2023_main_00106','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c132_2023_main_00107','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_132_2023',107,pages([14])).
contract_provenance('c132_2023_main_00107','doc_ocs_132_2023',paragraphs([107])).
contract_provenance_page('c132_2023_main_00107','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c132_2023_main_00108','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_132_2023',108,pages([14])).
contract_provenance('c132_2023_main_00108','doc_ocs_132_2023',paragraphs([108])).
contract_provenance_page('c132_2023_main_00108','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00109','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c132_2023_main_00109','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',109,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_132_2023',109,pages([14])).
contract_provenance('c132_2023_main_00109','doc_ocs_132_2023',paragraphs([109])).
contract_provenance_page('c132_2023_main_00109','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00110','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das').
clause_of('c132_2023_main_00110','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',110,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das').
contract_source_location('doc_ocs_132_2023',110,pages([15])).
contract_provenance('c132_2023_main_00110','doc_ocs_132_2023',paragraphs([110])).
contract_provenance_page('c132_2023_main_00110','doc_ocs_132_2023',pages([15])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00111','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c132_2023_main_00111','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',111,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_132_2023',111,pages([16])).
contract_provenance('c132_2023_main_00111','doc_ocs_132_2023',paragraphs([111])).
contract_provenance_page('c132_2023_main_00111','doc_ocs_132_2023',pages([16])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00112','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c132_2023_main_00112','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',112,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_132_2023',112,pages([16])).
contract_provenance('c132_2023_main_00112','doc_ocs_132_2023',paragraphs([112])).
contract_provenance_page('c132_2023_main_00112','doc_ocs_132_2023',pages([16])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a').
clause_of('c132_2023_main_00113','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a').
contract_source_location('doc_ocs_132_2023',113,pages([16])).
contract_provenance('c132_2023_main_00113','doc_ocs_132_2023',paragraphs([113])).
contract_provenance_page('c132_2023_main_00113','doc_ocs_132_2023',pages([16])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c132_2023_main_00114','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_132_2023',114,pages([17])).
contract_provenance('c132_2023_main_00114','doc_ocs_132_2023',paragraphs([114])).
contract_provenance_page('c132_2023_main_00114','doc_ocs_132_2023',pages([17])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00115','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c132_2023_main_00115','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',115,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_132_2023',115,pages([17])).
contract_provenance('c132_2023_main_00115','doc_ocs_132_2023',paragraphs([115])).
contract_provenance_page('c132_2023_main_00115','doc_ocs_132_2023',pages([17])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c132_2023_main_00116','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_132_2023',116,pages([17])).
contract_provenance('c132_2023_main_00116','doc_ocs_132_2023',paragraphs([116])).
contract_provenance_page('c132_2023_main_00116','doc_ocs_132_2023',pages([17])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c132_2023_main_00117','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_132_2023',117,pages([17])).
contract_provenance('c132_2023_main_00117','doc_ocs_132_2023',paragraphs([117])).
contract_provenance_page('c132_2023_main_00117','doc_ocs_132_2023',pages([17])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c132_2023_main_00118','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_132_2023',118,pages([17])).
contract_provenance('c132_2023_main_00118','doc_ocs_132_2023',paragraphs([118])).
contract_provenance_page('c132_2023_main_00118','doc_ocs_132_2023',pages([17])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00119','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c132_2023_main_00119','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',119,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_132_2023',119,pages([18])).
contract_provenance('c132_2023_main_00119','doc_ocs_132_2023',paragraphs([119])).
contract_provenance_page('c132_2023_main_00119','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00120','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c132_2023_main_00120','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',120,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_132_2023',120,pages([18])).
contract_provenance('c132_2023_main_00120','doc_ocs_132_2023',paragraphs([120])).
contract_provenance_page('c132_2023_main_00120','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00121','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c132_2023_main_00121','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',121,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_132_2023',121,pages([18])).
contract_provenance('c132_2023_main_00121','doc_ocs_132_2023',paragraphs([121])).
contract_provenance_page('c132_2023_main_00121','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00122','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substitutos do Gestor do Contrato, para atuarem em sua eventual ausência, Danilo Michalczuk Taveira e Gedir Fabiano de Moraes Goncalves;').
clause_of('c132_2023_main_00122','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',122,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substitutos do Gestor do Contrato, para atuarem em sua eventual ausência, Danilo Michalczuk Taveira e Gedir Fabiano de Moraes Goncalves;').
contract_source_location('doc_ocs_132_2023',122,pages([18])).
contract_provenance('c132_2023_main_00122','doc_ocs_132_2023',paragraphs([122])).
contract_provenance_page('c132_2023_main_00122','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00123','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c132_2023_main_00123','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',123,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_132_2023',123,pages([18])).
contract_provenance('c132_2023_main_00123','doc_ocs_132_2023',paragraphs([123])).
contract_provenance_page('c132_2023_main_00123','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00124','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c132_2023_main_00124','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',124,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_132_2023',124,pages([18])).
contract_provenance('c132_2023_main_00124','doc_ocs_132_2023',paragraphs([124])).
contract_provenance_page('c132_2023_main_00124','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00125','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c132_2023_main_00125','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',125,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_132_2023',125,pages([18])).
contract_provenance('c132_2023_main_00125','doc_ocs_132_2023',paragraphs([125])).
contract_provenance_page('c132_2023_main_00125','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00126','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c132_2023_main_00126','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',126,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_132_2023',126,pages([18])).
contract_provenance('c132_2023_main_00126','doc_ocs_132_2023',paragraphs([126])).
contract_provenance_page('c132_2023_main_00126','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00127','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c132_2023_main_00127','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',127,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_132_2023',127,pages([18])).
contract_provenance('c132_2023_main_00127','doc_ocs_132_2023',paragraphs([127])).
contract_provenance_page('c132_2023_main_00127','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00128','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou').
clause_of('c132_2023_main_00128','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',128,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou').
contract_source_location('doc_ocs_132_2023',128,pages([18])).
contract_provenance('c132_2023_main_00128','doc_ocs_132_2023',paragraphs([128])).
contract_provenance_page('c132_2023_main_00128','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00129','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c132_2023_main_00129','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',129,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_132_2023',129,pages([19])).
contract_provenance('c132_2023_main_00129','doc_ocs_132_2023',paragraphs([129])).
contract_provenance_page('c132_2023_main_00129','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00130','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c132_2023_main_00130','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',130,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_132_2023',130,pages([19])).
contract_provenance('c132_2023_main_00130','doc_ocs_132_2023',paragraphs([130])).
contract_provenance_page('c132_2023_main_00130','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00131','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c132_2023_main_00131','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',131,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_132_2023',131,pages([19])).
contract_provenance('c132_2023_main_00131','doc_ocs_132_2023',paragraphs([131])).
contract_provenance_page('c132_2023_main_00131','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00132','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c132_2023_main_00132','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',132,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_132_2023',132,pages([19])).
contract_provenance('c132_2023_main_00132','doc_ocs_132_2023',paragraphs([132])).
contract_provenance_page('c132_2023_main_00132','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00133','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c132_2023_main_00133','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',133,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_132_2023',133,pages([19])).
contract_provenance('c132_2023_main_00133','doc_ocs_132_2023',paragraphs([133])).
contract_provenance_page('c132_2023_main_00133','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00134','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c132_2023_main_00134','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',134,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_132_2023',134,pages([19])).
contract_provenance('c132_2023_main_00134','doc_ocs_132_2023',paragraphs([134])).
contract_provenance_page('c132_2023_main_00134','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00135','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c132_2023_main_00135','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',135,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_132_2023',135,pages([19])).
contract_provenance('c132_2023_main_00135','doc_ocs_132_2023',paragraphs([135])).
contract_provenance_page('c132_2023_main_00135','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00136','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c132_2023_main_00136','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',136,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_132_2023',136,pages([19])).
contract_provenance('c132_2023_main_00136','doc_ocs_132_2023',paragraphs([136])).
contract_provenance_page('c132_2023_main_00136','doc_ocs_132_2023',pages([19])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00137','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c132_2023_main_00137','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',137,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_132_2023',137,pages([20])).
contract_provenance('c132_2023_main_00137','doc_ocs_132_2023',paragraphs([137])).
contract_provenance_page('c132_2023_main_00137','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00138','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c132_2023_main_00138','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',138,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_132_2023',138,pages([20])).
contract_provenance('c132_2023_main_00138','doc_ocs_132_2023',paragraphs([138])).
contract_provenance_page('c132_2023_main_00138','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00139','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c132_2023_main_00139','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',139,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_132_2023',139,pages([20])).
contract_provenance('c132_2023_main_00139','doc_ocs_132_2023',paragraphs([139])).
contract_provenance_page('c132_2023_main_00139','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00140','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c132_2023_main_00140','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',140,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_132_2023',140,pages([20])).
contract_provenance('c132_2023_main_00140','doc_ocs_132_2023',paragraphs([140])).
contract_provenance_page('c132_2023_main_00140','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00141','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c132_2023_main_00141','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',141,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_132_2023',141,pages([20])).
contract_provenance('c132_2023_main_00141','doc_ocs_132_2023',paragraphs([141])).
contract_provenance_page('c132_2023_main_00141','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00142','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c132_2023_main_00142','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',142,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_132_2023',142,pages([20])).
contract_provenance('c132_2023_main_00142','doc_ocs_132_2023',paragraphs([142])).
contract_provenance_page('c132_2023_main_00142','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00143','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c132_2023_main_00143','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',143,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_132_2023',143,pages([20])).
contract_provenance('c132_2023_main_00143','doc_ocs_132_2023',paragraphs([143])).
contract_provenance_page('c132_2023_main_00143','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00144','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c132_2023_main_00144','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',144,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_132_2023',144,pages([20])).
contract_provenance('c132_2023_main_00144','doc_ocs_132_2023',paragraphs([144])).
contract_provenance_page('c132_2023_main_00144','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00145','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c132_2023_main_00145','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',145,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_132_2023',145,pages([20])).
contract_provenance('c132_2023_main_00145','doc_ocs_132_2023',paragraphs([145])).
contract_provenance_page('c132_2023_main_00145','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00146','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c132_2023_main_00146','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',146,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_132_2023',146,pages([20])).
contract_provenance('c132_2023_main_00146','doc_ocs_132_2023',paragraphs([146])).
contract_provenance_page('c132_2023_main_00146','doc_ocs_132_2023',pages([20])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00147','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c132_2023_main_00147','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',147,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_132_2023',147,pages([21])).
contract_provenance('c132_2023_main_00147','doc_ocs_132_2023',paragraphs([147])).
contract_provenance_page('c132_2023_main_00147','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00148','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c132_2023_main_00148','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',148,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_132_2023',148,pages([21])).
contract_provenance('c132_2023_main_00148','doc_ocs_132_2023',paragraphs([148])).
contract_provenance_page('c132_2023_main_00148','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00149','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c132_2023_main_00149','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',149,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_132_2023',149,pages([21])).
contract_provenance('c132_2023_main_00149','doc_ocs_132_2023',paragraphs([149])).
contract_provenance_page('c132_2023_main_00149','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00150','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c132_2023_main_00150','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',150,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_132_2023',150,pages([21])).
contract_provenance('c132_2023_main_00150','doc_ocs_132_2023',paragraphs([150])).
contract_provenance_page('c132_2023_main_00150','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00151','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c132_2023_main_00151','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',151,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_132_2023',151,pages([21])).
contract_provenance('c132_2023_main_00151','doc_ocs_132_2023',paragraphs([151])).
contract_provenance_page('c132_2023_main_00151','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00152','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c132_2023_main_00152','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',152,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_132_2023',152,pages([21])).
contract_provenance('c132_2023_main_00152','doc_ocs_132_2023',paragraphs([152])).
contract_provenance_page('c132_2023_main_00152','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00153','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c132_2023_main_00153','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',153,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_132_2023',153,pages([21])).
contract_provenance('c132_2023_main_00153','doc_ocs_132_2023',paragraphs([153])).
contract_provenance_page('c132_2023_main_00153','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00154','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c132_2023_main_00154','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',154,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_132_2023',154,pages([21])).
contract_provenance('c132_2023_main_00154','doc_ocs_132_2023',paragraphs([154])).
contract_provenance_page('c132_2023_main_00154','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00155','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c132_2023_main_00155','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',155,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_132_2023',155,pages([21])).
contract_provenance('c132_2023_main_00155','doc_ocs_132_2023',paragraphs([155])).
contract_provenance_page('c132_2023_main_00155','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00156','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c132_2023_main_00156','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',156,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_132_2023',156,pages([21])).
contract_provenance('c132_2023_main_00156','doc_ocs_132_2023',paragraphs([156])).
contract_provenance_page('c132_2023_main_00156','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00157','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem').
clause_of('c132_2023_main_00157','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',157,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem').
contract_source_location('doc_ocs_132_2023',157,pages([21])).
contract_provenance('c132_2023_main_00157','doc_ocs_132_2023',paragraphs([157])).
contract_provenance_page('c132_2023_main_00157','doc_ocs_132_2023',pages([21])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00158','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c132_2023_main_00158','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',158,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_132_2023',158,pages([22])).
contract_provenance('c132_2023_main_00158','doc_ocs_132_2023',paragraphs([158])).
contract_provenance_page('c132_2023_main_00158','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00159','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c132_2023_main_00159','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',159,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_132_2023',159,pages([22])).
contract_provenance('c132_2023_main_00159','doc_ocs_132_2023',paragraphs([159])).
contract_provenance_page('c132_2023_main_00159','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00160','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c132_2023_main_00160','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',160,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_132_2023',160,pages([22])).
contract_provenance('c132_2023_main_00160','doc_ocs_132_2023',paragraphs([160])).
contract_provenance_page('c132_2023_main_00160','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00161','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c132_2023_main_00161','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',161,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_132_2023',161,pages([22])).
contract_provenance('c132_2023_main_00161','doc_ocs_132_2023',paragraphs([161])).
contract_provenance_page('c132_2023_main_00161','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00162','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c132_2023_main_00162','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',162,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_132_2023',162,pages([22])).
contract_provenance('c132_2023_main_00162','doc_ocs_132_2023',paragraphs([162])).
contract_provenance_page('c132_2023_main_00162','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00163','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c132_2023_main_00163','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',163,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_132_2023',163,pages([22])).
contract_provenance('c132_2023_main_00163','doc_ocs_132_2023',paragraphs([163])).
contract_provenance_page('c132_2023_main_00163','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00164','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c132_2023_main_00164','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',164,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_132_2023',164,pages([22])).
contract_provenance('c132_2023_main_00164','doc_ocs_132_2023',paragraphs([164])).
contract_provenance_page('c132_2023_main_00164','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00165','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c132_2023_main_00165','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',165,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_132_2023',165,pages([22])).
contract_provenance('c132_2023_main_00165','doc_ocs_132_2023',paragraphs([165])).
contract_provenance_page('c132_2023_main_00165','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00166','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c132_2023_main_00166','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',166,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_132_2023',166,pages([22])).
contract_provenance('c132_2023_main_00166','doc_ocs_132_2023',paragraphs([166])).
contract_provenance_page('c132_2023_main_00166','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00167','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c132_2023_main_00167','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',167,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_132_2023',167,pages([22])).
contract_provenance('c132_2023_main_00167','doc_ocs_132_2023',paragraphs([167])).
contract_provenance_page('c132_2023_main_00167','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00168','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c132_2023_main_00168','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',168,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_132_2023',168,pages([22])).
contract_provenance('c132_2023_main_00168','doc_ocs_132_2023',paragraphs([168])).
contract_provenance_page('c132_2023_main_00168','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00169','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c132_2023_main_00169','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',169,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_132_2023',169,pages([22])).
contract_provenance('c132_2023_main_00169','doc_ocs_132_2023',paragraphs([169])).
contract_provenance_page('c132_2023_main_00169','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00170','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por').
clause_of('c132_2023_main_00170','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',170,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por').
contract_source_location('doc_ocs_132_2023',170,pages([22])).
contract_provenance('c132_2023_main_00170','doc_ocs_132_2023',paragraphs([170])).
contract_provenance_page('c132_2023_main_00170','doc_ocs_132_2023',pages([22])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00171','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','ocasião da execução contratual;').
clause_of('c132_2023_main_00171','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',171,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','ocasião da execução contratual;').
contract_source_location('doc_ocs_132_2023',171,pages([23])).
contract_provenance('c132_2023_main_00171','doc_ocs_132_2023',paragraphs([171])).
contract_provenance_page('c132_2023_main_00171','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00172','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c132_2023_main_00172','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',172,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_132_2023',172,pages([23])).
contract_provenance('c132_2023_main_00172','doc_ocs_132_2023',paragraphs([172])).
contract_provenance_page('c132_2023_main_00172','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00173','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c132_2023_main_00173','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',173,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_132_2023',173,pages([23])).
contract_provenance('c132_2023_main_00173','doc_ocs_132_2023',paragraphs([173])).
contract_provenance_page('c132_2023_main_00173','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00174','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c132_2023_main_00174','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',174,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_132_2023',174,pages([23])).
contract_provenance('c132_2023_main_00174','doc_ocs_132_2023',paragraphs([174])).
contract_provenance_page('c132_2023_main_00174','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00175','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c132_2023_main_00175','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',175,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_132_2023',175,pages([23])).
contract_provenance('c132_2023_main_00175','doc_ocs_132_2023',paragraphs([175])).
contract_provenance_page('c132_2023_main_00175','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00176','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c132_2023_main_00176','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',176,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_132_2023',176,pages([23])).
contract_provenance('c132_2023_main_00176','doc_ocs_132_2023',paragraphs([176])).
contract_provenance_page('c132_2023_main_00176','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00177','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c132_2023_main_00177','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',177,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_132_2023',177,pages([23])).
contract_provenance('c132_2023_main_00177','doc_ocs_132_2023',paragraphs([177])).
contract_provenance_page('c132_2023_main_00177','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00178','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c132_2023_main_00178','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',178,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_132_2023',178,pages([23])).
contract_provenance('c132_2023_main_00178','doc_ocs_132_2023',paragraphs([178])).
contract_provenance_page('c132_2023_main_00178','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00179','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c132_2023_main_00179','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',179,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_132_2023',179,pages([23])).
contract_provenance('c132_2023_main_00179','doc_ocs_132_2023',paragraphs([179])).
contract_provenance_page('c132_2023_main_00179','doc_ocs_132_2023',pages([23])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00180','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c132_2023_main_00180','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',180,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_132_2023',180,pages([24])).
contract_provenance('c132_2023_main_00180','doc_ocs_132_2023',paragraphs([180])).
contract_provenance_page('c132_2023_main_00180','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00181','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data abaixo como a data de formalização jurídica deste instrumento.').
clause_of('c132_2023_main_00181','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',181,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data abaixo como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_132_2023',181,pages([24])).
contract_provenance('c132_2023_main_00181','doc_ocs_132_2023',paragraphs([181])).
contract_provenance_page('c132_2023_main_00181','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00182','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Rio de Janeiro, 11 de maio de 2023').
clause_of('c132_2023_main_00182','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',182,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Rio de Janeiro, 11 de maio de 2023').
contract_source_location('doc_ocs_132_2023',182,pages([24])).
contract_provenance('c132_2023_main_00182','doc_ocs_132_2023',paragraphs([182])).
contract_provenance_page('c132_2023_main_00182','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00183','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c132_2023_main_00183','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',183,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_132_2023',183,pages([24])).
contract_provenance('c132_2023_main_00183','doc_ocs_132_2023',paragraphs([183])).
contract_provenance_page('c132_2023_main_00183','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00184','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA').
clause_of('c132_2023_main_00184','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',184,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA').
contract_source_location('doc_ocs_132_2023',184,pages([24])).
contract_provenance('c132_2023_main_00184','doc_ocs_132_2023',paragraphs([184])).
contract_provenance_page('c132_2023_main_00184','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00185','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c132_2023_main_00185','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',185,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_132_2023',185,pages([24])).
contract_provenance('c132_2023_main_00185','doc_ocs_132_2023',paragraphs([185])).
contract_provenance_page('c132_2023_main_00185','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_main_00186','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','__________________________________ __________________________________').
clause_of('c132_2023_main_00186','contrato_ocs_132_2023').
contract_source_unit('doc_ocs_132_2023',186,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_132_2023',186,pages([24])).
contract_provenance('c132_2023_main_00186','doc_ocs_132_2023',paragraphs([186])).
contract_provenance_page('c132_2023_main_00186','doc_ocs_132_2023',pages([24])).
contract_clause('contrato_ocs_132_2023','c132_2023_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c132_2023_et_00001','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_132_2023',1,'pagina_25').
et_source_location('et_ocs_132_2023',1,pages([25])).
et_specification('et_ocs_132_2023',1,'web_gateway_subscription_and_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c132_2023_et_00001','et_ocs_132_2023',paragraphs([1])).
et_provenance_page('c132_2023_et_00001','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00001','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00002','ET 1','1. OBJETO').
clause_of('c132_2023_et_00002','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',2,'1. OBJETO').
et_source_item('et_ocs_132_2023',2,'1').
et_source_location('et_ocs_132_2023',2,pages([25])).
et_specification('et_ocs_132_2023',2,'web_gateway_subscription_and_support','documented_item','1. OBJETO').
et_provenance('c132_2023_et_00002','et_ocs_132_2023',paragraphs([2])).
et_provenance_page('c132_2023_et_00002','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00002','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00003','ET 1.1','1.1. Contratação de serviço de subscrição para atualização e suporte da solução McAfee Web Gateway de filtro de conteúdo web, anti-malware, inspeção de tráfego criptografado, e autenticação para acesso à internet para 4.000 (quatro mil) usuários, pelo prazo de 12 meses, de acordo com as especificações constantes deste documento.').
clause_of('c132_2023_et_00003','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',3,'1.1. Contratação de serviço de subscrição para atualização e suporte da solução McAfee Web Gateway de filtro de conteúdo web, anti-malware, inspeção de tráfego criptografado, e autenticação para acesso à internet para 4.000 (quatro mil) usuários, pelo prazo de 12 meses, de acordo com as especificações constantes deste documento.').
et_source_item('et_ocs_132_2023',3,'1.1').
et_source_location('et_ocs_132_2023',3,pages([25])).
et_specification('et_ocs_132_2023',3,'web_gateway_subscription_and_support','documented_item','1.1. Contratação de serviço de subscrição para atualização e suporte da solução McAfee Web Gateway de filtro de conteúdo web, anti-malware, inspeção de tráfego criptografado, e autenticação para acesso à internet para 4.000 (quatro mil) usuários, pelo prazo de 12 meses, de acordo com as especificações constantes deste documento.').
et_provenance('c132_2023_et_00003','et_ocs_132_2023',paragraphs([3])).
et_provenance_page('c132_2023_et_00003','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00003','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00004','ET 1.1.1','1.1.1. SKUs que compõem a solução: SKU Descrição WSGYCM-AA-HI Business Software Support GAMECE-AA-HI McAfee Gateway Anti-Malware Trellix Virtual Advanced Threat Defense AT1ECE-AB-AI Appliance - ATD-VM1008').
clause_of('c132_2023_et_00004','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',4,'1.1.1. SKUs que compõem a solução: SKU Descrição WSGYCM-AA-HI Business Software Support GAMECE-AA-HI McAfee Gateway Anti-Malware Trellix Virtual Advanced Threat Defense AT1ECE-AB-AI Appliance - ATD-VM1008').
et_source_item('et_ocs_132_2023',4,'1.1.1').
et_source_location('et_ocs_132_2023',4,pages([25])).
et_specification('et_ocs_132_2023',4,'web_gateway_subscription_and_support','documented_item','1.1.1. SKUs que compõem a solução: SKU Descrição WSGYCM-AA-HI Business Software Support GAMECE-AA-HI McAfee Gateway Anti-Malware Trellix Virtual Advanced Threat Defense AT1ECE-AB-AI Appliance - ATD-VM1008').
et_provenance('c132_2023_et_00004','et_ocs_132_2023',paragraphs([4])).
et_provenance_page('c132_2023_et_00004','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00004','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00005','ET 1.1.2','1.1.2. O conjunto de SKUs que compõem a ferramenta McAfee Web Gateway listado na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
clause_of('c132_2023_et_00005','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',5,'1.1.2. O conjunto de SKUs que compõem a ferramenta McAfee Web Gateway listado na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
et_source_item('et_ocs_132_2023',5,'1.1.2').
et_source_location('et_ocs_132_2023',5,pages([25])).
et_specification('et_ocs_132_2023',5,'web_gateway_subscription_and_support','documented_item','1.1.2. O conjunto de SKUs que compõem a ferramenta McAfee Web Gateway listado na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
et_provenance('c132_2023_et_00005','et_ocs_132_2023',paragraphs([5])).
et_provenance_page('c132_2023_et_00005','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00005','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00006','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c132_2023_et_00006','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',6,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_132_2023',6,'2').
et_source_location('et_ocs_132_2023',6,pages([25])).
et_specification('et_ocs_132_2023',6,'web_gateway_subscription_and_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c132_2023_et_00006','et_ocs_132_2023',paragraphs([6])).
et_provenance_page('c132_2023_et_00006','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00006','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00007','ET 2.1','2.1. O BNDES possui sede operacional no Rio de Janeiro e representações em Brasília, São Paulo e Recife, além de um site de contingência no Rio de Janeiro.').
clause_of('c132_2023_et_00007','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',7,'2.1. O BNDES possui sede operacional no Rio de Janeiro e representações em Brasília, São Paulo e Recife, além de um site de contingência no Rio de Janeiro.').
et_source_item('et_ocs_132_2023',7,'2.1').
et_source_location('et_ocs_132_2023',7,pages([25])).
et_specification('et_ocs_132_2023',7,'web_gateway_subscription_and_support','documented_item','2.1. O BNDES possui sede operacional no Rio de Janeiro e representações em Brasília, São Paulo e Recife, além de um site de contingência no Rio de Janeiro.').
et_provenance('c132_2023_et_00007','et_ocs_132_2023',paragraphs([7])).
et_provenance_page('c132_2023_et_00007','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00007','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00008','ET 2.2','2.2. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais E. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
clause_of('c132_2023_et_00008','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',8,'2.2. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais E. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
et_source_item('et_ocs_132_2023',8,'2.2').
et_source_location('et_ocs_132_2023',8,pages([25])).
et_specification('et_ocs_132_2023',8,'web_gateway_subscription_and_support','documented_item','2.2. Os escritórios regionais do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais E. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
et_provenance('c132_2023_et_00008','et_ocs_132_2023',paragraphs([8])).
et_provenance_page('c132_2023_et_00008','et_ocs_132_2023',pages([25])).
et_clause_scope('c132_2023_et_00008','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00009','ET 2.2','B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena – CEP: 22783-111- Rio de Janeiro – RJ').
clause_of('c132_2023_et_00009','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',9,'B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena – CEP: 22783-111- Rio de Janeiro – RJ').
et_source_item('et_ocs_132_2023',9,'pagina_26').
et_source_location('et_ocs_132_2023',9,pages([26])).
et_specification('et_ocs_132_2023',9,'web_gateway_subscription_and_support','documented_item','B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena – CEP: 22783-111- Rio de Janeiro – RJ').
et_provenance('c132_2023_et_00009','et_ocs_132_2023',paragraphs([9])).
et_provenance_page('c132_2023_et_00009','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00009','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00010','ET 2.2','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição – CEP: 04543-906 – São Paulo – SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul – SCS B, Quadra 09, Lote C – CEP: 70308-200 – Brasília – DF E. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
clause_of('c132_2023_et_00010','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',10,'C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição – CEP: 04543-906 – São Paulo – SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul – SCS B, Quadra 09, Lote C – CEP: 70308-200 – Brasília – DF E. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
et_source_item('et_ocs_132_2023',10,'pagina_26').
et_source_location('et_ocs_132_2023',10,pages([26])).
et_specification('et_ocs_132_2023',10,'web_gateway_subscription_and_support','documented_item','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição – CEP: 04543-906 – São Paulo – SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul – SCS B, Quadra 09, Lote C – CEP: 70308-200 – Brasília – DF E. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife – PE').
et_provenance('c132_2023_et_00010','et_ocs_132_2023',paragraphs([10])).
et_provenance_page('c132_2023_et_00010','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00010','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00011','ET 2.3','2.3. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte prestado pela CONTRATADA.').
clause_of('c132_2023_et_00011','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',11,'2.3. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte prestado pela CONTRATADA.').
et_source_item('et_ocs_132_2023',11,'2.3').
et_source_location('et_ocs_132_2023',11,pages([26])).
et_specification('et_ocs_132_2023',11,'web_gateway_subscription_and_support','documented_item','2.3. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao Serviço de Suporte prestado pela CONTRATADA.').
et_provenance('c132_2023_et_00011','et_ocs_132_2023',paragraphs([11])).
et_provenance_page('c132_2023_et_00011','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00011','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00012','ET 3','3. CONDIÇÕES GERAIS').
clause_of('c132_2023_et_00012','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',12,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_132_2023',12,'3').
et_source_location('et_ocs_132_2023',12,pages([26])).
et_specification('et_ocs_132_2023',12,'web_gateway_subscription_and_support','documented_item','3. CONDIÇÕES GERAIS').
et_provenance('c132_2023_et_00012','et_ocs_132_2023',paragraphs([12])).
et_provenance_page('c132_2023_et_00012','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00012','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00013','ET 3.1','3.1. As características técnicas descritas para todos os softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
clause_of('c132_2023_et_00013','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',13,'3.1. As características técnicas descritas para todos os softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
et_source_item('et_ocs_132_2023',13,'3.1').
et_source_location('et_ocs_132_2023',13,pages([26])).
et_specification('et_ocs_132_2023',13,'web_gateway_subscription_and_support','documented_item','3.1. As características técnicas descritas para todos os softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
et_provenance('c132_2023_et_00013','et_ocs_132_2023',paragraphs([13])).
et_provenance_page('c132_2023_et_00013','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00013','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00014','ET 3.2','3.2. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos').
clause_of('c132_2023_et_00014','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',14,'3.2. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos').
et_source_item('et_ocs_132_2023',14,'3.2').
et_source_location('et_ocs_132_2023',14,pages([26])).
et_specification('et_ocs_132_2023',14,'web_gateway_subscription_and_support','documented_item','3.2. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos').
et_provenance('c132_2023_et_00014','et_ocs_132_2023',paragraphs([14])).
et_provenance_page('c132_2023_et_00014','et_ocs_132_2023',pages([26])).
et_clause_scope('c132_2023_et_00014','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00015','ET 3.2','exigidos.').
clause_of('c132_2023_et_00015','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',15,'exigidos.').
et_source_item('et_ocs_132_2023',15,'pagina_27').
et_source_location('et_ocs_132_2023',15,pages([27])).
et_specification('et_ocs_132_2023',15,'web_gateway_subscription_and_support','documented_item','exigidos.').
et_provenance('c132_2023_et_00015','et_ocs_132_2023',paragraphs([15])).
et_provenance_page('c132_2023_et_00015','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00015','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00016','ET 4','4. REQUISITOS DA PROPOSTA').
clause_of('c132_2023_et_00016','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',16,'4. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_132_2023',16,'4').
et_source_location('et_ocs_132_2023',16,pages([27])).
et_specification('et_ocs_132_2023',16,'web_gateway_subscription_and_support','documented_item','4. REQUISITOS DA PROPOSTA').
et_provenance('c132_2023_et_00016','et_ocs_132_2023',paragraphs([16])).
et_provenance_page('c132_2023_et_00016','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00016','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00017','ET 4.1','4.1. Cada LICITANTE deverá cotar em valores unitários mensais e globais, os serviços do objeto da licitação, acrescidas de todas as subscrições de acordo com as exigências do edital e seus anexos.').
clause_of('c132_2023_et_00017','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',17,'4.1. Cada LICITANTE deverá cotar em valores unitários mensais e globais, os serviços do objeto da licitação, acrescidas de todas as subscrições de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_132_2023',17,'4.1').
et_source_location('et_ocs_132_2023',17,pages([27])).
et_specification('et_ocs_132_2023',17,'web_gateway_subscription_and_support','documented_item','4.1. Cada LICITANTE deverá cotar em valores unitários mensais e globais, os serviços do objeto da licitação, acrescidas de todas as subscrições de acordo com as exigências do edital e seus anexos.').
et_provenance('c132_2023_et_00017','et_ocs_132_2023',paragraphs([17])).
et_provenance_page('c132_2023_et_00017','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00017','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00018','ET 4.2','4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c132_2023_et_00018','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',18,'4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_132_2023',18,'4.2').
et_source_location('et_ocs_132_2023',18,pages([27])).
et_specification('et_ocs_132_2023',18,'web_gateway_subscription_and_support','documented_item','4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c132_2023_et_00018','et_ocs_132_2023',paragraphs([18])).
et_provenance_page('c132_2023_et_00018','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00018','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00019','ET 4.2.1','4.2.1. Descrição do OBJETO.').
clause_of('c132_2023_et_00019','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',19,'4.2.1. Descrição do OBJETO.').
et_source_item('et_ocs_132_2023',19,'4.2.1').
et_source_location('et_ocs_132_2023',19,pages([27])).
et_specification('et_ocs_132_2023',19,'web_gateway_subscription_and_support','documented_item','4.2.1. Descrição do OBJETO.').
et_provenance('c132_2023_et_00019','et_ocs_132_2023',paragraphs([19])).
et_provenance_page('c132_2023_et_00019','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00019','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00020','ET 4.2.2','4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c132_2023_et_00020','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',20,'4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_132_2023',20,'4.2.2').
et_source_location('et_ocs_132_2023',20,pages([27])).
et_specification('et_ocs_132_2023',20,'web_gateway_subscription_and_support','documented_item','4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c132_2023_et_00020','et_ocs_132_2023',paragraphs([20])).
et_provenance_page('c132_2023_et_00020','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00020','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00021','ET 4.2.3','4.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c132_2023_et_00021','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',21,'4.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_132_2023',21,'4.2.3').
et_source_location('et_ocs_132_2023',21,pages([27])).
et_specification('et_ocs_132_2023',21,'web_gateway_subscription_and_support','documented_item','4.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c132_2023_et_00021','et_ocs_132_2023',paragraphs([21])).
et_provenance_page('c132_2023_et_00021','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00021','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00022','ET 4.2.4','4.2.4. Data e assinatura do responsável.').
clause_of('c132_2023_et_00022','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',22,'4.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_132_2023',22,'4.2.4').
et_source_location('et_ocs_132_2023',22,pages([27])).
et_specification('et_ocs_132_2023',22,'web_gateway_subscription_and_support','documented_item','4.2.4. Data e assinatura do responsável.').
et_provenance('c132_2023_et_00022','et_ocs_132_2023',paragraphs([22])).
et_provenance_page('c132_2023_et_00022','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00022','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00023','ET 4.2.5','4.2.5. Prazo de validade da proposta.').
clause_of('c132_2023_et_00023','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',23,'4.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_132_2023',23,'4.2.5').
et_source_location('et_ocs_132_2023',23,pages([27])).
et_specification('et_ocs_132_2023',23,'web_gateway_subscription_and_support','documented_item','4.2.5. Prazo de validade da proposta.').
et_provenance('c132_2023_et_00023','et_ocs_132_2023',paragraphs([23])).
et_provenance_page('c132_2023_et_00023','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00023','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00024','ET 4.2.6','4.2.6. Descrição das características do licenciamento do software proposto.').
clause_of('c132_2023_et_00024','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',24,'4.2.6. Descrição das características do licenciamento do software proposto.').
et_source_item('et_ocs_132_2023',24,'4.2.6').
et_source_location('et_ocs_132_2023',24,pages([27])).
et_specification('et_ocs_132_2023',24,'web_gateway_subscription_and_support','documented_item','4.2.6. Descrição das características do licenciamento do software proposto.').
et_provenance('c132_2023_et_00024','et_ocs_132_2023',paragraphs([24])).
et_provenance_page('c132_2023_et_00024','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00024','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00025','ET 4.2.7','4.2.7. Planilhas com as cotações, conforme modelo e arquivo digital em formato Excel disponibilizado junto ao edital.').
clause_of('c132_2023_et_00025','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',25,'4.2.7. Planilhas com as cotações, conforme modelo e arquivo digital em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_132_2023',25,'4.2.7').
et_source_location('et_ocs_132_2023',25,pages([27])).
et_specification('et_ocs_132_2023',25,'web_gateway_subscription_and_support','documented_item','4.2.7. Planilhas com as cotações, conforme modelo e arquivo digital em formato Excel disponibilizado junto ao edital.').
et_provenance('c132_2023_et_00025','et_ocs_132_2023',paragraphs([25])).
et_provenance_page('c132_2023_et_00025','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00025','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00026','ET 4.3','4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c132_2023_et_00026','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',26,'4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_132_2023',26,'4.3').
et_source_location('et_ocs_132_2023',26,pages([27])).
et_specification('et_ocs_132_2023',26,'web_gateway_subscription_and_support','documented_item','4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c132_2023_et_00026','et_ocs_132_2023',paragraphs([26])).
et_provenance_page('c132_2023_et_00026','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00026','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00027','ET 4.4','4.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c132_2023_et_00027','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',27,'4.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_132_2023',27,'4.4').
et_source_location('et_ocs_132_2023',27,pages([27])).
et_specification('et_ocs_132_2023',27,'web_gateway_subscription_and_support','documented_item','4.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c132_2023_et_00027','et_ocs_132_2023',paragraphs([27])).
et_provenance_page('c132_2023_et_00027','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00027','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00028','ET 4.5','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c132_2023_et_00028','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',28,'4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_132_2023',28,'4.5').
et_source_location('et_ocs_132_2023',28,pages([27])).
et_specification('et_ocs_132_2023',28,'web_gateway_subscription_and_support','documented_item','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c132_2023_et_00028','et_ocs_132_2023',paragraphs([28])).
et_provenance_page('c132_2023_et_00028','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00028','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00029','ET 4.6','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c132_2023_et_00029','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',29,'4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_132_2023',29,'4.6').
et_source_location('et_ocs_132_2023',29,pages([27])).
et_specification('et_ocs_132_2023',29,'web_gateway_subscription_and_support','documented_item','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c132_2023_et_00029','et_ocs_132_2023',paragraphs([29])).
et_provenance_page('c132_2023_et_00029','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00029','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00030','ET 4.7','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c132_2023_et_00030','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',30,'4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_132_2023',30,'4.7').
et_source_location('et_ocs_132_2023',30,pages([27])).
et_specification('et_ocs_132_2023',30,'web_gateway_subscription_and_support','documented_item','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c132_2023_et_00030','et_ocs_132_2023',paragraphs([30])).
et_provenance_page('c132_2023_et_00030','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00030','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00031','ET 4.8','4.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de').
clause_of('c132_2023_et_00031','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',31,'4.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de').
et_source_item('et_ocs_132_2023',31,'4.8').
et_source_location('et_ocs_132_2023',31,pages([27])).
et_specification('et_ocs_132_2023',31,'web_gateway_subscription_and_support','documented_item','4.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de').
et_provenance('c132_2023_et_00031','et_ocs_132_2023',paragraphs([31])).
et_provenance_page('c132_2023_et_00031','et_ocs_132_2023',pages([27])).
et_clause_scope('c132_2023_et_00031','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00032','ET 4.8','Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c132_2023_et_00032','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',32,'Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_132_2023',32,'pagina_28').
et_source_location('et_ocs_132_2023',32,pages([28])).
et_specification('et_ocs_132_2023',32,'web_gateway_subscription_and_support','documented_item','Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c132_2023_et_00032','et_ocs_132_2023',paragraphs([32])).
et_provenance_page('c132_2023_et_00032','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00032','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00033','ET 4.9','4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c132_2023_et_00033','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',33,'4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_132_2023',33,'4.9').
et_source_location('et_ocs_132_2023',33,pages([28])).
et_specification('et_ocs_132_2023',33,'web_gateway_subscription_and_support','documented_item','4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_provenance('c132_2023_et_00033','et_ocs_132_2023',paragraphs([33])).
et_provenance_page('c132_2023_et_00033','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00033','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00034','ET 4.10','4.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c132_2023_et_00034','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',34,'4.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_132_2023',34,'4.10').
et_source_location('et_ocs_132_2023',34,pages([28])).
et_specification('et_ocs_132_2023',34,'web_gateway_subscription_and_support','documented_item','4.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c132_2023_et_00034','et_ocs_132_2023',paragraphs([34])).
et_provenance_page('c132_2023_et_00034','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00034','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00035','ET 4.10.1','4.10.1. Planilha de preços, conforme modelo de planilha fornecido no Edital;').
clause_of('c132_2023_et_00035','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',35,'4.10.1. Planilha de preços, conforme modelo de planilha fornecido no Edital;').
et_source_item('et_ocs_132_2023',35,'4.10.1').
et_source_location('et_ocs_132_2023',35,pages([28])).
et_specification('et_ocs_132_2023',35,'web_gateway_subscription_and_support','documented_item','4.10.1. Planilha de preços, conforme modelo de planilha fornecido no Edital;').
et_provenance('c132_2023_et_00035','et_ocs_132_2023',paragraphs([35])).
et_provenance_page('c132_2023_et_00035','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00035','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00036','ET 4.10.2','4.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
clause_of('c132_2023_et_00036','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',36,'4.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_source_item('et_ocs_132_2023',36,'4.10.2').
et_source_location('et_ocs_132_2023',36,pages([28])).
et_specification('et_ocs_132_2023',36,'web_gateway_subscription_and_support','documented_item','4.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_provenance('c132_2023_et_00036','et_ocs_132_2023',paragraphs([36])).
et_provenance_page('c132_2023_et_00036','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00036','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00037','ET 4.10.3','4.10.3. Declaração que não exerceu práticas que cerceiam o caráter competitivo do certame e que não realizou registro de oportunidade junto ao fabricante.').
clause_of('c132_2023_et_00037','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',37,'4.10.3. Declaração que não exerceu práticas que cerceiam o caráter competitivo do certame e que não realizou registro de oportunidade junto ao fabricante.').
et_source_item('et_ocs_132_2023',37,'4.10.3').
et_source_location('et_ocs_132_2023',37,pages([28])).
et_specification('et_ocs_132_2023',37,'web_gateway_subscription_and_support','documented_item','4.10.3. Declaração que não exerceu práticas que cerceiam o caráter competitivo do certame e que não realizou registro de oportunidade junto ao fabricante.').
et_provenance('c132_2023_et_00037','et_ocs_132_2023',paragraphs([37])).
et_provenance_page('c132_2023_et_00037','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00037','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00038','ET 4.11','4.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c132_2023_et_00038','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',38,'4.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_132_2023',38,'4.11').
et_source_location('et_ocs_132_2023',38,pages([28])).
et_specification('et_ocs_132_2023',38,'web_gateway_subscription_and_support','documented_item','4.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c132_2023_et_00038','et_ocs_132_2023',paragraphs([38])).
et_provenance_page('c132_2023_et_00038','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00038','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00039','ET 4.12','4.12. Estar listado no site do fabricante como autorizado a revender serviço de subscrição para atualização e suporte da solução McAfee Web Gateway.').
clause_of('c132_2023_et_00039','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',39,'4.12. Estar listado no site do fabricante como autorizado a revender serviço de subscrição para atualização e suporte da solução McAfee Web Gateway.').
et_source_item('et_ocs_132_2023',39,'4.12').
et_source_location('et_ocs_132_2023',39,pages([28])).
et_specification('et_ocs_132_2023',39,'web_gateway_subscription_and_support','documented_item','4.12. Estar listado no site do fabricante como autorizado a revender serviço de subscrição para atualização e suporte da solução McAfee Web Gateway.').
et_provenance('c132_2023_et_00039','et_ocs_132_2023',paragraphs([39])).
et_provenance_page('c132_2023_et_00039','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00039','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00040','ET 5','5. REQUISITOS PARA HABILITAÇÃO').
clause_of('c132_2023_et_00040','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',40,'5. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_132_2023',40,'5').
et_source_location('et_ocs_132_2023',40,pages([28])).
et_specification('et_ocs_132_2023',40,'web_gateway_subscription_and_support','documented_item','5. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c132_2023_et_00040','et_ocs_132_2023',paragraphs([40])).
et_provenance_page('c132_2023_et_00040','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00040','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00041','ET 5.1','5.1. Deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa de maneira satisfatória a prestação de serviço de suporte por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Web Gateway.').
clause_of('c132_2023_et_00041','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',41,'5.1. Deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa de maneira satisfatória a prestação de serviço de suporte por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Web Gateway.').
et_source_item('et_ocs_132_2023',41,'5.1').
et_source_location('et_ocs_132_2023',41,pages([28])).
et_specification('et_ocs_132_2023',41,'web_gateway_subscription_and_support','documented_item','5.1. Deverá apresentar atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que a LICITANTE executou ou executa de maneira satisfatória a prestação de serviço de suporte por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Web Gateway.').
et_provenance('c132_2023_et_00041','et_ocs_132_2023',paragraphs([41])).
et_provenance_page('c132_2023_et_00041','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00041','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00042','ET 5.2','5.2. Apresentar atestado de capacidade técnica contendo minimamente as seguintes informações:').
clause_of('c132_2023_et_00042','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',42,'5.2. Apresentar atestado de capacidade técnica contendo minimamente as seguintes informações:').
et_source_item('et_ocs_132_2023',42,'5.2').
et_source_location('et_ocs_132_2023',42,pages([28])).
et_specification('et_ocs_132_2023',42,'web_gateway_subscription_and_support','documented_item','5.2. Apresentar atestado de capacidade técnica contendo minimamente as seguintes informações:').
et_provenance('c132_2023_et_00042','et_ocs_132_2023',paragraphs([42])).
et_provenance_page('c132_2023_et_00042','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00042','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00043','ET 5.2.1','5.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
clause_of('c132_2023_et_00043','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',43,'5.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_source_item('et_ocs_132_2023',43,'5.2.1').
et_source_location('et_ocs_132_2023',43,pages([28])).
et_specification('et_ocs_132_2023',43,'web_gateway_subscription_and_support','documented_item','5.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_provenance('c132_2023_et_00043','et_ocs_132_2023',paragraphs([43])).
et_provenance_page('c132_2023_et_00043','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00043','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00044','ET 5.2.2','5.2.2. Identificação (Nome, cargo/função) e forma de contato ((telefone ou e- mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
clause_of('c132_2023_et_00044','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',44,'5.2.2. Identificação (Nome, cargo/função) e forma de contato ((telefone ou e- mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
et_source_item('et_ocs_132_2023',44,'5.2.2').
et_source_location('et_ocs_132_2023',44,pages([28])).
et_specification('et_ocs_132_2023',44,'web_gateway_subscription_and_support','documented_item','5.2.2. Identificação (Nome, cargo/função) e forma de contato ((telefone ou e- mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
et_provenance('c132_2023_et_00044','et_ocs_132_2023',paragraphs([44])).
et_provenance_page('c132_2023_et_00044','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00044','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00045','ET 5.2.3','5.2.3. O período de execução do serviço;').
clause_of('c132_2023_et_00045','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',45,'5.2.3. O período de execução do serviço;').
et_source_item('et_ocs_132_2023',45,'5.2.3').
et_source_location('et_ocs_132_2023',45,pages([28])).
et_specification('et_ocs_132_2023',45,'web_gateway_subscription_and_support','documented_item','5.2.3. O período de execução do serviço;').
et_provenance('c132_2023_et_00045','et_ocs_132_2023',paragraphs([45])).
et_provenance_page('c132_2023_et_00045','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00045','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00046','ET 5.2.4','5.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c132_2023_et_00046','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',46,'5.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_132_2023',46,'5.2.4').
et_source_location('et_ocs_132_2023',46,pages([28])).
et_specification('et_ocs_132_2023',46,'web_gateway_subscription_and_support','documented_item','5.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_provenance('c132_2023_et_00046','et_ocs_132_2023',paragraphs([46])).
et_provenance_page('c132_2023_et_00046','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00046','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00047','ET 5.2.5','5.2.5. Data da emissão do atestado; e').
clause_of('c132_2023_et_00047','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',47,'5.2.5. Data da emissão do atestado; e').
et_source_item('et_ocs_132_2023',47,'5.2.5').
et_source_location('et_ocs_132_2023',47,pages([28])).
et_specification('et_ocs_132_2023',47,'web_gateway_subscription_and_support','documented_item','5.2.5. Data da emissão do atestado; e').
et_provenance('c132_2023_et_00047','et_ocs_132_2023',paragraphs([47])).
et_provenance_page('c132_2023_et_00047','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00047','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00048','ET 5.2.6','5.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
clause_of('c132_2023_et_00048','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',48,'5.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_source_item('et_ocs_132_2023',48,'5.2.6').
et_source_location('et_ocs_132_2023',48,pages([28])).
et_specification('et_ocs_132_2023',48,'web_gateway_subscription_and_support','documented_item','5.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_provenance('c132_2023_et_00048','et_ocs_132_2023',paragraphs([48])).
et_provenance_page('c132_2023_et_00048','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00048','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00049','ET 5.3','5.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações').
clause_of('c132_2023_et_00049','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',49,'5.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações').
et_source_item('et_ocs_132_2023',49,'5.3').
et_source_location('et_ocs_132_2023',49,pages([28])).
et_specification('et_ocs_132_2023',49,'web_gateway_subscription_and_support','documented_item','5.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações').
et_provenance('c132_2023_et_00049','et_ocs_132_2023',paragraphs([49])).
et_provenance_page('c132_2023_et_00049','et_ocs_132_2023',pages([28])).
et_clause_scope('c132_2023_et_00049','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00050','ET 5.3','públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c132_2023_et_00050','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',50,'públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_132_2023',50,'pagina_29').
et_source_location('et_ocs_132_2023',50,pages([29])).
et_specification('et_ocs_132_2023',50,'web_gateway_subscription_and_support','documented_item','públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_provenance('c132_2023_et_00050','et_ocs_132_2023',paragraphs([50])).
et_provenance_page('c132_2023_et_00050','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00050','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00051','ET 6','6. ESPECIFICAÇÕES TÉCNICAS').
clause_of('c132_2023_et_00051','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',51,'6. ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_132_2023',51,'6').
et_source_location('et_ocs_132_2023',51,pages([29])).
et_specification('et_ocs_132_2023',51,'web_gateway_subscription_and_support','documented_item','6. ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c132_2023_et_00051','et_ocs_132_2023',paragraphs([51])).
et_provenance_page('c132_2023_et_00051','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00051','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00052','ET 6.1','6.1. O BNDES possui 3 (três) ambientes McAfee Web Gateway, conforme pode ser visto na Tabela 1- Ambientes Web Gateway: Tabela 1- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 2 4 16 Produção - PRD 2 12 32 Rede Wifi - PRD Wifi 2 4 4').
clause_of('c132_2023_et_00052','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',52,'6.1. O BNDES possui 3 (três) ambientes McAfee Web Gateway, conforme pode ser visto na Tabela 1- Ambientes Web Gateway: Tabela 1- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 2 4 16 Produção - PRD 2 12 32 Rede Wifi - PRD Wifi 2 4 4').
et_source_item('et_ocs_132_2023',52,'6.1').
et_source_location('et_ocs_132_2023',52,pages([29])).
et_specification('et_ocs_132_2023',52,'web_gateway_subscription_and_support','documented_item','6.1. O BNDES possui 3 (três) ambientes McAfee Web Gateway, conforme pode ser visto na Tabela 1- Ambientes Web Gateway: Tabela 1- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 2 4 16 Produção - PRD 2 12 32 Rede Wifi - PRD Wifi 2 4 4').
et_provenance('c132_2023_et_00052','et_ocs_132_2023',paragraphs([52])).
et_provenance_page('c132_2023_et_00052','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00052','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00053','ET 6.1.1','6.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão').
clause_of('c132_2023_et_00053','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',53,'6.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão').
et_source_item('et_ocs_132_2023',53,'6.1.1').
et_source_location('et_ocs_132_2023',53,pages([29])).
et_specification('et_ocs_132_2023',53,'web_gateway_subscription_and_support','documented_item','6.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão').
et_provenance('c132_2023_et_00053','et_ocs_132_2023',paragraphs([53])).
et_provenance_page('c132_2023_et_00053','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00053','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00054','ET 10.2.9','10.2.9.').
clause_of('c132_2023_et_00054','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',54,'10.2.9.').
et_source_item('et_ocs_132_2023',54,'10.2.9').
et_source_location('et_ocs_132_2023',54,pages([29])).
et_specification('et_ocs_132_2023',54,'web_gateway_subscription_and_support','documented_item','10.2.9.').
et_provenance('c132_2023_et_00054','et_ocs_132_2023',paragraphs([54])).
et_provenance_page('c132_2023_et_00054','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00054','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00055','ET 6.1.2','6.1.2. A autenticação do ambiente PRD Wi-fi é configurado como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
clause_of('c132_2023_et_00055','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',55,'6.1.2. A autenticação do ambiente PRD Wi-fi é configurado como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
et_source_item('et_ocs_132_2023',55,'6.1.2').
et_source_location('et_ocs_132_2023',55,pages([29])).
et_specification('et_ocs_132_2023',55,'web_gateway_subscription_and_support','documented_item','6.1.2. A autenticação do ambiente PRD Wi-fi é configurado como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
et_provenance('c132_2023_et_00055','et_ocs_132_2023',paragraphs([55])).
et_provenance_page('c132_2023_et_00055','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00055','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00056','ET 6.2','6.2. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 e uma máquina virtual McAfee Advanced Threat Defense (ATD) que compõem a solução e que são integrantes do serviço de suporte técnico. A funcionalidade McAfee Advanced Threat Defense (ATD) é considerada parte integrante da solução McAfee Web Gateway contratada e devem ser renovados todos os licenciamentos necessários para o correto funcionamento da solução.').
clause_of('c132_2023_et_00056','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',56,'6.2. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 e uma máquina virtual McAfee Advanced Threat Defense (ATD) que compõem a solução e que são integrantes do serviço de suporte técnico. A funcionalidade McAfee Advanced Threat Defense (ATD) é considerada parte integrante da solução McAfee Web Gateway contratada e devem ser renovados todos os licenciamentos necessários para o correto funcionamento da solução.').
et_source_item('et_ocs_132_2023',56,'6.2').
et_source_location('et_ocs_132_2023',56,pages([29])).
et_specification('et_ocs_132_2023',56,'web_gateway_subscription_and_support','documented_item','6.2. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 e uma máquina virtual McAfee Advanced Threat Defense (ATD) que compõem a solução e que são integrantes do serviço de suporte técnico. A funcionalidade McAfee Advanced Threat Defense (ATD) é considerada parte integrante da solução McAfee Web Gateway contratada e devem ser renovados todos os licenciamentos necessários para o correto funcionamento da solução.').
et_provenance('c132_2023_et_00056','et_ocs_132_2023',paragraphs([56])).
et_provenance_page('c132_2023_et_00056','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00056','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00057','ET 6.3','6.3. Os SKUs que constam no cadastro do fabricante da conta do BNDES e são objetos dessa contratação de subscrição para atualização e suporte técnico estão listados no item 1.1.1:').
clause_of('c132_2023_et_00057','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',57,'6.3. Os SKUs que constam no cadastro do fabricante da conta do BNDES e são objetos dessa contratação de subscrição para atualização e suporte técnico estão listados no item 1.1.1:').
et_source_item('et_ocs_132_2023',57,'6.3').
et_source_location('et_ocs_132_2023',57,pages([29])).
et_specification('et_ocs_132_2023',57,'web_gateway_subscription_and_support','documented_item','6.3. Os SKUs que constam no cadastro do fabricante da conta do BNDES e são objetos dessa contratação de subscrição para atualização e suporte técnico estão listados no item 1.1.1:').
et_provenance('c132_2023_et_00057','et_ocs_132_2023',paragraphs([57])).
et_provenance_page('c132_2023_et_00057','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00057','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00058','ET 7','7. SERVIÇO DE SUPORTE TÉCNICO E DIREITO DE ATUALIZAÇÃO').
clause_of('c132_2023_et_00058','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',58,'7. SERVIÇO DE SUPORTE TÉCNICO E DIREITO DE ATUALIZAÇÃO').
et_source_item('et_ocs_132_2023',58,'7').
et_source_location('et_ocs_132_2023',58,pages([29])).
et_specification('et_ocs_132_2023',58,'web_gateway_subscription_and_support','documented_item','7. SERVIÇO DE SUPORTE TÉCNICO E DIREITO DE ATUALIZAÇÃO').
et_provenance('c132_2023_et_00058','et_ocs_132_2023',paragraphs([58])).
et_provenance_page('c132_2023_et_00058','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00058','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00059','ET 7.1','7.1. A prestação do serviço de atualização e suporte técnico abrangerá todos os componentes da solução e deve incluir serviço de suporte técnico oficial da FABRICANTE e o serviço que dá direito a atualização da ferramenta, bem como').
clause_of('c132_2023_et_00059','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',59,'7.1. A prestação do serviço de atualização e suporte técnico abrangerá todos os componentes da solução e deve incluir serviço de suporte técnico oficial da FABRICANTE e o serviço que dá direito a atualização da ferramenta, bem como').
et_source_item('et_ocs_132_2023',59,'7.1').
et_source_location('et_ocs_132_2023',59,pages([29])).
et_specification('et_ocs_132_2023',59,'web_gateway_subscription_and_support','documented_item','7.1. A prestação do serviço de atualização e suporte técnico abrangerá todos os componentes da solução e deve incluir serviço de suporte técnico oficial da FABRICANTE e o serviço que dá direito a atualização da ferramenta, bem como').
et_provenance('c132_2023_et_00059','et_ocs_132_2023',paragraphs([59])).
et_provenance_page('c132_2023_et_00059','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_et_00059','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00060','ET 7.1','acesso às bases de conhecimento do produto. É obrigatória a contratação do serviço de suporte técnico e direito de atualizações oficial junto ao FABRICANTE para todos os componentes da solução.').
clause_of('c132_2023_et_00060','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',60,'acesso às bases de conhecimento do produto. É obrigatória a contratação do serviço de suporte técnico e direito de atualizações oficial junto ao FABRICANTE para todos os componentes da solução.').
et_source_item('et_ocs_132_2023',60,'pagina_30').
et_source_location('et_ocs_132_2023',60,pages([30])).
et_specification('et_ocs_132_2023',60,'web_gateway_subscription_and_support','documented_item','acesso às bases de conhecimento do produto. É obrigatória a contratação do serviço de suporte técnico e direito de atualizações oficial junto ao FABRICANTE para todos os componentes da solução.').
et_provenance('c132_2023_et_00060','et_ocs_132_2023',paragraphs([60])).
et_provenance_page('c132_2023_et_00060','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00060','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00061','ET 7.2','7.2. São obrigações do serviço de suporte técnico:').
clause_of('c132_2023_et_00061','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',61,'7.2. São obrigações do serviço de suporte técnico:').
et_source_item('et_ocs_132_2023',61,'7.2').
et_source_location('et_ocs_132_2023',61,pages([30])).
et_specification('et_ocs_132_2023',61,'web_gateway_subscription_and_support','documented_item','7.2. São obrigações do serviço de suporte técnico:').
et_provenance('c132_2023_et_00061','et_ocs_132_2023',paragraphs([61])).
et_provenance_page('c132_2023_et_00061','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00061','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00062','ET 7.2.1','7.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades de todos os softwares envolvidos;').
clause_of('c132_2023_et_00062','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',62,'7.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades de todos os softwares envolvidos;').
et_source_item('et_ocs_132_2023',62,'7.2.1').
et_source_location('et_ocs_132_2023',62,pages([30])).
et_specification('et_ocs_132_2023',62,'web_gateway_subscription_and_support','documented_item','7.2.1. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades de todos os softwares envolvidos;').
et_provenance('c132_2023_et_00062','et_ocs_132_2023',paragraphs([62])).
et_provenance_page('c132_2023_et_00062','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00062','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00063','ET 7.2.2','7.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente da solução;').
clause_of('c132_2023_et_00063','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',63,'7.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente da solução;').
et_source_item('et_ocs_132_2023',63,'7.2.2').
et_source_location('et_ocs_132_2023',63,pages([30])).
et_specification('et_ocs_132_2023',63,'web_gateway_subscription_and_support','documented_item','7.2.2. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente da solução;').
et_provenance('c132_2023_et_00063','et_ocs_132_2023',paragraphs([63])).
et_provenance_page('c132_2023_et_00063','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00063','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00064','ET 7.2.3','7.2.3. resolver quaisquer problemas que limitem ou impeçam o funcionamento;').
clause_of('c132_2023_et_00064','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',64,'7.2.3. resolver quaisquer problemas que limitem ou impeçam o funcionamento;').
et_source_item('et_ocs_132_2023',64,'7.2.3').
et_source_location('et_ocs_132_2023',64,pages([30])).
et_specification('et_ocs_132_2023',64,'web_gateway_subscription_and_support','documented_item','7.2.3. resolver quaisquer problemas que limitem ou impeçam o funcionamento;').
et_provenance('c132_2023_et_00064','et_ocs_132_2023',paragraphs([64])).
et_provenance_page('c132_2023_et_00064','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00064','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00065','ET 7.2.4','7.2.4. orientar e acompanhar a execução de procedimentos de instalação, reinstalação e atualização de software do item ofertado;').
clause_of('c132_2023_et_00065','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',65,'7.2.4. orientar e acompanhar a execução de procedimentos de instalação, reinstalação e atualização de software do item ofertado;').
et_source_item('et_ocs_132_2023',65,'7.2.4').
et_source_location('et_ocs_132_2023',65,pages([30])).
et_specification('et_ocs_132_2023',65,'web_gateway_subscription_and_support','documented_item','7.2.4. orientar e acompanhar a execução de procedimentos de instalação, reinstalação e atualização de software do item ofertado;').
et_provenance('c132_2023_et_00065','et_ocs_132_2023',paragraphs([65])).
et_provenance_page('c132_2023_et_00065','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00065','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00066','ET 7.2.5','7.2.5. auxiliar no processo de migração do componente ATD para a nuvem;').
clause_of('c132_2023_et_00066','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',66,'7.2.5. auxiliar no processo de migração do componente ATD para a nuvem;').
et_source_item('et_ocs_132_2023',66,'7.2.5').
et_source_location('et_ocs_132_2023',66,pages([30])).
et_specification('et_ocs_132_2023',66,'web_gateway_subscription_and_support','documented_item','7.2.5. auxiliar no processo de migração do componente ATD para a nuvem;').
et_provenance('c132_2023_et_00066','et_ocs_132_2023',paragraphs([66])).
et_provenance_page('c132_2023_et_00066','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00066','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00067','ET 7.3','7.3. O serviço de suporte técnico contempla que a CONTRATADA deverá acompanhar e orientar a atualização todos os ambientes Web Gateway, ePolicy e ATD.').
clause_of('c132_2023_et_00067','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',67,'7.3. O serviço de suporte técnico contempla que a CONTRATADA deverá acompanhar e orientar a atualização todos os ambientes Web Gateway, ePolicy e ATD.').
et_source_item('et_ocs_132_2023',67,'7.3').
et_source_location('et_ocs_132_2023',67,pages([30])).
et_specification('et_ocs_132_2023',67,'web_gateway_subscription_and_support','documented_item','7.3. O serviço de suporte técnico contempla que a CONTRATADA deverá acompanhar e orientar a atualização todos os ambientes Web Gateway, ePolicy e ATD.').
et_provenance('c132_2023_et_00067','et_ocs_132_2023',paragraphs([67])).
et_provenance_page('c132_2023_et_00067','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00067','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00068','ET 7.3.1','7.3.1. Excetuando-se o ambiente TST o processo de atualização será realizado fora dos horários de expediente, após às 20h nos dias úteis, aos sábados, domingos e feriados.').
clause_of('c132_2023_et_00068','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',68,'7.3.1. Excetuando-se o ambiente TST o processo de atualização será realizado fora dos horários de expediente, após às 20h nos dias úteis, aos sábados, domingos e feriados.').
et_source_item('et_ocs_132_2023',68,'7.3.1').
et_source_location('et_ocs_132_2023',68,pages([30])).
et_specification('et_ocs_132_2023',68,'web_gateway_subscription_and_support','documented_item','7.3.1. Excetuando-se o ambiente TST o processo de atualização será realizado fora dos horários de expediente, após às 20h nos dias úteis, aos sábados, domingos e feriados.').
et_provenance('c132_2023_et_00068','et_ocs_132_2023',paragraphs([68])).
et_provenance_page('c132_2023_et_00068','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00068','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00069','ET 7.3.2','7.3.2. O procedimento de atualização deve ser documentado pela CONTRATADA e disponibilizado ao BNDES.').
clause_of('c132_2023_et_00069','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',69,'7.3.2. O procedimento de atualização deve ser documentado pela CONTRATADA e disponibilizado ao BNDES.').
et_source_item('et_ocs_132_2023',69,'7.3.2').
et_source_location('et_ocs_132_2023',69,pages([30])).
et_specification('et_ocs_132_2023',69,'web_gateway_subscription_and_support','documented_item','7.3.2. O procedimento de atualização deve ser documentado pela CONTRATADA e disponibilizado ao BNDES.').
et_provenance('c132_2023_et_00069','et_ocs_132_2023',paragraphs([69])).
et_provenance_page('c132_2023_et_00069','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00069','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00070','ET 7.4','7.4. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
clause_of('c132_2023_et_00070','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',70,'7.4. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_132_2023',70,'7.4').
et_source_location('et_ocs_132_2023',70,pages([30])).
et_specification('et_ocs_132_2023',70,'web_gateway_subscription_and_support','documented_item','7.4. O serviço de suporte técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_provenance('c132_2023_et_00070','et_ocs_132_2023',paragraphs([70])).
et_provenance_page('c132_2023_et_00070','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00070','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00071','ET 7.5','7.5. O serviço de suporte técnico poderá ser on site ou remoto, ou seja, deve ser possível, de acordo com a necessidade do BNDES, que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 8, a qualquer hora do dia.').
clause_of('c132_2023_et_00071','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',71,'7.5. O serviço de suporte técnico poderá ser on site ou remoto, ou seja, deve ser possível, de acordo com a necessidade do BNDES, que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 8, a qualquer hora do dia.').
et_source_item('et_ocs_132_2023',71,'7.5').
et_source_location('et_ocs_132_2023',71,pages([30])).
et_specification('et_ocs_132_2023',71,'web_gateway_subscription_and_support','documented_item','7.5. O serviço de suporte técnico poderá ser on site ou remoto, ou seja, deve ser possível, de acordo com a necessidade do BNDES, que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 8, a qualquer hora do dia.').
et_provenance('c132_2023_et_00071','et_ocs_132_2023',paragraphs([71])).
et_provenance_page('c132_2023_et_00071','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00071','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00072','ET 7.6','7.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação das máquinas virtuais, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
clause_of('c132_2023_et_00072','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',72,'7.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação das máquinas virtuais, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
et_source_item('et_ocs_132_2023',72,'7.6').
et_source_location('et_ocs_132_2023',72,pages([30])).
et_specification('et_ocs_132_2023',72,'web_gateway_subscription_and_support','documented_item','7.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação das máquinas virtuais, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte técnico.').
et_provenance('c132_2023_et_00072','et_ocs_132_2023',paragraphs([72])).
et_provenance_page('c132_2023_et_00072','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00072','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00073','ET 7.7','7.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, e e-mail para a abertura dos chamados de suporte técnico.').
clause_of('c132_2023_et_00073','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',73,'7.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, e e-mail para a abertura dos chamados de suporte técnico.').
et_source_item('et_ocs_132_2023',73,'7.7').
et_source_location('et_ocs_132_2023',73,pages([30])).
et_specification('et_ocs_132_2023',73,'web_gateway_subscription_and_support','documented_item','7.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, e e-mail para a abertura dos chamados de suporte técnico.').
et_provenance('c132_2023_et_00073','et_ocs_132_2023',paragraphs([73])).
et_provenance_page('c132_2023_et_00073','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00073','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00074','ET 7.8','7.8. Todos os chamados abertos como parte desse serviço deverão ser registrados').
clause_of('c132_2023_et_00074','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',74,'7.8. Todos os chamados abertos como parte desse serviço deverão ser registrados').
et_source_item('et_ocs_132_2023',74,'7.8').
et_source_location('et_ocs_132_2023',74,pages([30])).
et_specification('et_ocs_132_2023',74,'web_gateway_subscription_and_support','documented_item','7.8. Todos os chamados abertos como parte desse serviço deverão ser registrados').
et_provenance('c132_2023_et_00074','et_ocs_132_2023',paragraphs([74])).
et_provenance_page('c132_2023_et_00074','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_et_00074','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00075','ET 7.8','pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
clause_of('c132_2023_et_00075','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',75,'pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_source_item('et_ocs_132_2023',75,'pagina_31').
et_source_location('et_ocs_132_2023',75,pages([31])).
et_specification('et_ocs_132_2023',75,'web_gateway_subscription_and_support','documented_item','pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_provenance('c132_2023_et_00075','et_ocs_132_2023',paragraphs([75])).
et_provenance_page('c132_2023_et_00075','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00075','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00076','ET 7.8.1','7.8.1. data e hora em que ocorreu o problema;').
clause_of('c132_2023_et_00076','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',76,'7.8.1. data e hora em que ocorreu o problema;').
et_source_item('et_ocs_132_2023',76,'7.8.1').
et_source_location('et_ocs_132_2023',76,pages([31])).
et_specification('et_ocs_132_2023',76,'web_gateway_subscription_and_support','documented_item','7.8.1. data e hora em que ocorreu o problema;').
et_provenance('c132_2023_et_00076','et_ocs_132_2023',paragraphs([76])).
et_provenance_page('c132_2023_et_00076','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00076','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00077','ET 7.8.2','7.8.2. data e hora da abertura do chamado;').
clause_of('c132_2023_et_00077','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',77,'7.8.2. data e hora da abertura do chamado;').
et_source_item('et_ocs_132_2023',77,'7.8.2').
et_source_location('et_ocs_132_2023',77,pages([31])).
et_specification('et_ocs_132_2023',77,'web_gateway_subscription_and_support','documented_item','7.8.2. data e hora da abertura do chamado;').
et_provenance('c132_2023_et_00077','et_ocs_132_2023',paragraphs([77])).
et_provenance_page('c132_2023_et_00077','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00077','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00078','ET 7.8.3','7.8.3. classificação da gravidade do problema;').
clause_of('c132_2023_et_00078','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',78,'7.8.3. classificação da gravidade do problema;').
et_source_item('et_ocs_132_2023',78,'7.8.3').
et_source_location('et_ocs_132_2023',78,pages([31])).
et_specification('et_ocs_132_2023',78,'web_gateway_subscription_and_support','documented_item','7.8.3. classificação da gravidade do problema;').
et_provenance('c132_2023_et_00078','et_ocs_132_2023',paragraphs([78])).
et_provenance_page('c132_2023_et_00078','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00078','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00079','ET 7.8.4','7.8.4. descrição do problema;').
clause_of('c132_2023_et_00079','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',79,'7.8.4. descrição do problema;').
et_source_item('et_ocs_132_2023',79,'7.8.4').
et_source_location('et_ocs_132_2023',79,pages([31])).
et_specification('et_ocs_132_2023',79,'web_gateway_subscription_and_support','documented_item','7.8.4. descrição do problema;').
et_provenance('c132_2023_et_00079','et_ocs_132_2023',paragraphs([79])).
et_provenance_page('c132_2023_et_00079','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00079','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00080','ET 7.8.5','7.8.5. componentes afetados (quantidade e descrição);').
clause_of('c132_2023_et_00080','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',80,'7.8.5. componentes afetados (quantidade e descrição);').
et_source_item('et_ocs_132_2023',80,'7.8.5').
et_source_location('et_ocs_132_2023',80,pages([31])).
et_specification('et_ocs_132_2023',80,'web_gateway_subscription_and_support','documented_item','7.8.5. componentes afetados (quantidade e descrição);').
et_provenance('c132_2023_et_00080','et_ocs_132_2023',paragraphs([80])).
et_provenance_page('c132_2023_et_00080','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00080','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00081','ET 7.8.6','7.8.6. data e hora da resolução do problema (fechamento do chamado).').
clause_of('c132_2023_et_00081','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',81,'7.8.6. data e hora da resolução do problema (fechamento do chamado).').
et_source_item('et_ocs_132_2023',81,'7.8.6').
et_source_location('et_ocs_132_2023',81,pages([31])).
et_specification('et_ocs_132_2023',81,'web_gateway_subscription_and_support','documented_item','7.8.6. data e hora da resolução do problema (fechamento do chamado).').
et_provenance('c132_2023_et_00081','et_ocs_132_2023',paragraphs([81])).
et_provenance_page('c132_2023_et_00081','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00081','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00082','ET 7.9','7.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
clause_of('c132_2023_et_00082','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',82,'7.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_source_item('et_ocs_132_2023',82,'7.9').
et_source_location('et_ocs_132_2023',82,pages([31])).
et_specification('et_ocs_132_2023',82,'web_gateway_subscription_and_support','documented_item','7.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_provenance('c132_2023_et_00082','et_ocs_132_2023',paragraphs([82])).
et_provenance_page('c132_2023_et_00082','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00082','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00083','ET 7.10','7.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
clause_of('c132_2023_et_00083','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',83,'7.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_source_item('et_ocs_132_2023',83,'7.10').
et_source_location('et_ocs_132_2023',83,pages([31])).
et_specification('et_ocs_132_2023',83,'web_gateway_subscription_and_support','documented_item','7.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_provenance('c132_2023_et_00083','et_ocs_132_2023',paragraphs([83])).
et_provenance_page('c132_2023_et_00083','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00083','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00084','ET 7.11','7.11. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto da Contratada, para uma estação de trabalho do BNDES, acompanhado por um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico da Contratada para coleta de informações e aplicação de soluções. Esse acesso pode substituir o atendimento presencial em chamados de severidade Crítica (1).').
clause_of('c132_2023_et_00084','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',84,'7.11. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto da Contratada, para uma estação de trabalho do BNDES, acompanhado por um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico da Contratada para coleta de informações e aplicação de soluções. Esse acesso pode substituir o atendimento presencial em chamados de severidade Crítica (1).').
et_source_item('et_ocs_132_2023',84,'7.11').
et_source_location('et_ocs_132_2023',84,pages([31])).
et_specification('et_ocs_132_2023',84,'web_gateway_subscription_and_support','documented_item','7.11. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto da Contratada, para uma estação de trabalho do BNDES, acompanhado por um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico da Contratada para coleta de informações e aplicação de soluções. Esse acesso pode substituir o atendimento presencial em chamados de severidade Crítica (1).').
et_provenance('c132_2023_et_00084','et_ocs_132_2023',paragraphs([84])).
et_provenance_page('c132_2023_et_00084','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00084','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00085','ET 8','8. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c132_2023_et_00085','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',85,'8. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_132_2023',85,'8').
et_source_location('et_ocs_132_2023',85,pages([31])).
et_specification('et_ocs_132_2023',85,'web_gateway_subscription_and_support','documented_item','8. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_provenance('c132_2023_et_00085','et_ocs_132_2023',paragraphs([85])).
et_provenance_page('c132_2023_et_00085','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00085','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00086','ET 8.1','8.1. O Serviço de suporte técnico deve observar os critérios de níveis de serviço especificados na Tabela 2 - Níveis de serviço: Tabela 2 - Níveis de serviço Tempo para início de Severidade Descrição atendimento Problema grave ou impacto em toda a Crítica (1) 30 minutos empresa. Média (2) Problema com grande impacto. 60 minutos. Baixa (3) Problema menor ou impacto pequeno. 8 horas.').
clause_of('c132_2023_et_00086','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',86,'8.1. O Serviço de suporte técnico deve observar os critérios de níveis de serviço especificados na Tabela 2 - Níveis de serviço: Tabela 2 - Níveis de serviço Tempo para início de Severidade Descrição atendimento Problema grave ou impacto em toda a Crítica (1) 30 minutos empresa. Média (2) Problema com grande impacto. 60 minutos. Baixa (3) Problema menor ou impacto pequeno. 8 horas.').
et_source_item('et_ocs_132_2023',86,'8.1').
et_source_location('et_ocs_132_2023',86,pages([31])).
et_specification('et_ocs_132_2023',86,'web_gateway_subscription_and_support','documented_item','8.1. O Serviço de suporte técnico deve observar os critérios de níveis de serviço especificados na Tabela 2 - Níveis de serviço: Tabela 2 - Níveis de serviço Tempo para início de Severidade Descrição atendimento Problema grave ou impacto em toda a Crítica (1) 30 minutos empresa. Média (2) Problema com grande impacto. 60 minutos. Baixa (3) Problema menor ou impacto pequeno. 8 horas.').
et_provenance('c132_2023_et_00086','et_ocs_132_2023',paragraphs([86])).
et_provenance_page('c132_2023_et_00086','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00086','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00087','ET 8.2','8.2. O cálculo do tempo decorrido dos chamados de severidade crítica (1) é por hora corrida a partir da abertura do chamado, já para os chamados de severidade').
clause_of('c132_2023_et_00087','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',87,'8.2. O cálculo do tempo decorrido dos chamados de severidade crítica (1) é por hora corrida a partir da abertura do chamado, já para os chamados de severidade').
et_source_item('et_ocs_132_2023',87,'8.2').
et_source_location('et_ocs_132_2023',87,pages([31])).
et_specification('et_ocs_132_2023',87,'web_gateway_subscription_and_support','documented_item','8.2. O cálculo do tempo decorrido dos chamados de severidade crítica (1) é por hora corrida a partir da abertura do chamado, já para os chamados de severidade').
et_provenance('c132_2023_et_00087','et_ocs_132_2023',paragraphs([87])).
et_provenance_page('c132_2023_et_00087','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_et_00087','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00088','ET 8.2','Média (2) e Baixa (3) é utilizado o horário comercial.').
clause_of('c132_2023_et_00088','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',88,'Média (2) e Baixa (3) é utilizado o horário comercial.').
et_source_item('et_ocs_132_2023',88,'pagina_32').
et_source_location('et_ocs_132_2023',88,pages([32])).
et_specification('et_ocs_132_2023',88,'web_gateway_subscription_and_support','documented_item','Média (2) e Baixa (3) é utilizado o horário comercial.').
et_provenance('c132_2023_et_00088','et_ocs_132_2023',paragraphs([88])).
et_provenance_page('c132_2023_et_00088','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00088','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00089','ET 8.2.1','8.2.1. Considera-se horário comercial, aquele compreendido nos dias úteis entre 9h00 e 18h00, no horário de Brasília. Serão considerados apenas feriados nacionais e do estado e município do Rio de Janeiro.').
clause_of('c132_2023_et_00089','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',89,'8.2.1. Considera-se horário comercial, aquele compreendido nos dias úteis entre 9h00 e 18h00, no horário de Brasília. Serão considerados apenas feriados nacionais e do estado e município do Rio de Janeiro.').
et_source_item('et_ocs_132_2023',89,'8.2.1').
et_source_location('et_ocs_132_2023',89,pages([32])).
et_specification('et_ocs_132_2023',89,'web_gateway_subscription_and_support','documented_item','8.2.1. Considera-se horário comercial, aquele compreendido nos dias úteis entre 9h00 e 18h00, no horário de Brasília. Serão considerados apenas feriados nacionais e do estado e município do Rio de Janeiro.').
et_provenance('c132_2023_et_00089','et_ocs_132_2023',paragraphs([89])).
et_provenance_page('c132_2023_et_00089','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00089','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00090','ET 8.3','8.3. A Tabela 2 - Níveis de serviço prevê os prazos limites para o início do atendimento. Nos casos de severidade Crítica (1), o atendimento deve ser presencial (on site) ou através de acesso remoto, conforme descrito no item 7.11. No caso de severidade Média (2) e Baixa (3), o atendimento também poderá ser feito via telefone ou e-mail.').
clause_of('c132_2023_et_00090','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',90,'8.3. A Tabela 2 - Níveis de serviço prevê os prazos limites para o início do atendimento. Nos casos de severidade Crítica (1), o atendimento deve ser presencial (on site) ou através de acesso remoto, conforme descrito no item 7.11. No caso de severidade Média (2) e Baixa (3), o atendimento também poderá ser feito via telefone ou e-mail.').
et_source_item('et_ocs_132_2023',90,'8.3').
et_source_location('et_ocs_132_2023',90,pages([32])).
et_specification('et_ocs_132_2023',90,'web_gateway_subscription_and_support','documented_item','8.3. A Tabela 2 - Níveis de serviço prevê os prazos limites para o início do atendimento. Nos casos de severidade Crítica (1), o atendimento deve ser presencial (on site) ou através de acesso remoto, conforme descrito no item 7.11. No caso de severidade Média (2) e Baixa (3), o atendimento também poderá ser feito via telefone ou e-mail.').
et_provenance('c132_2023_et_00090','et_ocs_132_2023',paragraphs([90])).
et_provenance_page('c132_2023_et_00090','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00090','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00091','ET 8.4','8.4. O descumprimento dos prazos estabelecidos para a prestação dos serviços de suporte técnico sujeitará a CONTRATADA a descontos no respectivo valor mensal, por hora que exceda os prazos especificados na Tabela 2 - Níveis de serviço, conforme especificado na Tabela 3 - Percentual de ajuste por hora: Tabela 3 - Percentual de ajuste por hora Severidade Percentual de ajuste Crítica (1) de 5,0% (cinco por cento) Média (2) de 3% (três por cento) Baixa (3) de 1% (um por cento)').
clause_of('c132_2023_et_00091','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',91,'8.4. O descumprimento dos prazos estabelecidos para a prestação dos serviços de suporte técnico sujeitará a CONTRATADA a descontos no respectivo valor mensal, por hora que exceda os prazos especificados na Tabela 2 - Níveis de serviço, conforme especificado na Tabela 3 - Percentual de ajuste por hora: Tabela 3 - Percentual de ajuste por hora Severidade Percentual de ajuste Crítica (1) de 5,0% (cinco por cento) Média (2) de 3% (três por cento) Baixa (3) de 1% (um por cento)').
et_source_item('et_ocs_132_2023',91,'8.4').
et_source_location('et_ocs_132_2023',91,pages([32])).
et_specification('et_ocs_132_2023',91,'web_gateway_subscription_and_support','documented_item','8.4. O descumprimento dos prazos estabelecidos para a prestação dos serviços de suporte técnico sujeitará a CONTRATADA a descontos no respectivo valor mensal, por hora que exceda os prazos especificados na Tabela 2 - Níveis de serviço, conforme especificado na Tabela 3 - Percentual de ajuste por hora: Tabela 3 - Percentual de ajuste por hora Severidade Percentual de ajuste Crítica (1) de 5,0% (cinco por cento) Média (2) de 3% (três por cento) Baixa (3) de 1% (um por cento)').
et_provenance('c132_2023_et_00091','et_ocs_132_2023',paragraphs([91])).
et_provenance_page('c132_2023_et_00091','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00091','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00092','ET 8.5','8.5. O ajuste estabelecido no item 8.4 será comunicado à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c132_2023_et_00092','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',92,'8.5. O ajuste estabelecido no item 8.4 será comunicado à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_132_2023',92,'8.5').
et_source_location('et_ocs_132_2023',92,pages([32])).
et_specification('et_ocs_132_2023',92,'web_gateway_subscription_and_support','documented_item','8.5. O ajuste estabelecido no item 8.4 será comunicado à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c132_2023_et_00092','et_ocs_132_2023',paragraphs([92])).
et_provenance_page('c132_2023_et_00092','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00092','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00093','ET 8.6','8.6. Os prazos máximos estipulados na Tabela 2 - Níveis de serviço poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c132_2023_et_00093','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',93,'8.6. Os prazos máximos estipulados na Tabela 2 - Níveis de serviço poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_132_2023',93,'8.6').
et_source_location('et_ocs_132_2023',93,pages([32])).
et_specification('et_ocs_132_2023',93,'web_gateway_subscription_and_support','documented_item','8.6. Os prazos máximos estipulados na Tabela 2 - Níveis de serviço poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c132_2023_et_00093','et_ocs_132_2023',paragraphs([93])).
et_provenance_page('c132_2023_et_00093','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00093','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00094','ET 8.7','8.7. A contagem do tempo para início de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c132_2023_et_00094','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',94,'8.7. A contagem do tempo para início de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_132_2023',94,'8.7').
et_source_location('et_ocs_132_2023',94,pages([32])).
et_specification('et_ocs_132_2023',94,'web_gateway_subscription_and_support','documented_item','8.7. A contagem do tempo para início de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c132_2023_et_00094','et_ocs_132_2023',paragraphs([94])).
et_provenance_page('c132_2023_et_00094','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00094','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00095','ET 8.8','8.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c132_2023_et_00095','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',95,'8.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_132_2023',95,'8.8').
et_source_location('et_ocs_132_2023',95,pages([32])).
et_specification('et_ocs_132_2023',95,'web_gateway_subscription_and_support','documented_item','8.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c132_2023_et_00095','et_ocs_132_2023',paragraphs([95])).
et_provenance_page('c132_2023_et_00095','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00095','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00096','ET 8.9','8.9. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço').
clause_of('c132_2023_et_00096','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',96,'8.9. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço').
et_source_item('et_ocs_132_2023',96,'8.9').
et_source_location('et_ocs_132_2023',96,pages([32])).
et_specification('et_ocs_132_2023',96,'web_gateway_subscription_and_support','documented_item','8.9. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço').
et_provenance('c132_2023_et_00096','et_ocs_132_2023',paragraphs([96])).
et_provenance_page('c132_2023_et_00096','et_ocs_132_2023',pages([32])).
et_clause_scope('c132_2023_et_00096','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00097','ET 8.9','não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c132_2023_et_00097','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',97,'não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_132_2023',97,'pagina_33').
et_source_location('et_ocs_132_2023',97,pages([33])).
et_specification('et_ocs_132_2023',97,'web_gateway_subscription_and_support','documented_item','não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c132_2023_et_00097','et_ocs_132_2023',paragraphs([97])).
et_provenance_page('c132_2023_et_00097','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00097','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00098','ET 8.9.1','8.9.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c132_2023_et_00098','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',98,'8.9.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_132_2023',98,'8.9.1').
et_source_location('et_ocs_132_2023',98,pages([33])).
et_specification('et_ocs_132_2023',98,'web_gateway_subscription_and_support','documented_item','8.9.1. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c132_2023_et_00098','et_ocs_132_2023',paragraphs([98])).
et_provenance_page('c132_2023_et_00098','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00098','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00099','ET 9','9. PENALIDADES').
clause_of('c132_2023_et_00099','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',99,'9. PENALIDADES').
et_source_item('et_ocs_132_2023',99,'9').
et_source_location('et_ocs_132_2023',99,pages([33])).
et_specification('et_ocs_132_2023',99,'web_gateway_subscription_and_support','documented_item','9. PENALIDADES').
et_provenance('c132_2023_et_00099','et_ocs_132_2023',paragraphs([99])).
et_provenance_page('c132_2023_et_00099','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00099','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00100','ET 9.1','9.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c132_2023_et_00100','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',100,'9.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_132_2023',100,'9.1').
et_source_location('et_ocs_132_2023',100,pages([33])).
et_specification('et_ocs_132_2023',100,'web_gateway_subscription_and_support','documented_item','9.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c132_2023_et_00100','et_ocs_132_2023',paragraphs([100])).
et_provenance_page('c132_2023_et_00100','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00100','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00101','ET 9.1.1','9.1.1. Advertência;').
clause_of('c132_2023_et_00101','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',101,'9.1.1. Advertência;').
et_source_item('et_ocs_132_2023',101,'9.1.1').
et_source_location('et_ocs_132_2023',101,pages([33])).
et_specification('et_ocs_132_2023',101,'web_gateway_subscription_and_support','documented_item','9.1.1. Advertência;').
et_provenance('c132_2023_et_00101','et_ocs_132_2023',paragraphs([101])).
et_provenance_page('c132_2023_et_00101','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00101','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00102','ET 9.1.2','9.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c132_2023_et_00102','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',102,'9.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_132_2023',102,'9.1.2').
et_source_location('et_ocs_132_2023',102,pages([33])).
et_specification('et_ocs_132_2023',102,'web_gateway_subscription_and_support','documented_item','9.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c132_2023_et_00102','et_ocs_132_2023',paragraphs([102])).
et_provenance_page('c132_2023_et_00102','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00102','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00103','ET 9.1.3','9.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c132_2023_et_00103','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',103,'9.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_132_2023',103,'9.1.3').
et_source_location('et_ocs_132_2023',103,pages([33])).
et_specification('et_ocs_132_2023',103,'web_gateway_subscription_and_support','documented_item','9.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c132_2023_et_00103','et_ocs_132_2023',paragraphs([103])).
et_provenance_page('c132_2023_et_00103','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00103','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00104','ET 9.2','9.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c132_2023_et_00104','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',104,'9.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_132_2023',104,'9.2').
et_source_location('et_ocs_132_2023',104,pages([33])).
et_specification('et_ocs_132_2023',104,'web_gateway_subscription_and_support','documented_item','9.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c132_2023_et_00104','et_ocs_132_2023',paragraphs([104])).
et_provenance_page('c132_2023_et_00104','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00104','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00105','ET 9.3','9.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c132_2023_et_00105','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',105,'9.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_132_2023',105,'9.3').
et_source_location('et_ocs_132_2023',105,pages([33])).
et_specification('et_ocs_132_2023',105,'web_gateway_subscription_and_support','documented_item','9.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c132_2023_et_00105','et_ocs_132_2023',paragraphs([105])).
et_provenance_page('c132_2023_et_00105','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00105','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00106','ET 9.4','9.4. O somatório de todas as penalidades aplicadas em razão do item 9.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c132_2023_et_00106','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',106,'9.4. O somatório de todas as penalidades aplicadas em razão do item 9.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_132_2023',106,'9.4').
et_source_location('et_ocs_132_2023',106,pages([33])).
et_specification('et_ocs_132_2023',106,'web_gateway_subscription_and_support','documented_item','9.4. O somatório de todas as penalidades aplicadas em razão do item 9.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c132_2023_et_00106','et_ocs_132_2023',paragraphs([106])).
et_provenance_page('c132_2023_et_00106','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00106','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00107','ET 9.5','9.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c132_2023_et_00107','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',107,'9.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_132_2023',107,'9.5').
et_source_location('et_ocs_132_2023',107,pages([33])).
et_specification('et_ocs_132_2023',107,'web_gateway_subscription_and_support','documented_item','9.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c132_2023_et_00107','et_ocs_132_2023',paragraphs([107])).
et_provenance_page('c132_2023_et_00107','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00107','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00108','ET 10','10. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c132_2023_et_00108','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',108,'10. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_132_2023',108,'10').
et_source_location('et_ocs_132_2023',108,pages([33])).
et_specification('et_ocs_132_2023',108,'web_gateway_subscription_and_support','documented_item','10. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c132_2023_et_00108','et_ocs_132_2023',paragraphs([108])).
et_provenance_page('c132_2023_et_00108','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00108','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00109','ET 10.1','10.1. A vigência do Contrato será de 12 (doze) meses, contados a partir de 25/04/2023').
clause_of('c132_2023_et_00109','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',109,'10.1. A vigência do Contrato será de 12 (doze) meses, contados a partir de 25/04/2023').
et_source_item('et_ocs_132_2023',109,'10.1').
et_source_location('et_ocs_132_2023',109,pages([33])).
et_specification('et_ocs_132_2023',109,'web_gateway_subscription_and_support','documented_item','10.1. A vigência do Contrato será de 12 (doze) meses, contados a partir de 25/04/2023').
et_provenance('c132_2023_et_00109','et_ocs_132_2023',paragraphs([109])).
et_provenance_page('c132_2023_et_00109','et_ocs_132_2023',pages([33])).
et_clause_scope('c132_2023_et_00109','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00110','ET 10.1','ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
clause_of('c132_2023_et_00110','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',110,'ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
et_source_item('et_ocs_132_2023',110,'pagina_34').
et_source_location('et_ocs_132_2023',110,pages([34])).
et_specification('et_ocs_132_2023',110,'web_gateway_subscription_and_support','documented_item','ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação até o limite legal de 60 meses.').
et_provenance('c132_2023_et_00110','et_ocs_132_2023',paragraphs([110])).
et_provenance_page('c132_2023_et_00110','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00110','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00111','ET 11','11. REAJUSTE').
clause_of('c132_2023_et_00111','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',111,'11. REAJUSTE').
et_source_item('et_ocs_132_2023',111,'11').
et_source_location('et_ocs_132_2023',111,pages([34])).
et_specification('et_ocs_132_2023',111,'web_gateway_subscription_and_support','documented_item','11. REAJUSTE').
et_provenance('c132_2023_et_00111','et_ocs_132_2023',paragraphs([111])).
et_provenance_page('c132_2023_et_00111','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00111','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00112','ET 11.1','11.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c132_2023_et_00112','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',112,'11.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_132_2023',112,'11.1').
et_source_location('et_ocs_132_2023',112,pages([34])).
et_specification('et_ocs_132_2023',112,'web_gateway_subscription_and_support','documented_item','11.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c132_2023_et_00112','et_ocs_132_2023',paragraphs([112])).
et_provenance_page('c132_2023_et_00112','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00112','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00113','ET 12','12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c132_2023_et_00113','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',113,'12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_132_2023',113,'12').
et_source_location('et_ocs_132_2023',113,pages([34])).
et_specification('et_ocs_132_2023',113,'web_gateway_subscription_and_support','documented_item','12. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c132_2023_et_00113','et_ocs_132_2023',paragraphs([113])).
et_provenance_page('c132_2023_et_00113','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00113','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00114','ET 12.1','12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of('c132_2023_et_00114','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',114,'12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item('et_ocs_132_2023',114,'12.1').
et_source_location('et_ocs_132_2023',114,pages([34])).
et_specification('et_ocs_132_2023',114,'web_gateway_subscription_and_support','documented_item','12.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_provenance('c132_2023_et_00114','et_ocs_132_2023',paragraphs([114])).
et_provenance_page('c132_2023_et_00114','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00114','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00115','ET 12.1.1','12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização;').
clause_of('c132_2023_et_00115','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',115,'12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização;').
et_source_item('et_ocs_132_2023',115,'12.1.1').
et_source_location('et_ocs_132_2023',115,pages([34])).
et_specification('et_ocs_132_2023',115,'web_gateway_subscription_and_support','documented_item','12.1.1. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico e atualização;').
et_provenance('c132_2023_et_00115','et_ocs_132_2023',paragraphs([115])).
et_provenance_page('c132_2023_et_00115','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00115','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00116','ET 12.1.2','12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c132_2023_et_00116','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',116,'12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_132_2023',116,'12.1.2').
et_source_location('et_ocs_132_2023',116,pages([34])).
et_specification('et_ocs_132_2023',116,'web_gateway_subscription_and_support','documented_item','12.1.2. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c132_2023_et_00116','et_ocs_132_2023',paragraphs([116])).
et_provenance_page('c132_2023_et_00116','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00116','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00117','ET 12.1.3','12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c132_2023_et_00117','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',117,'12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_132_2023',117,'12.1.3').
et_source_location('et_ocs_132_2023',117,pages([34])).
et_specification('et_ocs_132_2023',117,'web_gateway_subscription_and_support','documented_item','12.1.3. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c132_2023_et_00117','et_ocs_132_2023',paragraphs([117])).
et_provenance_page('c132_2023_et_00117','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00117','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00118','ET 12.1.4','12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c132_2023_et_00118','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',118,'12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_132_2023',118,'12.1.4').
et_source_location('et_ocs_132_2023',118,pages([34])).
et_specification('et_ocs_132_2023',118,'web_gateway_subscription_and_support','documented_item','12.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c132_2023_et_00118','et_ocs_132_2023',paragraphs([118])).
et_provenance_page('c132_2023_et_00118','et_ocs_132_2023',pages([34])).
et_clause_scope('c132_2023_et_00118','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00119','ET 12.1.5','12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c132_2023_et_00119','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',119,'12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_132_2023',119,'12.1.5').
et_source_location('et_ocs_132_2023',119,pages([35])).
et_specification('et_ocs_132_2023',119,'web_gateway_subscription_and_support','documented_item','12.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c132_2023_et_00119','et_ocs_132_2023',paragraphs([119])).
et_provenance_page('c132_2023_et_00119','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00119','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00120','ET 12.1.6','12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c132_2023_et_00120','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',120,'12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_132_2023',120,'12.1.6').
et_source_location('et_ocs_132_2023',120,pages([35])).
et_specification('et_ocs_132_2023',120,'web_gateway_subscription_and_support','documented_item','12.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c132_2023_et_00120','et_ocs_132_2023',paragraphs([120])).
et_provenance_page('c132_2023_et_00120','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00120','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00121','ET 12.1.7','12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c132_2023_et_00121','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',121,'12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_132_2023',121,'12.1.7').
et_source_location('et_ocs_132_2023',121,pages([35])).
et_specification('et_ocs_132_2023',121,'web_gateway_subscription_and_support','documented_item','12.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c132_2023_et_00121','et_ocs_132_2023',paragraphs([121])).
et_provenance_page('c132_2023_et_00121','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00121','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00122','ET 12.1.8','12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c132_2023_et_00122','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',122,'12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_132_2023',122,'12.1.8').
et_source_location('et_ocs_132_2023',122,pages([35])).
et_specification('et_ocs_132_2023',122,'web_gateway_subscription_and_support','documented_item','12.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c132_2023_et_00122','et_ocs_132_2023',paragraphs([122])).
et_provenance_page('c132_2023_et_00122','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00122','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00123','ET 12.1.9','12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c132_2023_et_00123','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',123,'12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_132_2023',123,'12.1.9').
et_source_location('et_ocs_132_2023',123,pages([35])).
et_specification('et_ocs_132_2023',123,'web_gateway_subscription_and_support','documented_item','12.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c132_2023_et_00123','et_ocs_132_2023',paragraphs([123])).
et_provenance_page('c132_2023_et_00123','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00123','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00124','ET 12.1.10','12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c132_2023_et_00124','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',124,'12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_132_2023',124,'12.1.10').
et_source_location('et_ocs_132_2023',124,pages([35])).
et_specification('et_ocs_132_2023',124,'web_gateway_subscription_and_support','documented_item','12.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_provenance('c132_2023_et_00124','et_ocs_132_2023',paragraphs([124])).
et_provenance_page('c132_2023_et_00124','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00124','general').
contract_clause('contrato_ocs_132_2023','c132_2023_et_00125','ET 13','13. ESTIMATIVA DE PREÇOS Suporte Webgateway McAfee Quantidade de usuários (A1) 4.000 Valor mensal unitário do suporte da solução (A2) R$ 2,17 Período em meses 12 R$ Subtotal (A) A = (A1 * A2 )*24 104.160,00 R$ Valor Global da Proposta (A) 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais').
clause_of('c132_2023_et_00125','contrato_ocs_132_2023').
et_source_paragraph('et_ocs_132_2023',125,'13. ESTIMATIVA DE PREÇOS Suporte Webgateway McAfee Quantidade de usuários (A1) 4.000 Valor mensal unitário do suporte da solução (A2) R$ 2,17 Período em meses 12 R$ Subtotal (A) A = (A1 * A2 )*24 104.160,00 R$ Valor Global da Proposta (A) 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais').
et_source_item('et_ocs_132_2023',125,'13').
et_source_location('et_ocs_132_2023',125,pages([35])).
et_specification('et_ocs_132_2023',125,'web_gateway_subscription_and_support','documented_item','13. ESTIMATIVA DE PREÇOS Suporte Webgateway McAfee Quantidade de usuários (A1) 4.000 Valor mensal unitário do suporte da solução (A2) R$ 2,17 Período em meses 12 R$ Subtotal (A) A = (A1 * A2 )*24 104.160,00 R$ Valor Global da Proposta (A) 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais').
et_provenance('c132_2023_et_00125','et_ocs_132_2023',paragraphs([125])).
et_provenance_page('c132_2023_et_00125','et_ocs_132_2023',pages([35])).
et_clause_scope('c132_2023_et_00125','general').
et_document('et_ocs_132_2023','Contrato_OCS_132_2023.pdf','8727d5eba8e094661614ef0894d7c0b426887474ae8a341594343c5751ec52e0').
et_document_for_contract('et_ocs_132_2023','contrato_ocs_132_2023').
et_document_pdf_pages('et_ocs_132_2023',[25,26,27,28,29,30,31,32,33,34,35]).
et_document_link('et_ocs_132_2023','contrato_ocs_132_2023','c132_2023_main_00004').
annex_document_status('contrato_ocs_132_2023',2,'contract_annex_document').
annex_source_unit('doc_ocs_132_2023',2,'page_36',[36],'@) BNDES Classificagéo: Documento Ostensivo (Lei n® 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 36').
annex_source_unit('doc_ocs_132_2023',2,'page_37',[37],'n t 0 UT AsouTNet INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 et Fone/Fax: 11 5612 8200 PREGAO ELETRONICO N° 003/2023 - BNDES ANEXO II - PROPOSTA PREGAO ELETRONICO N° 003/2023 — BNDES LICITANTE: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREGO: Rua Mediterraneo, 27, Conj. 11 - Jardim do Mar - Sao Bernardo do Campo/ SP TELEFONE: (11) 5612-8200 E-MAIL: aboutnet@aboutnet.com.br REPRESENTANTE LEGAL: Delson Athayde Alves NACIONALIDADE: Brasileiro ESTADO CIVIL: Pe PROFISSAO: Empresario FUNGAO NA SOCIEDADE: Diretor Financeiro RG: i CPF: ESTABELECIMENTOS VINCULADOS A EXECUCGAO CONTRATUAL (MATRIZ/FILIAL): RAZAO SOCIAL: ABOUTNET INFORMATICA LTDA CNP4J: 07.751.724/0001-16 ENDERECO: Rua Mediterraneo, 27, Conj. 11 - Jardim do Mar - Sao Bernardo do Campo/ SP DESCRICAO DO OBJETO OFERTADO: contratacdo de servicos de subscricao para atualizagao e suporte técnico da solugao de filtro de conteudo web McAfee Web Gateway. porte Webgateway Ex-McAfee (atual Sky Quantidade de usuarios (A1) 4.000 Valor mensal unitario do suporte da solugao (A2) RS 2,17 Perfodo em meses 12 (doze) 12 (doze) Subtotal (A) A = (A1 * A2)*12 RS 104.160,00 Valor Global da Proposta (A) RS- RS 104.160,00 Cento e quatro mil cento e sessenta Valor Global da Proposta por extenso de (A) reais O Licitante ABOUTNET INFORMATICA LTDA decliara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condicdes de execugao do objeto, propondo sua execugao pelo valor global de R$ 104.160,00 (Cento e quatro mil, cento e sessenta reais), observado(s) 0(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n° 01/2019, baseada no Acdrdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. RUA MEDITERRANEO, 27, C3. 11 - JD. Do Mar - CEP: 09750-420 - SAo BERNARDO Do Campo - SP').
annex_source_unit('doc_ocs_132_2023',2,'page_38',[38],'aGOUT AsouTNeT INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 \\ I.E. 799.118.325.112 per Fone/Fax: 11 5612 8200 Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante ABOUTNET INFORMATICA LTDA informa que a validade da presente proposta é de 60 (Sessenta) dias. Rio de Janeiro, 24 de abril de 2023. Documento assinado digitalmente br DELSON ATHAYDE ALVES Verifique em https://validar iti. gov.br Delson Athayde Alves CPF: ****Empresa Optante Pelo Simples Nacional***** RUA MEDITERRANEO, 27, C3. 11 - JD. Do Mar - CEP: 09750-420 - SAo BERNARDO Do Campo - SP').
annex_document_status('contrato_ocs_132_2023',3,'contract_annex_document').
annex_source_unit('doc_ocs_132_2023',3,'page_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem cobertura dos Diligência da Atraso na execução do serviços de Contratada na objeto contratual por Contratada suporte e execução culpa da Contratada. aplicação de contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato cobertura dos Planejamento próprios do risco Contratada serviços de empresarial. ordinário da atividade suporte. empresarial ou da execução. Cumprimento Risco Atinente pelo BNDES Período sem Ao Tempo da Atraso na execução do das atividades cobertura dos Execução objeto contratual por necessárias a BNDES serviços de culpa do BNDES regular suporte. execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais Aumento do Revisão de como fatos do príncipe, custo do produto BNDES preço. caso fortuito ou de e/ou do serviço. força maior, bem como o retardamento determinado pelo BNDES, que 39').
annex_source_unit('doc_ocs_132_2023',3,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou mudança da atividade diminuição do Planejamento Contratada empresarial, bem como lucro da tributário. por erro da Contratada Contratada. na avaliação da hipótese de incidência tributária. Instrumentos Aumento do financeiros Variação da taxa de custo do produto de proteção Contratada câmbio e/ou do serviço. cambial (hedge). Risco da Elevação dos custos Atividade operacionais para o Empresarial desenvolvimento da atividade empresarial em geral e para a Aumento do Reajuste anual execução do objeto em custo do produto BNDES de preço. particular, tais como e/ou do serviço. aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos Planejamento Contratado na linha anterior, Aumento do empresarial. quando superior ao custo do produto índice de reajuste e/ou do serviço. 40').
annex_source_unit('doc_ocs_132_2023',3,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Geração de Ressarcimento custos , pela Responsabilização do trabalhistas e/ou Contratada, ou BNDES por verbas previdenciários retenção de trabalhistas e Riscos para o BNDES, pagamento e previdenciárias dos Trabalhista e além de compensação Contratada profissionais da Previdenciário eventuais com valores a Contratada alocados na honorários esta devidos, execução do objeto advocatícios, da quantia contratual. multas e verbas despendida sucumbenciais. pelo BNDES. Ressarcimento , Responsabilização do pela BNDES por Contratada, recolhimento indevido ou retenção de Risco em valor menor ou Débito ou pagamento e Tributário maior que o crédito tributário compensação Contratada e Fiscal (não necessário, ou ainda de ou fiscal (não com valores a tributário). ausência de tributário). esta devidos, recolhimento, quando da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 41').
annex_document_status('contrato_ocs_132_2023',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_132_2023',4,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ABOUTNET INFORMÁTICA LTDA, com sede em Rua Mediterrâneo 27, Sala 11, Jardim Do Mar, CEP 09750-420, 7075 - SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 132/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
annex_source_unit('doc_ocs_132_2023',4,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 132/2023. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 132/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 132/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 132/2023, a observância do presente Termo, adotando todas 43').
annex_source_unit('doc_ocs_132_2023',4,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 132/2023. DE ACORDO, _______________________________________ RESPONSÁVEL 44').
document_unit_parent('c132_2023_norm_0001','c132_2023_main_00004').
contract_provenance('c132_2023_norm_0001','doc_ocs_132_2023',paragraphs([4])).
contract_provenance_page('c132_2023_norm_0001','doc_ocs_132_2023',pages([2])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de Subscrição para Atualização e Suporte Técnico da solução de filtro de conteúdo web McAfee Web Gateway, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 006/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c132_2023_norm_0001','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0001','duty_to_act','c132_2023_provider','perform_contracted_service','none','general').
contract_action_target('c132_2023_norm_0001','perform_contracted_service','web_gateway_subscription_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c132_2023_lm_0001','duty_to_act').
instance_of('c132_2023_lm_0001','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0001','c132_2023_norm_0001').
legal_moment_bearer('c132_2023_lm_0001','c132_2023_provider').
legal_moment_action('c132_2023_lm_0001','perform_contracted_service').
legal_moment_condition('c132_2023_lm_0001','none').
legal_moment_part_of_agreement('c132_2023_lm_0001','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0001','duty_to_act','c132_2023_provider','perform_contracted_service').
document_unit_parent('c132_2023_norm_0002','c132_2023_main_00121').
contract_provenance('c132_2023_norm_0002','doc_ocs_132_2023',paragraphs([121])).
contract_provenance_page('c132_2023_norm_0002','doc_ocs_132_2023',pages([18])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c132_2023_norm_0002','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0002','right_to_action','c132_2023_customer','audit_contract_execution','none','general').
contract_action_target('c132_2023_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c132_2023_lm_0002','right_to_action').
instance_of('c132_2023_lm_0002','sc_entitlement').
legal_moment_source('c132_2023_lm_0002','c132_2023_norm_0002').
legal_moment_bearer('c132_2023_lm_0002','c132_2023_customer').
legal_moment_action('c132_2023_lm_0002','audit_contract_execution').
legal_moment_condition('c132_2023_lm_0002','none').
legal_moment_part_of_agreement('c132_2023_lm_0002','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0002','right_to_action','c132_2023_customer','audit_contract_execution').
document_unit_parent('c132_2023_norm_0003','c132_2023_main_00108').
contract_provenance('c132_2023_norm_0003','doc_ocs_132_2023',paragraphs([108])).
contract_provenance_page('c132_2023_norm_0003','doc_ocs_132_2023',pages([14])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c132_2023_norm_0003','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0003','duty_to_act','c132_2023_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c132_2023_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c132_2023_lm_0003','duty_to_act').
instance_of('c132_2023_lm_0003','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0003','c132_2023_norm_0003').
legal_moment_bearer('c132_2023_lm_0003','c132_2023_provider').
legal_moment_action('c132_2023_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c132_2023_lm_0003','none').
legal_moment_part_of_agreement('c132_2023_lm_0003','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0003','duty_to_act','c132_2023_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c132_2023_norm_0004','c132_2023_main_00090').
contract_provenance('c132_2023_norm_0004','doc_ocs_132_2023',paragraphs([90])).
contract_provenance_page('c132_2023_norm_0004','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c132_2023_norm_0004','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0004','duty_to_act','c132_2023_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c132_2023_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c132_2023_lm_0004','duty_to_act').
instance_of('c132_2023_lm_0004','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0004','c132_2023_norm_0004').
legal_moment_bearer('c132_2023_lm_0004','c132_2023_provider').
legal_moment_action('c132_2023_lm_0004','return_customer_resources').
legal_moment_condition('c132_2023_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c132_2023_lm_0004','contrato_ocs_132_2023').
document_unit_parent('c132_2023_norm_0005','c132_2023_main_00090').
contract_provenance('c132_2023_norm_0005','doc_ocs_132_2023',paragraphs([90])).
contract_provenance_page('c132_2023_norm_0005','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c132_2023_norm_0005','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0005','duty_to_act','c132_2023_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c132_2023_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c132_2023_lm_0005','duty_to_act').
instance_of('c132_2023_lm_0005','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0005','c132_2023_norm_0005').
legal_moment_bearer('c132_2023_lm_0005','c132_2023_provider').
legal_moment_action('c132_2023_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c132_2023_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c132_2023_lm_0005','contrato_ocs_132_2023').
document_unit_parent('c132_2023_norm_0006','c132_2023_main_00090').
contract_provenance('c132_2023_norm_0006','doc_ocs_132_2023',paragraphs([90])).
contract_provenance_page('c132_2023_norm_0006','doc_ocs_132_2023',pages([12])).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c132_2023_norm_0006','contrato_ocs_132_2023').
contract_legal_relation('c132_2023_norm_0006','duty_to_act','c132_2023_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c132_2023_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c132_2023_lm_0006','duty_to_act').
instance_of('c132_2023_lm_0006','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0006','c132_2023_norm_0006').
legal_moment_bearer('c132_2023_lm_0006','c132_2023_provider').
legal_moment_action('c132_2023_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c132_2023_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c132_2023_lm_0006','contrato_ocs_132_2023').
annex_source_unit('doc_ocs_132_2023',4,'clausula_primeira',[42],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 132/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_132_2023',4,'clausula_primeira','c132_2023_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c132_2023_norm_0007','doc_ocs_132_2023',4,'clausula_primeira',[42]).
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 132/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c132_2023_norm_0007','contrato_ocs_132_2023').
annex_legal_relation('c132_2023_norm_0007','duty_to_act','c132_2023_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c132_2023_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c132_2023_lm_0007','duty_to_act').
instance_of('c132_2023_lm_0007','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0007','c132_2023_norm_0007').
legal_moment_bearer('c132_2023_lm_0007','c132_2023_provider').
legal_moment_action('c132_2023_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c132_2023_lm_0007','none').
legal_moment_part_of_agreement('c132_2023_lm_0007','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0007','duty_to_act','c132_2023_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c132_2023_norm_0008','c132_2023_et_00059').
et_provenance('c132_2023_norm_0008','et_ocs_132_2023',paragraphs([59])).
et_provenance_page('c132_2023_norm_0008','et_ocs_132_2023',pages([29])).
et_clause_scope('c132_2023_norm_0008','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0008','ET 7.1','7.1. A prestação do serviço de atualização e suporte técnico abrangerá todos os componentes da solução e deve incluir serviço de suporte técnico oficial da FABRICANTE e o serviço que dá direito a atualização da ferramenta, bem como').
clause_of('c132_2023_norm_0008','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0008','duty_to_act','c132_2023_provider','provide_software_updates_and_support','none','general').
et_action_target('c132_2023_norm_0008','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c132_2023_lm_0008','duty_to_act').
instance_of('c132_2023_lm_0008','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0008','c132_2023_norm_0008').
legal_moment_bearer('c132_2023_lm_0008','c132_2023_provider').
legal_moment_action('c132_2023_lm_0008','provide_software_updates_and_support').
legal_moment_condition('c132_2023_lm_0008','none').
legal_moment_part_of_agreement('c132_2023_lm_0008','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0008','duty_to_act','c132_2023_provider','provide_software_updates_and_support').
document_unit_parent('c132_2023_norm_0009','c132_2023_et_00064').
et_provenance('c132_2023_norm_0009','et_ocs_132_2023',paragraphs([64])).
et_provenance_page('c132_2023_norm_0009','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_norm_0009','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0009','ET 7.2.3','7.2.3. resolver quaisquer problemas que limitem ou impeçam o funcionamento;').
clause_of('c132_2023_norm_0009','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0009','duty_to_act','c132_2023_provider','provide_technical_support','none','general').
et_action_target('c132_2023_norm_0009','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c132_2023_lm_0009','duty_to_act').
instance_of('c132_2023_lm_0009','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0009','c132_2023_norm_0009').
legal_moment_bearer('c132_2023_lm_0009','c132_2023_provider').
legal_moment_action('c132_2023_lm_0009','provide_technical_support').
legal_moment_condition('c132_2023_lm_0009','none').
legal_moment_part_of_agreement('c132_2023_lm_0009','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0009','duty_to_act','c132_2023_provider','provide_technical_support').
document_unit_parent('c132_2023_norm_0010','c132_2023_et_00071').
et_provenance('c132_2023_norm_0010','et_ocs_132_2023',paragraphs([71])).
et_provenance_page('c132_2023_norm_0010','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_norm_0010','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0010','ET 7.5','7.5. O serviço de suporte técnico poderá ser on site ou remoto, ou seja, deve ser possível, de acordo com a necessidade do BNDES, que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 8, a qualquer hora do dia.').
clause_of('c132_2023_norm_0010','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0010','duty_to_act','c132_2023_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c132_2023_norm_0010','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c132_2023_lm_0010','duty_to_act').
instance_of('c132_2023_lm_0010','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0010','c132_2023_norm_0010').
legal_moment_bearer('c132_2023_lm_0010','c132_2023_provider').
legal_moment_action('c132_2023_lm_0010','make_technician_available_for_on_site_support').
legal_moment_condition('c132_2023_lm_0010','none').
legal_moment_part_of_agreement('c132_2023_lm_0010','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0010','duty_to_act','c132_2023_provider','make_technician_available_for_on_site_support').
document_unit_parent('c132_2023_norm_0011','c132_2023_et_00065').
et_provenance('c132_2023_norm_0011','et_ocs_132_2023',paragraphs([65])).
et_provenance_page('c132_2023_norm_0011','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_norm_0011','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0011','ET 7.2.4','7.2.4. orientar e acompanhar a execução de procedimentos de instalação, reinstalação e atualização de software do item ofertado;').
clause_of('c132_2023_norm_0011','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0011','duty_to_act','c132_2023_provider','guide_and_accompany_software_installation_and_updates','none','general').
et_action_target('c132_2023_norm_0011','guide_and_accompany_software_installation_and_updates','customer_web_gateway_solution').
action_type('guide_and_accompany_software_installation_and_updates').
action_label('guide_and_accompany_software_installation_and_updates','guide and accompany software installation and updates').
instance_of('c132_2023_lm_0011','duty_to_act').
instance_of('c132_2023_lm_0011','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0011','c132_2023_norm_0011').
legal_moment_bearer('c132_2023_lm_0011','c132_2023_provider').
legal_moment_action('c132_2023_lm_0011','guide_and_accompany_software_installation_and_updates').
legal_moment_condition('c132_2023_lm_0011','none').
legal_moment_part_of_agreement('c132_2023_lm_0011','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0011','duty_to_act','c132_2023_provider','guide_and_accompany_software_installation_and_updates').
document_unit_parent('c132_2023_norm_0012','c132_2023_et_00066').
et_provenance('c132_2023_norm_0012','et_ocs_132_2023',paragraphs([66])).
et_provenance_page('c132_2023_norm_0012','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_norm_0012','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0012','ET 7.2.5','7.2.5. auxiliar no processo de migração do componente ATD para a nuvem;').
clause_of('c132_2023_norm_0012','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0012','duty_to_act','c132_2023_provider','assist_cloud_migration_of_atd_component','none','general').
et_action_target('c132_2023_norm_0012','assist_cloud_migration_of_atd_component','customer_atd_component').
action_type('assist_cloud_migration_of_atd_component').
action_label('assist_cloud_migration_of_atd_component','assist cloud migration of atd component').
instance_of('c132_2023_lm_0012','duty_to_act').
instance_of('c132_2023_lm_0012','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0012','c132_2023_norm_0012').
legal_moment_bearer('c132_2023_lm_0012','c132_2023_provider').
legal_moment_action('c132_2023_lm_0012','assist_cloud_migration_of_atd_component').
legal_moment_condition('c132_2023_lm_0012','none').
legal_moment_part_of_agreement('c132_2023_lm_0012','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0012','duty_to_act','c132_2023_provider','assist_cloud_migration_of_atd_component').
document_unit_parent('c132_2023_norm_0013','c132_2023_et_00069').
et_provenance('c132_2023_norm_0013','et_ocs_132_2023',paragraphs([69])).
et_provenance_page('c132_2023_norm_0013','et_ocs_132_2023',pages([30])).
et_clause_scope('c132_2023_norm_0013','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0013','ET 7.3.2','7.3.2. O procedimento de atualização deve ser documentado pela CONTRATADA e disponibilizado ao BNDES.').
clause_of('c132_2023_norm_0013','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0013','duty_to_act','c132_2023_provider','document_update_procedure','none','general').
et_action_target('c132_2023_norm_0013','document_update_procedure','customer_web_gateway_solution').
action_type('document_update_procedure').
action_label('document_update_procedure','document update procedure').
instance_of('c132_2023_lm_0013','duty_to_act').
instance_of('c132_2023_lm_0013','hsp_burden_or_lack').
legal_moment_source('c132_2023_lm_0013','c132_2023_norm_0013').
legal_moment_bearer('c132_2023_lm_0013','c132_2023_provider').
legal_moment_action('c132_2023_lm_0013','document_update_procedure').
legal_moment_condition('c132_2023_lm_0013','none').
legal_moment_part_of_agreement('c132_2023_lm_0013','contrato_ocs_132_2023').
legal_relation_instance('c132_2023_norm_0013','duty_to_act','c132_2023_provider','document_update_procedure').
document_unit_parent('c132_2023_norm_0014','c132_2023_et_00084').
et_provenance('c132_2023_norm_0014','et_ocs_132_2023',paragraphs([84])).
et_provenance_page('c132_2023_norm_0014','et_ocs_132_2023',pages([31])).
et_clause_scope('c132_2023_norm_0014','general').
contract_clause('contrato_ocs_132_2023','c132_2023_norm_0014','ET 7.11','7.11. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto da Contratada, para uma estação de trabalho do BNDES, acompanhado por um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico da Contratada para coleta de informações e aplicação de soluções. Esse acesso pode substituir o atendimento presencial em chamados de severidade Crítica (1).').
clause_of('c132_2023_norm_0014','contrato_ocs_132_2023').
et_legal_relation('c132_2023_norm_0014','permission_to_act','c132_2023_provider','access_customer_workstation_remotely_in_passive_mode','if_accompanied_by_customer_technician','general').
et_action_target('c132_2023_norm_0014','access_customer_workstation_remotely_in_passive_mode','customer_workstation').
action_type('access_customer_workstation_remotely_in_passive_mode').
action_label('access_customer_workstation_remotely_in_passive_mode','access customer workstation remotely in passive mode').
instance_of('c132_2023_lm_0014','permission_to_act').
instance_of('c132_2023_lm_0014','hsp_entitlement').
legal_moment_source('c132_2023_lm_0014','c132_2023_norm_0014').
legal_moment_bearer('c132_2023_lm_0014','c132_2023_provider').
legal_moment_action('c132_2023_lm_0014','access_customer_workstation_remotely_in_passive_mode').
legal_moment_condition('c132_2023_lm_0014','if_accompanied_by_customer_technician').
legal_moment_part_of_agreement('c132_2023_lm_0014','contrato_ocs_132_2023').
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_132_2023_001','doc_ocs_132_2023',39,105).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_132_2023_002','doc_ocs_132_2023',39,106).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_132_2023_003','doc_ocs_132_2023',39,107).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_132_2023_004','doc_ocs_132_2023',40,102).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_005','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_132_2023_005','doc_ocs_132_2023',40,103).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_006','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_132_2023_006','doc_ocs_132_2023',40,105).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_007','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_132_2023_007','doc_ocs_132_2023',40,109).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_008','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento , pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_132_2023_008','doc_ocs_132_2023',41,102).
contract_risk_allocation('contrato_ocs_132_2023','risk_132_2023_009','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento , pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_132_2023_009','doc_ocs_132_2023',41,107).
