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

% === ABox: OCS 211/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_211_2024','Contrato_OCS_211_2024.pdf','6c6113c1060758b3bb5a494508507d6ee9fd0a1f86a524128defe01ed1832a12',50).
fkm_document_for_contract('doc_ocs_211_2024','contrato_ocs_211_2024').
source_page('doc_ocs_211_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 211/2024 CONTRATO SAP Nº 4400005985 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTSYS COMERCIO DE INFORMATICA LTDA , NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTSYS COMERCIO DE INFORMATICA LTDA, com sede em Av. Cauaxi, nº 350, sala 201 – Alphaville Centro Empresarial, CEP 06454-020 – na cidade de Barueri, Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.583.494/0001- 45, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 009/2024 - BNDES, autorizado em 29/05/2024, por intermédio da IP ATI/DESET nº 006/2024, de 28/05/2024, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_211_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para 7.600 licenças do produto IBM Workload Automation, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 009/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, ou de 01/07/2024, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2').
source_page('doc_ocs_211_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 694.944,00 (seiscentos e noventa e quatro mil, novecentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3').
source_page('doc_ocs_211_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, conforme previsto no Termo de Referência – Anexo I a este Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 4').
source_page('doc_ocs_211_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; 5').
source_page('doc_ocs_211_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item 6').
source_page('doc_ocs_211_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão 7').
source_page('doc_ocs_211_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/06/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice Custo da Tecnologia da Informação) divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o 8').
source_page('doc_ocs_211_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do 9').
source_page('doc_ocs_211_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. 10').
source_page('doc_ocs_211_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.747,2 (trinta e quatro mil, setecentos e quarenta e sete reais e dois centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do 11').
source_page('doc_ocs_211_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; 12').
source_page('doc_ocs_211_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 13').
source_page('doc_ocs_211_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade 14').
source_page('doc_ocs_211_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. 15').
source_page('doc_ocs_211_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: 16').
source_page('doc_ocs_211_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; 17').
source_page('doc_ocs_211_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; 18').
source_page('doc_ocs_211_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. 19').
source_page('doc_ocs_211_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; 20').
source_page('doc_ocs_211_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. 21').
source_page('doc_ocs_211_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 22').
source_page('doc_ocs_211_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 23').
source_page('doc_ocs_211_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 24').
source_page('doc_ocs_211_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e 25').
source_page('doc_ocs_211_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. 26').
source_page('doc_ocs_211_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ CERTSYS COMERCIO DE INFORMATICA LTDA Testemunhas: __________________________________ __________________________________ 27').
source_page('doc_ocs_211_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO Contratação do serviço de atualização de software e suporte técnico referente a 7.600 (sete mil e seiscentas) licenças de execução mensais do software IBM Workload Automation, que o BNDES possui. 2. ESPECIFICAÇÕES DO OBJETO O serviço de suporte técnico e atualização contempla a distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares. O serviço de garantia de atualização e suporte remoto deve contemplar: 2.2.1. Resolução de dúvidas e prestação de esclarecimentos relativos à utilização e configuração das funcionalidades dos softwares; 2.2.2. Resolução de problemas de desempenho do ambiente dos softwares; 2.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES; 2.2.4. Atualização para novas versões do software suportados pela IBM, inclusive aquelas lançadas após o início da vigência do contrato; 2.2.5. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela IBM; 2.2.6. Utilização das licenças em servidores de contingência, os quais são reservados para uso em caso de desastre e teste de recuperação de desastre, e não possuem licenças previamente associadas; 2.2.7. Acesso a documentação oficial através da Internet. A aferição do número de Jobs executados deve considerar de forma única os Jobs executados, ou seja, um Job executado várias vezes por dia irá contar como somente uma execução para efeito de apuração do quantitativo de Jobs executados. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão do software IBM Workload Automation, incluindo versões antigas, versões atualmente suportadas e versões que venham a ser lançadas no futuro, durante a vigência do contrato. O serviço de suporte será prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pelo CONTRATADO e 28').
source_page('doc_ocs_211_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 através da Internet para tratar incidentes e investigações de problemas, doravante referenciados como “erros”, relacionados aos respectivos softwares; O atendimento aos chamados do serviço de suporte será no regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para incidentes com severidade crítica. O atendimento deverá ser prestado, preferencialmente, em língua portuguesa do Brasil. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados deverão ser corrigidos pelo CONTRATADO sem ônus adicionais ao BNDES. O CONTRATADO deve disponibilizar relatório mensal para o BNDES com a relação de todos os atendimentos abertos e concluídos no período, contendo as informações listadas no item 5.5. O CONTRATADO deverá informar ao BNDES a identificação de defeitos de software (bugs), seus possíveis impactos e o lançamento de patches de correção ou implementação de novas funcionalidades. 2.9.1. Caberá unicamente ao BNDES a decisão de atualizar a versão do software, com intuito de corrigir bugs ou obter novas funcionalidades disponibilizadas pelo fabricante. O CONTRATADO não poderá se negar a prestar o serviço de suporte técnico e atualização, caso o BNDES opte por manter a versão do software instalada em seu ambiente, desde que esta ainda esteja dentre as 2 (duas) últimas versões comerciais (major version) lançadas. No início da prestação dos serviços, o CONTRATADO deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. O BNDES poderá solicitar reuniões com o preposto do CONTRATADO nas dependências do BNDES no Rio de Janeiro, com a finalidade de tratar questões referentes ao Contrato. A disponibilização dos softwares deverá ser feita por meio do portal da IBM denominado Passport Advantage, disponível, até o momento, no endereço www.ibm.com/software/passportadvantage, através de uma identificação única. Tendo em vista que o BNDES já utiliza os produtos deste fabricante, dispõe de tal 29').
source_page('doc_ocs_211_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 identificação e utiliza comumente esta forma de obtenção do software. Ao final da vigência contratual, o BNDES manterá o direito de utilizar todas as licenças de uso que compõem a solução por tempo indeterminado, na última versão disponível na ocasião do término do Contrato, independentemente de ter implantado a versão atualizada ou não em sua infraestrutura, mantendo o direito de executar a versão do produto que esteja instalada em sua infraestrutura em tal data. O serviço de manutenção e suporte contemplará o seguinte: 2.14.1. A distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares e da documentação; 2.14.2. Suporte Técnico: Suporte padrão do fabricante segundo os termos da modalidade Passport Advanced, prestado de modo remoto por telefone e por e-mail para abordar suspeitas de defeitos e problemas nos respectivos softwares. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de manutenção e suporte. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. Toda prestação de serviço de manutenção e suporte deve obrigatoriamente ser acompanhada por um profissional designado pelo BNDES. A validade do licenciamento do serviço de garantia de atualização e suporte remoto que o BNDES possui se encerra em 30/06/2024, portanto a validade do licenciamento contratado deve iniciar no dia 01/07/2024. 3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 01/07/2024, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. O CONTRATADO deve ativar o serviço junto à IBM em até 10 dias corridos, contados da solicitação do BNDES. 3.2.1. Após a ativação do serviço, no início de cada ano contratual, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas 30').
source_page('doc_ocs_211_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Especificações Técnicas, podendo solicitar ao CONTRATADO as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. O CONTRATADO deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto através de prova de titularidade emitida pelo fabricante, bem como através do sistema de gestão de licenças disponibilizado pelo fabricante, ficando a critério do BNDES a comprovação junto à IBM. 3.3.1. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto. 4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em duas parcelas anuais, conforme abaixo: 4.1.1. Primeiro ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 4.1.2. Segundo ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 5. NÍVEIS MÍNIMOS DE SERVIÇO O CONTRATADO deverá observar os níveis de serviço conforme os itens que se seguem: 31').
source_page('doc_ocs_211_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o Disponibilidade: 24x7 funcionamento de software ou componente crítico, incorrendo Início de atendimento: em: em até 2 (duas) horas • Indisponibilidade (total ou CORRIDAS. parcial) do ambiente • Desempenho do ambiente comprometido Alta (2) Problemas graves que Disponibilidade: dias prejudiquem o funcionamento de úteis (horário comercial software ou componente, das 9h às 18h) incorrendo em: • Software ou componente Início de atendimento: indisponível ou com em até 2 (duas) horas funcionamento úteis. comprometido. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias restrições à operação do úteis (horário comercial sistema. das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias nenhum impacto úteis (horário comercial • Serviços de das 9h às 18h) configuração, resolução de dúvidas e informações adicionais. 32').
source_page('doc_ocs_211_2024',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Início de atendimento: em até 2 (duas) horas úteis. 5.1.1. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática. 5.1.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como início de atendimento. 5.1.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro; 5.1.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação; 5.1.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original. O CONTRATADO deverá providenciar a apresentação detalhada em um relatório mensal da apuração de cada chamado aberto e seus tempos de resolução, que deverá ser apresentado até o 5º (quinto) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço assistência técnica. O relatório deverá conter: 5.2.1. Histórico mensal de execuções de Jobs (12 meses); 5.2.2. Histórico de novos chamados abertos (12 meses); 5.2.3. Lista de chamados abertos, com pelo menos: 5.2.3.1. Número identificador; 5.2.3.2. Severidade; 5.2.3.3. Data de abertura. 5.2.4. Lista de chamados fechados, com pelo menos: 5.2.4.1. Número identificador; 5.2.4.2. Data de abertura; 5.2.4.3. Data de fechamento. 5.2.5. Percentual de SLA atendido por nível de severidade. O CONTRATADO deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem. 33').
source_page('doc_ocs_211_2024',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As informações dos atendimentos efetuados deverão permanecer disponíveis na internet para futuras consultas e verificações pelo CONTRATADO, e deverão constar, pelo menos: 5.4.1. Número identificador do chamado; 5.4.2. Data e hora da abertura e do encerramento do chamado; 5.4.3. Data e hora do início do atendimento; 5.4.4. Severidade do chamado; 5.4.5. Identificação do problema; e 5.4.6. Providências adotadas. 6. AUDITORIAS DE CONFORMIDADE DE LICENCIAMENTO O CONTRATADO deverá realizar auditoria, no início da prestação do serviço de suporte, com intuito de emitir um laudo de conformidade das licenças instaladas, atestando que o BNDES está observando as regras de licenciamento vigentes para os produtos. O BNDES no intuito de disciplinar os processos de acesso ao direito autoral das licenças adquiridas, franqueia ao Fabricante ou CONTRATADO: 6.2.1. Auditorias para verificação de conformidade entre o número de licenças contratadas e o número de licenças em efetivo uso; 6.2.2. O uso de ferramentas de software ou hardware no apoio ao levantamento e verificação dos quantitativos de licenças, respeitado os seguintes condicionantes: 6.2.3. Toda e qualquer instalação a ser realizada deverá ser operacionalizada pelo fabricante ou CONTRATADO, inclusive na instalação de agentes de coleta no ambiente do BNDES; 6.2.4. As instalações de agentes intrusivos nos servidores do BNDES deverá obedecer as regras internas de gestão de TI e segurança da informação, além das boas práticas de mercado de gestão de TI; 6.2.5. Disponibilizar previamente todas as informações necessárias para habilitar a coleta de informação pela ferramenta, sejam eles componentes de software, portas de rede, redes e servidores que necessitam ser acessados por esta. 6.2.6. Caso necessário, as auditorias de conformidade de licenciamento solicitadas pelo Fabricante ou CONTRATADO poderão ser realizadas presencialmente por profissional do CONTRATADO nas instalações do BNDES. 6.2.7. As auditorias de conformidade de licenciamento solicitadas pelo 34').
source_page('doc_ocs_211_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Fabricante deverão ter como interlocutor o preposto do CONTRATADO. Disciplinando a comunicação entre o auditor e o BNDES e realizando eventuais traduções das comunicações e orientando o Fabricante sobre o contrato administrativo do BNDES. 6.2.8. A transferência ou envio de todos os dados e relatórios apurados deverão ser autorizados por analista do BNDES. 6.2.9. No apoio aos processos de auditoria, o BNDES, disponibilizará analista de sistemas dos seus quadros por até 40 horas/ano. Está incluído nestas horas o atendimento a configurações específicas do SO, bancos de dados, configurações de rede e qualquer outro esforço e/ou trabalho que necessite do BNDES para viabilizar a auditoria. 6.2.10. Caberá ao CONTRATADO todo e qualquer esforço adicional necessário para o cumprimento da auditoria, seja no provimento de ferramentas de apoio a auditoria; instalação de servidores ou agentes; coleta de medições, ou disponibilizando profissionais especializados, garantindo que o esforço do BNDES não exceda o limite de 40 horas/ano, preconizado pelo item anterior. 7. AJUSTES DE PAGAMENTO O BNDES avaliará o cumprimento pelo CONTRATADO dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao CONTRATADO, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente O tempo de início de atendimento e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Em caso de frações de hora, o desconto estabelecido na tabela acima será calculado proporcionalmente. Caso os ajustes no valor anual ultrapassem o limite permitido no item 7.1, o CONTRATADO estará sujeito também às penalidades descritas na seção 8. 35').
source_page('doc_ocs_211_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No segundo e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 8. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: 8.1.1. Advertência; 8.1.2. Multa de até 0,2% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à IBM, aplicada sobre o valor da parcela contratual descumprida; 8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de outras obrigações contratuais não previstas acima e; 8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 9. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as 36').
source_page('doc_ocs_211_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 obrigações pactuadas com o BNDES. 10. GARANTIA CONTRATUAL O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 11. CONFIDENCIALIDADE Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, o CONTRATADO deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal. 12. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O LICITANTE, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Descrição Número da Quantidade Valor Valor total do item do Item peça e unitário (R$) descrição do Anual (R$) fabricante (A) (B) (C) Serviço de atualização e suporte (A1) (B1) C1=A1xB1x2(anos) (Subscrição e 7.600 R$ R$ Suporte) do IBM Workload Automation =C1 VALOR GLOBAL (R$) R$ Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio 37').
source_page('doc_ocs_211_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 13. OBRIGAÇÕES ESPECIAIS DO CONTRATADO Além das obrigações já previstas na minuta contratual, o CONTRATADO deverá: 13.1.1. Apresentar, em até 10 dias úteis após a assinatura do Contrato, EULA do software IBM Workload Automation e todos os documentos que a compõe. Esta apresentação pode ser realizada de forma digital, indicando os textos disponíveis na Internet ou através da entrega da mesma impressa; 13.1.2. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico; 13.1.3. Designar um profissional responsável para atuar como preposto perante o BNDES para assuntos relativos à execução dos serviços contratados; 13.1.4. Informar ao BNDES, com no mínimo 6 (seis) meses de antecedência, sobre a descontinuação da comercialização referente ao software objeto desta contratação ou as versões superiores utilizadas pelo BNDES; 13.1.5. Informar ao BNDES sobre alterações na EULA (“End User License Agreement”) em até 3 (três) meses após este evento. 38').
source_page('doc_ocs_211_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 14. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 967.328,00 (novecentos e sessenta e sete mil, trezentos e vinte e oito reais). Deve ser observado o valor anual máximo descrito na tabela seguir: Quantidade Valor Anual Valor Global (R$) (R$) Serviço de atualização e suporte (Subscrição e 7.600 R$ 63,64 R$ 967.328,00 Suporte) do IBM Workload Automation 39').
source_page('doc_ocs_211_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 40').
source_page('doc_ocs_211_2024',41,'1234567''97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571'' I''..''J33K''./G?@2HG?'' 9:<=''/>?.?@/2/''@''A78)385''B''C<'' 15L577L930ML3870N0FL9;FO8'' 9D<E''-/F.G-F?H?B///3@?.'' PQRSTURVRWQXYZ[UY\\]]^_`]`abcYdRe fYRgUZZhPQUPUeWf '' <i:jkl'':m:nioDp9l''D,''//HB2/2?''4''ADq:C'''' mp9pn1Dn:=9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''@''9D<E=''-/F.G-F?H?B///3@?.'' :Dq:i:ul=''12''97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571+''9:<=''/>?.?@/2/''@''A78)385''B''C<'''''' n:m:tlD:=''J33K''Hv-->@?>2>''@'':@s1pm=''15L577L930ML3870N0FL9;FO8'' '' i:<i:C:Dn1Dn:''m:j1m=''j398w59''n35*3587''<5830''690''C74790'' D19plD1mpq1q:=''A870513589''@'':Cn1ql''9pxpm''7076 '' <iltpCCkl=''9653y''j89z76''lyy5L38'''' ij''--33? -''''9<t=''2 3?22? /'' '' :Cn1A:m:9ps:DnlC''xpD9{m1qlC''|'':}:9{ukl''9lDni1n{1m''Js1nip~K='''' i1~kl''Cl9p1m=''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''@''9D<E=''-/F.G-F?H?B///3@?.'':Dq:i:ul=''12F'' 97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571+''9:<=''/>?.?@/2/''@''A78)385''B''C<'''''' '' q:C9ipukl''ql''lAE:nl''lt:in1ql=''994787779''69''038259''63''w7874757''63''77)71579''3''0)59873''83;979'' 79''pAs''981976''1)79;77594''5787''vF>//''J0373'';51''3''0350L34770K''15L3470F'' '' Y ¡ ¤¥¦§f¡¥¤¥W¥Z dZ ¢f£ ¢c£ ¢[£ C38259''63''77)71579''3''0)59873''JC)O0L859'' :/qCrmm vF>// ''i''''''''''''''''''''''''''''''''''''''''''?.+v2''''i''''''''''''''''''>H?FH??+//'' 3''C)59873K''69''pAs''981976''1)79;77594 ¤fVUQSVUcfV Q« ¨^a©^aaª]] '' '' l''m5L577473''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''63L1787''738''L54L57''3''7L35778''79670''70''3*5w4L570''69'':65771''69'' <83w9''3;''83y384L57+''O3;''L9;9''79670''70''L9465 30''63''3*3L)9''69''9O379+''58959469''0)7''3*3L)9''5319''27198'' w19O71''63''i''>H?FH??+//''JC350L34790''3''4923477''3'')7789'';51''4923L34790''3'')783477''3'')7789''83750K+''9O0382769J0K''9'' 27198'')457859''L97769''47''51745167''7L5;7F'''' '' q3L1787''75467+''L94y98;3''65059079''49''143*9''p''67''p4078)9''D98;77527''CjqBs:''4,''/3B2/3H+''O703767''49''1L869''4,'' 2F.>HB2/3G''69''<134859''69''n9{+''7''49''9L9884L57''63''83w50789''63''95987)456763+''3;''77349''''w7874757''690''5854L5590'' 67''50949;57''3''67''03139''67''58959077'';750''27477907F'''' '' q3L1787+''9)789005;+'')3''9''27198''58959079''54L1)5''79670''70''63053070''3''L)0790+''6583790''3''546583790''J7750''L9;9''785O)790+'' 34L78w90''09L5750''3''787O71650770+''L94785O)5 30+''7874059873+''257w340+''03w)89''3''540);90K+''43L3008590''79''L);585;3479'' 5473w871''69''9O379F''<98''y5;+''9''m5L577473''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''54y98;7'')3''7''27156763''67''58303473'' 58959077''''63''>/''J03003477K''6570F'' '' '' A78)385+''3G''63'')469''63''2/2?F'''' '' '' '' j398w59''n35*3587''<5830''690''C74790'' 9jl''@''9653y''j89z76''lyy5L38'' ''').
source_page('doc_ocs_211_2024',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Diligência da objeto contratual por culpa serviços de suporte e Contratada na execução da Contratada. orientação técnica e contratual. aplicação de penalidades. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução serviços de suporte e empresarial. do Contrato próprios do orientação técnica. risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura 01. Cumprimento pelo objeto contratual por culpa dos serviços de suporte e BNDES das atividades do BNDES orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da 42').
source_page('doc_ocs_211_2024',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras prestação do serviço. Fatos retardadores ou Aumento do custo do 01. Revisão de preço. impeditivos da execução do produto e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de Aumento ou diminuição do 01. Planejamento enquadramento tributário, lucro da Contratada. tributário. em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do 01. Reajuste pelo ICTI. produto e/ou do serviço. 43').
source_page('doc_ocs_211_2024',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no 01. Negociação com comercialização e número de incidentes que fabricante para se prestação do serviço pela podem ser abertos e adequar ao novo modelo. fabricante eventual aumento do custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de Problemas na operação do 01. Mapeamento de instalação de atualização software customizações e e/ou correção fornecida planejamento na nos termos dos serviços de implementação de suporte, em decorrência melhorias do software de customização realizada pelo BNDES e/ou terceiro a seu serviço 44').
source_page('doc_ocs_211_2024',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário 01. Ressarcimento, pela BNDES por recolhimento ou fiscal (não tributário). Contratada, ou retenção indevido em valor menor ou de pagamento e maior que o necessário, ou compensação com valores ainda de ausência de a esta devidos, da quantia recolhimento, quando despendida pelo BNDES. devido, sem que haja culpa do BNDES. 45').
source_page('doc_ocs_211_2024',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL CERTSYS COMERCIO DE INFORMATICA LTDA, com sede em Av. Cauaxi, nº 350, sala 201 – Alphaville Centro Empresarial, CEP 06454-020 – na cidade de Barueri, Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.583.494/0001-45, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 211/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 46').
source_page('doc_ocs_211_2024',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 211/2024. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 211/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 211/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 47').
source_page('doc_ocs_211_2024',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 211/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, 48').
source_page('doc_ocs_211_2024',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 211/2024. De acordo, RESPONSÁVEL 49').
source_page('doc_ocs_211_2024',50,'Lista de Assinaturas Sistema SMD / Trâmite: 141484').
instance_of('contrato_ocs_211_2024','legal_service_agreement').
instance_of('c211_2024_provider','agent').
instance_of('c211_2024_customer','agent').
contract('contrato_ocs_211_2024').
plays_role('c211_2024_provider','hired_service_provider_role','contrato_ocs_211_2024').
plays_role('c211_2024_customer','service_customer_role','contrato_ocs_211_2024').
contract_metadata('contrato_ocs_211_2024','numero_ocs','211/2024').
contract_metadata_source('contrato_ocs_211_2024','numero_ocs','doc_ocs_211_2024',1).
contract_metadata('contrato_ocs_211_2024','numero_sap','4400005985').
contract_metadata_source('contrato_ocs_211_2024','numero_sap','doc_ocs_211_2024',1).
contract_metadata('contrato_ocs_211_2024','contratado','CERTSYS COMERCIO DE INFORMATICA LTDA').
contract_metadata_source('contrato_ocs_211_2024','contratado','doc_ocs_211_2024',1).
contract_metadata('contrato_ocs_211_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_211_2024','contratante','doc_ocs_211_2024',1).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005985').
clause_of('c211_2024_main_00001','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',1,'Preambulo','CONTRATO SAP Nº 4400005985').
contract_source_location('doc_ocs_211_2024',1,pages([1])).
contract_provenance('c211_2024_main_00001','doc_ocs_211_2024',paragraphs([1])).
contract_provenance_page('c211_2024_main_00001','doc_ocs_211_2024',pages([1])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTSYS COMERCIO DE INFORMATICA LTDA , NA FORMA ABAIXO:').
clause_of('c211_2024_main_00002','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTSYS COMERCIO DE INFORMATICA LTDA , NA FORMA ABAIXO:').
contract_source_location('doc_ocs_211_2024',2,pages([1])).
contract_provenance('c211_2024_main_00002','doc_ocs_211_2024',paragraphs([2])).
contract_provenance_page('c211_2024_main_00002','doc_ocs_211_2024',pages([1])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTSYS COMERCIO DE INFORMATICA LTDA, com sede em Av. Cauaxi, nº 350, sala 201 – Alphaville Centro Empresarial, CEP 06454-020 – na cidade de Barueri, Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.583.494/0001- 45, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 009/2024 - BNDES, autorizado em 29/05/2024, por intermédio da IP ATI/DESET nº 006/2024, de 28/05/2024, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c211_2024_main_00003','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTSYS COMERCIO DE INFORMATICA LTDA, com sede em Av. Cauaxi, nº 350, sala 201 – Alphaville Centro Empresarial, CEP 06454-020 – na cidade de Barueri, Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.583.494/0001- 45, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 009/2024 - BNDES, autorizado em 29/05/2024, por intermédio da IP ATI/DESET nº 006/2024, de 28/05/2024, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_211_2024',3,pages([1])).
contract_provenance('c211_2024_main_00003','doc_ocs_211_2024',paragraphs([3])).
contract_provenance_page('c211_2024_main_00003','doc_ocs_211_2024',pages([1])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para 7.600 licenças do produto IBM Workload Automation, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 009/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c211_2024_main_00004','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para 7.600 licenças do produto IBM Workload Automation, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 009/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_211_2024',4,pages([2])).
contract_provenance('c211_2024_main_00004','doc_ocs_211_2024',paragraphs([4])).
contract_provenance_page('c211_2024_main_00004','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, ou de 01/07/2024, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c211_2024_main_00005','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, ou de 01/07/2024, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_211_2024',5,pages([2])).
contract_provenance('c211_2024_main_00005','doc_ocs_211_2024',paragraphs([5])).
contract_provenance_page('c211_2024_main_00005','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c211_2024_main_00006','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_211_2024',6,pages([2])).
contract_provenance('c211_2024_main_00006','doc_ocs_211_2024',paragraphs([6])).
contract_provenance_page('c211_2024_main_00006','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c211_2024_main_00007','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_211_2024',7,pages([2])).
contract_provenance('c211_2024_main_00007','doc_ocs_211_2024',paragraphs([7])).
contract_provenance_page('c211_2024_main_00007','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c211_2024_main_00008','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_211_2024',8,pages([2])).
contract_provenance('c211_2024_main_00008','doc_ocs_211_2024',paragraphs([8])).
contract_provenance_page('c211_2024_main_00008','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c211_2024_main_00009','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_211_2024',9,pages([2])).
contract_provenance('c211_2024_main_00009','doc_ocs_211_2024',paragraphs([9])).
contract_provenance_page('c211_2024_main_00009','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c211_2024_main_00010','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_211_2024',10,pages([3])).
contract_provenance('c211_2024_main_00010','doc_ocs_211_2024',paragraphs([10])).
contract_provenance_page('c211_2024_main_00010','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c211_2024_main_00011','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_211_2024',11,pages([3])).
contract_provenance('c211_2024_main_00011','doc_ocs_211_2024',paragraphs([11])).
contract_provenance_page('c211_2024_main_00011','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c211_2024_main_00012','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_211_2024',12,pages([3])).
contract_provenance('c211_2024_main_00012','doc_ocs_211_2024',paragraphs([12])).
contract_provenance_page('c211_2024_main_00012','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c211_2024_main_00013','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_211_2024',13,pages([3])).
contract_provenance('c211_2024_main_00013','doc_ocs_211_2024',paragraphs([13])).
contract_provenance_page('c211_2024_main_00013','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 694.944,00 (seiscentos e noventa e quatro mil, novecentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c211_2024_main_00014','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 694.944,00 (seiscentos e noventa e quatro mil, novecentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_211_2024',14,pages([3])).
contract_provenance('c211_2024_main_00014','doc_ocs_211_2024',paragraphs([14])).
contract_provenance_page('c211_2024_main_00014','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c211_2024_main_00015','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_211_2024',15,pages([3])).
contract_provenance('c211_2024_main_00015','doc_ocs_211_2024',paragraphs([15])).
contract_provenance_page('c211_2024_main_00015','doc_ocs_211_2024',pages([3])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c211_2024_main_00016','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_211_2024',16,pages([4])).
contract_provenance('c211_2024_main_00016','doc_ocs_211_2024',paragraphs([16])).
contract_provenance_page('c211_2024_main_00016','doc_ocs_211_2024',pages([4])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c211_2024_main_00017','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_211_2024',17,pages([4])).
contract_provenance('c211_2024_main_00017','doc_ocs_211_2024',paragraphs([17])).
contract_provenance_page('c211_2024_main_00017','doc_ocs_211_2024',pages([4])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c211_2024_main_00018','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_211_2024',18,pages([4])).
contract_provenance('c211_2024_main_00018','doc_ocs_211_2024',paragraphs([18])).
contract_provenance_page('c211_2024_main_00018','doc_ocs_211_2024',pages([4])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, conforme previsto no Termo de Referência – Anexo I a este Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c211_2024_main_00019','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, conforme previsto no Termo de Referência – Anexo I a este Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_211_2024',19,pages([4])).
contract_provenance('c211_2024_main_00019','doc_ocs_211_2024',paragraphs([19])).
contract_provenance_page('c211_2024_main_00019','doc_ocs_211_2024',pages([4])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c211_2024_main_00020','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_211_2024',20,pages([4])).
contract_provenance('c211_2024_main_00020','doc_ocs_211_2024',paragraphs([20])).
contract_provenance_page('c211_2024_main_00020','doc_ocs_211_2024',pages([4])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c211_2024_main_00021','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_211_2024',21,pages([5])).
contract_provenance('c211_2024_main_00021','doc_ocs_211_2024',paragraphs([21])).
contract_provenance_page('c211_2024_main_00021','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c211_2024_main_00022','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_211_2024',22,pages([5])).
contract_provenance('c211_2024_main_00022','doc_ocs_211_2024',paragraphs([22])).
contract_provenance_page('c211_2024_main_00022','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c211_2024_main_00023','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_211_2024',23,pages([5])).
contract_provenance('c211_2024_main_00023','doc_ocs_211_2024',paragraphs([23])).
contract_provenance_page('c211_2024_main_00023','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c211_2024_main_00024','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_211_2024',24,pages([5])).
contract_provenance('c211_2024_main_00024','doc_ocs_211_2024',paragraphs([24])).
contract_provenance_page('c211_2024_main_00024','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c211_2024_main_00025','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_211_2024',25,pages([5])).
contract_provenance('c211_2024_main_00025','doc_ocs_211_2024',paragraphs([25])).
contract_provenance_page('c211_2024_main_00025','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c211_2024_main_00026','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_211_2024',26,pages([5])).
contract_provenance('c211_2024_main_00026','doc_ocs_211_2024',paragraphs([26])).
contract_provenance_page('c211_2024_main_00026','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c211_2024_main_00027','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_211_2024',27,pages([5])).
contract_provenance('c211_2024_main_00027','doc_ocs_211_2024',paragraphs([27])).
contract_provenance_page('c211_2024_main_00027','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c211_2024_main_00028','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_211_2024',28,pages([5])).
contract_provenance('c211_2024_main_00028','doc_ocs_211_2024',paragraphs([28])).
contract_provenance_page('c211_2024_main_00028','doc_ocs_211_2024',pages([5])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c211_2024_main_00029','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_211_2024',29,pages([6])).
contract_provenance('c211_2024_main_00029','doc_ocs_211_2024',paragraphs([29])).
contract_provenance_page('c211_2024_main_00029','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c211_2024_main_00030','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_211_2024',30,pages([6])).
contract_provenance('c211_2024_main_00030','doc_ocs_211_2024',paragraphs([30])).
contract_provenance_page('c211_2024_main_00030','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c211_2024_main_00031','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_211_2024',31,pages([6])).
contract_provenance('c211_2024_main_00031','doc_ocs_211_2024',paragraphs([31])).
contract_provenance_page('c211_2024_main_00031','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c211_2024_main_00032','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_211_2024',32,pages([6])).
contract_provenance('c211_2024_main_00032','doc_ocs_211_2024',paragraphs([32])).
contract_provenance_page('c211_2024_main_00032','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c211_2024_main_00033','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_211_2024',33,pages([6])).
contract_provenance('c211_2024_main_00033','doc_ocs_211_2024',paragraphs([33])).
contract_provenance_page('c211_2024_main_00033','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c211_2024_main_00034','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_211_2024',34,pages([6])).
contract_provenance('c211_2024_main_00034','doc_ocs_211_2024',paragraphs([34])).
contract_provenance_page('c211_2024_main_00034','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c211_2024_main_00035','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_211_2024',35,pages([6])).
contract_provenance('c211_2024_main_00035','doc_ocs_211_2024',paragraphs([35])).
contract_provenance_page('c211_2024_main_00035','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c211_2024_main_00036','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_211_2024',36,pages([6])).
contract_provenance('c211_2024_main_00036','doc_ocs_211_2024',paragraphs([36])).
contract_provenance_page('c211_2024_main_00036','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c211_2024_main_00037','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_211_2024',37,pages([6])).
contract_provenance('c211_2024_main_00037','doc_ocs_211_2024',paragraphs([37])).
contract_provenance_page('c211_2024_main_00037','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c211_2024_main_00038','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_211_2024',38,pages([6])).
contract_provenance('c211_2024_main_00038','doc_ocs_211_2024',paragraphs([38])).
contract_provenance_page('c211_2024_main_00038','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c211_2024_main_00039','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_211_2024',39,pages([6])).
contract_provenance('c211_2024_main_00039','doc_ocs_211_2024',paragraphs([39])).
contract_provenance_page('c211_2024_main_00039','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c211_2024_main_00040','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_211_2024',40,pages([6])).
contract_provenance('c211_2024_main_00040','doc_ocs_211_2024',paragraphs([40])).
contract_provenance_page('c211_2024_main_00040','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c211_2024_main_00041','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_211_2024',41,pages([6])).
contract_provenance('c211_2024_main_00041','doc_ocs_211_2024',paragraphs([41])).
contract_provenance_page('c211_2024_main_00041','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
clause_of('c211_2024_main_00042','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
contract_source_location('doc_ocs_211_2024',42,pages([6])).
contract_provenance('c211_2024_main_00042','doc_ocs_211_2024',paragraphs([42])).
contract_provenance_page('c211_2024_main_00042','doc_ocs_211_2024',pages([6])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c211_2024_main_00043','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_211_2024',43,pages([7])).
contract_provenance('c211_2024_main_00043','doc_ocs_211_2024',paragraphs([43])).
contract_provenance_page('c211_2024_main_00043','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c211_2024_main_00044','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_211_2024',44,pages([7])).
contract_provenance('c211_2024_main_00044','doc_ocs_211_2024',paragraphs([44])).
contract_provenance_page('c211_2024_main_00044','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c211_2024_main_00045','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_211_2024',45,pages([7])).
contract_provenance('c211_2024_main_00045','doc_ocs_211_2024',paragraphs([45])).
contract_provenance_page('c211_2024_main_00045','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c211_2024_main_00046','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_211_2024',46,pages([7])).
contract_provenance('c211_2024_main_00046','doc_ocs_211_2024',paragraphs([46])).
contract_provenance_page('c211_2024_main_00046','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c211_2024_main_00047','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_211_2024',47,pages([7])).
contract_provenance('c211_2024_main_00047','doc_ocs_211_2024',paragraphs([47])).
contract_provenance_page('c211_2024_main_00047','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c211_2024_main_00048','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_211_2024',48,pages([7])).
contract_provenance('c211_2024_main_00048','doc_ocs_211_2024',paragraphs([48])).
contract_provenance_page('c211_2024_main_00048','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c211_2024_main_00049','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_211_2024',49,pages([7])).
contract_provenance('c211_2024_main_00049','doc_ocs_211_2024',paragraphs([49])).
contract_provenance_page('c211_2024_main_00049','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c211_2024_main_00050','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_211_2024',50,pages([7])).
contract_provenance('c211_2024_main_00050','doc_ocs_211_2024',paragraphs([50])).
contract_provenance_page('c211_2024_main_00050','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c211_2024_main_00051','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_211_2024',51,pages([7])).
contract_provenance('c211_2024_main_00051','doc_ocs_211_2024',paragraphs([51])).
contract_provenance_page('c211_2024_main_00051','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
clause_of('c211_2024_main_00052','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
contract_source_location('doc_ocs_211_2024',52,pages([7])).
contract_provenance('c211_2024_main_00052','doc_ocs_211_2024',paragraphs([52])).
contract_provenance_page('c211_2024_main_00052','doc_ocs_211_2024',pages([7])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c211_2024_main_00053','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',53,'CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_211_2024',53,pages([8])).
contract_provenance('c211_2024_main_00053','doc_ocs_211_2024',paragraphs([53])).
contract_provenance_page('c211_2024_main_00053','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c211_2024_main_00054','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_211_2024',54,pages([8])).
contract_provenance('c211_2024_main_00054','doc_ocs_211_2024',paragraphs([54])).
contract_provenance_page('c211_2024_main_00054','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00055','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c211_2024_main_00055','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',55,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_211_2024',55,pages([8])).
contract_provenance('c211_2024_main_00055','doc_ocs_211_2024',paragraphs([55])).
contract_provenance_page('c211_2024_main_00055','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c211_2024_main_00056','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_211_2024',56,pages([8])).
contract_provenance('c211_2024_main_00056','doc_ocs_211_2024',paragraphs([56])).
contract_provenance_page('c211_2024_main_00056','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/06/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice Custo da Tecnologia da Informação) divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na').
clause_of('c211_2024_main_00057','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/06/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice Custo da Tecnologia da Informação) divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na').
contract_source_location('doc_ocs_211_2024',57,pages([8])).
contract_provenance('c211_2024_main_00057','doc_ocs_211_2024',paragraphs([57])).
contract_provenance_page('c211_2024_main_00057','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00058','Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
clause_of('c211_2024_main_00058','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',58,'Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
contract_source_location('doc_ocs_211_2024',58,pages([8])).
contract_provenance('c211_2024_main_00058','doc_ocs_211_2024',paragraphs([58])).
contract_provenance_page('c211_2024_main_00058','doc_ocs_211_2024',pages([8])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00059','Cláusula de Preço deste Instrumento.','risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c211_2024_main_00059','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',59,'Cláusula de Preço deste Instrumento.','risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_211_2024',59,pages([9])).
contract_provenance('c211_2024_main_00059','doc_ocs_211_2024',paragraphs([59])).
contract_provenance_page('c211_2024_main_00059','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00060','Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c211_2024_main_00060','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',60,'Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_211_2024',60,pages([9])).
contract_provenance('c211_2024_main_00060','doc_ocs_211_2024',paragraphs([60])).
contract_provenance_page('c211_2024_main_00060','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00061','Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c211_2024_main_00061','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',61,'Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_211_2024',61,pages([9])).
contract_provenance('c211_2024_main_00061','doc_ocs_211_2024',paragraphs([61])).
contract_provenance_page('c211_2024_main_00061','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00062','Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c211_2024_main_00062','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',62,'Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_211_2024',62,pages([9])).
contract_provenance('c211_2024_main_00062','doc_ocs_211_2024',paragraphs([62])).
contract_provenance_page('c211_2024_main_00062','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00063','Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c211_2024_main_00063','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',63,'Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_211_2024',63,pages([9])).
contract_provenance('c211_2024_main_00063','doc_ocs_211_2024',paragraphs([63])).
contract_provenance_page('c211_2024_main_00063','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00064','Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c211_2024_main_00064','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',64,'Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_211_2024',64,pages([9])).
contract_provenance('c211_2024_main_00064','doc_ocs_211_2024',paragraphs([64])).
contract_provenance_page('c211_2024_main_00064','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00065','Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c211_2024_main_00065','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',65,'Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_211_2024',65,pages([9])).
contract_provenance('c211_2024_main_00065','doc_ocs_211_2024',paragraphs([65])).
contract_provenance_page('c211_2024_main_00065','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00066','Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c211_2024_main_00066','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',66,'Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_211_2024',66,pages([9])).
contract_provenance('c211_2024_main_00066','doc_ocs_211_2024',paragraphs([66])).
contract_provenance_page('c211_2024_main_00066','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00067','Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
clause_of('c211_2024_main_00067','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',67,'Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
contract_source_location('doc_ocs_211_2024',67,pages([9])).
contract_provenance('c211_2024_main_00067','doc_ocs_211_2024',paragraphs([67])).
contract_provenance_page('c211_2024_main_00067','doc_ocs_211_2024',pages([9])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00068','Cláusula de Preço deste Instrumento.','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c211_2024_main_00068','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',68,'Cláusula de Preço deste Instrumento.','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_211_2024',68,pages([10])).
contract_provenance('c211_2024_main_00068','doc_ocs_211_2024',paragraphs([68])).
contract_provenance_page('c211_2024_main_00068','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00069','Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c211_2024_main_00069','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',69,'Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_211_2024',69,pages([10])).
contract_provenance('c211_2024_main_00069','doc_ocs_211_2024',paragraphs([69])).
contract_provenance_page('c211_2024_main_00069','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00070','Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c211_2024_main_00070','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',70,'Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_211_2024',70,pages([10])).
contract_provenance('c211_2024_main_00070','doc_ocs_211_2024',paragraphs([70])).
contract_provenance_page('c211_2024_main_00070','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00071','Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c211_2024_main_00071','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',71,'Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_211_2024',71,pages([10])).
contract_provenance('c211_2024_main_00071','doc_ocs_211_2024',paragraphs([71])).
contract_provenance_page('c211_2024_main_00071','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00072','Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c211_2024_main_00072','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',72,'Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_211_2024',72,pages([10])).
contract_provenance('c211_2024_main_00072','doc_ocs_211_2024',paragraphs([72])).
contract_provenance_page('c211_2024_main_00072','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00073','Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c211_2024_main_00073','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',73,'Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_211_2024',73,pages([10])).
contract_provenance('c211_2024_main_00073','doc_ocs_211_2024',paragraphs([73])).
contract_provenance_page('c211_2024_main_00073','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c211_2024_main_00074','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_211_2024',74,pages([10])).
contract_provenance('c211_2024_main_00074','doc_ocs_211_2024',paragraphs([74])).
contract_provenance_page('c211_2024_main_00074','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00075','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c211_2024_main_00075','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',75,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_211_2024',75,pages([10])).
contract_provenance('c211_2024_main_00075','doc_ocs_211_2024',paragraphs([75])).
contract_provenance_page('c211_2024_main_00075','doc_ocs_211_2024',pages([10])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00076','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c211_2024_main_00076','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',76,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_211_2024',76,pages([11])).
contract_provenance('c211_2024_main_00076','doc_ocs_211_2024',paragraphs([76])).
contract_provenance_page('c211_2024_main_00076','doc_ocs_211_2024',pages([11])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.747,2 (trinta e quatro mil, setecentos e quarenta e sete reais e dois centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c211_2024_main_00077','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 34.747,2 (trinta e quatro mil, setecentos e quarenta e sete reais e dois centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_211_2024',77,pages([11])).
contract_provenance('c211_2024_main_00077','doc_ocs_211_2024',paragraphs([77])).
contract_provenance_page('c211_2024_main_00077','doc_ocs_211_2024',pages([11])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c211_2024_main_00078','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_211_2024',78,pages([11])).
contract_provenance('c211_2024_main_00078','doc_ocs_211_2024',paragraphs([78])).
contract_provenance_page('c211_2024_main_00078','doc_ocs_211_2024',pages([11])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c211_2024_main_00079','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_211_2024',79,pages([11])).
contract_provenance('c211_2024_main_00079','doc_ocs_211_2024',paragraphs([79])).
contract_provenance_page('c211_2024_main_00079','doc_ocs_211_2024',pages([11])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do').
clause_of('c211_2024_main_00080','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do').
contract_source_location('doc_ocs_211_2024',80,pages([11])).
contract_provenance('c211_2024_main_00080','doc_ocs_211_2024',paragraphs([80])).
contract_provenance_page('c211_2024_main_00080','doc_ocs_211_2024',pages([11])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c211_2024_main_00081','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_211_2024',81,pages([12])).
contract_provenance('c211_2024_main_00081','doc_ocs_211_2024',paragraphs([81])).
contract_provenance_page('c211_2024_main_00081','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c211_2024_main_00082','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_211_2024',82,pages([12])).
contract_provenance('c211_2024_main_00082','doc_ocs_211_2024',paragraphs([82])).
contract_provenance_page('c211_2024_main_00082','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c211_2024_main_00083','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_211_2024',83,pages([12])).
contract_provenance('c211_2024_main_00083','doc_ocs_211_2024',paragraphs([83])).
contract_provenance_page('c211_2024_main_00083','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c211_2024_main_00084','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_211_2024',84,pages([12])).
contract_provenance('c211_2024_main_00084','doc_ocs_211_2024',paragraphs([84])).
contract_provenance_page('c211_2024_main_00084','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c211_2024_main_00085','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_211_2024',85,pages([12])).
contract_provenance('c211_2024_main_00085','doc_ocs_211_2024',paragraphs([85])).
contract_provenance_page('c211_2024_main_00085','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c211_2024_main_00086','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_211_2024',86,pages([12])).
contract_provenance('c211_2024_main_00086','doc_ocs_211_2024',paragraphs([86])).
contract_provenance_page('c211_2024_main_00086','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c211_2024_main_00087','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_211_2024',87,pages([12])).
contract_provenance('c211_2024_main_00087','doc_ocs_211_2024',paragraphs([87])).
contract_provenance_page('c211_2024_main_00087','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c211_2024_main_00088','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_211_2024',88,pages([12])).
contract_provenance('c211_2024_main_00088','doc_ocs_211_2024',paragraphs([88])).
contract_provenance_page('c211_2024_main_00088','doc_ocs_211_2024',pages([12])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c211_2024_main_00089','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_211_2024',89,pages([13])).
contract_provenance('c211_2024_main_00089','doc_ocs_211_2024',paragraphs([89])).
contract_provenance_page('c211_2024_main_00089','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c211_2024_main_00090','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_211_2024',90,pages([13])).
contract_provenance('c211_2024_main_00090','doc_ocs_211_2024',paragraphs([90])).
contract_provenance_page('c211_2024_main_00090','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c211_2024_main_00091','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_211_2024',91,pages([13])).
contract_provenance('c211_2024_main_00091','doc_ocs_211_2024',paragraphs([91])).
contract_provenance_page('c211_2024_main_00091','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c211_2024_main_00092','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_211_2024',92,pages([13])).
contract_provenance('c211_2024_main_00092','doc_ocs_211_2024',paragraphs([92])).
contract_provenance_page('c211_2024_main_00092','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00093','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c211_2024_main_00093','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',93,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_211_2024',93,pages([13])).
contract_provenance('c211_2024_main_00093','doc_ocs_211_2024',paragraphs([93])).
contract_provenance_page('c211_2024_main_00093','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00094','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c211_2024_main_00094','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',94,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_211_2024',94,pages([13])).
contract_provenance('c211_2024_main_00094','doc_ocs_211_2024',paragraphs([94])).
contract_provenance_page('c211_2024_main_00094','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c211_2024_main_00095','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_211_2024',95,pages([13])).
contract_provenance('c211_2024_main_00095','doc_ocs_211_2024',paragraphs([95])).
contract_provenance_page('c211_2024_main_00095','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c211_2024_main_00096','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_211_2024',96,pages([13])).
contract_provenance('c211_2024_main_00096','doc_ocs_211_2024',paragraphs([96])).
contract_provenance_page('c211_2024_main_00096','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c211_2024_main_00097','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_211_2024',97,pages([13])).
contract_provenance('c211_2024_main_00097','doc_ocs_211_2024',paragraphs([97])).
contract_provenance_page('c211_2024_main_00097','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c211_2024_main_00098','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_211_2024',98,pages([13])).
contract_provenance('c211_2024_main_00098','doc_ocs_211_2024',paragraphs([98])).
contract_provenance_page('c211_2024_main_00098','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c211_2024_main_00099','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_211_2024',99,pages([13])).
contract_provenance('c211_2024_main_00099','doc_ocs_211_2024',paragraphs([99])).
contract_provenance_page('c211_2024_main_00099','doc_ocs_211_2024',pages([13])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c211_2024_main_00100','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_211_2024',100,pages([14])).
contract_provenance('c211_2024_main_00100','doc_ocs_211_2024',paragraphs([100])).
contract_provenance_page('c211_2024_main_00100','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c211_2024_main_00101','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_211_2024',101,pages([14])).
contract_provenance('c211_2024_main_00101','doc_ocs_211_2024',paragraphs([101])).
contract_provenance_page('c211_2024_main_00101','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c211_2024_main_00102','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_211_2024',102,pages([14])).
contract_provenance('c211_2024_main_00102','doc_ocs_211_2024',paragraphs([102])).
contract_provenance_page('c211_2024_main_00102','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c211_2024_main_00103','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_211_2024',103,pages([14])).
contract_provenance('c211_2024_main_00103','doc_ocs_211_2024',paragraphs([103])).
contract_provenance_page('c211_2024_main_00103','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c211_2024_main_00104','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_211_2024',104,pages([14])).
contract_provenance('c211_2024_main_00104','doc_ocs_211_2024',paragraphs([104])).
contract_provenance_page('c211_2024_main_00104','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c211_2024_main_00105','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_211_2024',105,pages([14])).
contract_provenance('c211_2024_main_00105','doc_ocs_211_2024',paragraphs([105])).
contract_provenance_page('c211_2024_main_00105','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c211_2024_main_00106','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_211_2024',106,pages([14])).
contract_provenance('c211_2024_main_00106','doc_ocs_211_2024',paragraphs([106])).
contract_provenance_page('c211_2024_main_00106','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c211_2024_main_00107','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_211_2024',107,pages([14])).
contract_provenance('c211_2024_main_00107','doc_ocs_211_2024',paragraphs([107])).
contract_provenance_page('c211_2024_main_00107','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c211_2024_main_00108','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
contract_source_location('doc_ocs_211_2024',108,pages([14])).
contract_provenance('c211_2024_main_00108','doc_ocs_211_2024',paragraphs([108])).
contract_provenance_page('c211_2024_main_00108','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
clause_of('c211_2024_main_00109','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
contract_source_location('doc_ocs_211_2024',109,pages([14])).
contract_provenance('c211_2024_main_00109','doc_ocs_211_2024',paragraphs([109])).
contract_provenance_page('c211_2024_main_00109','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c211_2024_main_00110','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_211_2024',110,pages([15])).
contract_provenance('c211_2024_main_00110','doc_ocs_211_2024',paragraphs([110])).
contract_provenance_page('c211_2024_main_00110','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c211_2024_main_00111','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_211_2024',111,pages([15])).
contract_provenance('c211_2024_main_00111','doc_ocs_211_2024',paragraphs([111])).
contract_provenance_page('c211_2024_main_00111','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c211_2024_main_00112','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_211_2024',112,pages([15])).
contract_provenance('c211_2024_main_00112','doc_ocs_211_2024',paragraphs([112])).
contract_provenance_page('c211_2024_main_00112','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c211_2024_main_00113','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_211_2024',113,pages([15])).
contract_provenance('c211_2024_main_00113','doc_ocs_211_2024',paragraphs([113])).
contract_provenance_page('c211_2024_main_00113','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c211_2024_main_00114','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_211_2024',114,pages([15])).
contract_provenance('c211_2024_main_00114','doc_ocs_211_2024',paragraphs([114])).
contract_provenance_page('c211_2024_main_00114','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c211_2024_main_00115','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_211_2024',115,pages([15])).
contract_provenance('c211_2024_main_00115','doc_ocs_211_2024',paragraphs([115])).
contract_provenance_page('c211_2024_main_00115','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c211_2024_main_00116','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_211_2024',116,pages([15])).
contract_provenance('c211_2024_main_00116','doc_ocs_211_2024',paragraphs([116])).
contract_provenance_page('c211_2024_main_00116','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c211_2024_main_00117','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_211_2024',117,pages([15])).
contract_provenance('c211_2024_main_00117','doc_ocs_211_2024',paragraphs([117])).
contract_provenance_page('c211_2024_main_00117','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c211_2024_main_00118','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_211_2024',118,pages([15])).
contract_provenance('c211_2024_main_00118','doc_ocs_211_2024',paragraphs([118])).
contract_provenance_page('c211_2024_main_00118','doc_ocs_211_2024',pages([15])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c211_2024_main_00119','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_211_2024',119,pages([16])).
contract_provenance('c211_2024_main_00119','doc_ocs_211_2024',paragraphs([119])).
contract_provenance_page('c211_2024_main_00119','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c211_2024_main_00120','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_211_2024',120,pages([16])).
contract_provenance('c211_2024_main_00120','doc_ocs_211_2024',paragraphs([120])).
contract_provenance_page('c211_2024_main_00120','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c211_2024_main_00121','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_211_2024',121,pages([16])).
contract_provenance('c211_2024_main_00121','doc_ocs_211_2024',paragraphs([121])).
contract_provenance_page('c211_2024_main_00121','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c211_2024_main_00122','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_211_2024',122,pages([16])).
contract_provenance('c211_2024_main_00122','doc_ocs_211_2024',paragraphs([122])).
contract_provenance_page('c211_2024_main_00122','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c211_2024_main_00123','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_211_2024',123,pages([16])).
contract_provenance('c211_2024_main_00123','doc_ocs_211_2024',paragraphs([123])).
contract_provenance_page('c211_2024_main_00123','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c211_2024_main_00124','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_211_2024',124,pages([16])).
contract_provenance('c211_2024_main_00124','doc_ocs_211_2024',paragraphs([124])).
contract_provenance_page('c211_2024_main_00124','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c211_2024_main_00125','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_211_2024',125,pages([16])).
contract_provenance('c211_2024_main_00125','doc_ocs_211_2024',paragraphs([125])).
contract_provenance_page('c211_2024_main_00125','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c211_2024_main_00126','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_211_2024',126,pages([16])).
contract_provenance('c211_2024_main_00126','doc_ocs_211_2024',paragraphs([126])).
contract_provenance_page('c211_2024_main_00126','doc_ocs_211_2024',pages([16])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c211_2024_main_00127','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_211_2024',127,pages([17])).
contract_provenance('c211_2024_main_00127','doc_ocs_211_2024',paragraphs([127])).
contract_provenance_page('c211_2024_main_00127','doc_ocs_211_2024',pages([17])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e').
clause_of('c211_2024_main_00128','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e').
contract_source_location('doc_ocs_211_2024',128,pages([17])).
contract_provenance('c211_2024_main_00128','doc_ocs_211_2024',paragraphs([128])).
contract_provenance_page('c211_2024_main_00128','doc_ocs_211_2024',pages([17])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c211_2024_main_00129','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_211_2024',129,pages([17])).
contract_provenance('c211_2024_main_00129','doc_ocs_211_2024',paragraphs([129])).
contract_provenance_page('c211_2024_main_00129','doc_ocs_211_2024',pages([17])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c211_2024_main_00130','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_211_2024',130,pages([17])).
contract_provenance('c211_2024_main_00130','doc_ocs_211_2024',paragraphs([130])).
contract_provenance_page('c211_2024_main_00130','doc_ocs_211_2024',pages([17])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
clause_of('c211_2024_main_00131','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas;').
contract_source_location('doc_ocs_211_2024',131,pages([18])).
contract_provenance('c211_2024_main_00131','doc_ocs_211_2024',paragraphs([131])).
contract_provenance_page('c211_2024_main_00131','doc_ocs_211_2024',pages([18])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c211_2024_main_00132','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_211_2024',132,pages([19])).
contract_provenance('c211_2024_main_00132','doc_ocs_211_2024',paragraphs([132])).
contract_provenance_page('c211_2024_main_00132','doc_ocs_211_2024',pages([19])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c211_2024_main_00133','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_211_2024',133,pages([19])).
contract_provenance('c211_2024_main_00133','doc_ocs_211_2024',paragraphs([133])).
contract_provenance_page('c211_2024_main_00133','doc_ocs_211_2024',pages([19])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c211_2024_main_00134','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_211_2024',134,pages([19])).
contract_provenance('c211_2024_main_00134','doc_ocs_211_2024',paragraphs([134])).
contract_provenance_page('c211_2024_main_00134','doc_ocs_211_2024',pages([19])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c211_2024_main_00135','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_211_2024',135,pages([20])).
contract_provenance('c211_2024_main_00135','doc_ocs_211_2024',paragraphs([135])).
contract_provenance_page('c211_2024_main_00135','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c211_2024_main_00136','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_211_2024',136,pages([20])).
contract_provenance('c211_2024_main_00136','doc_ocs_211_2024',paragraphs([136])).
contract_provenance_page('c211_2024_main_00136','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c211_2024_main_00137','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_211_2024',137,pages([20])).
contract_provenance('c211_2024_main_00137','doc_ocs_211_2024',paragraphs([137])).
contract_provenance_page('c211_2024_main_00137','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c211_2024_main_00138','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_211_2024',138,pages([20])).
contract_provenance('c211_2024_main_00138','doc_ocs_211_2024',paragraphs([138])).
contract_provenance_page('c211_2024_main_00138','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c211_2024_main_00139','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_211_2024',139,pages([20])).
contract_provenance('c211_2024_main_00139','doc_ocs_211_2024',paragraphs([139])).
contract_provenance_page('c211_2024_main_00139','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c211_2024_main_00140','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_211_2024',140,pages([20])).
contract_provenance('c211_2024_main_00140','doc_ocs_211_2024',paragraphs([140])).
contract_provenance_page('c211_2024_main_00140','doc_ocs_211_2024',pages([20])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c211_2024_main_00141','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_211_2024',141,pages([21])).
contract_provenance('c211_2024_main_00141','doc_ocs_211_2024',paragraphs([141])).
contract_provenance_page('c211_2024_main_00141','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00142','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
clause_of('c211_2024_main_00142','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',142,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
contract_source_location('doc_ocs_211_2024',142,pages([21])).
contract_provenance('c211_2024_main_00142','doc_ocs_211_2024',paragraphs([142])).
contract_provenance_page('c211_2024_main_00142','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00143','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c211_2024_main_00143','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',143,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_211_2024',143,pages([21])).
contract_provenance('c211_2024_main_00143','doc_ocs_211_2024',paragraphs([143])).
contract_provenance_page('c211_2024_main_00143','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c211_2024_main_00144','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_211_2024',144,pages([21])).
contract_provenance('c211_2024_main_00144','doc_ocs_211_2024',paragraphs([144])).
contract_provenance_page('c211_2024_main_00144','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c211_2024_main_00145','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',145,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_211_2024',145,pages([21])).
contract_provenance('c211_2024_main_00145','doc_ocs_211_2024',paragraphs([145])).
contract_provenance_page('c211_2024_main_00145','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c211_2024_main_00146','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_211_2024',146,pages([21])).
contract_provenance('c211_2024_main_00146','doc_ocs_211_2024',paragraphs([146])).
contract_provenance_page('c211_2024_main_00146','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c211_2024_main_00147','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_211_2024',147,pages([21])).
contract_provenance('c211_2024_main_00147','doc_ocs_211_2024',paragraphs([147])).
contract_provenance_page('c211_2024_main_00147','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00148','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c211_2024_main_00148','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',148,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_211_2024',148,pages([21])).
contract_provenance('c211_2024_main_00148','doc_ocs_211_2024',paragraphs([148])).
contract_provenance_page('c211_2024_main_00148','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00149','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c211_2024_main_00149','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',149,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_211_2024',149,pages([22])).
contract_provenance('c211_2024_main_00149','doc_ocs_211_2024',paragraphs([149])).
contract_provenance_page('c211_2024_main_00149','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00150','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c211_2024_main_00150','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',150,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_211_2024',150,pages([22])).
contract_provenance('c211_2024_main_00150','doc_ocs_211_2024',paragraphs([150])).
contract_provenance_page('c211_2024_main_00150','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c211_2024_main_00151','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_211_2024',151,pages([22])).
contract_provenance('c211_2024_main_00151','doc_ocs_211_2024',paragraphs([151])).
contract_provenance_page('c211_2024_main_00151','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c211_2024_main_00152','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',152,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_211_2024',152,pages([22])).
contract_provenance('c211_2024_main_00152','doc_ocs_211_2024',paragraphs([152])).
contract_provenance_page('c211_2024_main_00152','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c211_2024_main_00153','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_211_2024',153,pages([22])).
contract_provenance('c211_2024_main_00153','doc_ocs_211_2024',paragraphs([153])).
contract_provenance_page('c211_2024_main_00153','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00154','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c211_2024_main_00154','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',154,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_211_2024',154,pages([22])).
contract_provenance('c211_2024_main_00154','doc_ocs_211_2024',paragraphs([154])).
contract_provenance_page('c211_2024_main_00154','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00155','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c211_2024_main_00155','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',155,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_211_2024',155,pages([22])).
contract_provenance('c211_2024_main_00155','doc_ocs_211_2024',paragraphs([155])).
contract_provenance_page('c211_2024_main_00155','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00156','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c211_2024_main_00156','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',156,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_211_2024',156,pages([22])).
contract_provenance('c211_2024_main_00156','doc_ocs_211_2024',paragraphs([156])).
contract_provenance_page('c211_2024_main_00156','doc_ocs_211_2024',pages([22])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c211_2024_main_00157','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_211_2024',157,pages([23])).
contract_provenance('c211_2024_main_00157','doc_ocs_211_2024',paragraphs([157])).
contract_provenance_page('c211_2024_main_00157','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c211_2024_main_00158','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_211_2024',158,pages([23])).
contract_provenance('c211_2024_main_00158','doc_ocs_211_2024',paragraphs([158])).
contract_provenance_page('c211_2024_main_00158','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c211_2024_main_00159','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_211_2024',159,pages([23])).
contract_provenance('c211_2024_main_00159','doc_ocs_211_2024',paragraphs([159])).
contract_provenance_page('c211_2024_main_00159','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c211_2024_main_00160','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_211_2024',160,pages([23])).
contract_provenance('c211_2024_main_00160','doc_ocs_211_2024',paragraphs([160])).
contract_provenance_page('c211_2024_main_00160','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c211_2024_main_00161','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_211_2024',161,pages([23])).
contract_provenance('c211_2024_main_00161','doc_ocs_211_2024',paragraphs([161])).
contract_provenance_page('c211_2024_main_00161','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c211_2024_main_00162','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_211_2024',162,pages([23])).
contract_provenance('c211_2024_main_00162','doc_ocs_211_2024',paragraphs([162])).
contract_provenance_page('c211_2024_main_00162','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c211_2024_main_00163','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_211_2024',163,pages([23])).
contract_provenance('c211_2024_main_00163','doc_ocs_211_2024',paragraphs([163])).
contract_provenance_page('c211_2024_main_00163','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c211_2024_main_00164','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_211_2024',164,pages([23])).
contract_provenance('c211_2024_main_00164','doc_ocs_211_2024',paragraphs([164])).
contract_provenance_page('c211_2024_main_00164','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c211_2024_main_00165','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_211_2024',165,pages([23])).
contract_provenance('c211_2024_main_00165','doc_ocs_211_2024',paragraphs([165])).
contract_provenance_page('c211_2024_main_00165','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c211_2024_main_00166','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_211_2024',166,pages([23])).
contract_provenance('c211_2024_main_00166','doc_ocs_211_2024',paragraphs([166])).
contract_provenance_page('c211_2024_main_00166','doc_ocs_211_2024',pages([23])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c211_2024_main_00167','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_211_2024',167,pages([24])).
contract_provenance('c211_2024_main_00167','doc_ocs_211_2024',paragraphs([167])).
contract_provenance_page('c211_2024_main_00167','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c211_2024_main_00168','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_211_2024',168,pages([24])).
contract_provenance('c211_2024_main_00168','doc_ocs_211_2024',paragraphs([168])).
contract_provenance_page('c211_2024_main_00168','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c211_2024_main_00169','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_211_2024',169,pages([24])).
contract_provenance('c211_2024_main_00169','doc_ocs_211_2024',paragraphs([169])).
contract_provenance_page('c211_2024_main_00169','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c211_2024_main_00170','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_211_2024',170,pages([24])).
contract_provenance('c211_2024_main_00170','doc_ocs_211_2024',paragraphs([170])).
contract_provenance_page('c211_2024_main_00170','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c211_2024_main_00171','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_211_2024',171,pages([24])).
contract_provenance('c211_2024_main_00171','doc_ocs_211_2024',paragraphs([171])).
contract_provenance_page('c211_2024_main_00171','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00172','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c211_2024_main_00172','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',172,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_211_2024',172,pages([24])).
contract_provenance('c211_2024_main_00172','doc_ocs_211_2024',paragraphs([172])).
contract_provenance_page('c211_2024_main_00172','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00173','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c211_2024_main_00173','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',173,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_211_2024',173,pages([24])).
contract_provenance('c211_2024_main_00173','doc_ocs_211_2024',paragraphs([173])).
contract_provenance_page('c211_2024_main_00173','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00174','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c211_2024_main_00174','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',174,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_211_2024',174,pages([24])).
contract_provenance('c211_2024_main_00174','doc_ocs_211_2024',paragraphs([174])).
contract_provenance_page('c211_2024_main_00174','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00175','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c211_2024_main_00175','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',175,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_211_2024',175,pages([24])).
contract_provenance('c211_2024_main_00175','doc_ocs_211_2024',paragraphs([175])).
contract_provenance_page('c211_2024_main_00175','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00176','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c211_2024_main_00176','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',176,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_211_2024',176,pages([24])).
contract_provenance('c211_2024_main_00176','doc_ocs_211_2024',paragraphs([176])).
contract_provenance_page('c211_2024_main_00176','doc_ocs_211_2024',pages([24])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00177','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c211_2024_main_00177','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',177,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_211_2024',177,pages([25])).
contract_provenance('c211_2024_main_00177','doc_ocs_211_2024',paragraphs([177])).
contract_provenance_page('c211_2024_main_00177','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c211_2024_main_00178','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_211_2024',178,pages([25])).
contract_provenance('c211_2024_main_00178','doc_ocs_211_2024',paragraphs([178])).
contract_provenance_page('c211_2024_main_00178','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c211_2024_main_00179','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_211_2024',179,pages([25])).
contract_provenance('c211_2024_main_00179','doc_ocs_211_2024',paragraphs([179])).
contract_provenance_page('c211_2024_main_00179','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c211_2024_main_00180','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_211_2024',180,pages([25])).
contract_provenance('c211_2024_main_00180','doc_ocs_211_2024',paragraphs([180])).
contract_provenance_page('c211_2024_main_00180','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c211_2024_main_00181','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_211_2024',181,pages([25])).
contract_provenance('c211_2024_main_00181','doc_ocs_211_2024',paragraphs([181])).
contract_provenance_page('c211_2024_main_00181','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c211_2024_main_00182','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_211_2024',182,pages([25])).
contract_provenance('c211_2024_main_00182','doc_ocs_211_2024',paragraphs([182])).
contract_provenance_page('c211_2024_main_00182','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c211_2024_main_00183','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_211_2024',183,pages([25])).
contract_provenance('c211_2024_main_00183','doc_ocs_211_2024',paragraphs([183])).
contract_provenance_page('c211_2024_main_00183','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c211_2024_main_00184','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_211_2024',184,pages([25])).
contract_provenance('c211_2024_main_00184','doc_ocs_211_2024',paragraphs([184])).
contract_provenance_page('c211_2024_main_00184','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c211_2024_main_00185','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_211_2024',185,pages([25])).
contract_provenance('c211_2024_main_00185','doc_ocs_211_2024',paragraphs([185])).
contract_provenance_page('c211_2024_main_00185','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c211_2024_main_00186','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_211_2024',186,pages([25])).
contract_provenance('c211_2024_main_00186','doc_ocs_211_2024',paragraphs([186])).
contract_provenance_page('c211_2024_main_00186','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c211_2024_main_00187','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_211_2024',187,pages([25])).
contract_provenance('c211_2024_main_00187','doc_ocs_211_2024',paragraphs([187])).
contract_provenance_page('c211_2024_main_00187','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c211_2024_main_00188','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_211_2024',188,pages([25])).
contract_provenance('c211_2024_main_00188','doc_ocs_211_2024',paragraphs([188])).
contract_provenance_page('c211_2024_main_00188','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c211_2024_main_00189','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_211_2024',189,pages([25])).
contract_provenance('c211_2024_main_00189','doc_ocs_211_2024',paragraphs([189])).
contract_provenance_page('c211_2024_main_00189','doc_ocs_211_2024',pages([25])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c211_2024_main_00190','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_211_2024',190,pages([26])).
contract_provenance('c211_2024_main_00190','doc_ocs_211_2024',paragraphs([190])).
contract_provenance_page('c211_2024_main_00190','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c211_2024_main_00191','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_211_2024',191,pages([26])).
contract_provenance('c211_2024_main_00191','doc_ocs_211_2024',paragraphs([191])).
contract_provenance_page('c211_2024_main_00191','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c211_2024_main_00192','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_211_2024',192,pages([26])).
contract_provenance('c211_2024_main_00192','doc_ocs_211_2024',paragraphs([192])).
contract_provenance_page('c211_2024_main_00192','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00193','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c211_2024_main_00193','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',193,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_211_2024',193,pages([26])).
contract_provenance('c211_2024_main_00193','doc_ocs_211_2024',paragraphs([193])).
contract_provenance_page('c211_2024_main_00193','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00194','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c211_2024_main_00194','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',194,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_211_2024',194,pages([26])).
contract_provenance('c211_2024_main_00194','doc_ocs_211_2024',paragraphs([194])).
contract_provenance_page('c211_2024_main_00194','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c211_2024_main_00195','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',195,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_211_2024',195,pages([26])).
contract_provenance('c211_2024_main_00195','doc_ocs_211_2024',paragraphs([195])).
contract_provenance_page('c211_2024_main_00195','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00196','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c211_2024_main_00196','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',196,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_211_2024',196,pages([26])).
contract_provenance('c211_2024_main_00196','doc_ocs_211_2024',paragraphs([196])).
contract_provenance_page('c211_2024_main_00196','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00197','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c211_2024_main_00197','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',197,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_211_2024',197,pages([26])).
contract_provenance('c211_2024_main_00197','doc_ocs_211_2024',paragraphs([197])).
contract_provenance_page('c211_2024_main_00197','doc_ocs_211_2024',pages([26])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00198','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c211_2024_main_00198','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',198,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_211_2024',198,pages([27])).
contract_provenance('c211_2024_main_00198','doc_ocs_211_2024',paragraphs([198])).
contract_provenance_page('c211_2024_main_00198','doc_ocs_211_2024',pages([27])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00199','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c211_2024_main_00199','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',199,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_211_2024',199,pages([27])).
contract_provenance('c211_2024_main_00199','doc_ocs_211_2024',paragraphs([199])).
contract_provenance_page('c211_2024_main_00199','doc_ocs_211_2024',pages([27])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00200','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ CERTSYS COMERCIO DE INFORMATICA LTDA').
clause_of('c211_2024_main_00200','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',200,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ CERTSYS COMERCIO DE INFORMATICA LTDA').
contract_source_location('doc_ocs_211_2024',200,pages([27])).
contract_provenance('c211_2024_main_00200','doc_ocs_211_2024',paragraphs([200])).
contract_provenance_page('c211_2024_main_00200','doc_ocs_211_2024',pages([27])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c211_2024_main_00201','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',201,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_211_2024',201,pages([27])).
contract_provenance('c211_2024_main_00201','doc_ocs_211_2024',paragraphs([201])).
contract_provenance_page('c211_2024_main_00201','doc_ocs_211_2024',pages([27])).
contract_clause('contrato_ocs_211_2024','c211_2024_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
clause_of('c211_2024_main_00202','contrato_ocs_211_2024').
contract_source_unit('doc_ocs_211_2024',202,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_211_2024',202,pages([27])).
contract_provenance('c211_2024_main_00202','doc_ocs_211_2024',paragraphs([202])).
contract_provenance_page('c211_2024_main_00202','doc_ocs_211_2024',pages([27])).
contract_clause('contrato_ocs_211_2024','c211_2024_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c211_2024_et_00001','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_211_2024',1,'pagina_28').
et_source_location('et_ocs_211_2024',1,pages([28])).
et_specification('et_ocs_211_2024',1,'ibm_workload_automation_support','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c211_2024_et_00001','et_ocs_211_2024',paragraphs([1])).
et_provenance_page('c211_2024_et_00001','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00001','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00002','ET 1','1. OBJETO Contratação do serviço de atualização de software e suporte técnico referente a').
clause_of('c211_2024_et_00002','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',2,'1. OBJETO Contratação do serviço de atualização de software e suporte técnico referente a').
et_source_item('et_ocs_211_2024',2,'1').
et_source_location('et_ocs_211_2024',2,pages([28])).
et_specification('et_ocs_211_2024',2,'ibm_workload_automation_support','documented_item','1. OBJETO Contratação do serviço de atualização de software e suporte técnico referente a').
et_provenance('c211_2024_et_00002','et_ocs_211_2024',paragraphs([2])).
et_provenance_page('c211_2024_et_00002','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00002','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00003','ET 7','7.600 (sete mil e seiscentas) licenças de execução mensais do software IBM Workload Automation, que o BNDES possui.').
clause_of('c211_2024_et_00003','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',3,'7.600 (sete mil e seiscentas) licenças de execução mensais do software IBM Workload Automation, que o BNDES possui.').
et_source_item('et_ocs_211_2024',3,'7').
et_source_location('et_ocs_211_2024',3,pages([28])).
et_specification('et_ocs_211_2024',3,'ibm_workload_automation_support','documented_item','7.600 (sete mil e seiscentas) licenças de execução mensais do software IBM Workload Automation, que o BNDES possui.').
et_provenance('c211_2024_et_00003','et_ocs_211_2024',paragraphs([3])).
et_provenance_page('c211_2024_et_00003','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00003','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00004','ET 2','2. ESPECIFICAÇÕES DO OBJETO O serviço de suporte técnico e atualização contempla a distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares. O serviço de garantia de atualização e suporte remoto deve contemplar:').
clause_of('c211_2024_et_00004','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',4,'2. ESPECIFICAÇÕES DO OBJETO O serviço de suporte técnico e atualização contempla a distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares. O serviço de garantia de atualização e suporte remoto deve contemplar:').
et_source_item('et_ocs_211_2024',4,'2').
et_source_location('et_ocs_211_2024',4,pages([28])).
et_specification('et_ocs_211_2024',4,'ibm_workload_automation_support','documented_item','2. ESPECIFICAÇÕES DO OBJETO O serviço de suporte técnico e atualização contempla a distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares. O serviço de garantia de atualização e suporte remoto deve contemplar:').
et_provenance('c211_2024_et_00004','et_ocs_211_2024',paragraphs([4])).
et_provenance_page('c211_2024_et_00004','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00004','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00005','ET 2.2.1','2.2.1. Resolução de dúvidas e prestação de esclarecimentos relativos à utilização e configuração das funcionalidades dos softwares;').
clause_of('c211_2024_et_00005','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',5,'2.2.1. Resolução de dúvidas e prestação de esclarecimentos relativos à utilização e configuração das funcionalidades dos softwares;').
et_source_item('et_ocs_211_2024',5,'2.2.1').
et_source_location('et_ocs_211_2024',5,pages([28])).
et_specification('et_ocs_211_2024',5,'ibm_workload_automation_support','documented_item','2.2.1. Resolução de dúvidas e prestação de esclarecimentos relativos à utilização e configuração das funcionalidades dos softwares;').
et_provenance('c211_2024_et_00005','et_ocs_211_2024',paragraphs([5])).
et_provenance_page('c211_2024_et_00005','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00005','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00006','ET 2.2.2','2.2.2. Resolução de problemas de desempenho do ambiente dos softwares;').
clause_of('c211_2024_et_00006','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',6,'2.2.2. Resolução de problemas de desempenho do ambiente dos softwares;').
et_source_item('et_ocs_211_2024',6,'2.2.2').
et_source_location('et_ocs_211_2024',6,pages([28])).
et_specification('et_ocs_211_2024',6,'ibm_workload_automation_support','documented_item','2.2.2. Resolução de problemas de desempenho do ambiente dos softwares;').
et_provenance('c211_2024_et_00006','et_ocs_211_2024',paragraphs([6])).
et_provenance_page('c211_2024_et_00006','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00006','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00007','ET 2.2.3','2.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES;').
clause_of('c211_2024_et_00007','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',7,'2.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES;').
et_source_item('et_ocs_211_2024',7,'2.2.3').
et_source_location('et_ocs_211_2024',7,pages([28])).
et_specification('et_ocs_211_2024',7,'ibm_workload_automation_support','documented_item','2.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES;').
et_provenance('c211_2024_et_00007','et_ocs_211_2024',paragraphs([7])).
et_provenance_page('c211_2024_et_00007','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00007','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00008','ET 2.2.4','2.2.4. Atualização para novas versões do software suportados pela IBM, inclusive aquelas lançadas após o início da vigência do contrato;').
clause_of('c211_2024_et_00008','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',8,'2.2.4. Atualização para novas versões do software suportados pela IBM, inclusive aquelas lançadas após o início da vigência do contrato;').
et_source_item('et_ocs_211_2024',8,'2.2.4').
et_source_location('et_ocs_211_2024',8,pages([28])).
et_specification('et_ocs_211_2024',8,'ibm_workload_automation_support','documented_item','2.2.4. Atualização para novas versões do software suportados pela IBM, inclusive aquelas lançadas após o início da vigência do contrato;').
et_provenance('c211_2024_et_00008','et_ocs_211_2024',paragraphs([8])).
et_provenance_page('c211_2024_et_00008','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00008','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00009','ET 2.2.5','2.2.5. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela IBM;').
clause_of('c211_2024_et_00009','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',9,'2.2.5. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela IBM;').
et_source_item('et_ocs_211_2024',9,'2.2.5').
et_source_location('et_ocs_211_2024',9,pages([28])).
et_specification('et_ocs_211_2024',9,'ibm_workload_automation_support','documented_item','2.2.5. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela IBM;').
et_provenance('c211_2024_et_00009','et_ocs_211_2024',paragraphs([9])).
et_provenance_page('c211_2024_et_00009','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00009','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00010','ET 2.2.6','2.2.6. Utilização das licenças em servidores de contingência, os quais são reservados para uso em caso de desastre e teste de recuperação de desastre, e não possuem licenças previamente associadas;').
clause_of('c211_2024_et_00010','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',10,'2.2.6. Utilização das licenças em servidores de contingência, os quais são reservados para uso em caso de desastre e teste de recuperação de desastre, e não possuem licenças previamente associadas;').
et_source_item('et_ocs_211_2024',10,'2.2.6').
et_source_location('et_ocs_211_2024',10,pages([28])).
et_specification('et_ocs_211_2024',10,'ibm_workload_automation_support','documented_item','2.2.6. Utilização das licenças em servidores de contingência, os quais são reservados para uso em caso de desastre e teste de recuperação de desastre, e não possuem licenças previamente associadas;').
et_provenance('c211_2024_et_00010','et_ocs_211_2024',paragraphs([10])).
et_provenance_page('c211_2024_et_00010','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00010','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00011','ET 2.2.7','2.2.7. Acesso a documentação oficial através da Internet. A aferição do número de Jobs executados deve considerar de forma única os Jobs executados, ou seja, um Job executado várias vezes por dia irá contar como somente uma execução para efeito de apuração do quantitativo de Jobs executados. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão do software IBM Workload Automation, incluindo versões antigas, versões atualmente suportadas e versões que venham a ser lançadas no futuro, durante a vigência do contrato. O serviço de suporte será prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pelo CONTRATADO e').
clause_of('c211_2024_et_00011','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',11,'2.2.7. Acesso a documentação oficial através da Internet. A aferição do número de Jobs executados deve considerar de forma única os Jobs executados, ou seja, um Job executado várias vezes por dia irá contar como somente uma execução para efeito de apuração do quantitativo de Jobs executados. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão do software IBM Workload Automation, incluindo versões antigas, versões atualmente suportadas e versões que venham a ser lançadas no futuro, durante a vigência do contrato. O serviço de suporte será prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pelo CONTRATADO e').
et_source_item('et_ocs_211_2024',11,'2.2.7').
et_source_location('et_ocs_211_2024',11,pages([28])).
et_specification('et_ocs_211_2024',11,'ibm_workload_automation_support','documented_item','2.2.7. Acesso a documentação oficial através da Internet. A aferição do número de Jobs executados deve considerar de forma única os Jobs executados, ou seja, um Job executado várias vezes por dia irá contar como somente uma execução para efeito de apuração do quantitativo de Jobs executados. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão do software IBM Workload Automation, incluindo versões antigas, versões atualmente suportadas e versões que venham a ser lançadas no futuro, durante a vigência do contrato. O serviço de suporte será prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pelo CONTRATADO e').
et_provenance('c211_2024_et_00011','et_ocs_211_2024',paragraphs([11])).
et_provenance_page('c211_2024_et_00011','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_et_00011','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00012','ET 2.2.7','através da Internet para tratar incidentes e investigações de problemas, doravante referenciados como “erros”, relacionados aos respectivos softwares; O atendimento aos chamados do serviço de suporte será no regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para incidentes com severidade crítica. O atendimento deverá ser prestado, preferencialmente, em língua portuguesa do Brasil. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados deverão ser corrigidos pelo CONTRATADO sem ônus adicionais ao BNDES. O CONTRATADO deve disponibilizar relatório mensal para o BNDES com a relação de todos os atendimentos abertos e concluídos no período, contendo as informações listadas no item 5.5. O CONTRATADO deverá informar ao BNDES a identificação de defeitos de software (bugs), seus possíveis impactos e o lançamento de patches de correção ou implementação de novas funcionalidades.').
clause_of('c211_2024_et_00012','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',12,'através da Internet para tratar incidentes e investigações de problemas, doravante referenciados como “erros”, relacionados aos respectivos softwares; O atendimento aos chamados do serviço de suporte será no regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para incidentes com severidade crítica. O atendimento deverá ser prestado, preferencialmente, em língua portuguesa do Brasil. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados deverão ser corrigidos pelo CONTRATADO sem ônus adicionais ao BNDES. O CONTRATADO deve disponibilizar relatório mensal para o BNDES com a relação de todos os atendimentos abertos e concluídos no período, contendo as informações listadas no item 5.5. O CONTRATADO deverá informar ao BNDES a identificação de defeitos de software (bugs), seus possíveis impactos e o lançamento de patches de correção ou implementação de novas funcionalidades.').
et_source_item('et_ocs_211_2024',12,'pagina_29').
et_source_location('et_ocs_211_2024',12,pages([29])).
et_specification('et_ocs_211_2024',12,'ibm_workload_automation_support','documented_item','através da Internet para tratar incidentes e investigações de problemas, doravante referenciados como “erros”, relacionados aos respectivos softwares; O atendimento aos chamados do serviço de suporte será no regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para incidentes com severidade crítica. O atendimento deverá ser prestado, preferencialmente, em língua portuguesa do Brasil. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados deverão ser corrigidos pelo CONTRATADO sem ônus adicionais ao BNDES. O CONTRATADO deve disponibilizar relatório mensal para o BNDES com a relação de todos os atendimentos abertos e concluídos no período, contendo as informações listadas no item 5.5. O CONTRATADO deverá informar ao BNDES a identificação de defeitos de software (bugs), seus possíveis impactos e o lançamento de patches de correção ou implementação de novas funcionalidades.').
et_provenance('c211_2024_et_00012','et_ocs_211_2024',paragraphs([12])).
et_provenance_page('c211_2024_et_00012','et_ocs_211_2024',pages([29])).
et_clause_scope('c211_2024_et_00012','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00013','ET 2.9.1','2.9.1. Caberá unicamente ao BNDES a decisão de atualizar a versão do software, com intuito de corrigir bugs ou obter novas funcionalidades disponibilizadas pelo fabricante. O CONTRATADO não poderá se negar a prestar o serviço de suporte técnico e atualização, caso o BNDES opte por manter a versão do software instalada em seu ambiente, desde que esta ainda esteja dentre as 2 (duas) últimas versões comerciais (major version) lançadas. No início da prestação dos serviços, o CONTRATADO deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. O BNDES poderá solicitar reuniões com o preposto do CONTRATADO nas dependências do BNDES no Rio de Janeiro, com a finalidade de tratar questões referentes ao Contrato. A disponibilização dos softwares deverá ser feita por meio do portal da IBM denominado Passport Advantage, disponível, até o momento, no endereço www.ibm.com/software/passportadvantage, através de uma identificação única. Tendo em vista que o BNDES já utiliza os produtos deste fabricante, dispõe de tal').
clause_of('c211_2024_et_00013','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',13,'2.9.1. Caberá unicamente ao BNDES a decisão de atualizar a versão do software, com intuito de corrigir bugs ou obter novas funcionalidades disponibilizadas pelo fabricante. O CONTRATADO não poderá se negar a prestar o serviço de suporte técnico e atualização, caso o BNDES opte por manter a versão do software instalada em seu ambiente, desde que esta ainda esteja dentre as 2 (duas) últimas versões comerciais (major version) lançadas. No início da prestação dos serviços, o CONTRATADO deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. O BNDES poderá solicitar reuniões com o preposto do CONTRATADO nas dependências do BNDES no Rio de Janeiro, com a finalidade de tratar questões referentes ao Contrato. A disponibilização dos softwares deverá ser feita por meio do portal da IBM denominado Passport Advantage, disponível, até o momento, no endereço www.ibm.com/software/passportadvantage, através de uma identificação única. Tendo em vista que o BNDES já utiliza os produtos deste fabricante, dispõe de tal').
et_source_item('et_ocs_211_2024',13,'2.9.1').
et_source_location('et_ocs_211_2024',13,pages([29])).
et_specification('et_ocs_211_2024',13,'ibm_workload_automation_support','documented_item','2.9.1. Caberá unicamente ao BNDES a decisão de atualizar a versão do software, com intuito de corrigir bugs ou obter novas funcionalidades disponibilizadas pelo fabricante. O CONTRATADO não poderá se negar a prestar o serviço de suporte técnico e atualização, caso o BNDES opte por manter a versão do software instalada em seu ambiente, desde que esta ainda esteja dentre as 2 (duas) últimas versões comerciais (major version) lançadas. No início da prestação dos serviços, o CONTRATADO deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. O BNDES poderá solicitar reuniões com o preposto do CONTRATADO nas dependências do BNDES no Rio de Janeiro, com a finalidade de tratar questões referentes ao Contrato. A disponibilização dos softwares deverá ser feita por meio do portal da IBM denominado Passport Advantage, disponível, até o momento, no endereço www.ibm.com/software/passportadvantage, através de uma identificação única. Tendo em vista que o BNDES já utiliza os produtos deste fabricante, dispõe de tal').
et_provenance('c211_2024_et_00013','et_ocs_211_2024',paragraphs([13])).
et_provenance_page('c211_2024_et_00013','et_ocs_211_2024',pages([29])).
et_clause_scope('c211_2024_et_00013','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00014','ET 2.9.1','identificação e utiliza comumente esta forma de obtenção do software. Ao final da vigência contratual, o BNDES manterá o direito de utilizar todas as licenças de uso que compõem a solução por tempo indeterminado, na última versão disponível na ocasião do término do Contrato, independentemente de ter implantado a versão atualizada ou não em sua infraestrutura, mantendo o direito de executar a versão do produto que esteja instalada em sua infraestrutura em tal data. O serviço de manutenção e suporte contemplará o seguinte:').
clause_of('c211_2024_et_00014','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',14,'identificação e utiliza comumente esta forma de obtenção do software. Ao final da vigência contratual, o BNDES manterá o direito de utilizar todas as licenças de uso que compõem a solução por tempo indeterminado, na última versão disponível na ocasião do término do Contrato, independentemente de ter implantado a versão atualizada ou não em sua infraestrutura, mantendo o direito de executar a versão do produto que esteja instalada em sua infraestrutura em tal data. O serviço de manutenção e suporte contemplará o seguinte:').
et_source_item('et_ocs_211_2024',14,'pagina_30').
et_source_location('et_ocs_211_2024',14,pages([30])).
et_specification('et_ocs_211_2024',14,'ibm_workload_automation_support','documented_item','identificação e utiliza comumente esta forma de obtenção do software. Ao final da vigência contratual, o BNDES manterá o direito de utilizar todas as licenças de uso que compõem a solução por tempo indeterminado, na última versão disponível na ocasião do término do Contrato, independentemente de ter implantado a versão atualizada ou não em sua infraestrutura, mantendo o direito de executar a versão do produto que esteja instalada em sua infraestrutura em tal data. O serviço de manutenção e suporte contemplará o seguinte:').
et_provenance('c211_2024_et_00014','et_ocs_211_2024',paragraphs([14])).
et_provenance_page('c211_2024_et_00014','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_et_00014','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00015','ET 2.14.1','2.14.1. A distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares e da documentação;').
clause_of('c211_2024_et_00015','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',15,'2.14.1. A distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares e da documentação;').
et_source_item('et_ocs_211_2024',15,'2.14.1').
et_source_location('et_ocs_211_2024',15,pages([30])).
et_specification('et_ocs_211_2024',15,'ibm_workload_automation_support','documented_item','2.14.1. A distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares e da documentação;').
et_provenance('c211_2024_et_00015','et_ocs_211_2024',paragraphs([15])).
et_provenance_page('c211_2024_et_00015','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_et_00015','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00016','ET 2.14.2','2.14.2. Suporte Técnico: Suporte padrão do fabricante segundo os termos da modalidade Passport Advanced, prestado de modo remoto por telefone e por e-mail para abordar suspeitas de defeitos e problemas nos respectivos softwares. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de manutenção e suporte. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. Toda prestação de serviço de manutenção e suporte deve obrigatoriamente ser acompanhada por um profissional designado pelo BNDES. A validade do licenciamento do serviço de garantia de atualização e suporte remoto que o BNDES possui se encerra em 30/06/2024, portanto a validade do licenciamento contratado deve iniciar no dia 01/07/2024.').
clause_of('c211_2024_et_00016','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',16,'2.14.2. Suporte Técnico: Suporte padrão do fabricante segundo os termos da modalidade Passport Advanced, prestado de modo remoto por telefone e por e-mail para abordar suspeitas de defeitos e problemas nos respectivos softwares. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de manutenção e suporte. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. Toda prestação de serviço de manutenção e suporte deve obrigatoriamente ser acompanhada por um profissional designado pelo BNDES. A validade do licenciamento do serviço de garantia de atualização e suporte remoto que o BNDES possui se encerra em 30/06/2024, portanto a validade do licenciamento contratado deve iniciar no dia 01/07/2024.').
et_source_item('et_ocs_211_2024',16,'2.14.2').
et_source_location('et_ocs_211_2024',16,pages([30])).
et_specification('et_ocs_211_2024',16,'ibm_workload_automation_support','documented_item','2.14.2. Suporte Técnico: Suporte padrão do fabricante segundo os termos da modalidade Passport Advanced, prestado de modo remoto por telefone e por e-mail para abordar suspeitas de defeitos e problemas nos respectivos softwares. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de manutenção e suporte. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. Toda prestação de serviço de manutenção e suporte deve obrigatoriamente ser acompanhada por um profissional designado pelo BNDES. A validade do licenciamento do serviço de garantia de atualização e suporte remoto que o BNDES possui se encerra em 30/06/2024, portanto a validade do licenciamento contratado deve iniciar no dia 01/07/2024.').
et_provenance('c211_2024_et_00016','et_ocs_211_2024',paragraphs([16])).
et_provenance_page('c211_2024_et_00016','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_et_00016','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00017','ET 3','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 01/07/2024, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. O CONTRATADO deve ativar o serviço junto à IBM em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c211_2024_et_00017','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',17,'3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 01/07/2024, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. O CONTRATADO deve ativar o serviço junto à IBM em até 10 dias corridos, contados da solicitação do BNDES.').
et_source_item('et_ocs_211_2024',17,'3').
et_source_location('et_ocs_211_2024',17,pages([30])).
et_specification('et_ocs_211_2024',17,'ibm_workload_automation_support','documented_item','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 01/07/2024, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. O CONTRATADO deve ativar o serviço junto à IBM em até 10 dias corridos, contados da solicitação do BNDES.').
et_provenance('c211_2024_et_00017','et_ocs_211_2024',paragraphs([17])).
et_provenance_page('c211_2024_et_00017','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_et_00017','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00018','ET 3.2.1','3.2.1. Após a ativação do serviço, no início de cada ano contratual, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas').
clause_of('c211_2024_et_00018','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',18,'3.2.1. Após a ativação do serviço, no início de cada ano contratual, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas').
et_source_item('et_ocs_211_2024',18,'3.2.1').
et_source_location('et_ocs_211_2024',18,pages([30])).
et_specification('et_ocs_211_2024',18,'ibm_workload_automation_support','documented_item','3.2.1. Após a ativação do serviço, no início de cada ano contratual, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas').
et_provenance('c211_2024_et_00018','et_ocs_211_2024',paragraphs([18])).
et_provenance_page('c211_2024_et_00018','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_et_00018','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00019','ET 3.2.1','Especificações Técnicas, podendo solicitar ao CONTRATADO as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. O CONTRATADO deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto através de prova de titularidade emitida pelo fabricante, bem como através do sistema de gestão de licenças disponibilizado pelo fabricante, ficando a critério do BNDES a comprovação junto à IBM.').
clause_of('c211_2024_et_00019','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',19,'Especificações Técnicas, podendo solicitar ao CONTRATADO as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. O CONTRATADO deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto através de prova de titularidade emitida pelo fabricante, bem como através do sistema de gestão de licenças disponibilizado pelo fabricante, ficando a critério do BNDES a comprovação junto à IBM.').
et_source_item('et_ocs_211_2024',19,'pagina_31').
et_source_location('et_ocs_211_2024',19,pages([31])).
et_specification('et_ocs_211_2024',19,'ibm_workload_automation_support','documented_item','Especificações Técnicas, podendo solicitar ao CONTRATADO as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. O CONTRATADO deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto através de prova de titularidade emitida pelo fabricante, bem como através do sistema de gestão de licenças disponibilizado pelo fabricante, ficando a critério do BNDES a comprovação junto à IBM.').
et_provenance('c211_2024_et_00019','et_ocs_211_2024',paragraphs([19])).
et_provenance_page('c211_2024_et_00019','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00019','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00020','ET 3.3.1','3.3.1. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto.').
clause_of('c211_2024_et_00020','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',20,'3.3.1. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto.').
et_source_item('et_ocs_211_2024',20,'3.3.1').
et_source_location('et_ocs_211_2024',20,pages([31])).
et_specification('et_ocs_211_2024',20,'ibm_workload_automation_support','documented_item','3.3.1. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto.').
et_provenance('c211_2024_et_00020','et_ocs_211_2024',paragraphs([20])).
et_provenance_page('c211_2024_et_00020','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00020','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00021','ET 4','4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em duas parcelas anuais, conforme abaixo:').
clause_of('c211_2024_et_00021','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',21,'4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em duas parcelas anuais, conforme abaixo:').
et_source_item('et_ocs_211_2024',21,'4').
et_source_location('et_ocs_211_2024',21,pages([31])).
et_specification('et_ocs_211_2024',21,'ibm_workload_automation_support','documented_item','4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em duas parcelas anuais, conforme abaixo:').
et_provenance('c211_2024_et_00021','et_ocs_211_2024',paragraphs([21])).
et_provenance_page('c211_2024_et_00021','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00021','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00022','ET 4.1.1','4.1.1. Primeiro ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c211_2024_et_00022','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',22,'4.1.1. Primeiro ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_211_2024',22,'4.1.1').
et_source_location('et_ocs_211_2024',22,pages([31])).
et_specification('et_ocs_211_2024',22,'ibm_workload_automation_support','documented_item','4.1.1. Primeiro ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c211_2024_et_00022','et_ocs_211_2024',paragraphs([22])).
et_provenance_page('c211_2024_et_00022','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00022','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00023','ET 4.1.2','4.1.2. Segundo ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c211_2024_et_00023','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',23,'4.1.2. Segundo ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
et_source_item('et_ocs_211_2024',23,'4.1.2').
et_source_location('et_ocs_211_2024',23,pages([31])).
et_specification('et_ocs_211_2024',23,'ibm_workload_automation_support','documented_item','4.1.2. Segundo ano: Mediante comprovação de que o CONTRATADO firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
et_provenance('c211_2024_et_00023','et_ocs_211_2024',paragraphs([23])).
et_provenance_page('c211_2024_et_00023','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00023','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00024','ET 5','5. NÍVEIS MÍNIMOS DE SERVIÇO O CONTRATADO deverá observar os níveis de serviço conforme os itens que se seguem:').
clause_of('c211_2024_et_00024','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',24,'5. NÍVEIS MÍNIMOS DE SERVIÇO O CONTRATADO deverá observar os níveis de serviço conforme os itens que se seguem:').
et_source_item('et_ocs_211_2024',24,'5').
et_source_location('et_ocs_211_2024',24,pages([31])).
et_specification('et_ocs_211_2024',24,'ibm_workload_automation_support','documented_item','5. NÍVEIS MÍNIMOS DE SERVIÇO O CONTRATADO deverá observar os níveis de serviço conforme os itens que se seguem:').
et_provenance('c211_2024_et_00024','et_ocs_211_2024',paragraphs([24])).
et_provenance_page('c211_2024_et_00024','et_ocs_211_2024',pages([31])).
et_clause_scope('c211_2024_et_00024','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00025','ET 5','Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o Disponibilidade: 24x7 funcionamento de software ou componente crítico, incorrendo Início de atendimento: em: em até 2 (duas) horas • Indisponibilidade (total ou CORRIDAS. parcial) do ambiente • Desempenho do ambiente comprometido Alta (2) Problemas graves que Disponibilidade: dias prejudiquem o funcionamento de úteis (horário comercial software ou componente, das 9h às 18h) incorrendo em: • Software ou componente Início de atendimento: indisponível ou com em até 2 (duas) horas funcionamento úteis. comprometido. • Impacto moderado no ambiente.').
clause_of('c211_2024_et_00025','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',25,'Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o Disponibilidade: 24x7 funcionamento de software ou componente crítico, incorrendo Início de atendimento: em: em até 2 (duas) horas • Indisponibilidade (total ou CORRIDAS. parcial) do ambiente • Desempenho do ambiente comprometido Alta (2) Problemas graves que Disponibilidade: dias prejudiquem o funcionamento de úteis (horário comercial software ou componente, das 9h às 18h) incorrendo em: • Software ou componente Início de atendimento: indisponível ou com em até 2 (duas) horas funcionamento úteis. comprometido. • Impacto moderado no ambiente.').
et_source_item('et_ocs_211_2024',25,'pagina_32').
et_source_location('et_ocs_211_2024',25,pages([32])).
et_specification('et_ocs_211_2024',25,'ibm_workload_automation_support','documented_item','Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o Disponibilidade: 24x7 funcionamento de software ou componente crítico, incorrendo Início de atendimento: em: em até 2 (duas) horas • Indisponibilidade (total ou CORRIDAS. parcial) do ambiente • Desempenho do ambiente comprometido Alta (2) Problemas graves que Disponibilidade: dias prejudiquem o funcionamento de úteis (horário comercial software ou componente, das 9h às 18h) incorrendo em: • Software ou componente Início de atendimento: indisponível ou com em até 2 (duas) horas funcionamento úteis. comprometido. • Impacto moderado no ambiente.').
et_provenance('c211_2024_et_00025','et_ocs_211_2024',paragraphs([25])).
et_provenance_page('c211_2024_et_00025','et_ocs_211_2024',pages([32])).
et_clause_scope('c211_2024_et_00025','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00026','ET 5','Média (3) Problemas que criam algumas Disponibilidade: dias restrições à operação do úteis (horário comercial sistema. das 9h às 18h)').
clause_of('c211_2024_et_00026','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',26,'Média (3) Problemas que criam algumas Disponibilidade: dias restrições à operação do úteis (horário comercial sistema. das 9h às 18h)').
et_source_item('et_ocs_211_2024',26,'pagina_32').
et_source_location('et_ocs_211_2024',26,pages([32])).
et_specification('et_ocs_211_2024',26,'ibm_workload_automation_support','documented_item','Média (3) Problemas que criam algumas Disponibilidade: dias restrições à operação do úteis (horário comercial sistema. das 9h às 18h)').
et_provenance('c211_2024_et_00026','et_ocs_211_2024',paragraphs([26])).
et_provenance_page('c211_2024_et_00026','et_ocs_211_2024',pages([32])).
et_clause_scope('c211_2024_et_00026','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00027','ET 5','Início de atendimento: em até 2 (duas) horas úteis.').
clause_of('c211_2024_et_00027','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',27,'Início de atendimento: em até 2 (duas) horas úteis.').
et_source_item('et_ocs_211_2024',27,'pagina_32').
et_source_location('et_ocs_211_2024',27,pages([32])).
et_specification('et_ocs_211_2024',27,'ibm_workload_automation_support','documented_item','Início de atendimento: em até 2 (duas) horas úteis.').
et_provenance('c211_2024_et_00027','et_ocs_211_2024',paragraphs([27])).
et_provenance_page('c211_2024_et_00027','et_ocs_211_2024',pages([32])).
et_clause_scope('c211_2024_et_00027','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00028','ET 5','Baixa (4) • Problemas com pouco ou Disponibilidade: dias nenhum impacto úteis (horário comercial • Serviços de das 9h às 18h) configuração, resolução de dúvidas e informações adicionais.').
clause_of('c211_2024_et_00028','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',28,'Baixa (4) • Problemas com pouco ou Disponibilidade: dias nenhum impacto úteis (horário comercial • Serviços de das 9h às 18h) configuração, resolução de dúvidas e informações adicionais.').
et_source_item('et_ocs_211_2024',28,'pagina_32').
et_source_location('et_ocs_211_2024',28,pages([32])).
et_specification('et_ocs_211_2024',28,'ibm_workload_automation_support','documented_item','Baixa (4) • Problemas com pouco ou Disponibilidade: dias nenhum impacto úteis (horário comercial • Serviços de das 9h às 18h) configuração, resolução de dúvidas e informações adicionais.').
et_provenance('c211_2024_et_00028','et_ocs_211_2024',paragraphs([28])).
et_provenance_page('c211_2024_et_00028','et_ocs_211_2024',pages([32])).
et_clause_scope('c211_2024_et_00028','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00029','ET 5','Início de atendimento: em até 2 (duas) horas úteis.').
clause_of('c211_2024_et_00029','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',29,'Início de atendimento: em até 2 (duas) horas úteis.').
et_source_item('et_ocs_211_2024',29,'pagina_33').
et_source_location('et_ocs_211_2024',29,pages([33])).
et_specification('et_ocs_211_2024',29,'ibm_workload_automation_support','documented_item','Início de atendimento: em até 2 (duas) horas úteis.').
et_provenance('c211_2024_et_00029','et_ocs_211_2024',paragraphs([29])).
et_provenance_page('c211_2024_et_00029','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00029','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00030','ET 5.1.1','5.1.1. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
clause_of('c211_2024_et_00030','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',30,'5.1.1. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
et_source_item('et_ocs_211_2024',30,'5.1.1').
et_source_location('et_ocs_211_2024',30,pages([33])).
et_specification('et_ocs_211_2024',30,'ibm_workload_automation_support','documented_item','5.1.1. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
et_provenance('c211_2024_et_00030','et_ocs_211_2024',paragraphs([30])).
et_provenance_page('c211_2024_et_00030','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00030','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00031','ET 5.1.2','5.1.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como início de atendimento.').
clause_of('c211_2024_et_00031','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',31,'5.1.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como início de atendimento.').
et_source_item('et_ocs_211_2024',31,'5.1.2').
et_source_location('et_ocs_211_2024',31,pages([33])).
et_specification('et_ocs_211_2024',31,'ibm_workload_automation_support','documented_item','5.1.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como início de atendimento.').
et_provenance('c211_2024_et_00031','et_ocs_211_2024',paragraphs([31])).
et_provenance_page('c211_2024_et_00031','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00031','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00032','ET 5.1.3','5.1.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
clause_of('c211_2024_et_00032','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',32,'5.1.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
et_source_item('et_ocs_211_2024',32,'5.1.3').
et_source_location('et_ocs_211_2024',32,pages([33])).
et_specification('et_ocs_211_2024',32,'ibm_workload_automation_support','documented_item','5.1.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
et_provenance('c211_2024_et_00032','et_ocs_211_2024',paragraphs([32])).
et_provenance_page('c211_2024_et_00032','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00032','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00033','ET 5.1.4','5.1.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação;').
clause_of('c211_2024_et_00033','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',33,'5.1.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação;').
et_source_item('et_ocs_211_2024',33,'5.1.4').
et_source_location('et_ocs_211_2024',33,pages([33])).
et_specification('et_ocs_211_2024',33,'ibm_workload_automation_support','documented_item','5.1.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação;').
et_provenance('c211_2024_et_00033','et_ocs_211_2024',paragraphs([33])).
et_provenance_page('c211_2024_et_00033','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00033','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00034','ET 5.1.5','5.1.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original. O CONTRATADO deverá providenciar a apresentação detalhada em um relatório mensal da apuração de cada chamado aberto e seus tempos de resolução, que deverá ser apresentado até o 5º (quinto) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço assistência técnica. O relatório deverá conter:').
clause_of('c211_2024_et_00034','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',34,'5.1.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original. O CONTRATADO deverá providenciar a apresentação detalhada em um relatório mensal da apuração de cada chamado aberto e seus tempos de resolução, que deverá ser apresentado até o 5º (quinto) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço assistência técnica. O relatório deverá conter:').
et_source_item('et_ocs_211_2024',34,'5.1.5').
et_source_location('et_ocs_211_2024',34,pages([33])).
et_specification('et_ocs_211_2024',34,'ibm_workload_automation_support','documented_item','5.1.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original. O CONTRATADO deverá providenciar a apresentação detalhada em um relatório mensal da apuração de cada chamado aberto e seus tempos de resolução, que deverá ser apresentado até o 5º (quinto) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço assistência técnica. O relatório deverá conter:').
et_provenance('c211_2024_et_00034','et_ocs_211_2024',paragraphs([34])).
et_provenance_page('c211_2024_et_00034','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00034','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00035','ET 5.2.1','5.2.1. Histórico mensal de execuções de Jobs (12 meses);').
clause_of('c211_2024_et_00035','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',35,'5.2.1. Histórico mensal de execuções de Jobs (12 meses);').
et_source_item('et_ocs_211_2024',35,'5.2.1').
et_source_location('et_ocs_211_2024',35,pages([33])).
et_specification('et_ocs_211_2024',35,'ibm_workload_automation_support','documented_item','5.2.1. Histórico mensal de execuções de Jobs (12 meses);').
et_provenance('c211_2024_et_00035','et_ocs_211_2024',paragraphs([35])).
et_provenance_page('c211_2024_et_00035','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00035','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00036','ET 5.2.2','5.2.2. Histórico de novos chamados abertos (12 meses);').
clause_of('c211_2024_et_00036','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',36,'5.2.2. Histórico de novos chamados abertos (12 meses);').
et_source_item('et_ocs_211_2024',36,'5.2.2').
et_source_location('et_ocs_211_2024',36,pages([33])).
et_specification('et_ocs_211_2024',36,'ibm_workload_automation_support','documented_item','5.2.2. Histórico de novos chamados abertos (12 meses);').
et_provenance('c211_2024_et_00036','et_ocs_211_2024',paragraphs([36])).
et_provenance_page('c211_2024_et_00036','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00036','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00037','ET 5.2.3','5.2.3. Lista de chamados abertos, com pelo menos:').
clause_of('c211_2024_et_00037','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',37,'5.2.3. Lista de chamados abertos, com pelo menos:').
et_source_item('et_ocs_211_2024',37,'5.2.3').
et_source_location('et_ocs_211_2024',37,pages([33])).
et_specification('et_ocs_211_2024',37,'ibm_workload_automation_support','documented_item','5.2.3. Lista de chamados abertos, com pelo menos:').
et_provenance('c211_2024_et_00037','et_ocs_211_2024',paragraphs([37])).
et_provenance_page('c211_2024_et_00037','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00037','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00038','ET 5.2.3.1','5.2.3.1. Número identificador;').
clause_of('c211_2024_et_00038','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',38,'5.2.3.1. Número identificador;').
et_source_item('et_ocs_211_2024',38,'5.2.3.1').
et_source_location('et_ocs_211_2024',38,pages([33])).
et_specification('et_ocs_211_2024',38,'ibm_workload_automation_support','documented_item','5.2.3.1. Número identificador;').
et_provenance('c211_2024_et_00038','et_ocs_211_2024',paragraphs([38])).
et_provenance_page('c211_2024_et_00038','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00038','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00039','ET 5.2.3.2','5.2.3.2. Severidade;').
clause_of('c211_2024_et_00039','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',39,'5.2.3.2. Severidade;').
et_source_item('et_ocs_211_2024',39,'5.2.3.2').
et_source_location('et_ocs_211_2024',39,pages([33])).
et_specification('et_ocs_211_2024',39,'ibm_workload_automation_support','documented_item','5.2.3.2. Severidade;').
et_provenance('c211_2024_et_00039','et_ocs_211_2024',paragraphs([39])).
et_provenance_page('c211_2024_et_00039','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00039','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00040','ET 5.2.3.3','5.2.3.3. Data de abertura.').
clause_of('c211_2024_et_00040','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',40,'5.2.3.3. Data de abertura.').
et_source_item('et_ocs_211_2024',40,'5.2.3.3').
et_source_location('et_ocs_211_2024',40,pages([33])).
et_specification('et_ocs_211_2024',40,'ibm_workload_automation_support','documented_item','5.2.3.3. Data de abertura.').
et_provenance('c211_2024_et_00040','et_ocs_211_2024',paragraphs([40])).
et_provenance_page('c211_2024_et_00040','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00040','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00041','ET 5.2.4','5.2.4. Lista de chamados fechados, com pelo menos:').
clause_of('c211_2024_et_00041','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',41,'5.2.4. Lista de chamados fechados, com pelo menos:').
et_source_item('et_ocs_211_2024',41,'5.2.4').
et_source_location('et_ocs_211_2024',41,pages([33])).
et_specification('et_ocs_211_2024',41,'ibm_workload_automation_support','documented_item','5.2.4. Lista de chamados fechados, com pelo menos:').
et_provenance('c211_2024_et_00041','et_ocs_211_2024',paragraphs([41])).
et_provenance_page('c211_2024_et_00041','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00041','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00042','ET 5.2.4.1','5.2.4.1. Número identificador;').
clause_of('c211_2024_et_00042','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',42,'5.2.4.1. Número identificador;').
et_source_item('et_ocs_211_2024',42,'5.2.4.1').
et_source_location('et_ocs_211_2024',42,pages([33])).
et_specification('et_ocs_211_2024',42,'ibm_workload_automation_support','documented_item','5.2.4.1. Número identificador;').
et_provenance('c211_2024_et_00042','et_ocs_211_2024',paragraphs([42])).
et_provenance_page('c211_2024_et_00042','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00042','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00043','ET 5.2.4.2','5.2.4.2. Data de abertura;').
clause_of('c211_2024_et_00043','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',43,'5.2.4.2. Data de abertura;').
et_source_item('et_ocs_211_2024',43,'5.2.4.2').
et_source_location('et_ocs_211_2024',43,pages([33])).
et_specification('et_ocs_211_2024',43,'ibm_workload_automation_support','documented_item','5.2.4.2. Data de abertura;').
et_provenance('c211_2024_et_00043','et_ocs_211_2024',paragraphs([43])).
et_provenance_page('c211_2024_et_00043','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00043','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00044','ET 5.2.4.3','5.2.4.3. Data de fechamento.').
clause_of('c211_2024_et_00044','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',44,'5.2.4.3. Data de fechamento.').
et_source_item('et_ocs_211_2024',44,'5.2.4.3').
et_source_location('et_ocs_211_2024',44,pages([33])).
et_specification('et_ocs_211_2024',44,'ibm_workload_automation_support','documented_item','5.2.4.3. Data de fechamento.').
et_provenance('c211_2024_et_00044','et_ocs_211_2024',paragraphs([44])).
et_provenance_page('c211_2024_et_00044','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00044','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00045','ET 5.2.5','5.2.5. Percentual de SLA atendido por nível de severidade. O CONTRATADO deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
clause_of('c211_2024_et_00045','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',45,'5.2.5. Percentual de SLA atendido por nível de severidade. O CONTRATADO deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_source_item('et_ocs_211_2024',45,'5.2.5').
et_source_location('et_ocs_211_2024',45,pages([33])).
et_specification('et_ocs_211_2024',45,'ibm_workload_automation_support','documented_item','5.2.5. Percentual de SLA atendido por nível de severidade. O CONTRATADO deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_provenance('c211_2024_et_00045','et_ocs_211_2024',paragraphs([45])).
et_provenance_page('c211_2024_et_00045','et_ocs_211_2024',pages([33])).
et_clause_scope('c211_2024_et_00045','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00046','ET 5.2.5','As informações dos atendimentos efetuados deverão permanecer disponíveis na internet para futuras consultas e verificações pelo CONTRATADO, e deverão constar, pelo menos:').
clause_of('c211_2024_et_00046','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',46,'As informações dos atendimentos efetuados deverão permanecer disponíveis na internet para futuras consultas e verificações pelo CONTRATADO, e deverão constar, pelo menos:').
et_source_item('et_ocs_211_2024',46,'pagina_34').
et_source_location('et_ocs_211_2024',46,pages([34])).
et_specification('et_ocs_211_2024',46,'ibm_workload_automation_support','documented_item','As informações dos atendimentos efetuados deverão permanecer disponíveis na internet para futuras consultas e verificações pelo CONTRATADO, e deverão constar, pelo menos:').
et_provenance('c211_2024_et_00046','et_ocs_211_2024',paragraphs([46])).
et_provenance_page('c211_2024_et_00046','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00046','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00047','ET 5.4.1','5.4.1. Número identificador do chamado;').
clause_of('c211_2024_et_00047','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',47,'5.4.1. Número identificador do chamado;').
et_source_item('et_ocs_211_2024',47,'5.4.1').
et_source_location('et_ocs_211_2024',47,pages([34])).
et_specification('et_ocs_211_2024',47,'ibm_workload_automation_support','documented_item','5.4.1. Número identificador do chamado;').
et_provenance('c211_2024_et_00047','et_ocs_211_2024',paragraphs([47])).
et_provenance_page('c211_2024_et_00047','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00047','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00048','ET 5.4.2','5.4.2. Data e hora da abertura e do encerramento do chamado;').
clause_of('c211_2024_et_00048','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',48,'5.4.2. Data e hora da abertura e do encerramento do chamado;').
et_source_item('et_ocs_211_2024',48,'5.4.2').
et_source_location('et_ocs_211_2024',48,pages([34])).
et_specification('et_ocs_211_2024',48,'ibm_workload_automation_support','documented_item','5.4.2. Data e hora da abertura e do encerramento do chamado;').
et_provenance('c211_2024_et_00048','et_ocs_211_2024',paragraphs([48])).
et_provenance_page('c211_2024_et_00048','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00048','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00049','ET 5.4.3','5.4.3. Data e hora do início do atendimento;').
clause_of('c211_2024_et_00049','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',49,'5.4.3. Data e hora do início do atendimento;').
et_source_item('et_ocs_211_2024',49,'5.4.3').
et_source_location('et_ocs_211_2024',49,pages([34])).
et_specification('et_ocs_211_2024',49,'ibm_workload_automation_support','documented_item','5.4.3. Data e hora do início do atendimento;').
et_provenance('c211_2024_et_00049','et_ocs_211_2024',paragraphs([49])).
et_provenance_page('c211_2024_et_00049','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00049','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00050','ET 5.4.4','5.4.4. Severidade do chamado;').
clause_of('c211_2024_et_00050','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',50,'5.4.4. Severidade do chamado;').
et_source_item('et_ocs_211_2024',50,'5.4.4').
et_source_location('et_ocs_211_2024',50,pages([34])).
et_specification('et_ocs_211_2024',50,'ibm_workload_automation_support','documented_item','5.4.4. Severidade do chamado;').
et_provenance('c211_2024_et_00050','et_ocs_211_2024',paragraphs([50])).
et_provenance_page('c211_2024_et_00050','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00050','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00051','ET 5.4.5','5.4.5. Identificação do problema; e').
clause_of('c211_2024_et_00051','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',51,'5.4.5. Identificação do problema; e').
et_source_item('et_ocs_211_2024',51,'5.4.5').
et_source_location('et_ocs_211_2024',51,pages([34])).
et_specification('et_ocs_211_2024',51,'ibm_workload_automation_support','documented_item','5.4.5. Identificação do problema; e').
et_provenance('c211_2024_et_00051','et_ocs_211_2024',paragraphs([51])).
et_provenance_page('c211_2024_et_00051','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00051','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00052','ET 5.4.6','5.4.6. Providências adotadas.').
clause_of('c211_2024_et_00052','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',52,'5.4.6. Providências adotadas.').
et_source_item('et_ocs_211_2024',52,'5.4.6').
et_source_location('et_ocs_211_2024',52,pages([34])).
et_specification('et_ocs_211_2024',52,'ibm_workload_automation_support','documented_item','5.4.6. Providências adotadas.').
et_provenance('c211_2024_et_00052','et_ocs_211_2024',paragraphs([52])).
et_provenance_page('c211_2024_et_00052','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00052','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00053','ET 6','6. AUDITORIAS DE CONFORMIDADE DE LICENCIAMENTO O CONTRATADO deverá realizar auditoria, no início da prestação do serviço de suporte, com intuito de emitir um laudo de conformidade das licenças instaladas, atestando que o BNDES está observando as regras de licenciamento vigentes para os produtos. O BNDES no intuito de disciplinar os processos de acesso ao direito autoral das licenças adquiridas, franqueia ao Fabricante ou CONTRATADO:').
clause_of('c211_2024_et_00053','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',53,'6. AUDITORIAS DE CONFORMIDADE DE LICENCIAMENTO O CONTRATADO deverá realizar auditoria, no início da prestação do serviço de suporte, com intuito de emitir um laudo de conformidade das licenças instaladas, atestando que o BNDES está observando as regras de licenciamento vigentes para os produtos. O BNDES no intuito de disciplinar os processos de acesso ao direito autoral das licenças adquiridas, franqueia ao Fabricante ou CONTRATADO:').
et_source_item('et_ocs_211_2024',53,'6').
et_source_location('et_ocs_211_2024',53,pages([34])).
et_specification('et_ocs_211_2024',53,'ibm_workload_automation_support','documented_item','6. AUDITORIAS DE CONFORMIDADE DE LICENCIAMENTO O CONTRATADO deverá realizar auditoria, no início da prestação do serviço de suporte, com intuito de emitir um laudo de conformidade das licenças instaladas, atestando que o BNDES está observando as regras de licenciamento vigentes para os produtos. O BNDES no intuito de disciplinar os processos de acesso ao direito autoral das licenças adquiridas, franqueia ao Fabricante ou CONTRATADO:').
et_provenance('c211_2024_et_00053','et_ocs_211_2024',paragraphs([53])).
et_provenance_page('c211_2024_et_00053','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00053','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00054','ET 6.2.1','6.2.1. Auditorias para verificação de conformidade entre o número de licenças contratadas e o número de licenças em efetivo uso;').
clause_of('c211_2024_et_00054','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',54,'6.2.1. Auditorias para verificação de conformidade entre o número de licenças contratadas e o número de licenças em efetivo uso;').
et_source_item('et_ocs_211_2024',54,'6.2.1').
et_source_location('et_ocs_211_2024',54,pages([34])).
et_specification('et_ocs_211_2024',54,'ibm_workload_automation_support','documented_item','6.2.1. Auditorias para verificação de conformidade entre o número de licenças contratadas e o número de licenças em efetivo uso;').
et_provenance('c211_2024_et_00054','et_ocs_211_2024',paragraphs([54])).
et_provenance_page('c211_2024_et_00054','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00054','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00055','ET 6.2.2','6.2.2. O uso de ferramentas de software ou hardware no apoio ao levantamento e verificação dos quantitativos de licenças, respeitado os seguintes condicionantes:').
clause_of('c211_2024_et_00055','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',55,'6.2.2. O uso de ferramentas de software ou hardware no apoio ao levantamento e verificação dos quantitativos de licenças, respeitado os seguintes condicionantes:').
et_source_item('et_ocs_211_2024',55,'6.2.2').
et_source_location('et_ocs_211_2024',55,pages([34])).
et_specification('et_ocs_211_2024',55,'ibm_workload_automation_support','documented_item','6.2.2. O uso de ferramentas de software ou hardware no apoio ao levantamento e verificação dos quantitativos de licenças, respeitado os seguintes condicionantes:').
et_provenance('c211_2024_et_00055','et_ocs_211_2024',paragraphs([55])).
et_provenance_page('c211_2024_et_00055','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00055','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00056','ET 6.2.3','6.2.3. Toda e qualquer instalação a ser realizada deverá ser operacionalizada pelo fabricante ou CONTRATADO, inclusive na instalação de agentes de coleta no ambiente do BNDES;').
clause_of('c211_2024_et_00056','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',56,'6.2.3. Toda e qualquer instalação a ser realizada deverá ser operacionalizada pelo fabricante ou CONTRATADO, inclusive na instalação de agentes de coleta no ambiente do BNDES;').
et_source_item('et_ocs_211_2024',56,'6.2.3').
et_source_location('et_ocs_211_2024',56,pages([34])).
et_specification('et_ocs_211_2024',56,'ibm_workload_automation_support','documented_item','6.2.3. Toda e qualquer instalação a ser realizada deverá ser operacionalizada pelo fabricante ou CONTRATADO, inclusive na instalação de agentes de coleta no ambiente do BNDES;').
et_provenance('c211_2024_et_00056','et_ocs_211_2024',paragraphs([56])).
et_provenance_page('c211_2024_et_00056','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00056','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00057','ET 6.2.4','6.2.4. As instalações de agentes intrusivos nos servidores do BNDES deverá obedecer as regras internas de gestão de TI e segurança da informação, além das boas práticas de mercado de gestão de TI;').
clause_of('c211_2024_et_00057','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',57,'6.2.4. As instalações de agentes intrusivos nos servidores do BNDES deverá obedecer as regras internas de gestão de TI e segurança da informação, além das boas práticas de mercado de gestão de TI;').
et_source_item('et_ocs_211_2024',57,'6.2.4').
et_source_location('et_ocs_211_2024',57,pages([34])).
et_specification('et_ocs_211_2024',57,'ibm_workload_automation_support','documented_item','6.2.4. As instalações de agentes intrusivos nos servidores do BNDES deverá obedecer as regras internas de gestão de TI e segurança da informação, além das boas práticas de mercado de gestão de TI;').
et_provenance('c211_2024_et_00057','et_ocs_211_2024',paragraphs([57])).
et_provenance_page('c211_2024_et_00057','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00057','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00058','ET 6.2.5','6.2.5. Disponibilizar previamente todas as informações necessárias para habilitar a coleta de informação pela ferramenta, sejam eles componentes de software, portas de rede, redes e servidores que necessitam ser acessados por esta.').
clause_of('c211_2024_et_00058','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',58,'6.2.5. Disponibilizar previamente todas as informações necessárias para habilitar a coleta de informação pela ferramenta, sejam eles componentes de software, portas de rede, redes e servidores que necessitam ser acessados por esta.').
et_source_item('et_ocs_211_2024',58,'6.2.5').
et_source_location('et_ocs_211_2024',58,pages([34])).
et_specification('et_ocs_211_2024',58,'ibm_workload_automation_support','documented_item','6.2.5. Disponibilizar previamente todas as informações necessárias para habilitar a coleta de informação pela ferramenta, sejam eles componentes de software, portas de rede, redes e servidores que necessitam ser acessados por esta.').
et_provenance('c211_2024_et_00058','et_ocs_211_2024',paragraphs([58])).
et_provenance_page('c211_2024_et_00058','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00058','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00059','ET 6.2.6','6.2.6. Caso necessário, as auditorias de conformidade de licenciamento solicitadas pelo Fabricante ou CONTRATADO poderão ser realizadas presencialmente por profissional do CONTRATADO nas instalações do BNDES.').
clause_of('c211_2024_et_00059','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',59,'6.2.6. Caso necessário, as auditorias de conformidade de licenciamento solicitadas pelo Fabricante ou CONTRATADO poderão ser realizadas presencialmente por profissional do CONTRATADO nas instalações do BNDES.').
et_source_item('et_ocs_211_2024',59,'6.2.6').
et_source_location('et_ocs_211_2024',59,pages([34])).
et_specification('et_ocs_211_2024',59,'ibm_workload_automation_support','documented_item','6.2.6. Caso necessário, as auditorias de conformidade de licenciamento solicitadas pelo Fabricante ou CONTRATADO poderão ser realizadas presencialmente por profissional do CONTRATADO nas instalações do BNDES.').
et_provenance('c211_2024_et_00059','et_ocs_211_2024',paragraphs([59])).
et_provenance_page('c211_2024_et_00059','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00059','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00060','ET 6.2.7','6.2.7. As auditorias de conformidade de licenciamento solicitadas pelo').
clause_of('c211_2024_et_00060','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',60,'6.2.7. As auditorias de conformidade de licenciamento solicitadas pelo').
et_source_item('et_ocs_211_2024',60,'6.2.7').
et_source_location('et_ocs_211_2024',60,pages([34])).
et_specification('et_ocs_211_2024',60,'ibm_workload_automation_support','documented_item','6.2.7. As auditorias de conformidade de licenciamento solicitadas pelo').
et_provenance('c211_2024_et_00060','et_ocs_211_2024',paragraphs([60])).
et_provenance_page('c211_2024_et_00060','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_et_00060','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00061','ET 6.2.7','Fabricante deverão ter como interlocutor o preposto do CONTRATADO. Disciplinando a comunicação entre o auditor e o BNDES e realizando eventuais traduções das comunicações e orientando o Fabricante sobre o contrato administrativo do BNDES.').
clause_of('c211_2024_et_00061','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',61,'Fabricante deverão ter como interlocutor o preposto do CONTRATADO. Disciplinando a comunicação entre o auditor e o BNDES e realizando eventuais traduções das comunicações e orientando o Fabricante sobre o contrato administrativo do BNDES.').
et_source_item('et_ocs_211_2024',61,'pagina_35').
et_source_location('et_ocs_211_2024',61,pages([35])).
et_specification('et_ocs_211_2024',61,'ibm_workload_automation_support','documented_item','Fabricante deverão ter como interlocutor o preposto do CONTRATADO. Disciplinando a comunicação entre o auditor e o BNDES e realizando eventuais traduções das comunicações e orientando o Fabricante sobre o contrato administrativo do BNDES.').
et_provenance('c211_2024_et_00061','et_ocs_211_2024',paragraphs([61])).
et_provenance_page('c211_2024_et_00061','et_ocs_211_2024',pages([35])).
et_clause_scope('c211_2024_et_00061','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00062','ET 6.2.8','6.2.8. A transferência ou envio de todos os dados e relatórios apurados deverão ser autorizados por analista do BNDES.').
clause_of('c211_2024_et_00062','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',62,'6.2.8. A transferência ou envio de todos os dados e relatórios apurados deverão ser autorizados por analista do BNDES.').
et_source_item('et_ocs_211_2024',62,'6.2.8').
et_source_location('et_ocs_211_2024',62,pages([35])).
et_specification('et_ocs_211_2024',62,'ibm_workload_automation_support','documented_item','6.2.8. A transferência ou envio de todos os dados e relatórios apurados deverão ser autorizados por analista do BNDES.').
et_provenance('c211_2024_et_00062','et_ocs_211_2024',paragraphs([62])).
et_provenance_page('c211_2024_et_00062','et_ocs_211_2024',pages([35])).
et_clause_scope('c211_2024_et_00062','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00063','ET 6.2.9','6.2.9. No apoio aos processos de auditoria, o BNDES, disponibilizará analista de sistemas dos seus quadros por até 40 horas/ano. Está incluído nestas horas o atendimento a configurações específicas do SO, bancos de dados, configurações de rede e qualquer outro esforço e/ou trabalho que necessite do BNDES para viabilizar a auditoria.').
clause_of('c211_2024_et_00063','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',63,'6.2.9. No apoio aos processos de auditoria, o BNDES, disponibilizará analista de sistemas dos seus quadros por até 40 horas/ano. Está incluído nestas horas o atendimento a configurações específicas do SO, bancos de dados, configurações de rede e qualquer outro esforço e/ou trabalho que necessite do BNDES para viabilizar a auditoria.').
et_source_item('et_ocs_211_2024',63,'6.2.9').
et_source_location('et_ocs_211_2024',63,pages([35])).
et_specification('et_ocs_211_2024',63,'ibm_workload_automation_support','documented_item','6.2.9. No apoio aos processos de auditoria, o BNDES, disponibilizará analista de sistemas dos seus quadros por até 40 horas/ano. Está incluído nestas horas o atendimento a configurações específicas do SO, bancos de dados, configurações de rede e qualquer outro esforço e/ou trabalho que necessite do BNDES para viabilizar a auditoria.').
et_provenance('c211_2024_et_00063','et_ocs_211_2024',paragraphs([63])).
et_provenance_page('c211_2024_et_00063','et_ocs_211_2024',pages([35])).
et_clause_scope('c211_2024_et_00063','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00064','ET 6.2.10','6.2.10. Caberá ao CONTRATADO todo e qualquer esforço adicional necessário para o cumprimento da auditoria, seja no provimento de ferramentas de apoio a auditoria; instalação de servidores ou agentes; coleta de medições, ou disponibilizando profissionais especializados, garantindo que o esforço do BNDES não exceda o limite de 40 horas/ano, preconizado pelo item anterior.').
clause_of('c211_2024_et_00064','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',64,'6.2.10. Caberá ao CONTRATADO todo e qualquer esforço adicional necessário para o cumprimento da auditoria, seja no provimento de ferramentas de apoio a auditoria; instalação de servidores ou agentes; coleta de medições, ou disponibilizando profissionais especializados, garantindo que o esforço do BNDES não exceda o limite de 40 horas/ano, preconizado pelo item anterior.').
et_source_item('et_ocs_211_2024',64,'6.2.10').
et_source_location('et_ocs_211_2024',64,pages([35])).
et_specification('et_ocs_211_2024',64,'ibm_workload_automation_support','documented_item','6.2.10. Caberá ao CONTRATADO todo e qualquer esforço adicional necessário para o cumprimento da auditoria, seja no provimento de ferramentas de apoio a auditoria; instalação de servidores ou agentes; coleta de medições, ou disponibilizando profissionais especializados, garantindo que o esforço do BNDES não exceda o limite de 40 horas/ano, preconizado pelo item anterior.').
et_provenance('c211_2024_et_00064','et_ocs_211_2024',paragraphs([64])).
et_provenance_page('c211_2024_et_00064','et_ocs_211_2024',pages([35])).
et_clause_scope('c211_2024_et_00064','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00065','ET 7','7. AJUSTES DE PAGAMENTO O BNDES avaliará o cumprimento pelo CONTRATADO dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao CONTRATADO, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente O tempo de início de atendimento e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Em caso de frações de hora, o desconto estabelecido na tabela acima será calculado proporcionalmente. Caso os ajustes no valor anual ultrapassem o limite permitido no item 7.1, o CONTRATADO estará sujeito também às penalidades descritas na seção 8.').
clause_of('c211_2024_et_00065','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',65,'7. AJUSTES DE PAGAMENTO O BNDES avaliará o cumprimento pelo CONTRATADO dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao CONTRATADO, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente O tempo de início de atendimento e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Em caso de frações de hora, o desconto estabelecido na tabela acima será calculado proporcionalmente. Caso os ajustes no valor anual ultrapassem o limite permitido no item 7.1, o CONTRATADO estará sujeito também às penalidades descritas na seção 8.').
et_source_item('et_ocs_211_2024',65,'7').
et_source_location('et_ocs_211_2024',65,pages([35])).
et_specification('et_ocs_211_2024',65,'ibm_workload_automation_support','documented_item','7. AJUSTES DE PAGAMENTO O BNDES avaliará o cumprimento pelo CONTRATADO dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao CONTRATADO, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente O tempo de início de atendimento e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Em caso de frações de hora, o desconto estabelecido na tabela acima será calculado proporcionalmente. Caso os ajustes no valor anual ultrapassem o limite permitido no item 7.1, o CONTRATADO estará sujeito também às penalidades descritas na seção 8.').
et_provenance('c211_2024_et_00065','et_ocs_211_2024',paragraphs([65])).
et_provenance_page('c211_2024_et_00065','et_ocs_211_2024',pages([35])).
et_clause_scope('c211_2024_et_00065','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00066','ET 7','Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No segundo e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of('c211_2024_et_00066','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',66,'Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No segundo e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_item('et_ocs_211_2024',66,'pagina_36').
et_source_location('et_ocs_211_2024',66,pages([36])).
et_specification('et_ocs_211_2024',66,'ibm_workload_automation_support','documented_item','Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No segundo e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_provenance('c211_2024_et_00066','et_ocs_211_2024',paragraphs([66])).
et_provenance_page('c211_2024_et_00066','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00066','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00067','ET 8','8. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c211_2024_et_00067','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',67,'8. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_211_2024',67,'8').
et_source_location('et_ocs_211_2024',67,pages([36])).
et_specification('et_ocs_211_2024',67,'ibm_workload_automation_support','documented_item','8. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_provenance('c211_2024_et_00067','et_ocs_211_2024',paragraphs([67])).
et_provenance_page('c211_2024_et_00067','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00067','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00068','ET 8.1.1','8.1.1. Advertência;').
clause_of('c211_2024_et_00068','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',68,'8.1.1. Advertência;').
et_source_item('et_ocs_211_2024',68,'8.1.1').
et_source_location('et_ocs_211_2024',68,pages([36])).
et_specification('et_ocs_211_2024',68,'ibm_workload_automation_support','documented_item','8.1.1. Advertência;').
et_provenance('c211_2024_et_00068','et_ocs_211_2024',paragraphs([68])).
et_provenance_page('c211_2024_et_00068','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00068','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00069','ET 8.1.2','8.1.2. Multa de até 0,2% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à IBM, aplicada sobre o valor da parcela contratual descumprida;').
clause_of('c211_2024_et_00069','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',69,'8.1.2. Multa de até 0,2% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à IBM, aplicada sobre o valor da parcela contratual descumprida;').
et_source_item('et_ocs_211_2024',69,'8.1.2').
et_source_location('et_ocs_211_2024',69,pages([36])).
et_specification('et_ocs_211_2024',69,'ibm_workload_automation_support','documented_item','8.1.2. Multa de até 0,2% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à IBM, aplicada sobre o valor da parcela contratual descumprida;').
et_provenance('c211_2024_et_00069','et_ocs_211_2024',paragraphs([69])).
et_provenance_page('c211_2024_et_00069','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00069','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00070','ET 8.1.3','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de outras obrigações contratuais não previstas acima e;').
clause_of('c211_2024_et_00070','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',70,'8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de outras obrigações contratuais não previstas acima e;').
et_source_item('et_ocs_211_2024',70,'8.1.3').
et_source_location('et_ocs_211_2024',70,pages([36])).
et_specification('et_ocs_211_2024',70,'ibm_workload_automation_support','documented_item','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de outras obrigações contratuais não previstas acima e;').
et_provenance('c211_2024_et_00070','et_ocs_211_2024',paragraphs([70])).
et_provenance_page('c211_2024_et_00070','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00070','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00071','ET 8.1.4','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c211_2024_et_00071','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',71,'8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_211_2024',71,'8.1.4').
et_source_location('et_ocs_211_2024',71,pages([36])).
et_specification('et_ocs_211_2024',71,'ibm_workload_automation_support','documented_item','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_provenance('c211_2024_et_00071','et_ocs_211_2024',paragraphs([71])).
et_provenance_page('c211_2024_et_00071','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00071','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00072','ET 9','9. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as').
clause_of('c211_2024_et_00072','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',72,'9. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as').
et_source_item('et_ocs_211_2024',72,'9').
et_source_location('et_ocs_211_2024',72,pages([36])).
et_specification('et_ocs_211_2024',72,'ibm_workload_automation_support','documented_item','9. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as').
et_provenance('c211_2024_et_00072','et_ocs_211_2024',paragraphs([72])).
et_provenance_page('c211_2024_et_00072','et_ocs_211_2024',pages([36])).
et_clause_scope('c211_2024_et_00072','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00073','ET 9','obrigações pactuadas com o BNDES.').
clause_of('c211_2024_et_00073','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',73,'obrigações pactuadas com o BNDES.').
et_source_item('et_ocs_211_2024',73,'pagina_37').
et_source_location('et_ocs_211_2024',73,pages([37])).
et_specification('et_ocs_211_2024',73,'ibm_workload_automation_support','documented_item','obrigações pactuadas com o BNDES.').
et_provenance('c211_2024_et_00073','et_ocs_211_2024',paragraphs([73])).
et_provenance_page('c211_2024_et_00073','et_ocs_211_2024',pages([37])).
et_clause_scope('c211_2024_et_00073','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00074','ET 10','10. GARANTIA CONTRATUAL O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c211_2024_et_00074','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',74,'10. GARANTIA CONTRATUAL O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_source_item('et_ocs_211_2024',74,'10').
et_source_location('et_ocs_211_2024',74,pages([37])).
et_specification('et_ocs_211_2024',74,'ibm_workload_automation_support','documented_item','10. GARANTIA CONTRATUAL O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_provenance('c211_2024_et_00074','et_ocs_211_2024',paragraphs([74])).
et_provenance_page('c211_2024_et_00074','et_ocs_211_2024',pages([37])).
et_clause_scope('c211_2024_et_00074','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00075','ET 11','11. CONFIDENCIALIDADE Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, o CONTRATADO deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
clause_of('c211_2024_et_00075','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',75,'11. CONFIDENCIALIDADE Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, o CONTRATADO deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
et_source_item('et_ocs_211_2024',75,'11').
et_source_location('et_ocs_211_2024',75,pages([37])).
et_specification('et_ocs_211_2024',75,'ibm_workload_automation_support','documented_item','11. CONFIDENCIALIDADE Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, o CONTRATADO deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
et_provenance('c211_2024_et_00075','et_ocs_211_2024',paragraphs([75])).
et_provenance_page('c211_2024_et_00075','et_ocs_211_2024',pages([37])).
et_clause_scope('c211_2024_et_00075','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00076','ET 12','12. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O LICITANTE, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Descrição Número da Quantidade Valor Valor total do item do Item peça e unitário (R$) descrição do Anual (R$) fabricante (A) (B) (C) Serviço de atualização e suporte (A1) (B1) C1=A1xB1x2(anos) (Subscrição e').
clause_of('c211_2024_et_00076','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',76,'12. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O LICITANTE, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Descrição Número da Quantidade Valor Valor total do item do Item peça e unitário (R$) descrição do Anual (R$) fabricante (A) (B) (C) Serviço de atualização e suporte (A1) (B1) C1=A1xB1x2(anos) (Subscrição e').
et_source_item('et_ocs_211_2024',76,'12').
et_source_location('et_ocs_211_2024',76,pages([37])).
et_specification('et_ocs_211_2024',76,'ibm_workload_automation_support','documented_item','12. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O LICITANTE, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Descrição Número da Quantidade Valor Valor total do item do Item peça e unitário (R$) descrição do Anual (R$) fabricante (A) (B) (C) Serviço de atualização e suporte (A1) (B1) C1=A1xB1x2(anos) (Subscrição e').
et_provenance('c211_2024_et_00076','et_ocs_211_2024',paragraphs([76])).
et_provenance_page('c211_2024_et_00076','et_ocs_211_2024',pages([37])).
et_clause_scope('c211_2024_et_00076','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00077','ET 7','7.600 R$ R$ Suporte) do IBM Workload Automation =C1 VALOR GLOBAL (R$) R$ Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio').
clause_of('c211_2024_et_00077','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',77,'7.600 R$ R$ Suporte) do IBM Workload Automation =C1 VALOR GLOBAL (R$) R$ Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio').
et_source_item('et_ocs_211_2024',77,'7').
et_source_location('et_ocs_211_2024',77,pages([37])).
et_specification('et_ocs_211_2024',77,'ibm_workload_automation_support','documented_item','7.600 R$ R$ Suporte) do IBM Workload Automation =C1 VALOR GLOBAL (R$) R$ Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio').
et_provenance('c211_2024_et_00077','et_ocs_211_2024',paragraphs([77])).
et_provenance_page('c211_2024_et_00077','et_ocs_211_2024',pages([37])).
et_clause_scope('c211_2024_et_00077','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00078','ET 7','fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c211_2024_et_00078','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',78,'fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_211_2024',78,'pagina_38').
et_source_location('et_ocs_211_2024',78,pages([38])).
et_specification('et_ocs_211_2024',78,'ibm_workload_automation_support','documented_item','fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_provenance('c211_2024_et_00078','et_ocs_211_2024',paragraphs([78])).
et_provenance_page('c211_2024_et_00078','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00078','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00079','ET 13','13. OBRIGAÇÕES ESPECIAIS DO CONTRATADO Além das obrigações já previstas na minuta contratual, o CONTRATADO deverá:').
clause_of('c211_2024_et_00079','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',79,'13. OBRIGAÇÕES ESPECIAIS DO CONTRATADO Além das obrigações já previstas na minuta contratual, o CONTRATADO deverá:').
et_source_item('et_ocs_211_2024',79,'13').
et_source_location('et_ocs_211_2024',79,pages([38])).
et_specification('et_ocs_211_2024',79,'ibm_workload_automation_support','documented_item','13. OBRIGAÇÕES ESPECIAIS DO CONTRATADO Além das obrigações já previstas na minuta contratual, o CONTRATADO deverá:').
et_provenance('c211_2024_et_00079','et_ocs_211_2024',paragraphs([79])).
et_provenance_page('c211_2024_et_00079','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00079','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00080','ET 13.1.1','13.1.1. Apresentar, em até 10 dias úteis após a assinatura do Contrato, EULA do software IBM Workload Automation e todos os documentos que a compõe. Esta apresentação pode ser realizada de forma digital, indicando os textos disponíveis na Internet ou através da entrega da mesma impressa;').
clause_of('c211_2024_et_00080','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',80,'13.1.1. Apresentar, em até 10 dias úteis após a assinatura do Contrato, EULA do software IBM Workload Automation e todos os documentos que a compõe. Esta apresentação pode ser realizada de forma digital, indicando os textos disponíveis na Internet ou através da entrega da mesma impressa;').
et_source_item('et_ocs_211_2024',80,'13.1.1').
et_source_location('et_ocs_211_2024',80,pages([38])).
et_specification('et_ocs_211_2024',80,'ibm_workload_automation_support','documented_item','13.1.1. Apresentar, em até 10 dias úteis após a assinatura do Contrato, EULA do software IBM Workload Automation e todos os documentos que a compõe. Esta apresentação pode ser realizada de forma digital, indicando os textos disponíveis na Internet ou através da entrega da mesma impressa;').
et_provenance('c211_2024_et_00080','et_ocs_211_2024',paragraphs([80])).
et_provenance_page('c211_2024_et_00080','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00080','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00081','ET 13.1.2','13.1.2. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico;').
clause_of('c211_2024_et_00081','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',81,'13.1.2. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico;').
et_source_item('et_ocs_211_2024',81,'13.1.2').
et_source_location('et_ocs_211_2024',81,pages([38])).
et_specification('et_ocs_211_2024',81,'ibm_workload_automation_support','documented_item','13.1.2. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao suporte técnico;').
et_provenance('c211_2024_et_00081','et_ocs_211_2024',paragraphs([81])).
et_provenance_page('c211_2024_et_00081','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00081','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00082','ET 13.1.3','13.1.3. Designar um profissional responsável para atuar como preposto perante o BNDES para assuntos relativos à execução dos serviços contratados;').
clause_of('c211_2024_et_00082','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',82,'13.1.3. Designar um profissional responsável para atuar como preposto perante o BNDES para assuntos relativos à execução dos serviços contratados;').
et_source_item('et_ocs_211_2024',82,'13.1.3').
et_source_location('et_ocs_211_2024',82,pages([38])).
et_specification('et_ocs_211_2024',82,'ibm_workload_automation_support','documented_item','13.1.3. Designar um profissional responsável para atuar como preposto perante o BNDES para assuntos relativos à execução dos serviços contratados;').
et_provenance('c211_2024_et_00082','et_ocs_211_2024',paragraphs([82])).
et_provenance_page('c211_2024_et_00082','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00082','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00083','ET 13.1.4','13.1.4. Informar ao BNDES, com no mínimo 6 (seis) meses de antecedência, sobre a descontinuação da comercialização referente ao software objeto desta contratação ou as versões superiores utilizadas pelo BNDES;').
clause_of('c211_2024_et_00083','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',83,'13.1.4. Informar ao BNDES, com no mínimo 6 (seis) meses de antecedência, sobre a descontinuação da comercialização referente ao software objeto desta contratação ou as versões superiores utilizadas pelo BNDES;').
et_source_item('et_ocs_211_2024',83,'13.1.4').
et_source_location('et_ocs_211_2024',83,pages([38])).
et_specification('et_ocs_211_2024',83,'ibm_workload_automation_support','documented_item','13.1.4. Informar ao BNDES, com no mínimo 6 (seis) meses de antecedência, sobre a descontinuação da comercialização referente ao software objeto desta contratação ou as versões superiores utilizadas pelo BNDES;').
et_provenance('c211_2024_et_00083','et_ocs_211_2024',paragraphs([83])).
et_provenance_page('c211_2024_et_00083','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00083','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00084','ET 13.1.5','13.1.5. Informar ao BNDES sobre alterações na EULA (“End User License Agreement”) em até 3 (três) meses após este evento.').
clause_of('c211_2024_et_00084','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',84,'13.1.5. Informar ao BNDES sobre alterações na EULA (“End User License Agreement”) em até 3 (três) meses após este evento.').
et_source_item('et_ocs_211_2024',84,'13.1.5').
et_source_location('et_ocs_211_2024',84,pages([38])).
et_specification('et_ocs_211_2024',84,'ibm_workload_automation_support','documented_item','13.1.5. Informar ao BNDES sobre alterações na EULA (“End User License Agreement”) em até 3 (três) meses após este evento.').
et_provenance('c211_2024_et_00084','et_ocs_211_2024',paragraphs([84])).
et_provenance_page('c211_2024_et_00084','et_ocs_211_2024',pages([38])).
et_clause_scope('c211_2024_et_00084','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00085','ET 14','14. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 967.328,00 (novecentos e sessenta e sete mil, trezentos e vinte e oito reais). Deve ser observado o valor anual máximo descrito na tabela seguir: Quantidade Valor Anual Valor Global (R$) (R$) Serviço de atualização e suporte (Subscrição e').
clause_of('c211_2024_et_00085','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',85,'14. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 967.328,00 (novecentos e sessenta e sete mil, trezentos e vinte e oito reais). Deve ser observado o valor anual máximo descrito na tabela seguir: Quantidade Valor Anual Valor Global (R$) (R$) Serviço de atualização e suporte (Subscrição e').
et_source_item('et_ocs_211_2024',85,'14').
et_source_location('et_ocs_211_2024',85,pages([39])).
et_specification('et_ocs_211_2024',85,'ibm_workload_automation_support','documented_item','14. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 967.328,00 (novecentos e sessenta e sete mil, trezentos e vinte e oito reais). Deve ser observado o valor anual máximo descrito na tabela seguir: Quantidade Valor Anual Valor Global (R$) (R$) Serviço de atualização e suporte (Subscrição e').
et_provenance('c211_2024_et_00085','et_ocs_211_2024',paragraphs([85])).
et_provenance_page('c211_2024_et_00085','et_ocs_211_2024',pages([39])).
et_clause_scope('c211_2024_et_00085','general').
contract_clause('contrato_ocs_211_2024','c211_2024_et_00086','ET 7','7.600 R$ 63,64 R$ 967.328,00 Suporte) do IBM Workload Automation').
clause_of('c211_2024_et_00086','contrato_ocs_211_2024').
et_source_paragraph('et_ocs_211_2024',86,'7.600 R$ 63,64 R$ 967.328,00 Suporte) do IBM Workload Automation').
et_source_item('et_ocs_211_2024',86,'7').
et_source_location('et_ocs_211_2024',86,pages([39])).
et_specification('et_ocs_211_2024',86,'ibm_workload_automation_support','documented_item','7.600 R$ 63,64 R$ 967.328,00 Suporte) do IBM Workload Automation').
et_provenance('c211_2024_et_00086','et_ocs_211_2024',paragraphs([86])).
et_provenance_page('c211_2024_et_00086','et_ocs_211_2024',pages([39])).
et_clause_scope('c211_2024_et_00086','general').
et_document('et_ocs_211_2024','Contrato_OCS_211_2024.pdf','6c6113c1060758b3bb5a494508507d6ee9fd0a1f86a524128defe01ed1832a12').
et_document_for_contract('et_ocs_211_2024','contrato_ocs_211_2024').
et_document_pdf_pages('et_ocs_211_2024',[28,29,30,31,32,33,34,35,36,37,38,39]).
et_document_link('et_ocs_211_2024','contrato_ocs_211_2024','c211_2024_main_00004').
annex_document_status('contrato_ocs_211_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_211_2024',2,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 40').
annex_source_unit('doc_ocs_211_2024',2,'page_41',[41],'1234567''97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571'' I''..''J33K''./G?@2HG?'' 9:<=''/>?.?@/2/''@''A78)385''B''C<'' 15L577L930ML3870N0FL9;FO8'' 9D<E''-/F.G-F?H?B///3@?.'' PQRSTURVRWQXYZ[UY\\]]^_`]`abcYdRe fYRgUZZhPQUPUeWf '' <i:jkl'':m:nioDp9l''D,''//HB2/2?''4''ADq:C'''' mp9pn1Dn:=9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''@''9D<E=''-/F.G-F?H?B///3@?.'' :Dq:i:ul=''12''97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571+''9:<=''/>?.?@/2/''@''A78)385''B''C<'''''' n:m:tlD:=''J33K''Hv-->@?>2>''@'':@s1pm=''15L577L930ML3870N0FL9;FO8'' '' i:<i:C:Dn1Dn:''m:j1m=''j398w59''n35*3587''<5830''690''C74790'' D19plD1mpq1q:=''A870513589''@'':Cn1ql''9pxpm''7076 '' <iltpCCkl=''9653y''j89z76''lyy5L38'''' ij''--33? -''''9<t=''2 3?22? /'' '' :Cn1A:m:9ps:DnlC''xpD9{m1qlC''|'':}:9{ukl''9lDni1n{1m''Js1nip~K='''' i1~kl''Cl9p1m=''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''@''9D<E=''-/F.G-F?H?B///3@?.'':Dq:i:ul=''12F'' 97)7*5+''4,''-./+''0717''2/3''4''1156725113''934789'':;583078571+''9:<=''/>?.?@/2/''@''A78)385''B''C<'''''' '' q:C9ipukl''ql''lAE:nl''lt:in1ql=''994787779''69''038259''63''w7874757''63''77)71579''3''0)59873''83;979'' 79''pAs''981976''1)79;77594''5787''vF>//''J0373'';51''3''0350L34770K''15L3470F'' '' Y ¡ ¤¥¦§f¡¥¤¥W¥Z dZ ¢f£ ¢c£ ¢[£ C38259''63''77)71579''3''0)59873''JC)O0L859'' :/qCrmm vF>// ''i''''''''''''''''''''''''''''''''''''''''''?.+v2''''i''''''''''''''''''>H?FH??+//'' 3''C)59873K''69''pAs''981976''1)79;77594 ¤fVUQSVUcfV Q« ¨^a©^aaª]] '' '' l''m5L577473''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''63L1787''738''L54L57''3''7L35778''79670''70''3*5w4L570''69'':65771''69'' <83w9''3;''83y384L57+''O3;''L9;9''79670''70''L9465 30''63''3*3L)9''69''9O379+''58959469''0)7''3*3L)9''5319''27198'' w19O71''63''i''>H?FH??+//''JC350L34790''3''4923477''3'')7789'';51''4923L34790''3'')783477''3'')7789''83750K+''9O0382769J0K''9'' 27198'')457859''L97769''47''51745167''7L5;7F'''' '' q3L1787''75467+''L94y98;3''65059079''49''143*9''p''67''p4078)9''D98;77527''CjqBs:''4,''/3B2/3H+''O703767''49''1L869''4,'' 2F.>HB2/3G''69''<134859''69''n9{+''7''49''9L9884L57''63''83w50789''63''95987)456763+''3;''77349''''w7874757''690''5854L5590'' 67''50949;57''3''67''03139''67''58959077'';750''27477907F'''' '' q3L1787+''9)789005;+'')3''9''27198''58959079''54L1)5''79670''70''63053070''3''L)0790+''6583790''3''546583790''J7750''L9;9''785O)790+'' 34L78w90''09L5750''3''787O71650770+''L94785O)5 30+''7874059873+''257w340+''03w)89''3''540);90K+''43L3008590''79''L);585;3479'' 5473w871''69''9O379F''<98''y5;+''9''m5L577473''9:inCrC''9ls:i9pl''q:''pDtlis1np91''mnq1''54y98;7'')3''7''27156763''67''58303473'' 58959077''''63''>/''J03003477K''6570F'' '' '' A78)385+''3G''63'')469''63''2/2?F'''' '' '' '' j398w59''n35*3587''<5830''690''C74790'' 9jl''@''9653y''j89z76''lyy5L38'' ''').
annex_document_status('contrato_ocs_211_2024',3,'contract_annex_document').
annex_source_unit('doc_ocs_211_2024',3,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura dos 01. Diligência da objeto contratual por culpa serviços de suporte e Contratada na execução da Contratada. orientação técnica e contratual. aplicação de penalidades. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento impeditivos da execução serviços de suporte e empresarial. do Contrato próprios do orientação técnica. risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do Período sem cobertura 01. Cumprimento pelo objeto contratual por culpa dos serviços de suporte e BNDES das atividades do BNDES orientação técnica. necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da 42').
annex_source_unit('doc_ocs_211_2024',3,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras prestação do serviço. Fatos retardadores ou Aumento do custo do 01. Revisão de preço. impeditivos da execução do produto e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de Aumento ou diminuição do 01. Planejamento enquadramento tributário, lucro da Contratada. tributário. em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do 01. Reajuste pelo ICTI. produto e/ou do serviço. 43').
annex_source_unit('doc_ocs_211_2024',3,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de Período sem cobertura dos 01. Negociação com parceira comercial do serviços de suporte e fabricante para manter a fabricante por parte da orientação técnica. prestação do serviço. Contratada 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no 01. Negociação com comercialização e número de incidentes que fabricante para se prestação do serviço pela podem ser abertos e adequar ao novo modelo. fabricante eventual aumento do custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de Problemas na operação do 01. Mapeamento de instalação de atualização software customizações e e/ou correção fornecida planejamento na nos termos dos serviços de implementação de suporte, em decorrência melhorias do software de customização realizada pelo BNDES e/ou terceiro a seu serviço 44').
annex_source_unit('doc_ocs_211_2024',3,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do Débito ou crédito tributário 01. Ressarcimento, pela BNDES por recolhimento ou fiscal (não tributário). Contratada, ou retenção indevido em valor menor ou de pagamento e maior que o necessário, ou compensação com valores ainda de ausência de a esta devidos, da quantia recolhimento, quando despendida pelo BNDES. devido, sem que haja culpa do BNDES. 45').
annex_document_status('contrato_ocs_211_2024',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_211_2024',4,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL CERTSYS COMERCIO DE INFORMATICA LTDA, com sede em Av. Cauaxi, nº 350, sala 201 – Alphaville Centro Empresarial, CEP 06454-020 – na cidade de Barueri, Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.583.494/0001-45, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 211/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 46').
annex_source_unit('doc_ocs_211_2024',4,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 211/2024. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 211/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 211/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 47').
annex_source_unit('doc_ocs_211_2024',4,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 211/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, 48').
annex_source_unit('doc_ocs_211_2024',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 211/2024. De acordo, RESPONSÁVEL 49').
document_unit_parent('c211_2024_norm_0001','c211_2024_main_00004').
contract_provenance('c211_2024_norm_0001','doc_ocs_211_2024',paragraphs([4])).
contract_provenance_page('c211_2024_norm_0001','doc_ocs_211_2024',pages([2])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para 7.600 licenças do produto IBM Workload Automation, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 009/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c211_2024_norm_0001','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0001','duty_to_act','c211_2024_provider','perform_contracted_service','none','general').
contract_action_target('c211_2024_norm_0001','perform_contracted_service','ibm_workload_automation_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c211_2024_lm_0001','duty_to_act').
instance_of('c211_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0001','c211_2024_norm_0001').
legal_moment_bearer('c211_2024_lm_0001','c211_2024_provider').
legal_moment_action('c211_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c211_2024_lm_0001','none').
legal_moment_part_of_agreement('c211_2024_lm_0001','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0001','duty_to_act','c211_2024_provider','perform_contracted_service').
document_unit_parent('c211_2024_norm_0002','c211_2024_main_00141').
contract_provenance('c211_2024_norm_0002','doc_ocs_211_2024',paragraphs([141])).
contract_provenance_page('c211_2024_norm_0002','doc_ocs_211_2024',pages([21])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c211_2024_norm_0002','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0002','right_to_action','c211_2024_customer','audit_contract_execution','none','general').
contract_action_target('c211_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c211_2024_lm_0002','right_to_action').
instance_of('c211_2024_lm_0002','sc_entitlement').
legal_moment_source('c211_2024_lm_0002','c211_2024_norm_0002').
legal_moment_bearer('c211_2024_lm_0002','c211_2024_customer').
legal_moment_action('c211_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c211_2024_lm_0002','none').
legal_moment_part_of_agreement('c211_2024_lm_0002','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0002','right_to_action','c211_2024_customer','audit_contract_execution').
document_unit_parent('c211_2024_norm_0003','c211_2024_main_00129').
contract_provenance('c211_2024_norm_0003','doc_ocs_211_2024',paragraphs([129])).
contract_provenance_page('c211_2024_norm_0003','doc_ocs_211_2024',pages([17])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c211_2024_norm_0003','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0003','duty_to_act','c211_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c211_2024_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c211_2024_lm_0003','duty_to_act').
instance_of('c211_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0003','c211_2024_norm_0003').
legal_moment_bearer('c211_2024_lm_0003','c211_2024_provider').
legal_moment_action('c211_2024_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c211_2024_lm_0003','none').
legal_moment_part_of_agreement('c211_2024_lm_0003','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0003','duty_to_act','c211_2024_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c211_2024_norm_0004','c211_2024_main_00108').
contract_provenance('c211_2024_norm_0004','doc_ocs_211_2024',paragraphs([108])).
contract_provenance_page('c211_2024_norm_0004','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c211_2024_norm_0004','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0004','duty_to_act','c211_2024_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c211_2024_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c211_2024_lm_0004','duty_to_act').
instance_of('c211_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0004','c211_2024_norm_0004').
legal_moment_bearer('c211_2024_lm_0004','c211_2024_provider').
legal_moment_action('c211_2024_lm_0004','return_customer_resources').
legal_moment_condition('c211_2024_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c211_2024_lm_0004','contrato_ocs_211_2024').
document_unit_parent('c211_2024_norm_0005','c211_2024_main_00108').
contract_provenance('c211_2024_norm_0005','doc_ocs_211_2024',paragraphs([108])).
contract_provenance_page('c211_2024_norm_0005','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c211_2024_norm_0005','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0005','duty_to_act','c211_2024_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c211_2024_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c211_2024_lm_0005','duty_to_act').
instance_of('c211_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0005','c211_2024_norm_0005').
legal_moment_bearer('c211_2024_lm_0005','c211_2024_provider').
legal_moment_action('c211_2024_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c211_2024_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c211_2024_lm_0005','contrato_ocs_211_2024').
document_unit_parent('c211_2024_norm_0006','c211_2024_main_00108').
contract_provenance('c211_2024_norm_0006','doc_ocs_211_2024',paragraphs([108])).
contract_provenance_page('c211_2024_norm_0006','doc_ocs_211_2024',pages([14])).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c211_2024_norm_0006','contrato_ocs_211_2024').
contract_legal_relation('c211_2024_norm_0006','duty_to_act','c211_2024_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c211_2024_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c211_2024_lm_0006','duty_to_act').
instance_of('c211_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0006','c211_2024_norm_0006').
legal_moment_bearer('c211_2024_lm_0006','c211_2024_provider').
legal_moment_action('c211_2024_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c211_2024_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c211_2024_lm_0006','contrato_ocs_211_2024').
annex_source_unit('doc_ocs_211_2024',4,'clausula_primeira',[46],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 211/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_211_2024',4,'clausula_primeira','c211_2024_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c211_2024_norm_0007','doc_ocs_211_2024',4,'clausula_primeira',[46]).
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 211/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c211_2024_norm_0007','contrato_ocs_211_2024').
annex_legal_relation('c211_2024_norm_0007','duty_to_act','c211_2024_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c211_2024_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c211_2024_lm_0007','duty_to_act').
instance_of('c211_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0007','c211_2024_norm_0007').
legal_moment_bearer('c211_2024_lm_0007','c211_2024_provider').
legal_moment_action('c211_2024_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c211_2024_lm_0007','none').
legal_moment_part_of_agreement('c211_2024_lm_0007','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0007','duty_to_act','c211_2024_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c211_2024_norm_0008','c211_2024_et_00004').
et_provenance('c211_2024_norm_0008','et_ocs_211_2024',paragraphs([4])).
et_provenance_page('c211_2024_norm_0008','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_norm_0008','general').
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0008','ET 2','2. ESPECIFICAÇÕES DO OBJETO O serviço de suporte técnico e atualização contempla a distribuição dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares. O serviço de garantia de atualização e suporte remoto deve contemplar:').
clause_of('c211_2024_norm_0008','contrato_ocs_211_2024').
et_legal_relation('c211_2024_norm_0008','duty_to_act','c211_2024_provider','provide_software_updates_and_support','none','general').
et_action_target('c211_2024_norm_0008','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c211_2024_lm_0008','duty_to_act').
instance_of('c211_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0008','c211_2024_norm_0008').
legal_moment_bearer('c211_2024_lm_0008','c211_2024_provider').
legal_moment_action('c211_2024_lm_0008','provide_software_updates_and_support').
legal_moment_condition('c211_2024_lm_0008','none').
legal_moment_part_of_agreement('c211_2024_lm_0008','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0008','duty_to_act','c211_2024_provider','provide_software_updates_and_support').
document_unit_parent('c211_2024_norm_0009','c211_2024_et_00006').
et_provenance('c211_2024_norm_0009','et_ocs_211_2024',paragraphs([6])).
et_provenance_page('c211_2024_norm_0009','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_norm_0009','general').
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0009','ET 2.2.2','2.2.2. Resolução de problemas de desempenho do ambiente dos softwares;').
clause_of('c211_2024_norm_0009','contrato_ocs_211_2024').
et_legal_relation('c211_2024_norm_0009','duty_to_act','c211_2024_provider','provide_technical_support','none','general').
et_action_target('c211_2024_norm_0009','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c211_2024_lm_0009','duty_to_act').
instance_of('c211_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0009','c211_2024_norm_0009').
legal_moment_bearer('c211_2024_lm_0009','c211_2024_provider').
legal_moment_action('c211_2024_lm_0009','provide_technical_support').
legal_moment_condition('c211_2024_lm_0009','none').
legal_moment_part_of_agreement('c211_2024_lm_0009','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0009','duty_to_act','c211_2024_provider','provide_technical_support').
document_unit_parent('c211_2024_norm_0010','c211_2024_et_00007').
et_provenance('c211_2024_norm_0010','et_ocs_211_2024',paragraphs([7])).
et_provenance_page('c211_2024_norm_0010','et_ocs_211_2024',pages([28])).
et_clause_scope('c211_2024_norm_0010','general').
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0010','ET 2.2.3','2.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES;').
clause_of('c211_2024_norm_0010','contrato_ocs_211_2024').
et_legal_relation('c211_2024_norm_0010','duty_to_act','c211_2024_provider','resolve_problems_limiting_or_preventing_application_execution','none','general').
et_action_target('c211_2024_norm_0010','resolve_problems_limiting_or_preventing_application_execution','customer_applications').
action_type('resolve_problems_limiting_or_preventing_application_execution').
action_label('resolve_problems_limiting_or_preventing_application_execution','resolve problems limiting or preventing application execution').
instance_of('c211_2024_lm_0010','duty_to_act').
instance_of('c211_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0010','c211_2024_norm_0010').
legal_moment_bearer('c211_2024_lm_0010','c211_2024_provider').
legal_moment_action('c211_2024_lm_0010','resolve_problems_limiting_or_preventing_application_execution').
legal_moment_condition('c211_2024_lm_0010','none').
legal_moment_part_of_agreement('c211_2024_lm_0010','contrato_ocs_211_2024').
legal_relation_instance('c211_2024_norm_0010','duty_to_act','c211_2024_provider','resolve_problems_limiting_or_preventing_application_execution').
document_unit_parent('c211_2024_norm_0011','c211_2024_et_00016').
et_provenance('c211_2024_norm_0011','et_ocs_211_2024',paragraphs([16])).
et_provenance_page('c211_2024_norm_0011','et_ocs_211_2024',pages([30])).
et_clause_scope('c211_2024_norm_0011','general').
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0011','ET 2.14.2','2.14.2. Suporte Técnico: Suporte padrão do fabricante segundo os termos da modalidade Passport Advanced, prestado de modo remoto por telefone e por e-mail para abordar suspeitas de defeitos e problemas nos respectivos softwares. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de manutenção e suporte. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. Toda prestação de serviço de manutenção e suporte deve obrigatoriamente ser acompanhada por um profissional designado pelo BNDES. A validade do licenciamento do serviço de garantia de atualização e suporte remoto que o BNDES possui se encerra em 30/06/2024, portanto a validade do licenciamento contratado deve iniciar no dia 01/07/2024.').
clause_of('c211_2024_norm_0011','contrato_ocs_211_2024').
et_legal_relation('c211_2024_norm_0011','duty_to_omit','c211_2024_provider','access_customer_network_from_external_networks','unless_authorized_by_customer','general').
et_action_target('c211_2024_norm_0011','access_customer_network_from_external_networks','customer_networks').
action_type('access_customer_network_from_external_networks').
action_label('access_customer_network_from_external_networks','access customer network from external networks').
instance_of('c211_2024_lm_0011','duty_to_omit').
instance_of('c211_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0011','c211_2024_norm_0011').
legal_moment_bearer('c211_2024_lm_0011','c211_2024_provider').
legal_moment_action('c211_2024_lm_0011','access_customer_network_from_external_networks').
legal_moment_condition('c211_2024_lm_0011','unless_authorized_by_customer').
legal_moment_part_of_agreement('c211_2024_lm_0011','contrato_ocs_211_2024').
document_unit_parent('c211_2024_norm_0012','c211_2024_et_00059').
et_provenance('c211_2024_norm_0012','et_ocs_211_2024',paragraphs([59])).
et_provenance_page('c211_2024_norm_0012','et_ocs_211_2024',pages([34])).
et_clause_scope('c211_2024_norm_0012','general').
contract_clause('contrato_ocs_211_2024','c211_2024_norm_0012','ET 6.2.6','6.2.6. Caso necessário, as auditorias de conformidade de licenciamento solicitadas pelo Fabricante ou CONTRATADO poderão ser realizadas presencialmente por profissional do CONTRATADO nas instalações do BNDES.').
clause_of('c211_2024_norm_0012','contrato_ocs_211_2024').
et_legal_relation('c211_2024_norm_0012','duty_to_act','c211_2024_provider','perform_on_site_service','if_required_for_diagnostic_collection','general').
et_action_target('c211_2024_norm_0012','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c211_2024_lm_0012','duty_to_act').
instance_of('c211_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c211_2024_lm_0012','c211_2024_norm_0012').
legal_moment_bearer('c211_2024_lm_0012','c211_2024_provider').
legal_moment_action('c211_2024_lm_0012','perform_on_site_service').
legal_moment_condition('c211_2024_lm_0012','if_required_for_diagnostic_collection').
legal_moment_part_of_agreement('c211_2024_lm_0012','contrato_ocs_211_2024').
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_001','tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('risk_211_2024_001','doc_ocs_211_2024',42,102).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_002','tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_211_2024_002','doc_ocs_211_2024',42,103).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_003','tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_211_2024_003','doc_ocs_211_2024',43,103).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_004','atividade empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_211_2024_004','doc_ocs_211_2024',43,202).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_005','atividade empresarial','Variação da inflação','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('risk_211_2024_005','doc_ocs_211_2024',43,203).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_006','atividade empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('risk_211_2024_006','doc_ocs_211_2024',44,102).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_007','atividade empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('risk_211_2024_007','doc_ocs_211_2024',44,103).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_008','técnicos e operacionais','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_211_2024_008','doc_ocs_211_2024',44,202).
contract_risk_allocation('contrato_ocs_211_2024','risk_211_2024_009','tributários e fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_211_2024_009','doc_ocs_211_2024',45,102).
