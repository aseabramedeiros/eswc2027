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

% === ABox: OCS 147/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_147_2022','Contrato_OCS_147_2022.pdf','71841bf5a8cef82d07a12aaa8e9869b5c7e13cb792fa1e9c6e8ec664996707be',76).
fkm_document_for_contract('doc_ocs_147_2022','contrato_ocs_147_2022').
source_page('doc_ocs_147_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 0147/2022 CONTRATO SAP Nº 4400005072 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL – BNDES E ALCTEL TELECOMUNICACOES E INFORMATICA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA., com sede em Rua Alvarenga Peixoto, n. 1.455, Bairro Santo Agostinho, Belo Horizonte, CEP: 30.180-126, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0001-74, com filial localizada na Rua José Teixeira, nº 711 – Edifício Lourenço, Sala nº 201, Santa Lucia, Vitória, Espírito Santo, CEP: 29.056-035, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0002-55, doravante denominadas simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2022 - BNDES, autorizado em 05/05/2022, por intermédio da IP ATI/DESET nº 09/2022, de 03/05/2022, conforme previsão orçamentária sob as rubricas n° 3101700020 e3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de telefonia complementares ao Microsoft 365, incluindo serviços de implantação e treinamento, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. 2 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 500.000,00 (quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente em relação à subscrição e após a execução dos serviços de treinamento e implantação, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pela Comissão de Recebimento das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal 3 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; 4 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, 5 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. 6 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/05/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a 7 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. 8 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 25.000,00 (vinte e cinco mil reais) que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. 9 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; 10 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada pelo(s) respectivo(s) representante(s) legal(is). XII. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. XIII. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos. XIV. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO. XV. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 11 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XVI. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços. XVII. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO. XVIII. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. XIX. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. XX. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato. XXI. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido. XXII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão. XXIII. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade. XXIV. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado. XXV. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. XXVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo 12 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 13 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e 14 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; 15 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos 16 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das 17 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função de coordenadora; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto; VI.. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. 18 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela 19 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto Caso o CONTRATADO opte por subcontratar o serviço de treinamento, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 20 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e 21 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato 22 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. 23 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo. FERNANDO Assinado de forma digital DIOGO MORENO Assinado de forma digital PASSERI por FERNANDO PASSERI por DIOGO MORENO LAVRADO:00486757765 PEREIRA PEREIRA LAVRADO:004867 Dados: 2022.07.01 GOMES:09278449 GOMES:09278449741 Dados: 2022.07.01 11:45:11 57765 15:03:13 -03''00'' 741 _____________________________________________________________________ -03''00'' BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES WILLIAM Assinado de forma digital por WILLIAM Assinado de forma digital por MARIA DE MARIA DE SERGIO LUIZ DE SERGIO LUIZ DE JESUS:2744213 Dados: 2022.06.29 JESUS:27442136672 LIMA:00061578665 LIMA:00061578665 Dados: 2022.06.30 14:38:49 -03''00'' 6672 06:28:37 -03''00'' _____________________________________________________________________ ALCTEL TELECOMUNICACOES E INFORMATICA LTDA Testemunhas: Assinado Digitalmente Dados: 2022.06.28 2022.07.01 Assinado digitalmente por Por Felipe Mello 13:45:05 -03''00'' 17:33:35 -03''00'' Bruno Calvão de Abreu _________________________________ _________________________________ Nome/CPF: Nome/CPF: 24 Contrato OCS nº 0147/2022 Contratante: BNDES Contratado: ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
source_page('doc_ocs_147_2022',25,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1) OBJETO 1.1. Contratação de serviços complementares de telefonia VoIP para integração ao Microsoft Teams (componente da solução Microsoft 365), incluindo serviços de implantação e treinamento. 2) ESPECIFICAÇÃO DO OBJETO 2.1. O objeto é composto pelos serviços listados abaixo: 2.1.1. Session Border Controller (SBC). 2.1.2. Gravação. 2.1.3. Tarifação. 2.1.4. Implantação. 2.1.5. Treinamento. 2.2. REQUISITOS FUNCIONAIS 2.2.1. Informações do ambiente virtual do BNDES: 2.2.1.1. Todos os componentes virtuais da solução deverão: 2.2.1.1.1. respeitar, individualmente, as características do ambiente de virtualização do BNDES. 2.2.1.1.2. ser compatíveis com servidores de uso geral, com sistema de virtualização VMWare ESXi 6.5 e superior. 2.2.1.1.3. vir acompanhado de todos os itens de software dimensionados para atender a capacidade e desempenho dimensionados em acordo com os requisitos destas especificações técnicas. 2.2.1.2. O BNDES disponibilizará hosts virtuais para hospedagem dos componentes da solução, que deverá respeitar os seguintes limites de recurso: 2.2.1.2.1. Datacenter Principal e Alternativo no Rio de Janeiro: • Processadores Lógicos: 24 vCPU • Memória: 200 GB • Armazenamento disponível: 4 TB 2.2.1.2.2. Escritórios regionais (São Paulo, Brasília e Recife): • Processadores Lógicos: 4 vCPU • Memória: 20 GB • Armazenamento disponível: 100 GB 25').
source_page('doc_ocs_147_2022',26,'2.2.1.3. No Rio de Janeiro, a solução poderá ser movimentada entre os Datacenters a crité- rio do BNDES. 2.2.2. SERVIÇO SBC 2.2.2.1. O serviço SBC deverá implementar a integração e o roteamento entre: 2.2.2.1.1. os sistemas de telefonia corporativa on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261. 2.2.2.1.2. os entroncamentos com os links do STFC on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261. 2.2.2.1.3. os ramais configurados no Phone System do Microsoft Teams, via Direct Routing, na nuvem. 2.2.2.1.4. A implementação do serviço será feita por meio de cinco equipamentos SBC Direct Routing virtuais, que deverão ser instalados em ambiente virtualizado próprio do BNDES. Esse equipamento deverá: • ser homologado, certificado e listado oficialmente no site da Microsoft1 para as funções de Direct Routing. • suportar a funcionalidade de Media bypass2. • oferecer a funcionalidade de Local Media Optimization3. • suportar arquiteturas de instalação no ambiente de DMZ do BNDES. • suportar, no mínimo, transcodificação de mídia G.711a, G711u, G 729a, G.722. • gerar os bilhetes (CDRs - call detail record) de todas as chamadas que passarem por ele e permitir sua exportação para o serviço de tarifação. • encaminhar os logs do sistema via syslog para servidor de logs remoto. • dispor de ferramenta de depuração SIP que permita visualizar a troca de sinalização e mídia em tempo real com os demais elementos e dispositivos aos quais estiver conectado. • suportar a comunicação segura (cifrada) para sinalização por meio do protocolo TLS. • suportar a comunicação segura (cifrada) para a transmissão de mídia por meio do protocolo SRTP. 2.2.2.1.5. O serviço será prestado no Rio de Janeiro e nos escritórios regionais do Banco, em Recife, Brasília e São Paulo. 2.2.2.1.6. No Rio de Janeiro, haverá dois SBCs operando no regime de cluster ativo- passivo, um deles no Datacenter Principal e o outro no Datacenter Alternativo do 1 https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers 2 https://docs.microsoft.com/en-us/microsoftteams/direct-routing-plan-media-bypass 3 https://docs.microsoft.com/en-us/microsoftteams/direct-routing-media-optimization 26').
source_page('doc_ocs_147_2022',27,'Banco. Cada um deles deverá ser dimensionado para suportar: • até 600 sessões simultâneas. • pelo menos 15 entroncamentos SIP. 2.2.2.1.7. Cada escritório regional deverá ter apenas um SBC com o seguinte dimensionamento: • até 30 sessões simultâneas. • pelo menos 2 entroncamentos SIP. 2.2.2.1.8. Os quantitativos de sessões simultâneas de cada SBC poderão ser reduzidos ou aumentados a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência. 2.2.2.1.9. No Rio de Janeiro, o serviço também deverá incluir o registro de até 600 ramais SIP com funcionalidades padrão (RFC 3261) e permitir que eles realizem chamadas entre si e pelos entroncamentos SIP conectados ao SBC. 2.2.2.1.10. Caso o equipamento SBC não seja capaz de prover estes recursos, será possível implementá-los em uma máquina virtual à parte, desde que os recursos utilizados com essa máquina não ultrapassem 4 vCPU, 8GB de RAM e 100 GB de espaço em disco. 2.2.2.1.11. O CONTRATADO deve especificar, justificar e fornecer as configurações mínimas para as máquinas virtuais (CPU, RAM, HD e correlatos) capazes de suportar a quantidade de sessões contratadas e a transcodificação de mídia requisitada. A justificativa com dimensionamento dos recursos das máquinas virtuais deve utilizar memória de cálculo e referências à(s) página(s) de manual(is) do sistema ou documento(s) oficial(is) do fornecedor. 2.2.2.1.12. Todos os certificados necessários ao funcionamento do serviço serão de responsabilidade do CONTRATADO. 2.2.3. GERENCIAMENTO DO SERVIÇO SBC: 2.2.3.1. O serviço SBC deve ter um sistema de gerenciamento centralizado para configura- ção, administração, monitoração de performance e de falhas de forma integrada. 2.2.3.2. Deve prover uma interface web de administração (HTTPS obrigatório) com controle de acesso de usuário e integração LDAP. 2.2.3.3. Deve ser implantado com mecanismo de gerência de falhas contemplando MIBs e envio de alarmes através de SNMP v2 ou v3 (traps). 2.2.3.4. O sistema de gerenciamento deverá: 27').
source_page('doc_ocs_147_2022',28,'2.2.3.4.1. prover logs capazes de gerar trilhas de auditoria com dados sobre os eventos de autenticação de usuários e demais ações que alterem dados (inclusões, alterações, exclusões, etc.), discriminando a operação realizada e associando-a aos respectivos usuários e datas, e permitir seu encaminhamento, via syslog, para servidor de log remoto. 2.2.3.4.2. provisionar a configuração de cada um dos elementos que gerenciam, bem como realizar operações de atualização, backup e restore. 2.2.3.4.3. apresentar alarmes históricos e em tempo real, estatísticas e relatórios operacionais, inclusive com dados referentes à qualidade das chamadas. 2.2.3.4.4. permitir o acompanhamento do uso das licenças de sessões simultâneas através de relatórios de utilização. 2.2.4. SERVIÇO DE GRAVAÇÃO 2.2.4.1. O serviço de gravação a ser implantado deverá ser homologado pela Microsoft4 para trabalhar de forma integrada ao Microsoft Teams (parte da solução Microsoft 365). 2.2.4.2. O serviço deverá gravar todas as chamadas de voz dos usuários licenciados (gravação compliance). Caso a chamada não possa ser gravada por alguma razão, o sistema deverá impedir que a ligação seja realizada ou derrubar a chamada, caso ela já esteja em curso. 2.2.4.3. Um appliance virtualizado ou máquina virtual configurada on-premises no Datacenter principal do Rio de Janeiro pelo CONTRATADO, conforme o disposto no item 2.2.1.1, fará a devida interação com o mecanismo de gravação (recorder - bot) na nuvem da Microsoft, armazenando os dados e os meta-dados das gravações realizadas em storage on-premises do BNDES, criptografando os respectivos arquivos. 2.2.4.4. A solução deve prover uma interface de administração integrada ao Microsoft Teams via powerapp ou uma interface via web (HTTPS obrigatório) com controle de acesso de usuário, que permita: 2.2.4.4.1. a configuração, administração, monitoração de performance e de falhas do sistema. 2.2.4.4.2. a exportação das gravações nos formatos .wav e .mp3. 2.2.4.4.3. a busca de determinada gravação pelos seus respectivos metadados, utilizando identificadores ou dados específicos, tais como o identificador único da chamada no Teams, o usuário que fez a chamada, o número chamador, o número destino, a data da chamada, etc. 2.2.4.4.4. o acompanhamento do número dos usuários-alvo e das sessões 4 https://docs.microsoft.com/en-us/microsoftteams/teams-recording-policy#compliance-recording-for-teams- certification-programs 28').
source_page('doc_ocs_147_2022',29,'simultâneas de gravação através de relatórios de utilização. 2.2.4.4.5. a visualização do histórico de todos os acessos e atividades por usuário. 2.2.4.4.6. a verificação de consistência e consolidação das bases de dados e arquivos de áudio no armazenamento dos dados gravados, inclusive da criptografia das informações. 2.2.4.5. O serviço deverá ser implantado e licenciado para gravar até 140 usuários. 2.2.4.6. O acesso às gravações deverá ser permitido apenas aos usuários previamente cadastrados no sistema para sua administração. 2.2.4.7. O sistema deve garantir que o BNDES possa acessar e reproduzir as gravações sem nenhum tipo de restrição tecnológica proprietária após o final do contrato. 2.2.4.8. O quantitativo de ramais a serem gravados poderá ser reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência. 2.2.4.9. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto. 2.2.5. SERVIÇO DE TARIFAÇÃO 2.2.5.1. O serviço estará disponível 24 (vinte e quatro) horas por dia e 7 (sete) dias por se- mana, devendo o CONTRATADO notificar o BNDES sobre quaisquer manutenções progra- madas ou emergenciais que sejam necessárias. 2.2.5.2. Este serviço funcionará a partir de appliance virtualizado ou máquina virtual on- premises, a ser instalada no Datacenter principal do Rio de Janeiro - conforme o disposto no item 2.2.1.1 – e configurada pelo CONTRATADO, devendo ser licenciada para atender até 4100 ramais. 2.2.5.3. a solução deve permitir integração com bancos de dados relacional comuns de mer- cado, inclusive Mysql, SQL Server e Oracle. 2.2.5.4. O serviço será acessado via web (https obrigatoriamente), com informações de usu- ário e senha, integradas ao AD do BNDES. Haverá perfis diferenciados de acesso ao siste- ma de gestão, tais como administrador, gestor, usuário comum, etc. 2.2.5.5. a interface web deverá ser adequada ao padrão visual da CONTRATANTE (logo, imagens, etc). 2.2.5.6. O serviço deverá cadastrar e atualizar as seguintes informações: 2.2.5.6.1. a estrutura organizacional do BNDES, seus funcionários e os prestadores de serviços terceirizados que forem usuários do serviço de telefonia do Banco, de 29').
source_page('doc_ocs_147_2022',30,'forma a permitir a correta apropriação das despesas aos respectivos centros de custo. 2.2.5.6.2. as operadoras de STFC utilizadas pelo BNDES e os respectivos contratos de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada. 2.2.5.6.3. as tarifas especiais para ligações 0300, 0900 ou outras baseadas em números e padrões de discagem pré-determinados. 2.2.5.7. Este serviço deve ser plenamente capaz de coletar e processar bilhetes de chamadas telefônicas que contenham, minimamente, os seguintes dados: • identificador do número e nome do originador (callerid). • identificador do número de destino. • data e hora de início. • data e hora de atendimento. • data e hora de fim. • duração. • status (atendimento, não atendimento, número ocupado, etc). 2.2.5.8. O serviço realizará a busca por quaisquer ligações envolvendo um determinado número telefônico, interno ou externo, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número. 2.2.5.9. O serviço funcionará de forma integrada ao serviço SBC, processando seus bilhetes e armazenando-os em banco de dados relacional do BNDES. 2.2.5.10. Além da integração mencionada no item anterior, o serviço processará também qualquer arquivo .csv referente a bilhetes gerados por outros sistemas de telefonia usados pelo BNDES - desde que contenham os dados especificados no item 2.2.5.7 - tarifando as respectivas chamadas, e apresentando seus dados em formato de relatório. 2.2.5.11. Em relação à tarifação propriamente dita, o serviço: 2.2.5.11.1. levará em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas. 2.2.5.11.2. realizará a conciliação de contas das operadoras telefônicas contratadas pelo BNDES, importando-as em formato .XLS, .csv, com layout FEBRABAN V3 já pré-definidos, permitindo também a criação de layouts personalizados de importação. Nesse sentido, caberá ao CONTRATADO: • a identificação de eventuais inconsistências de contas telefônicas das operadoras nos processos de auditoria e conciliação. 30').
source_page('doc_ocs_147_2022',31,'• a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 2.2.5.12. O sistema deverá gerar relatórios flexíveis e personalizáveis de todas as chamadas feitas e recebidas, identificando usuários, centro de custos, números (origem e destino), data e hora (início e fim), duração, rota e operadora utilizada, tarifa aplicada e custo total da chamada. 2.2.5.12.1. Haverá, no mínimo, os seguintes tipos de relatórios: • “Conciliação de Contas”, que mostrará a relação de contas importadas para um dado período e os seus resultados de processamento, indicando valores conciliados e criticados. • “Conta telefônica”, que indicará as chamadas feitas e recebidas, agrupadas por tipo de chamada, ramal individual, centros de custo, central e operadoras. • “Evolução de gastos”, que irá comparar os gastos da telefonia mês a mês, do ano corrente com o ano anterior. • “Fluxo de Ligações”, que irá fornecer um panorama da utilização dos recursos telefônicos do BNDES, informando o fluxo das ligações saintes, entrantes e internas por duração, custo e quantidade de ligações em cada dia no decorrer de um mês, ou de cada hora no decorrer de um dia. • “Cálculo de tráfego”, que mostrará a utilização dos troncos disponíveis em cada rota, determinando o tráfego em Erlang na hora de maior movimento (HMM) do dia. 2.2.5.12.2. Todos os relatórios devem estar disponíveis via web, com controle de acesso de acordo com o perfil de usuário, permitindo a exportação dos relatórios em formato CSV e PDF. 2.2.5.12.3. O sistema permitirá o agendamento da emissão automática de relatórios periódicos, da exportação dos dados das ligações e do fechamento da tarifação. Esses relatórios ficarão disponíveis em um portal web e serão enviados por email para os usuários. 2.2.5.12.4. Será permitido o acompanhamento: • por cada usuário, dos relatórios de chamadas de seus respectivos ramais. • pelos gestores cadastrados, dos relatórios de chamadas dos funcionários, departamentos e centros de custo a eles subordinados. 31').
source_page('doc_ocs_147_2022',32,'2.2.5.13. O sistema deve garantir que o BNDES possa, após o fim do contrato: 2.2.5.13.1. acessar as máquinas virtuais do serviço de tarifação e realizar consultas referentes à base de dados existente ao término do contrato. 2.2.5.13.2. dispor de uma cópia dos bilhetes de todas as ligações processadas pelo serviço ao longo do contrato. 2.2.5.14. O quantitativo de ramais a serem tarifados poderá ser rebalanceado, reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência. 2.2.5.15. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto 2.3. REQUISITOS GERAIS DE SEGURANÇA 2.3.1. Além dos requisitos funcionais, o objeto deve cumprir todos os requisitos de segurança da informação listados abaixo: 2.3.1.1. O CONTRATADO é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados. 2.3.1.2. O CONTRATADO é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes do CONTRATADO. 2.3.1.3. O CONTRATADO deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança. 2.3.1.4. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de terceiros utilizada pelo CONTRATADO. 2.3.1.5. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de 32').
source_page('doc_ocs_147_2022',33,'terceiros utilizada pelo CONTRATADO a fim de permitir a migração para outros prestadores de serviço. 2.3.1.6. O CONTRATADO deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento. 2.3.1.7. O CONTRATADO deve viabilizar o acesso aos serviços por meio de HTTP sobre Tranport Layer Security (TLS) versão 1.2 ou superior (HTTPS). 2.3.1.8. O CONTRATADO deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet. 2.3.1.9. O CONTRATADO deve permitir a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect. 2.3.1.10. O CONTRATADO deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado. 2.3.1.11. O CONTRATADO deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo. 2.3.1.12. O CONTRATADO deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP). 2.3.1.13. O CONTRATADO deve armazenar os dados corporativos do BNDES (em repouso), quando em ambiente externo ao BNDES, com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados. 2.3.1.14. O CONTRATADO deve permitir, para todos os serviços que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados. 33').
source_page('doc_ocs_147_2022',34,'2.3.1.15. O CONTRATADO deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações. 2.3.1.16. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, o CONTRATADO deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder do CONTRATADO; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019). 2.3.1.17. O CONTRATADO deve dispor de processo(s) de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados. 2.3.1.18. O CONTRATADO deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES. 2.4. SERVIÇO DE TREINAMENTO 2.4.1. O CONTRATADO deverá prestar treinamento na solução contratada para uma turma de até 8 (oito) participantes. 2.4.2. A carga horária mínima do treinamento é de 20 (vinte) horas. 2.4.3. O treinamento será ministrado online. Toda a infraestrutura de acesso remoto, laboratório e materiais didáticos necessários para o treinamento são de responsabilidade do CONTRATADO, não cabendo ao BNDES nenhum custo extra com esses ambientes de treinamento ou materiais didáticos. 2.4.4. A definição do horário em que ocorrerá o treinamento será acordada entre o BNDES e o CONTRATADO, sendo que deverão ocorrer obrigatoriamente em dias úteis, no horário 34').
source_page('doc_ocs_147_2022',35,'compreendido entre 9h e 20h, com cada aula diária tendo a duração máxima de 4 (quatro) horas. 2.4.5. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada. 2.4.6. A solicitação de treinamento será enviada pelo Gestor do contrato através de e-mail. 2.4.7. O CONTRATADO deverá submeter ao BNDES em até 5 (cinco) dias úteis, contados a partir da Solicitação do Treinamento, os seguintes itens: • Cronograma de execução do serviço de treinamento. • A ementa e o material didático do treinamento para análise e aprovação do BNDES. • Relação dos profissionais que irão ministrar o o treinamento, com a comprovação documental aludida no item 2.4.5;. • Descrição completa do ambiente de treinamento e formas de acesso. 2.4.8. O ambiente computacional do treinamento deverá ser distinto do ambiente computacional em implantação. Caberá ao CONTRATADO instalar e configurar este ambiente computacional exclusivamente para o treinamento. 2.4.9. O CONTRATADO deverá fornecer material didático oficial dos fabricantes das soluções associadas aos respectivos serviços, em português ou inglês, somente em mídia digital. 2.4.10. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, o CONTRATADO deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES. 2.4.11. O conteúdo deverá abranger parte teórica e prática, dando uma visão geral dos procedimentos de operação, configuração, manutenção, monitoração e depuração de falhas, e contemplando também os seguintes tópicos específicos: 2.4.11.1. Serviço SBC • Funcionamento básico da interconexão SBC direct routing x ambiente Microsoft Teams. • Funcionamento básico da interconexão SBC direct routing x sistemas de telefonia corporativa do BNDES. 35').
source_page('doc_ocs_147_2022',36,'• Funcionamento básico da interconexão SBC direct routing x links de telefonia da rede pública contratados pelo BNDES. • Funcionamento, configuração e provisionamento dos dispositivos SIP padrão. • Integração com o AD do BNDES. • Gerenciamento de usuários e seus respectivos privilégios. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de gerência. • Exportação e backup dos CDRs. • Apresentação e elaboração dos relatórios disponíveis. 2.4.11.2. Gravação • Funcionamento básico da interconexão gravação x ambiente Microsoft Teams. • Controle de uso das licenças de gravação. • Exportação e backup das gravações. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Sistema de gerência. • Elaboração de relatórios através do sistema de gerenciamento. 2.4.11.3. Tarifação • Funcionamento básico da interconexão SBC x Tarifador. • Integração com o AD do BNDES. • Importação da estrutura organizacional do BNDES, seus centros de custo e os respectivos usuários. • Conciliação de contas de operadoras de telefonia. • Importação e backup dos bilhetes. • Armazenamento de dados no banco de dados relacional do BNDES. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de Gerência. • Elaboração de relatórios através do sistema de gerenciamento. 2.4.11.4. É permitido ao CONTRATADO subcontratar o serviço de treinamento. 36').
source_page('doc_ocs_147_2022',37,'2.4.11.5. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço. 2.5. SERVIÇO DE IMPLANTAÇÃO 2.5.1. O serviço de implantação é constituído da efetiva configuração e instalação do serviço, além das etapas de teste de funcionalidades e operação assistida. 2.5.2. O CONTRATADO deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Implantação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações que serão implantadas. Esse documento deverá considerar os requisitos técnicos especificados neste documento e conter, no mínimo, a descrição das configurações recomendadas para a solução contratada. 2.5.3. A Implantação deverá ser realizada por pessoal técnico especializado fornecido pelo CONTRATADO e deverá ser realizada em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES. 2.5.4. Todo o processo de Implantação deverá ser acompanhado por técnicos do BNDES e o CONTRATADO deverá repassar conhecimentos dos componentes da solução contratada durante a implantação. 2.5.5. O CONTRATADO deverá realizar todas as configurações planejadas para a solução contratada de forma a implantar a solução com todas as funcionalidades especificadas neste documento e de acordo com a arquitetura planejada junto com a equipe do BNDES no Plano de Implantação. 2.5.6. Serão concedidos aos profissionais do CONTRATADO somente os privilégios estritamente necessários para a prestação dos serviços na infraestrutura de TI do BNDES. 2.5.6.1. Nos casos em que não for possível manter a confidencialidade das informações, o BNDES pode optar por não conceder acesso, sendo as operações de implantação executadas por técnicos do BNDES, sob orientação do CONTRATADO. 37').
source_page('doc_ocs_147_2022',38,'2.5.7. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes. 2.5.8. Os erros e problemas da solução contratada que ocorrerem durante sua implantação deverão ser tratados e resolvidos pelo CONTRATADO. 2.5.9. A seguir são descritos os principais pontos que devem ser cobertos pelo Plano de Implantação.. 2.5.9.1. em relação ao serviço SBC, a configuração: • dos entroncamentos SIP de todas as entidades com as quais o SBC se comunicará por esse protocolo, dentre as quais a rede de telefonia pública. • dos roteamentos necessários no Teams e no SBC para que seja possível a comunicação entre os usuários Teams e as entidades SIP que entroncam com o SBC. • do armazenamento dos bilhetes (CDR) e o envio destes para o serviço de tarifação. • de políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • do envio de traps SNMP. • do envio dos logs dos elementos constituintes do serviço para servidor de logs remoto do BNDES. • do provisionamento e registro de aparelhos SIP padrão a partir dos nomes de usuários e números de ramais fornecidos pelo BNDES, realizando ou recebendo chamadas internas e externas. 2.5.9.2. em relação ao serviço de gravação, configurar: • a integração com o Teams e a respectiva interface de gerência. • a comunicação entre a máquina virtual on-premises e o sistema de gravação na nuvem. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • políticas e procedimentos para ativar um perfil de usuário licenciado TEAMS para gravação compulsória(compliance). • o armazenamento das gravações on-premises em arquivos criptografados. • o mecanismo de exportação das gravações em formatos padrão de mercado. • a geração dos logs do sistema e o seu respectivo envio a servidor de logs remoto do BNDES. • o envio de traps SNMP. 38').
source_page('doc_ocs_147_2022',39,'2.5.9.3. em relação ao serviço de tarifação, configurar: • o acesso à interface de gerência do sistema. • a importação dos dados da estrutura organizacional do BNDES, dos centros de custos e seus respectivos usuários. • a integração com o serviço SBC. • a importação dos bilhetes a serem processados. • a importação de contas telefônicas das operadoras. • procedimentos de auditoria e conciliação das contas telefônicas. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • o armazenamento dos dados no banco de dados relacional do BNDES. • a geração dos logs do sistema e seu envio para servidor específico do BNDES. • o envio de traps SNMP. 2.5.10. Deverão ser disponibilizados pelo CONTRATADO ao final do Serviço de Implantação: 2.5.10.1. arquitetura (desenho), roteiros de implantação e de configuração de toda a solução SBC, gravação e tarifação. 2.5.10.2. guias, vídeo-aulas e boas práticas para tarefas do dia-a-dia que podem ser executadas pelo Service Desk do BNDES. 2.5.10.3. guias, vídeo-aulas e boas práticas para utilização dos serviços pelos seus respectivos usuários finais. 2.5.11. A entrega de toda a documentação acima é obrigatória para a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação da solução contratada. 2.5.12. Após a conclusão da etapa de instalação e configuração, o CONTRATADO deverá prestar Operação Assistida durante os 30 dias seguintes, auxiliando os técnicos do BNDES e principalmente o Service Desk do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados à solução contratada. 2.5.12.1. A Operação Assistida ocorrerá em dias úteis, das 10 horas às 19 horas, horário de Brasília. 2.5.12.2. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário. O CONTRATADO deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indicados durante esse 39').
source_page('doc_ocs_147_2022',40,'período. O prazo para atendimento de solicitações durante o período de operação assistida é de 1 (um) dia útil. 2.5.12.3. Durante o período da Operação Assistida, o CONTRATADO deverá, a critério do BNDES, estar disponível presencialmente nas dependências do BNDES e no site de atendimento remoto do Service Desk do BNDES. 2.5.12.4. O Service Desk do BNDES poderá acionar o CONTRATADO sempre que os guias não forem suficientes para sanar dúvidas, requisições e/ou incidentes. Caberá ao CONTRATADO a atualização dos guias, procedimentos e documentações após cada uma destas ocorrências. 2.6. SERVIÇO DE SUPORTE TÉCNICO 2.6.1. A prestação do Serviço de Suporte Técnico: 2.6.1.1. deverá fazer parte da solução contratada na modalidade de subscrição de serviço e não caberá cobrança adicional por qualquer serviço dessa natureza. 2.6.1.2. abrangerá a manutenção, configuração e atualização de todos os componentes fornecidos como parte da solução contratada. 2.6.2. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante à tabela disposta no item 3.1. 2.6.3. São obrigações do CONTRATADO: 2.6.3.1. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES. 2.6.3.2. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente. 2.6.3.3. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento. 2.6.3.4. Criar ou modificar itens de configuração em qualquer um dos componentes integrantes dos serviços contratados. 2.6.3.5. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos nestes itens. 40').
source_page('doc_ocs_147_2022',41,'2.6.4. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. O CONTRATADO terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela Fabricante do item da solução para realizar a comunicação. A comunicação em questão deverá: 2.6.4.1. ser feita através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e conterá o planejamento e as ações para mitigar ou eliminar a vulnerabilidade. 2.6.4.2. ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento. 2.6.5. O CONTRATADO deverá atualizar os manuais e demais documentações sempre que forem lançadas novas versões, sem ônus adicional ao BNDES. Tais versões devem estar disponíveis para consulta do BNDES pela internet ou ser enviadas em formato digital. 2.6.6. O serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência, inclusive em feriados e fins de semana. 2.6.7. O primeiro atendimento deverá ser feito em língua portuguesa. 2.6.8. Em incidentes de prioridade nível 0 (zero) ou nível 1 (um), conforme tabela disposta no item 3.1, o serviço de Suporte Técnico poderá ser presencial, caso assim seja demandado pelo gestor do contrato, através de e-mail, para o atendimento de suporte. Assim, o CONTRATADO deve estar ciente de que terá a obrigação de providenciar os meios necessários para um eventual deslocamento de um técnico às dependências do BNDES, na cidade do Rio de Janeiro, para a resolução de problemas presencialmente, se assim for demandado. 2.6.9. O CONTRATADO deverá fornecer roteiro com todos os dados necessários para abertura de chamados de suporte, que devem incluir um número telefônico tipo “0800” (tarifação reversa/chamadas franqueadas) - ou outro que permita ligação local a partir do Rio de Janeiro – e um endereço de email. 2.6.10. Todos os chamados abertos como parte desse serviço deverão ser registrados pelo CONTRATADO e enviados mensalmente ao BNDES em uma planilha onde conste, no mínimo: • Data e hora em que o problema ocorreu. • Data e hora da abertura do chamado. • Classificação da gravidade do problema. • Descrição do problema. 41').
source_page('doc_ocs_147_2022',42,'• Data e hora da resolução do problema (fechamento do chamado). 2.6.11. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar o CONTRATADO para retificar a planilha. 2.6.12. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 3) NÍVEIS DE SERVIÇO 3.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana. Prazo Sever Tipo de demanda Máximo de idade Resolução Falha crítica (ou risco iminente) da solução contratada, Nível Até 2 (duas) que prejudique a própria solução, ou de algum serviço 0 horas de produção, tais como: corridas. • Indisponibilidade (total ou parcial) ou desempenho excepcionalmente baixo de algum serviço de produção sem solução de contorno disponível. • dados críticos perdidos ou com significativo risco de perda, obrigando a recuperação via backup. • Interrupção severa das operações de negócio do BNDES. • Falha de segurança/vulnerabilidade com exploração ativa. Falha grave que comprometa tanto o funcionamento Nível ou desempenho da solução contratada, como algum Até 6 (seis) 1 serviço em produção sem, contudo, causar a horas interrupção total das operações. corridas. Alteração na configuração de equipamentos ou Nível serviços em geral, não relacionada a falhas. Até 2 (dois) 2 dias úteis. Geração de relatórios ou levantamentos históricos de informações sobre a prestação do serviço ou o Nível Até 5 funcionamento de determinado equipamento integrante 3 (cinco) dias da arquitetura do serviço; úteis. Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima. 42').
source_page('doc_ocs_147_2022',43,'3.2. Cada um dos níveis de severidade indicados no item anterior implica diferentes formas de atendimento. 3.2.1. Nos casos de chamados nível 0 (zero) ou nível 1 (um), o atendimento será on- premises (presencial) ou por acesso remoto - conforme item 3.4 - a critério do BNDES. 3.2.2. No caso de chamados nível 2 (dois), o atendimento será por acesso remoto, telefone ou email, a critério do BNDES. 3.2.3. No caso de chamados nível 3 (três), o atendimento poderá ser por e-mail. 3.3. Os prazos máximos estipulados no item 3.1 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 3.4. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto, para uma estação de trabalho do BNDES, com o acompanhamento de um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico de suporte do CONTRATADO para coleta de informações e aplicação de soluções. 3.5. O CONTRATADO deverá avisar o BNDES sobre qualquer evento de indisponibilidade (total ou parcial) programada com, no mínimo, 5 dias corridos de antecedência à janela de indisponibilidade programada. 3.6. O CONTRATADO deverá avisar o BNDES sobre qualquer descontinuidade (total ou parcial) do serviço com, no mínimo, 1 ano de antecedência. 3.6.1. Em caso de descontinuidade de um serviço que componha a solução e introdução de um novo serviço, o CONTRATADO deverá realizar previamente planos de migração, adaptação, implantação e operação assistida, mediante orientação e aprovação do BNDES. 4) PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO 4.1. O contrato terá vigência de 12 (doze) meses, a contar da data de sua assinatura, com possibilidade de prorrogação até o limite de 60 (sessenta) meses. 4.2. O CONTRATADO deverá executar, em até 5 (cinco) dias úteis a partir da data de Assinatura do contrato, as seguintes atividades: 43').
source_page('doc_ocs_147_2022',44,'4.2.1. Realizar a Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto. 4.2.2. Entregar comprovação de vínculo dos profissionais que atuarão no projeto como (i) Gerente de Projeto: responsável pelo gerenciamento e planejamento das atividades de entrega, treinamento e Implantação da solução contratada por parte do CONTRATADO e (ii) Gerente Técnico: responsável pela coordenação técnica da execução dos serviços de treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui certificação ou treinamento Microsoft para os serviços SBC e Gravação. 4.2.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais do CONTRATADO e pelos profissionais a serem alocados no BNDES, conforme modelos constantes no Edital. 4.3. O CONTRATADO terá 15 (quinze) dias corridos para apresentar o Plano de Implantação a partir da data de Assinatura do contrato. 4.3.1. Em até 10 (dez) dias corridos da aprovação do Plano de Implantação, o CONTRATADO deverá entregar documentação em meio eletrônico que comprove a contratação das licenças de uso dos serviços por subscrição junto aos respectivos fabricantes, em nome do BNDES. 4.4. O CONTRATADO deverá concluir o serviço de instalação e configuração da solução contratada em até 60 (sessenta) dias corridos, contados a partir da data de Assinatura do contrato. 4.5. Após a instalação e configuração completa da solução contratada, serão realizados os Testes de Funcionalidades e a Operação Assistida. 4.5.1. Os testes serão guiados pelas tabelas de Testes de Funcionalidades dos Serviços SBC, Gravação e Tarifação, Anexo I desta Especificação Técnica. A tabela contém os principais serviços e funcionalidades da solução contratada a serem testados. 4.5.2. Os Testes de Funcionalidades deverão ser realizados em até 15 dias corridos a partir da data de conclusão da instalação e configuração, comunicada formalmente ao BNDES pelo CONTRATADO através de e-mail para o Gestor do contrato. 4.5.3. Os Testes de Funcionalidades serão conduzidos pela equipe técnica do BNDES com acompanhamento técnico do CONTRATADO. 44').
source_page('doc_ocs_147_2022',45,'4.5.4. Durante o período de Testes de Funcionalidades, o CONTRATADO deverá solucionar quaisquer problemas detectados pela equipe técnica do BNDES, referentes às funcionalidades implantadas pela solução contratada. 4.6. À critério da gestão do contrato, os prazos do serviço de implantação poderão ser estendidos pelo Gestor do contrato, desde que devidamente justificados pelo CONTRATADO. 4.7. A etapa de configuração e instalação será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato. 4.8. A equipe técnica do BNDES terá autonomia para decidir testar outros itens fora da tabela ou aprofundar os testes de algum item específico que precise ser melhor avaliado, documentando todos os resultados na tabela. 4.9. A Operação Assistida ocorrerá durante 30 dias corridos, após o término da etapa de configuração e instalação, conforme item 2.5.12.2. 4.10. A etapa de Operação Assistida será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato. 4.11. Após a conclusão da Operação Assistida, será emitido em até 5 (cinco) dias úteis o Termo de Recebimento dos Serviços SBC, Gravação e Tarifação. 4.11.1. A emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação constitui condição indispensável para o pagamento do respectivo valor ofertado. 4.12. O CONTRATADO deverá concluir a prestação do Serviço de Treinamento da solução contratada, conforme detalhado na especificação do objeto, em até 45 (quarenta e cinco) dias corridos, contados a partir da data de Assinatura do contrato. O prazo para conclusão poderá ser estendido pelo gestor do contrato, desde que seja devidamente justificado pelo CONTRATADO e aceito pelo Gestor do contrato. 4.13. Após o último dia de aula do treinamento, a equipe técnica do BNDES irá avaliar o treinamento através de perguntas com respostas possíveis de 0 a 10. Caso o treinamento seja aprovado (média 7 ou superior), o BNDES emitirá o Termo de Recebimento do Serviço de Treinamento em até 5 (cinco) dias úteis. 4.13.1. Caso o treinamento não seja aprovado, deverá ser analisada a causa da reprovação e ajustado o treinamento, que deverá ser repetido pelo CONTRATADO, sem qualquer custo adicional ao BNDES. 4.13.2. A emissão do Termo de Recebimento do Serviço de Treinamento constitui condição indispensável para o pagamento do respectivo valor ofertado. 45').
source_page('doc_ocs_147_2022',46,'4.14. O CONTRATADO deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos no projeto por outro profissional, por motivo de ausência de qualquer natureza. A substituição não resultará em adiamento dos prazos definidos para conclusão dos serviços. 5) RECEBIMENTO E CONDIÇÕES DE PAGAMENTO 5.1. O BNDES efetuará o recebimento do objeto do Contrato, por intermédio da Comissão de Recebimento designada para tal finalidade. 5.2. O início do pagamento mensal será devido após a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e o atendimento às condições previstas em contrato. 5.3. Os pagamentos dos valores referentes ao Serviço de Treinamento serão devidos a partir da emissão do Termo de Recebimento do Serviço de Treinamento e do atendimento às condições previstas em contrato. 5.4. Os pagamentos dos valores referentes ao Serviço de Implantação serão devidos a partir da emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e do atendimento às condições previstas em contrato. 5.5. O BNDES efetuará o pagamento referente ao objeto contratado, a cada entrega, observados os limites e condições previstos no Contrato e o desempenho apurado de acordo com os níveis de serviços fixados. 5.6. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. 5.7. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a ajustes de pagamento, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 6) CRONOGRAMA DIAS (corridos) 1 5 1 1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 9 9 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 Assinatura do contrato Reunião 46').
source_page('doc_ocs_147_2022',47,'inicial Plano de Implantação Comprovaç ão licenças Treinament o Instalação e configração Operação Assistida Testes Funcionalid ades 7) VALOR ESTIMADO DA CONTRATAÇÃO 7.1. O valor máximo estimado da licitação é de R$ 959.368,00 (novecentos e cinquenta e nove mil e trezentos e sessenta e oito reais), observados os seguintes preços unitários máximos: A. Subscrição dos serviços SBC, gravação e tarifação Quan Valor Unitário Item tida- Valor Mensal (*) Mensal de Serviço SBC – licencia- Até mento por subscrição para R$ 71,28 R$ 42.770,00 600 sessões simultâneas (A1) Serviço SBC - licencia- Até mento por subscrição para R$ 6,87 R$ 4.120,00 600 registros SIP (A2) Gravação – licenciamento Até por subscrição para usuá- R$ 139,74 R$ 19.564,00 140 rios usuário Teams (A3) Tarifação – licenciamento Até por subscrição para usuá- R$ 0,36 R$ 1.460,00 4100 rios (A4) Valor total por 12 meses das licenças de uso por subscrição, atualização e suporte da solução (A) (A1 + A2 + A3 + A4)*12 R$ 814.968,00 B. Serviço de treinamento dos serviços SBC, gravação e tarifação Valor total do Serviço de Treinamento (B) 47').
source_page('doc_ocs_147_2022',48,'R$ 48.168,00 C. Serviço de implantação dos serviços SBC, gravação e tarifação Valor total do Serviço de Implantação (C) R$ 96.232,00 Valor Global da Proposta (A + B + C) R$ 959.368,00 8) DOCUMENTAÇÃO RELACIONADA À PROPOSTA 8.1. O Licitante, quando convocado, deverá apresentar planilha(s) de preços que indique(m) os valores unitários, totais, globais do objeto licitado, conforme modelo disponibilizado pelo BNDES. 8.2. As descrições constantes na(s) planilha(s) de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. 8.3. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos: a) Planilha de preços (conforme modelo do Anexo II do Edital); b) Declaração do licitante informando que a solução ofertada atende a todos os requisitos técnicos descritos na especificação técnica; e c) Descrição detalhada com nome do produto/solução, códigos do fabricante, modelo de licenciamento e quantidades ofertados. 9) DOCUMENTOS DE HABILITAÇÃO 9.1. Para a comprovação da possibilidade de contratação de licenças de uso e da contratação de obrigações os Licitantes deverão apresentar os documentos indicados no Edital. 9.2. Em relação à qualificação econômico-financeira, será necessário apresentar: a) certidão negativa de feitos de falência ou recuperação judicial, expedida pelo cartório distribuidor da sede do Licitante; e b) balanço patrimonial e demonstrações contábeis referentes ao último exercício social, comprovando índices de Liquidez Geral (LG), Liquidez Corrente (LC), e Solvência Geral (SG) superiores a 1 (um). 9.3. Para a comprovação da qualificação técnica deverão ser observados os seguintes pontos: 48').
source_page('doc_ocs_147_2022',49,'a) será exigido do licitante atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o Licitante executou ou executa objeto da mesma natureza ou similar ao da presente licitação, em um ambiente com, no mínimo, 400 usuários. b) considera-se objeto da mesma natureza ou similar ao da presente licitação, o fornecimento: 1. de licenças dos serviços SBC e gravação 2. do serviço de implantação c) as informações mínimas que não estejam expressamente indicadas no(s) atestado(s) apresentado(s) pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao(s) atestado(s) . d) Não serão aceitos somatório de atestados. 10) EQUILÍBRIO ECONÔMICO-FINANCEIRO 10.1. O Contrato poderá ser reajustado anualmente somente se ultrapassar os 12 meses iniciais. 10.2. Será incumbência da Contratada a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação. 10.3. Caso o BNDES identifique que os preços praticados pelo mercado são inferiores aos do contrato, poderá convocar a Contratada a renegociar os preços 10.4. Foi eleito o Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 11) GARANTIA CONTRATUAL 11.1. O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação pelo BNDES, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 12) AJUSTES DE PAGAMENTO 12.1. Na hipótese de o CONTRATADO descumprir os prazos estipulados para a prestação dos Serviços de Implantação e Treinamento, ficará sujeito a ajuste de pagamento de: 49').
source_page('doc_ocs_147_2022',50,'12.1.1. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Treinamento, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 2.4.7 e 4.12 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Treinamento, limitado a 30% (trinta por cento) do valor total do Serviço de Treinamento. 12.1.2. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Implantação, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 4.3, 4.3.1, 4.3 e 4.5.2 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Implantação, limitado a 30% (trinta por cento) do valor total do Serviço de Implantação. 12.2. Na hipótese de o CONTRATADO deixar de garantir os prazos máximos para a resolução de chamados, previstos no item 3.1, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto na fatura mensal, referente ao licenciamento por subscrição, conforme os percentuais definidos a seguir: Severidade Percentual de ajuste Nível 0 de 5% (cinco por cento) por hora de atraso Nível 1 de 2,5% (dois e meio por cento) por hora de atraso Nível 2 de 2% (dois por cento) por dia de atraso Nível 3 de 1% (um por cento) por dia de atraso 12.2.1. Os percentuais de desconto estipulados na tabela acima serão aplicados, conforme o caso, por hora (ou fração de hora) ou dia útil excedente ao respectivo prazo máximo de resolução conforme indicado no item 3.1. Tais descontos serão aplicados sobre o valor da fatura mensal referente às licenças de uso por subscrição. 12.2.2. Para todos os chamados, em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente. 12.2.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 12.2.4. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior ou em fatura subsequente àquela da ocorrência de violação dos níveis. 12.2.5. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) de seu valor. Ultrapassado este limite, o CONTRATADO fica sujeito à aplicação das penalidades descritas no item 13.1. 12.3. Na hipótese de o CONTRATADO deixar de cumprir os prazos estipulados nos itens 2.6.4, 3.5 e 3.6, ficará sujeito a ajuste de pagamento de 1% (um por cento), por dia de atraso, sobre o valor da fatura mensal correspondente. 50').
source_page('doc_ocs_147_2022',51,'12.4. A aplicação dos descontos acima referidos não excluirá eventual aplicação das penalidades previstas no item 13.1 deste documento, caso sejam ultrapassados os limites descritos nos itens 12.1.1, 12.1.2 e 12.2.5, depois de instaurado o devido Procedimento Administrativo Punitivo. 13) PENALIDADES 13.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: a) Advertência. b) Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração. c) suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. d) o total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual. 14) OBRIGAÇÕES ESPECIAIS DO CONTRATADO 14.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constituem obrigações do CONTRATADO: 14.1.1. Indicar um profissional para a função de PREPOSTO DO CONTRATADO, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 14.1.2. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade. 14.1.3. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria. 51').
source_page('doc_ocs_147_2022',52,'14.1.4. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), assinado por seus representantes legais. 14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), assinado pelos profissionais. 14.1.7. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade do CONTRATADO. 14.1.8. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão. 14.1.9. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. 14.1.10. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 14.1.11. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados. 14.1.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido. 14.1.13. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato. 14.1.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem 52').
source_page('doc_ocs_147_2022',53,'como a respeito da execução e resultados obtidos nesta prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato. 14.1.15. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 14.1.16. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. 14.1.17. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado. 14.1.18. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO. 14.1.19. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato. 14.1.20. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para o CONTRATADO após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade. 14.1.21. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços. 14.1.22. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido. 53').
source_page('doc_ocs_147_2022',54,'14.1.23. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos. 14.1.24. Manter durante a vigência do contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. 14.1.25. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 14.1.26. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO. 14.1.27. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 14.1.28. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 14.1.29. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. 14.1.30. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 54').
source_page('doc_ocs_147_2022',55,'ANEXO I DAS ESPECIFICAÇÕES TÉCNICAS TABELAS DE TESTES DE FUNCIONALIDADES TABELA 1 - Serviço SBC Item de teste # Resultado 1 Provisionamento do SBC 2 Alta disponibilidade ativo-passivo 4 Chamadas internas e externas 5 Media bypass 6 Local Media Optimization 7 Transcodificação da mídia 8 Geração de bilhetes 9 Ferramenta de depuração SIP Alarmes históricos e em tempo real, estatísticas e 10 relatórios operacionais, dados referentes à qualidade das chamadas 11 Registro de uso das licenças de sessões simultâneas 12 Integração LDAP 13 Envio de alarmes SNMP v2/v3 (traps) 14 Geração de log 15 Dispositivos SIP - Provisionamento 16 Dispositivos SIP - Chamadas internas e externas 17 Dispositivos SIP - Transferências de chamadas 18 Dispositivos SIP - Conferência de até 3 participantes 19 Dispositivos SIP - Chamada em espera 7 Dispositivos SIP - Encaminhamento de chamadas Dispositivos SIP - Plano de discagem configurável, com 11 privilégios a grupos específicos (DDD, DDI) Dispositivos SIP - Suporte aos protocolos G.711a, 14 G711u, G 729a, G.722 15 Dispositivos SIP - Geração de bilhetes TABELA 2 - Serviço de Gravação # Item de teste Resultado 1 Acesso à gerência do sistema 2 Configuração de um perfil de gravação 3 Gravação de uma chamada 4 Busca e reprodução de uma gravação 55').
source_page('doc_ocs_147_2022',56,'5 Verificação da integridade dos dados gravados 6 Exportação dos dados e meta-dados de uma gravação 7 Interrupção de chamada por problema na gravação TABELA 3 - Serviço de Tarifação Num. Item de teste Resultado 1 Integração com AD do BNDES Carga e alteração de dados de organograma, centro 2 de custo e usuários Cadastro das operadoras de STFC e suas respectivas 3 tarifas 4 Coleta de bilhetes do serviço SBC 5 Coleta de bilhetes de terceiros 6 Busca pelo registro de uma chamada Importação de fatura/conta telefônica no formato 7 Febraban Conciliação de fatura/conta telefônica no formato 9 Febraban 8 Geração de relatórios 9 Armazenamento e backup dos bilhetes 56').
source_page('doc_ocs_147_2022',57,'ANEXO II - PROPOSTA COMERCIAL (...) 57').
source_page('doc_ocs_147_2022',58,'CLIENTE: DATA: EDITAL: BNDES 25/05/2022 PREGAO ELETRONICO N& 017/2022 alctel SOLUCOES TECHOLOGICAS INTELIGENTES www.alctel.com.br comercial@alctel.com.br').
source_page('doc_ocs_147_2022',59,'Vv >< alctel Belo Horizonte, 25 de Maio de 2022. AO BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Ref.: _ Edital Prego eletrénico n° 017/2022 - BNDES Prezados Senhores, Em atendimento ao Edital do Pregdo Eletrénico n° 017/2022, apresentamos nossa proposta comercial, conforme segue: DADOS DA EMPRESA: Vv LICITANTE: Alctel Telecomunicacées e Informatica Ltda. Vv CNPJ/MF: 01.389.269/0001-74 - Insc. Estadual: 062.719.801-0082 Vv Inscrig&o Municipal: 0.127.370/001-2 Vv Enderego: Rua Alvarenga Peixoto, 1455 — Santo Agostinho — Belo Horizonte/MG CEP:30.180- 121. Y Telefone: (31) 3330-7000 — (31) 99845-5567 Vv Responsavel: Christiano Magesty/ Eliane Almeida Vv e-mail: christiano.castro@alctel.com.br; eliane.almeida@alctel.com.br Vv Dados bancarios: Banco: Itau - Agéncia: 0587 - Conta corrente: 30382-7 ¥ Site: www.alctel.com.br DADOS DOS REPRESENTANTES LEGAIS Sérgio Luiz de Lima William Maria de Jesus Nacionalidade: Brasileiro Nacionalidade: Brasileiro Estado civil: Casado Estado civil: Casado Profissdo: Técnico em Eletronica Profissdo: Técnico em Eletronica Funcdo na sociedade: Diretor CEO Executivo | Funcdo na sociedade: Diretor CFO Administrativo CPF: 000.615.786-65 CPF: 274.421.366-72 RG: 6.300.964-SSP/MG RG: M-1574.807-SSP/MG ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL Razao Social: Alctel Telecomunicagées e Informatica Ltda (FILIAL) Enderego: Rua José Teixeira, 711 — EDIF: LOURENCO; SALA: 201, Santa Lucia - Vitoria - ES— CEP: 29.056- 035 CNPJ/MF: 01.389.269/0002-55 Insc. Estadual: 083.004.270 55. Santo Agostinho, CEP 3 +55 (31) 3330-7000 alctel.com.br slo - ‘a, 290 la 1705 - Moema - CEP: 04.029-200 Atuacao em todo territorio nacional.').
source_page('doc_ocs_147_2022',60,'alctel Razao Social: Alctel Telecomunicacgées e Informatica Ltda (MATRIZ) Enderego: Rua Alvarenga Peixoto, 1455 — Santo Agostinho — Belo Horizonte/MG CEP:30.180-121. CNPJ/MF: 01.389.269/0001-74 - Insc. Estadual: 062.719.801-0082 DESCRICAO DO OBJETO OFERTADO: contratacdo de servicos de telefonia complementares ao Microsoft 365, incluindo servicos de implantacdo e treinamento. A. Subscrigao dos Servicos SBC, Gravacao e Tarifacao Item Quantidade Valor Unitario Mensal Valor Mensal Servico SBC > licenciamento por subscrigao ‘Até 600 RS 41,97 RS 25.182,00 para sess6es simultaneas (A1) Servigo SBC - licenciamento por subscrigado A para registros SIP (A2) Até 600 R$ 4,05 RS 2.430,00 Gravagao - licenciamento por subscrigdo para ‘Até 140 RS 8229 | RS 11.520,60 usuarios usuario Teams (A3) Tarifagao _~ licenciamento por subscrigao ‘Até 4100 RS o21 | Rs 861,00 para usuarios (A4) Valor total por 12 meses das licen¢as de uso por subscricao, atualizagao e suporte da solucao (A) (AL +A2+A3 + A4)*12 R$479.923,20 (Oitocentos e quinze, cento e cinquenta e cinco reais e vinte centavos) B. _Servico de treinamento dos Servigos SBC, Gravacao e Tarifacao Valor total do Servico de Treinamento (B) R$10.077,67 C. _Servico de implantacao dos Servicos SBC, Gravacao e Tarifacao Valor total do Servigo de Implantagao (C) R$9.999,13 Valor Global da Proposta (A + B + C) R$500.000,00 Valor Global da Proposta por extenso Quinhentos mil reais A Alctel Telecomunicagée e Informatica Ltda, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigdes de execucgdo do objeto, propondo sua execuc¢do pelo valor global de R$ 500.000,00 (Quinhentos mil reais) observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n2 01/2019, baseada no Acérdao n& 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atencao a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, a Alctel Telecomunicacées e Informatica Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30 +55 (31) 3330-7000 alctel.com.br Sao Paulo - Av. |birapuera, -S Moema - CEP: 04.029-200 Atuacao em todo territério nacional.').
source_page('doc_ocs_147_2022',61,'Vv >K f< alctel Descricéo detalhada_ com nome do _produto/solucdo, cédigos do fabricante, modelo de licenciamento e quantidades ofertados Mediant VE Software Session Border Controller (SBC) https://www.audiocodes.com/media/13155/mediant-software-cloud-virtual-server-session-border- controller-sbc-datasheet.pdf Licenciamento OPEX 01 MSW/HIGH/R 01 SW/OVOC/MSW/HIGH/R 610 SW/SBC/10S/610-990/R 18 SW/SBC/10T/10-250/R 60 SW/SBC/10R/260-990/R 03 MSW/LOW 03 SW/OVOC/MSW/LOW 09 SW/SBC/10S/10-250 One Voice Operations Center (OVOC) https://www.audiocodes.com/media/11736/audiocodes-one-voice-operations-center.pdf Licenciamento OPEX 01 OVOC/VMW 01 SW/QOE/BASE 61 SW/OVOC/10S/610-990 SmartTAP 360° Live - Enterprise Interactions Recording & Capturing Solution https://www.audiocodes.com/media/15121/audiocodes-smarttap-360-enterprise-interactions- recording-and-capturing-solution.pdf Licenciamento OPEX 01 SW/SMTP/BASEPACK 40 SW/SMTP/REC/1 01 SW/SMTP/REC/100 40 SW/SMTP/USER/AU/1 Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30180: +55 (31) 3330-7000 alctel.com.br E 2 Atuacao em todo territorio nacional.').
source_page('doc_ocs_147_2022',62,'f< alctel 01 SW/SMTP/USER/AU/100 01 SW/OVOC/SMARTTAP Tarifador Integra Info https://www.integrainfo.net/ Licenciamento OPEX 4100 Tarrif-Opx AAlctel declara que a solucdo ofertada atende a todos os requisitos técnicos descritos na especificagao técnica. DECLARAMOS AINDA QUE ESTAMOS CIENTE E DE ACORDO COM TODAS AS CLAUSULAS DO EDITAL. Atenciosamente, Mara \\\\e” ALCTELT! ELECOMUNICACOES E INFORMA William Maria de Jesus Sérgio Luiz a Sécio Administrador Sdécio Admipstrador Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30180: +55 (31) 3330-7000 alctel.com.br E 2 Atuacao em todo territorio nacional.').
source_page('doc_ocs_147_2022',63,'ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de parte dos Diligência da Atraso na execução serviços das empresa do objeto contratual plataformas, contratada na Contratada por culpa da aplicação de execução Contratada. penalidades e contratual. contingenciam ento do suporte por equipe interna do BNDES. Período sem cobertura de suporte e Fatos retardadores atualização de ou impeditivos da parte dos execução do serviços das Contrato próprios plataformas, Planejamento Contratada do risco ordinário aplicação de empresarial. da atividade penalidades e empresarial ou da contingenciam execução. ento do suporte por Risco Atinente ao equipe interna Tempo da do BNDES. Execução Período sem cobertura de suporte e atualização de Cumprimento Atraso na execução parte dos pelo BNDES das do objeto contratual serviços das atividades BNDES. por culpa do plataformas e necessárias a BNDES. contingenciam regular execução ento do contratual. suporte por equipe interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais Aumento do como fatos do Revisão de custo do BNDES. príncipe, caso preço. serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente 63').
source_page('doc_ocs_147_2022',64,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da Aumento ou atividade diminuição do Planejamento Contratada. empresarial, bem lucro da tributário. como por erro da Contratada. Contratada na avaliação da Risco da hipótese de Atividade incidência tributária. Empresarial Aumento ou Variação da diminuição do Reajuste previsto Contratada. inflação. custo do pelo ICTI. serviço. Aumento ou diminuição do Instrumentos Variação da taxa de financeiros de custo do Contratada. câmbio. proteção cambial produto e/ou (hedge). do serviço. 64').
source_page('doc_ocs_147_2022',65,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Problemas ou impossibilidad Abertura de Indisponibilidade chamados de e de uso do total ou parcial do suporte e serviço serviço na aplicação de Contratada. impactando os penalidades infraestrutura da processos de previstas em contratada trabalho do contrato BNDES. Problemas ou impossibilidad Monitoração da Indisponibilidade e de uso do infraestrutura e total ou parcial do serviço links de internet serviço na BNDES. impactando os usados para infraestrutura do acesso ao Risco Técnico processos de BNDES serviço e/ou trabalho do Operacional BNDES. Possibilidade Comunicação de período com sem cobertura, antecedência cobrança de mínima valores estipulada nas Descontinuidade indevidos ao Especificações definitiva total ou BNDES Técnicas do Contratada. parcial do serviço (descontinuida Edital. Supressão de parcial) e de valor de contratação de cobrança ao serviço e BNDES referente migração de aos serviços descontinuados. dados. Geração de custos Ressarcimento, Responsabilização trabalhistas pela Contratada, do BNDES por e/ou ou retenção de verbas trabalhistas previdenciário pagamento e Riscos e previdenciárias s para o compensação Trabalhista e dos profissionais da BNDES, além Contratada com valores a Previdenciário Contratada de eventuais esta devidos, da alocados na honorários quantia execução do objeto advocatícios, multas e despendida pelo contratual. verbas BNDES. sucumbenciais Responsabilização do BNDES por Ressarcimento, recolhimento pelo indevido Contratado, ou em valor menor ou Débito ou retenção de Risco Tributário e maior que o crédito pagamento e Fiscal (não necessário, ou tributário Contratada compensação com tributário). ainda ou fiscal (não valores a este de ausência de tributário). devidos, da quantia recolhimento, despendida pelo quando BNDES. devido, sem que haja culpa do BNDES. 65').
source_page('doc_ocs_147_2022',66,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração superveniente de alíquotas dos Aumento do Risco Tributário Reequilíbrio tributos incidentes valor total do BNDES. e Fiscal contratual. sobre a prestação contrato. dos serviços objeto do contrato. 66').
source_page('doc_ocs_147_2022',67,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA., com sede em Rua Alvarenga Peixoto, n. 1.455, Bairro Santo Agostinho, Belo Horizonte, CEP: 30.180-126, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0001- 74, com filial localizada na Rua José Teixeira, nº 711 – Edifício Lourenço, Sala nº 201, Santa Lucia, Vitória, Espírito Santo, CEP: 29.056-035, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0002-55, através de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como:').
source_page('doc_ocs_147_2022',68,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste,').
source_page('doc_ocs_147_2022',69,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
source_page('doc_ocs_147_2022',70,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato. DE ACORDO, WILLIAM Assinado de forma SERGIO LUIZ DE Assinado de forma digital por SERGIO LUIZ DE digital por WILLIAM MARIA DE MARIA DE LIMA:00061578 LIMA:00061578665 JESUS:2744213 JESUS:27442136672 Dados: 2022.06.30 14:41:54 6672 Dados: 2022.06.29 665 -03''00'' ______________________________ 06:30:11 -03''00'' RESPONSÁVEL ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA.').
source_page('doc_ocs_147_2022',71,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 71').
source_page('doc_ocs_147_2022',72,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 72').
source_page('doc_ocs_147_2022',73,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2022. RESPONSÁVEL 73').
source_page('doc_ocs_147_2022',74,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ______________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA. para a prestação de parcela(s) dos serviços do Contrato OCS nº 0147/2022 (SRM 4400005072) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; 74').
source_page('doc_ocs_147_2022',75,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0147/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0147/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0147/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0147/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua 75').
source_page('doc_ocs_147_2022',76,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA. e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0147/2022. De Acordo, Local _________________, ___ de __________ de ___. Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 76').
source_page_extraction_method('doc_ocs_147_2022',57,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_147_2022',58,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_147_2022',59,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_147_2022',60,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_147_2022',61,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_147_2022',62,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_147_2022','legal_service_agreement').
instance_of('c147_2022_provider','agent').
instance_of('c147_2022_customer','agent').
contract('contrato_ocs_147_2022').
plays_role('c147_2022_provider','hired_service_provider_role','contrato_ocs_147_2022').
plays_role('c147_2022_customer','service_customer_role','contrato_ocs_147_2022').
contract_metadata('contrato_ocs_147_2022','numero_ocs','147/2022').
contract_metadata_source('contrato_ocs_147_2022','numero_ocs','doc_ocs_147_2022',1).
contract_metadata('contrato_ocs_147_2022','numero_sap','4400005072').
contract_metadata_source('contrato_ocs_147_2022','numero_sap','doc_ocs_147_2022',1).
contract_metadata('contrato_ocs_147_2022','contratado','ALCTEL TELECOMUNICAÇÕES E INFORMÁTICA LTDA.').
contract_metadata_source('contrato_ocs_147_2022','contratado','doc_ocs_147_2022',1).
contract_metadata('contrato_ocs_147_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_147_2022','contratante','doc_ocs_147_2022',1).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005072').
clause_of('c147_2022_main_00001','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',1,'Preambulo','CONTRATO SAP Nº 4400005072').
contract_source_location('doc_ocs_147_2022',1,pages([1])).
contract_provenance('c147_2022_main_00001','doc_ocs_147_2022',paragraphs([1])).
contract_provenance_page('c147_2022_main_00001','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL – BNDES E ALCTEL TELECOMUNICACOES E INFORMATICA LTDA., NA FORMA ABAIXO:').
clause_of('c147_2022_main_00002','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL – BNDES E ALCTEL TELECOMUNICACOES E INFORMATICA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_147_2022',2,pages([1])).
contract_provenance('c147_2022_main_00002','doc_ocs_147_2022',paragraphs([2])).
contract_provenance_page('c147_2022_main_00002','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA., com sede em Rua Alvarenga Peixoto, n. 1.455, Bairro Santo Agostinho, Belo Horizonte, CEP: 30.180-126, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0001-74, com filial localizada na Rua José Teixeira, nº 711 – Edifício Lourenço, Sala nº 201, Santa Lucia, Vitória, Espírito Santo, CEP: 29.056-035, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0002-55, doravante denominadas simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2022 - BNDES, autorizado em 05/05/2022, por intermédio da IP ATI/DESET nº 09/2022, de 03/05/2022, conforme previsão orçamentária sob as rubricas n° 3101700020 e3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c147_2022_main_00003','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA., com sede em Rua Alvarenga Peixoto, n. 1.455, Bairro Santo Agostinho, Belo Horizonte, CEP: 30.180-126, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0001-74, com filial localizada na Rua José Teixeira, nº 711 – Edifício Lourenço, Sala nº 201, Santa Lucia, Vitória, Espírito Santo, CEP: 29.056-035, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0002-55, doravante denominadas simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2022 - BNDES, autorizado em 05/05/2022, por intermédio da IP ATI/DESET nº 09/2022, de 03/05/2022, conforme previsão orçamentária sob as rubricas n° 3101700020 e3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_147_2022',3,pages([1])).
contract_provenance('c147_2022_main_00003','doc_ocs_147_2022',paragraphs([3])).
contract_provenance_page('c147_2022_main_00003','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de telefonia complementares ao Microsoft 365, incluindo serviços de implantação e treinamento, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c147_2022_main_00004','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de telefonia complementares ao Microsoft 365, incluindo serviços de implantação e treinamento, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_147_2022',4,pages([1])).
contract_provenance('c147_2022_main_00004','doc_ocs_147_2022',paragraphs([4])).
contract_provenance_page('c147_2022_main_00004','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c147_2022_main_00005','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_147_2022',5,pages([2])).
contract_provenance('c147_2022_main_00005','doc_ocs_147_2022',paragraphs([5])).
contract_provenance_page('c147_2022_main_00005','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c147_2022_main_00006','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_147_2022',6,pages([2])).
contract_provenance('c147_2022_main_00006','doc_ocs_147_2022',paragraphs([6])).
contract_provenance_page('c147_2022_main_00006','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c147_2022_main_00007','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_147_2022',7,pages([2])).
contract_provenance('c147_2022_main_00007','doc_ocs_147_2022',paragraphs([7])).
contract_provenance_page('c147_2022_main_00007','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
clause_of('c147_2022_main_00008','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_147_2022',8,pages([2])).
contract_provenance('c147_2022_main_00008','doc_ocs_147_2022',paragraphs([8])).
contract_provenance_page('c147_2022_main_00008','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c147_2022_main_00009','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_147_2022',9,pages([2])).
contract_provenance('c147_2022_main_00009','doc_ocs_147_2022',paragraphs([9])).
contract_provenance_page('c147_2022_main_00009','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c147_2022_main_00010','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_147_2022',10,pages([2])).
contract_provenance('c147_2022_main_00010','doc_ocs_147_2022',paragraphs([10])).
contract_provenance_page('c147_2022_main_00010','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c147_2022_main_00011','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_147_2022',11,pages([2])).
contract_provenance('c147_2022_main_00011','doc_ocs_147_2022',paragraphs([11])).
contract_provenance_page('c147_2022_main_00011','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c147_2022_main_00012','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_147_2022',12,pages([2])).
contract_provenance('c147_2022_main_00012','doc_ocs_147_2022',paragraphs([12])).
contract_provenance_page('c147_2022_main_00012','doc_ocs_147_2022',pages([2])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c147_2022_main_00013','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_147_2022',13,pages([3])).
contract_provenance('c147_2022_main_00013','doc_ocs_147_2022',paragraphs([13])).
contract_provenance_page('c147_2022_main_00013','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 500.000,00 (quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c147_2022_main_00014','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 500.000,00 (quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_147_2022',14,pages([3])).
contract_provenance('c147_2022_main_00014','doc_ocs_147_2022',paragraphs([14])).
contract_provenance_page('c147_2022_main_00014','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c147_2022_main_00015','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_147_2022',15,pages([3])).
contract_provenance('c147_2022_main_00015','doc_ocs_147_2022',paragraphs([15])).
contract_provenance_page('c147_2022_main_00015','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c147_2022_main_00016','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_147_2022',16,pages([3])).
contract_provenance('c147_2022_main_00016','doc_ocs_147_2022',paragraphs([16])).
contract_provenance_page('c147_2022_main_00016','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c147_2022_main_00017','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_147_2022',17,pages([3])).
contract_provenance('c147_2022_main_00017','doc_ocs_147_2022',paragraphs([17])).
contract_provenance_page('c147_2022_main_00017','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c147_2022_main_00018','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_147_2022',18,pages([3])).
contract_provenance('c147_2022_main_00018','doc_ocs_147_2022',paragraphs([18])).
contract_provenance_page('c147_2022_main_00018','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente em relação à subscrição e após a execução dos serviços de treinamento e implantação, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pela Comissão de Recebimento das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c147_2022_main_00019','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente em relação à subscrição e após a execução dos serviços de treinamento e implantação, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pela Comissão de Recebimento das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_147_2022',19,pages([3])).
contract_provenance('c147_2022_main_00019','doc_ocs_147_2022',paragraphs([19])).
contract_provenance_page('c147_2022_main_00019','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal').
clause_of('c147_2022_main_00020','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal').
contract_source_location('doc_ocs_147_2022',20,pages([3])).
contract_provenance('c147_2022_main_00020','doc_ocs_147_2022',paragraphs([20])).
contract_provenance_page('c147_2022_main_00020','doc_ocs_147_2022',pages([3])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c147_2022_main_00021','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_147_2022',21,pages([4])).
contract_provenance('c147_2022_main_00021','doc_ocs_147_2022',paragraphs([21])).
contract_provenance_page('c147_2022_main_00021','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c147_2022_main_00022','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_147_2022',22,pages([4])).
contract_provenance('c147_2022_main_00022','doc_ocs_147_2022',paragraphs([22])).
contract_provenance_page('c147_2022_main_00022','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c147_2022_main_00023','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_147_2022',23,pages([4])).
contract_provenance('c147_2022_main_00023','doc_ocs_147_2022',paragraphs([23])).
contract_provenance_page('c147_2022_main_00023','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c147_2022_main_00024','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_147_2022',24,pages([4])).
contract_provenance('c147_2022_main_00024','doc_ocs_147_2022',paragraphs([24])).
contract_provenance_page('c147_2022_main_00024','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c147_2022_main_00025','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_147_2022',25,pages([4])).
contract_provenance('c147_2022_main_00025','doc_ocs_147_2022',paragraphs([25])).
contract_provenance_page('c147_2022_main_00025','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c147_2022_main_00026','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_147_2022',26,pages([4])).
contract_provenance('c147_2022_main_00026','doc_ocs_147_2022',paragraphs([26])).
contract_provenance_page('c147_2022_main_00026','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c147_2022_main_00027','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_147_2022',27,pages([4])).
contract_provenance('c147_2022_main_00027','doc_ocs_147_2022',paragraphs([27])).
contract_provenance_page('c147_2022_main_00027','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c147_2022_main_00028','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_147_2022',28,pages([4])).
contract_provenance('c147_2022_main_00028','doc_ocs_147_2022',paragraphs([28])).
contract_provenance_page('c147_2022_main_00028','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c147_2022_main_00029','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_147_2022',29,pages([4])).
contract_provenance('c147_2022_main_00029','doc_ocs_147_2022',paragraphs([29])).
contract_provenance_page('c147_2022_main_00029','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c147_2022_main_00030','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_147_2022',30,pages([4])).
contract_provenance('c147_2022_main_00030','doc_ocs_147_2022',paragraphs([30])).
contract_provenance_page('c147_2022_main_00030','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c147_2022_main_00031','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_147_2022',31,pages([4])).
contract_provenance('c147_2022_main_00031','doc_ocs_147_2022',paragraphs([31])).
contract_provenance_page('c147_2022_main_00031','doc_ocs_147_2022',pages([4])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c147_2022_main_00032','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_147_2022',32,pages([5])).
contract_provenance('c147_2022_main_00032','doc_ocs_147_2022',paragraphs([32])).
contract_provenance_page('c147_2022_main_00032','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c147_2022_main_00033','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_147_2022',33,pages([5])).
contract_provenance('c147_2022_main_00033','doc_ocs_147_2022',paragraphs([33])).
contract_provenance_page('c147_2022_main_00033','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c147_2022_main_00034','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_147_2022',34,pages([5])).
contract_provenance('c147_2022_main_00034','doc_ocs_147_2022',paragraphs([34])).
contract_provenance_page('c147_2022_main_00034','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c147_2022_main_00035','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_147_2022',35,pages([5])).
contract_provenance('c147_2022_main_00035','doc_ocs_147_2022',paragraphs([35])).
contract_provenance_page('c147_2022_main_00035','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c147_2022_main_00036','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_147_2022',36,pages([5])).
contract_provenance('c147_2022_main_00036','doc_ocs_147_2022',paragraphs([36])).
contract_provenance_page('c147_2022_main_00036','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c147_2022_main_00037','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_147_2022',37,pages([5])).
contract_provenance('c147_2022_main_00037','doc_ocs_147_2022',paragraphs([37])).
contract_provenance_page('c147_2022_main_00037','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c147_2022_main_00038','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_147_2022',38,pages([5])).
contract_provenance('c147_2022_main_00038','doc_ocs_147_2022',paragraphs([38])).
contract_provenance_page('c147_2022_main_00038','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c147_2022_main_00039','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_147_2022',39,pages([5])).
contract_provenance('c147_2022_main_00039','doc_ocs_147_2022',paragraphs([39])).
contract_provenance_page('c147_2022_main_00039','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c147_2022_main_00040','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_147_2022',40,pages([5])).
contract_provenance('c147_2022_main_00040','doc_ocs_147_2022',paragraphs([40])).
contract_provenance_page('c147_2022_main_00040','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c147_2022_main_00041','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_147_2022',41,pages([5])).
contract_provenance('c147_2022_main_00041','doc_ocs_147_2022',paragraphs([41])).
contract_provenance_page('c147_2022_main_00041','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c147_2022_main_00042','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_147_2022',42,pages([5])).
contract_provenance('c147_2022_main_00042','doc_ocs_147_2022',paragraphs([42])).
contract_provenance_page('c147_2022_main_00042','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c147_2022_main_00043','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_147_2022',43,pages([5])).
contract_provenance('c147_2022_main_00043','doc_ocs_147_2022',paragraphs([43])).
contract_provenance_page('c147_2022_main_00043','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c147_2022_main_00044','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_147_2022',44,pages([5])).
contract_provenance('c147_2022_main_00044','doc_ocs_147_2022',paragraphs([44])).
contract_provenance_page('c147_2022_main_00044','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil,').
clause_of('c147_2022_main_00045','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil,').
contract_source_location('doc_ocs_147_2022',45,pages([5])).
contract_provenance('c147_2022_main_00045','doc_ocs_147_2022',paragraphs([45])).
contract_provenance_page('c147_2022_main_00045','doc_ocs_147_2022',pages([5])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c147_2022_main_00046','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_147_2022',46,pages([6])).
contract_provenance('c147_2022_main_00046','doc_ocs_147_2022',paragraphs([46])).
contract_provenance_page('c147_2022_main_00046','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c147_2022_main_00047','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_147_2022',47,pages([6])).
contract_provenance('c147_2022_main_00047','doc_ocs_147_2022',paragraphs([47])).
contract_provenance_page('c147_2022_main_00047','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c147_2022_main_00048','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_147_2022',48,pages([6])).
contract_provenance('c147_2022_main_00048','doc_ocs_147_2022',paragraphs([48])).
contract_provenance_page('c147_2022_main_00048','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c147_2022_main_00049','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_147_2022',49,pages([6])).
contract_provenance('c147_2022_main_00049','doc_ocs_147_2022',paragraphs([49])).
contract_provenance_page('c147_2022_main_00049','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c147_2022_main_00050','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_147_2022',50,pages([6])).
contract_provenance('c147_2022_main_00050','doc_ocs_147_2022',paragraphs([50])).
contract_provenance_page('c147_2022_main_00050','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c147_2022_main_00051','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_147_2022',51,pages([6])).
contract_provenance('c147_2022_main_00051','doc_ocs_147_2022',paragraphs([51])).
contract_provenance_page('c147_2022_main_00051','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c147_2022_main_00052','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_147_2022',52,pages([6])).
contract_provenance('c147_2022_main_00052','doc_ocs_147_2022',paragraphs([52])).
contract_provenance_page('c147_2022_main_00052','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c147_2022_main_00053','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_147_2022',53,pages([6])).
contract_provenance('c147_2022_main_00053','doc_ocs_147_2022',paragraphs([53])).
contract_provenance_page('c147_2022_main_00053','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c147_2022_main_00054','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_147_2022',54,pages([6])).
contract_provenance('c147_2022_main_00054','doc_ocs_147_2022',paragraphs([54])).
contract_provenance_page('c147_2022_main_00054','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00055','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c147_2022_main_00055','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',55,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_147_2022',55,pages([6])).
contract_provenance('c147_2022_main_00055','doc_ocs_147_2022',paragraphs([55])).
contract_provenance_page('c147_2022_main_00055','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c147_2022_main_00056','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_147_2022',56,pages([6])).
contract_provenance('c147_2022_main_00056','doc_ocs_147_2022',paragraphs([56])).
contract_provenance_page('c147_2022_main_00056','doc_ocs_147_2022',pages([6])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/05/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c147_2022_main_00057','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/05/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_147_2022',57,pages([7])).
contract_provenance('c147_2022_main_00057','doc_ocs_147_2022',paragraphs([57])).
contract_provenance_page('c147_2022_main_00057','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c147_2022_main_00058','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_147_2022',58,pages([7])).
contract_provenance('c147_2022_main_00058','doc_ocs_147_2022',paragraphs([58])).
contract_provenance_page('c147_2022_main_00058','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c147_2022_main_00059','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_147_2022',59,pages([7])).
contract_provenance('c147_2022_main_00059','doc_ocs_147_2022',paragraphs([59])).
contract_provenance_page('c147_2022_main_00059','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c147_2022_main_00060','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_147_2022',60,pages([7])).
contract_provenance('c147_2022_main_00060','doc_ocs_147_2022',paragraphs([60])).
contract_provenance_page('c147_2022_main_00060','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c147_2022_main_00061','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_147_2022',61,pages([7])).
contract_provenance('c147_2022_main_00061','doc_ocs_147_2022',paragraphs([61])).
contract_provenance_page('c147_2022_main_00061','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c147_2022_main_00062','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_147_2022',62,pages([7])).
contract_provenance('c147_2022_main_00062','doc_ocs_147_2022',paragraphs([62])).
contract_provenance_page('c147_2022_main_00062','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c147_2022_main_00063','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_147_2022',63,pages([7])).
contract_provenance('c147_2022_main_00063','doc_ocs_147_2022',paragraphs([63])).
contract_provenance_page('c147_2022_main_00063','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a').
clause_of('c147_2022_main_00064','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a').
contract_source_location('doc_ocs_147_2022',64,pages([7])).
contract_provenance('c147_2022_main_00064','doc_ocs_147_2022',paragraphs([64])).
contract_provenance_page('c147_2022_main_00064','doc_ocs_147_2022',pages([7])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c147_2022_main_00065','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_147_2022',65,pages([8])).
contract_provenance('c147_2022_main_00065','doc_ocs_147_2022',paragraphs([65])).
contract_provenance_page('c147_2022_main_00065','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c147_2022_main_00066','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_147_2022',66,pages([8])).
contract_provenance('c147_2022_main_00066','doc_ocs_147_2022',paragraphs([66])).
contract_provenance_page('c147_2022_main_00066','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c147_2022_main_00067','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_147_2022',67,pages([8])).
contract_provenance('c147_2022_main_00067','doc_ocs_147_2022',paragraphs([67])).
contract_provenance_page('c147_2022_main_00067','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c147_2022_main_00068','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_147_2022',68,pages([8])).
contract_provenance('c147_2022_main_00068','doc_ocs_147_2022',paragraphs([68])).
contract_provenance_page('c147_2022_main_00068','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c147_2022_main_00069','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_147_2022',69,pages([8])).
contract_provenance('c147_2022_main_00069','doc_ocs_147_2022',paragraphs([69])).
contract_provenance_page('c147_2022_main_00069','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c147_2022_main_00070','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_147_2022',70,pages([8])).
contract_provenance('c147_2022_main_00070','doc_ocs_147_2022',paragraphs([70])).
contract_provenance_page('c147_2022_main_00070','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c147_2022_main_00071','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_147_2022',71,pages([8])).
contract_provenance('c147_2022_main_00071','doc_ocs_147_2022',paragraphs([71])).
contract_provenance_page('c147_2022_main_00071','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00072','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c147_2022_main_00072','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',72,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_147_2022',72,pages([8])).
contract_provenance('c147_2022_main_00072','doc_ocs_147_2022',paragraphs([72])).
contract_provenance_page('c147_2022_main_00072','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c147_2022_main_00073','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_147_2022',73,pages([8])).
contract_provenance('c147_2022_main_00073','doc_ocs_147_2022',paragraphs([73])).
contract_provenance_page('c147_2022_main_00073','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c147_2022_main_00074','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_147_2022',74,pages([8])).
contract_provenance('c147_2022_main_00074','doc_ocs_147_2022',paragraphs([74])).
contract_provenance_page('c147_2022_main_00074','doc_ocs_147_2022',pages([8])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00075','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c147_2022_main_00075','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',75,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_147_2022',75,pages([9])).
contract_provenance('c147_2022_main_00075','doc_ocs_147_2022',paragraphs([75])).
contract_provenance_page('c147_2022_main_00075','doc_ocs_147_2022',pages([9])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 25.000,00 (vinte e cinco mil reais) que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c147_2022_main_00076','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 25.000,00 (vinte e cinco mil reais) que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_147_2022',76,pages([9])).
contract_provenance('c147_2022_main_00076','doc_ocs_147_2022',paragraphs([76])).
contract_provenance_page('c147_2022_main_00076','doc_ocs_147_2022',pages([9])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c147_2022_main_00077','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_147_2022',77,pages([9])).
contract_provenance('c147_2022_main_00077','doc_ocs_147_2022',paragraphs([77])).
contract_provenance_page('c147_2022_main_00077','doc_ocs_147_2022',pages([9])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c147_2022_main_00078','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_147_2022',78,pages([9])).
contract_provenance('c147_2022_main_00078','doc_ocs_147_2022',paragraphs([78])).
contract_provenance_page('c147_2022_main_00078','doc_ocs_147_2022',pages([9])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c147_2022_main_00079','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_147_2022',79,pages([9])).
contract_provenance('c147_2022_main_00079','doc_ocs_147_2022',paragraphs([79])).
contract_provenance_page('c147_2022_main_00079','doc_ocs_147_2022',pages([9])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c147_2022_main_00080','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_147_2022',80,pages([10])).
contract_provenance('c147_2022_main_00080','doc_ocs_147_2022',paragraphs([80])).
contract_provenance_page('c147_2022_main_00080','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c147_2022_main_00081','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_147_2022',81,pages([10])).
contract_provenance('c147_2022_main_00081','doc_ocs_147_2022',paragraphs([81])).
contract_provenance_page('c147_2022_main_00081','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c147_2022_main_00082','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_147_2022',82,pages([10])).
contract_provenance('c147_2022_main_00082','doc_ocs_147_2022',paragraphs([82])).
contract_provenance_page('c147_2022_main_00082','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c147_2022_main_00083','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_147_2022',83,pages([10])).
contract_provenance('c147_2022_main_00083','doc_ocs_147_2022',paragraphs([83])).
contract_provenance_page('c147_2022_main_00083','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c147_2022_main_00084','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_147_2022',84,pages([10])).
contract_provenance('c147_2022_main_00084','doc_ocs_147_2022',paragraphs([84])).
contract_provenance_page('c147_2022_main_00084','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c147_2022_main_00085','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_147_2022',85,pages([10])).
contract_provenance('c147_2022_main_00085','doc_ocs_147_2022',paragraphs([85])).
contract_provenance_page('c147_2022_main_00085','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c147_2022_main_00086','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_147_2022',86,pages([10])).
contract_provenance('c147_2022_main_00086','doc_ocs_147_2022',paragraphs([86])).
contract_provenance_page('c147_2022_main_00086','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c147_2022_main_00087','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_147_2022',87,pages([10])).
contract_provenance('c147_2022_main_00087','doc_ocs_147_2022',paragraphs([87])).
contract_provenance_page('c147_2022_main_00087','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c147_2022_main_00088','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_147_2022',88,pages([10])).
contract_provenance('c147_2022_main_00088','doc_ocs_147_2022',paragraphs([88])).
contract_provenance_page('c147_2022_main_00088','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c147_2022_main_00089','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_147_2022',89,pages([10])).
contract_provenance('c147_2022_main_00089','doc_ocs_147_2022',paragraphs([89])).
contract_provenance_page('c147_2022_main_00089','doc_ocs_147_2022',pages([10])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c147_2022_main_00090','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_147_2022',90,pages([11])).
contract_provenance('c147_2022_main_00090','doc_ocs_147_2022',paragraphs([90])).
contract_provenance_page('c147_2022_main_00090','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c147_2022_main_00091','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_147_2022',91,pages([11])).
contract_provenance('c147_2022_main_00091','doc_ocs_147_2022',paragraphs([91])).
contract_provenance_page('c147_2022_main_00091','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c147_2022_main_00092','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_147_2022',92,pages([11])).
contract_provenance('c147_2022_main_00092','doc_ocs_147_2022',paragraphs([92])).
contract_provenance_page('c147_2022_main_00092','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c147_2022_main_00093','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_147_2022',93,pages([11])).
contract_provenance('c147_2022_main_00093','doc_ocs_147_2022',paragraphs([93])).
contract_provenance_page('c147_2022_main_00093','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c147_2022_main_00094','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_147_2022',94,pages([11])).
contract_provenance('c147_2022_main_00094','doc_ocs_147_2022',paragraphs([94])).
contract_provenance_page('c147_2022_main_00094','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c147_2022_main_00095','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_147_2022',95,pages([11])).
contract_provenance('c147_2022_main_00095','doc_ocs_147_2022',paragraphs([95])).
contract_provenance_page('c147_2022_main_00095','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c147_2022_main_00096','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_source_location('doc_ocs_147_2022',96,pages([11])).
contract_provenance('c147_2022_main_00096','doc_ocs_147_2022',paragraphs([96])).
contract_provenance_page('c147_2022_main_00096','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
clause_of('c147_2022_main_00097','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
contract_source_location('doc_ocs_147_2022',97,pages([11])).
contract_provenance('c147_2022_main_00097','doc_ocs_147_2022',paragraphs([97])).
contract_provenance_page('c147_2022_main_00097','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO.').
clause_of('c147_2022_main_00098','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO.').
contract_source_location('doc_ocs_147_2022',98,pages([11])).
contract_provenance('c147_2022_main_00098','doc_ocs_147_2022',paragraphs([98])).
contract_provenance_page('c147_2022_main_00098','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of('c147_2022_main_00099','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
contract_source_location('doc_ocs_147_2022',99,pages([11])).
contract_provenance('c147_2022_main_00099','doc_ocs_147_2022',paragraphs([99])).
contract_provenance_page('c147_2022_main_00099','doc_ocs_147_2022',pages([11])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços.').
clause_of('c147_2022_main_00100','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços.').
contract_source_location('doc_ocs_147_2022',100,pages([12])).
contract_provenance('c147_2022_main_00100','doc_ocs_147_2022',paragraphs([100])).
contract_provenance_page('c147_2022_main_00100','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO.').
clause_of('c147_2022_main_00101','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO.').
contract_source_location('doc_ocs_147_2022',101,pages([12])).
contract_provenance('c147_2022_main_00101','doc_ocs_147_2022',paragraphs([101])).
contract_provenance_page('c147_2022_main_00101','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c147_2022_main_00102','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
contract_source_location('doc_ocs_147_2022',102,pages([12])).
contract_provenance('c147_2022_main_00102','doc_ocs_147_2022',paragraphs([102])).
contract_provenance_page('c147_2022_main_00102','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c147_2022_main_00103','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
contract_source_location('doc_ocs_147_2022',103,pages([12])).
contract_provenance('c147_2022_main_00103','doc_ocs_147_2022',paragraphs([103])).
contract_provenance_page('c147_2022_main_00103','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato.').
clause_of('c147_2022_main_00104','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato.').
contract_source_location('doc_ocs_147_2022',104,pages([12])).
contract_provenance('c147_2022_main_00104','doc_ocs_147_2022',paragraphs([104])).
contract_provenance_page('c147_2022_main_00104','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido.').
clause_of('c147_2022_main_00105','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido.').
contract_source_location('doc_ocs_147_2022',105,pages([12])).
contract_provenance('c147_2022_main_00105','doc_ocs_147_2022',paragraphs([105])).
contract_provenance_page('c147_2022_main_00105','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
clause_of('c147_2022_main_00106','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
contract_source_location('doc_ocs_147_2022',106,pages([12])).
contract_provenance('c147_2022_main_00106','doc_ocs_147_2022',paragraphs([106])).
contract_provenance_page('c147_2022_main_00106','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade.').
clause_of('c147_2022_main_00107','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade.').
contract_source_location('doc_ocs_147_2022',107,pages([12])).
contract_provenance('c147_2022_main_00107','doc_ocs_147_2022',paragraphs([107])).
contract_provenance_page('c147_2022_main_00107','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado.').
clause_of('c147_2022_main_00108','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado.').
contract_source_location('doc_ocs_147_2022',108,pages([12])).
contract_provenance('c147_2022_main_00108','doc_ocs_147_2022',paragraphs([108])).
contract_provenance_page('c147_2022_main_00108','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c147_2022_main_00109','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
contract_source_location('doc_ocs_147_2022',109,pages([12])).
contract_provenance('c147_2022_main_00109','doc_ocs_147_2022',paragraphs([109])).
contract_provenance_page('c147_2022_main_00109','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
clause_of('c147_2022_main_00110','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo').
contract_source_location('doc_ocs_147_2022',110,pages([12])).
contract_provenance('c147_2022_main_00110','doc_ocs_147_2022',paragraphs([110])).
contract_provenance_page('c147_2022_main_00110','doc_ocs_147_2022',pages([12])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c147_2022_main_00111','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_147_2022',111,pages([13])).
contract_provenance('c147_2022_main_00111','doc_ocs_147_2022',paragraphs([111])).
contract_provenance_page('c147_2022_main_00111','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c147_2022_main_00112','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_147_2022',112,pages([13])).
contract_provenance('c147_2022_main_00112','doc_ocs_147_2022',paragraphs([112])).
contract_provenance_page('c147_2022_main_00112','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c147_2022_main_00113','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_147_2022',113,pages([13])).
contract_provenance('c147_2022_main_00113','doc_ocs_147_2022',paragraphs([113])).
contract_provenance_page('c147_2022_main_00113','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c147_2022_main_00114','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_147_2022',114,pages([13])).
contract_provenance('c147_2022_main_00114','doc_ocs_147_2022',paragraphs([114])).
contract_provenance_page('c147_2022_main_00114','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c147_2022_main_00115','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_147_2022',115,pages([13])).
contract_provenance('c147_2022_main_00115','doc_ocs_147_2022',paragraphs([115])).
contract_provenance_page('c147_2022_main_00115','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c147_2022_main_00116','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_147_2022',116,pages([13])).
contract_provenance('c147_2022_main_00116','doc_ocs_147_2022',paragraphs([116])).
contract_provenance_page('c147_2022_main_00116','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c147_2022_main_00117','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_147_2022',117,pages([13])).
contract_provenance('c147_2022_main_00117','doc_ocs_147_2022',paragraphs([117])).
contract_provenance_page('c147_2022_main_00117','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c147_2022_main_00118','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_147_2022',118,pages([13])).
contract_provenance('c147_2022_main_00118','doc_ocs_147_2022',paragraphs([118])).
contract_provenance_page('c147_2022_main_00118','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c147_2022_main_00119','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_147_2022',119,pages([13])).
contract_provenance('c147_2022_main_00119','doc_ocs_147_2022',paragraphs([119])).
contract_provenance_page('c147_2022_main_00119','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c147_2022_main_00120','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_147_2022',120,pages([14])).
contract_provenance('c147_2022_main_00120','doc_ocs_147_2022',paragraphs([120])).
contract_provenance_page('c147_2022_main_00120','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c147_2022_main_00121','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_147_2022',121,pages([14])).
contract_provenance('c147_2022_main_00121','doc_ocs_147_2022',paragraphs([121])).
contract_provenance_page('c147_2022_main_00121','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c147_2022_main_00122','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_147_2022',122,pages([14])).
contract_provenance('c147_2022_main_00122','doc_ocs_147_2022',paragraphs([122])).
contract_provenance_page('c147_2022_main_00122','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c147_2022_main_00123','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_147_2022',123,pages([14])).
contract_provenance('c147_2022_main_00123','doc_ocs_147_2022',paragraphs([123])).
contract_provenance_page('c147_2022_main_00123','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c147_2022_main_00124','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_147_2022',124,pages([14])).
contract_provenance('c147_2022_main_00124','doc_ocs_147_2022',paragraphs([124])).
contract_provenance_page('c147_2022_main_00124','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c147_2022_main_00125','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_147_2022',125,pages([14])).
contract_provenance('c147_2022_main_00125','doc_ocs_147_2022',paragraphs([125])).
contract_provenance_page('c147_2022_main_00125','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c147_2022_main_00126','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_147_2022',126,pages([14])).
contract_provenance('c147_2022_main_00126','doc_ocs_147_2022',paragraphs([126])).
contract_provenance_page('c147_2022_main_00126','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c147_2022_main_00127','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_147_2022',127,pages([14])).
contract_provenance('c147_2022_main_00127','doc_ocs_147_2022',paragraphs([127])).
contract_provenance_page('c147_2022_main_00127','doc_ocs_147_2022',pages([14])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c147_2022_main_00128','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_147_2022',128,pages([15])).
contract_provenance('c147_2022_main_00128','doc_ocs_147_2022',paragraphs([128])).
contract_provenance_page('c147_2022_main_00128','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c147_2022_main_00129','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_147_2022',129,pages([15])).
contract_provenance('c147_2022_main_00129','doc_ocs_147_2022',paragraphs([129])).
contract_provenance_page('c147_2022_main_00129','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00130','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c147_2022_main_00130','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_147_2022',130,pages([15])).
contract_provenance('c147_2022_main_00130','doc_ocs_147_2022',paragraphs([130])).
contract_provenance_page('c147_2022_main_00130','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00131','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c147_2022_main_00131','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_147_2022',131,pages([15])).
contract_provenance('c147_2022_main_00131','doc_ocs_147_2022',paragraphs([131])).
contract_provenance_page('c147_2022_main_00131','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c147_2022_main_00132','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_147_2022',132,pages([15])).
contract_provenance('c147_2022_main_00132','doc_ocs_147_2022',paragraphs([132])).
contract_provenance_page('c147_2022_main_00132','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c147_2022_main_00133','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_147_2022',133,pages([15])).
contract_provenance('c147_2022_main_00133','doc_ocs_147_2022',paragraphs([133])).
contract_provenance_page('c147_2022_main_00133','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c147_2022_main_00134','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_147_2022',134,pages([15])).
contract_provenance('c147_2022_main_00134','doc_ocs_147_2022',paragraphs([134])).
contract_provenance_page('c147_2022_main_00134','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c147_2022_main_00135','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_147_2022',135,pages([15])).
contract_provenance('c147_2022_main_00135','doc_ocs_147_2022',paragraphs([135])).
contract_provenance_page('c147_2022_main_00135','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c147_2022_main_00136','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_147_2022',136,pages([15])).
contract_provenance('c147_2022_main_00136','doc_ocs_147_2022',paragraphs([136])).
contract_provenance_page('c147_2022_main_00136','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c147_2022_main_00137','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_147_2022',137,pages([16])).
contract_provenance('c147_2022_main_00137','doc_ocs_147_2022',paragraphs([137])).
contract_provenance_page('c147_2022_main_00137','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c147_2022_main_00138','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_147_2022',138,pages([16])).
contract_provenance('c147_2022_main_00138','doc_ocs_147_2022',paragraphs([138])).
contract_provenance_page('c147_2022_main_00138','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c147_2022_main_00139','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_147_2022',139,pages([16])).
contract_provenance('c147_2022_main_00139','doc_ocs_147_2022',paragraphs([139])).
contract_provenance_page('c147_2022_main_00139','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c147_2022_main_00140','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_147_2022',140,pages([16])).
contract_provenance('c147_2022_main_00140','doc_ocs_147_2022',paragraphs([140])).
contract_provenance_page('c147_2022_main_00140','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00141','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c147_2022_main_00141','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',141,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_147_2022',141,pages([16])).
contract_provenance('c147_2022_main_00141','doc_ocs_147_2022',paragraphs([141])).
contract_provenance_page('c147_2022_main_00141','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00142','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c147_2022_main_00142','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',142,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_147_2022',142,pages([16])).
contract_provenance('c147_2022_main_00142','doc_ocs_147_2022',paragraphs([142])).
contract_provenance_page('c147_2022_main_00142','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00143','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c147_2022_main_00143','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',143,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_147_2022',143,pages([16])).
contract_provenance('c147_2022_main_00143','doc_ocs_147_2022',paragraphs([143])).
contract_provenance_page('c147_2022_main_00143','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00144','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c147_2022_main_00144','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',144,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_147_2022',144,pages([16])).
contract_provenance('c147_2022_main_00144','doc_ocs_147_2022',paragraphs([144])).
contract_provenance_page('c147_2022_main_00144','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00145','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c147_2022_main_00145','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',145,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_147_2022',145,pages([16])).
contract_provenance('c147_2022_main_00145','doc_ocs_147_2022',paragraphs([145])).
contract_provenance_page('c147_2022_main_00145','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00146','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos').
clause_of('c147_2022_main_00146','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',146,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos').
contract_source_location('doc_ocs_147_2022',146,pages([16])).
contract_provenance('c147_2022_main_00146','doc_ocs_147_2022',paragraphs([146])).
contract_provenance_page('c147_2022_main_00146','doc_ocs_147_2022',pages([16])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00147','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c147_2022_main_00147','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',147,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_147_2022',147,pages([17])).
contract_provenance('c147_2022_main_00147','doc_ocs_147_2022',paragraphs([147])).
contract_provenance_page('c147_2022_main_00147','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00148','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c147_2022_main_00148','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',148,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_147_2022',148,pages([17])).
contract_provenance('c147_2022_main_00148','doc_ocs_147_2022',paragraphs([148])).
contract_provenance_page('c147_2022_main_00148','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00149','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c147_2022_main_00149','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',149,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_147_2022',149,pages([17])).
contract_provenance('c147_2022_main_00149','doc_ocs_147_2022',paragraphs([149])).
contract_provenance_page('c147_2022_main_00149','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00150','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c147_2022_main_00150','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',150,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_147_2022',150,pages([17])).
contract_provenance('c147_2022_main_00150','doc_ocs_147_2022',paragraphs([150])).
contract_provenance_page('c147_2022_main_00150','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00151','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c147_2022_main_00151','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',151,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_147_2022',151,pages([17])).
contract_provenance('c147_2022_main_00151','doc_ocs_147_2022',paragraphs([151])).
contract_provenance_page('c147_2022_main_00151','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00152','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c147_2022_main_00152','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',152,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_147_2022',152,pages([17])).
contract_provenance('c147_2022_main_00152','doc_ocs_147_2022',paragraphs([152])).
contract_provenance_page('c147_2022_main_00152','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00153','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das').
clause_of('c147_2022_main_00153','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',153,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das').
contract_source_location('doc_ocs_147_2022',153,pages([17])).
contract_provenance('c147_2022_main_00153','doc_ocs_147_2022',paragraphs([153])).
contract_provenance_page('c147_2022_main_00153','doc_ocs_147_2022',pages([17])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00154','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c147_2022_main_00154','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',154,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_147_2022',154,pages([18])).
contract_provenance('c147_2022_main_00154','doc_ocs_147_2022',paragraphs([154])).
contract_provenance_page('c147_2022_main_00154','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00155','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c147_2022_main_00155','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',155,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_147_2022',155,pages([18])).
contract_provenance('c147_2022_main_00155','doc_ocs_147_2022',paragraphs([155])).
contract_provenance_page('c147_2022_main_00155','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c147_2022_main_00156','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_147_2022',156,pages([18])).
contract_provenance('c147_2022_main_00156','doc_ocs_147_2022',paragraphs([156])).
contract_provenance_page('c147_2022_main_00156','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c147_2022_main_00157','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_147_2022',157,pages([18])).
contract_provenance('c147_2022_main_00157','doc_ocs_147_2022',paragraphs([157])).
contract_provenance_page('c147_2022_main_00157','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c147_2022_main_00158','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_147_2022',158,pages([18])).
contract_provenance('c147_2022_main_00158','doc_ocs_147_2022',paragraphs([158])).
contract_provenance_page('c147_2022_main_00158','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00159','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função de coordenadora;').
clause_of('c147_2022_main_00159','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',159,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função de coordenadora;').
contract_source_location('doc_ocs_147_2022',159,pages([18])).
contract_provenance('c147_2022_main_00159','doc_ocs_147_2022',paragraphs([159])).
contract_provenance_page('c147_2022_main_00159','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00160','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c147_2022_main_00160','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',160,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_147_2022',160,pages([18])).
contract_provenance('c147_2022_main_00160','doc_ocs_147_2022',paragraphs([160])).
contract_provenance_page('c147_2022_main_00160','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00161','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto; VI.. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c147_2022_main_00161','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',161,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto; VI.. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_147_2022',161,pages([18])).
contract_provenance('c147_2022_main_00161','doc_ocs_147_2022',paragraphs([161])).
contract_provenance_page('c147_2022_main_00161','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00162','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c147_2022_main_00162','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',162,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_147_2022',162,pages([18])).
contract_provenance('c147_2022_main_00162','doc_ocs_147_2022',paragraphs([162])).
contract_provenance_page('c147_2022_main_00162','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00163','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c147_2022_main_00163','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',163,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_147_2022',163,pages([18])).
contract_provenance('c147_2022_main_00163','doc_ocs_147_2022',paragraphs([163])).
contract_provenance_page('c147_2022_main_00163','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00164','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c147_2022_main_00164','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',164,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_147_2022',164,pages([19])).
contract_provenance('c147_2022_main_00164','doc_ocs_147_2022',paragraphs([164])).
contract_provenance_page('c147_2022_main_00164','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00165','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c147_2022_main_00165','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',165,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_147_2022',165,pages([19])).
contract_provenance('c147_2022_main_00165','doc_ocs_147_2022',paragraphs([165])).
contract_provenance_page('c147_2022_main_00165','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00166','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c147_2022_main_00166','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',166,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_147_2022',166,pages([19])).
contract_provenance('c147_2022_main_00166','doc_ocs_147_2022',paragraphs([166])).
contract_provenance_page('c147_2022_main_00166','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00167','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO').
clause_of('c147_2022_main_00167','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO').
contract_source_location('doc_ocs_147_2022',167,pages([19])).
contract_provenance('c147_2022_main_00167','doc_ocs_147_2022',paragraphs([167])).
contract_provenance_page('c147_2022_main_00167','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00168','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c147_2022_main_00168','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_147_2022',168,pages([19])).
contract_provenance('c147_2022_main_00168','doc_ocs_147_2022',paragraphs([168])).
contract_provenance_page('c147_2022_main_00168','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00169','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c147_2022_main_00169','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_147_2022',169,pages([19])).
contract_provenance('c147_2022_main_00169','doc_ocs_147_2022',paragraphs([169])).
contract_provenance_page('c147_2022_main_00169','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00170','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c147_2022_main_00170','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_147_2022',170,pages([19])).
contract_provenance('c147_2022_main_00170','doc_ocs_147_2022',paragraphs([170])).
contract_provenance_page('c147_2022_main_00170','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00171','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c147_2022_main_00171','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_147_2022',171,pages([19])).
contract_provenance('c147_2022_main_00171','doc_ocs_147_2022',paragraphs([171])).
contract_provenance_page('c147_2022_main_00171','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00172','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela').
clause_of('c147_2022_main_00172','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',172,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela').
contract_source_location('doc_ocs_147_2022',172,pages([19])).
contract_provenance('c147_2022_main_00172','doc_ocs_147_2022',paragraphs([172])).
contract_provenance_page('c147_2022_main_00172','doc_ocs_147_2022',pages([19])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00173','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c147_2022_main_00173','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',173,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_147_2022',173,pages([20])).
contract_provenance('c147_2022_main_00173','doc_ocs_147_2022',paragraphs([173])).
contract_provenance_page('c147_2022_main_00173','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00174','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
clause_of('c147_2022_main_00174','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',174,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_147_2022',174,pages([20])).
contract_provenance('c147_2022_main_00174','doc_ocs_147_2022',paragraphs([174])).
contract_provenance_page('c147_2022_main_00174','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00175','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c147_2022_main_00175','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',175,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_147_2022',175,pages([20])).
contract_provenance('c147_2022_main_00175','doc_ocs_147_2022',paragraphs([175])).
contract_provenance_page('c147_2022_main_00175','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00176','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c147_2022_main_00176','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',176,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_147_2022',176,pages([20])).
contract_provenance('c147_2022_main_00176','doc_ocs_147_2022',paragraphs([176])).
contract_provenance_page('c147_2022_main_00176','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00177','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto Caso o CONTRATADO opte por subcontratar o serviço de treinamento, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c147_2022_main_00177','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',177,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto Caso o CONTRATADO opte por subcontratar o serviço de treinamento, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_147_2022',177,pages([20])).
contract_provenance('c147_2022_main_00177','doc_ocs_147_2022',paragraphs([177])).
contract_provenance_page('c147_2022_main_00177','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00178','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c147_2022_main_00178','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',178,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_147_2022',178,pages([20])).
contract_provenance('c147_2022_main_00178','doc_ocs_147_2022',paragraphs([178])).
contract_provenance_page('c147_2022_main_00178','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c147_2022_main_00179','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_147_2022',179,pages([20])).
contract_provenance('c147_2022_main_00179','doc_ocs_147_2022',paragraphs([179])).
contract_provenance_page('c147_2022_main_00179','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c147_2022_main_00180','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_147_2022',180,pages([20])).
contract_provenance('c147_2022_main_00180','doc_ocs_147_2022',paragraphs([180])).
contract_provenance_page('c147_2022_main_00180','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c147_2022_main_00181','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_147_2022',181,pages([20])).
contract_provenance('c147_2022_main_00181','doc_ocs_147_2022',paragraphs([181])).
contract_provenance_page('c147_2022_main_00181','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c147_2022_main_00182','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_147_2022',182,pages([20])).
contract_provenance('c147_2022_main_00182','doc_ocs_147_2022',paragraphs([182])).
contract_provenance_page('c147_2022_main_00182','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00183','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c147_2022_main_00183','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',183,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_147_2022',183,pages([20])).
contract_provenance('c147_2022_main_00183','doc_ocs_147_2022',paragraphs([183])).
contract_provenance_page('c147_2022_main_00183','doc_ocs_147_2022',pages([20])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00184','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c147_2022_main_00184','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',184,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_147_2022',184,pages([21])).
contract_provenance('c147_2022_main_00184','doc_ocs_147_2022',paragraphs([184])).
contract_provenance_page('c147_2022_main_00184','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00185','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c147_2022_main_00185','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',185,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_147_2022',185,pages([21])).
contract_provenance('c147_2022_main_00185','doc_ocs_147_2022',paragraphs([185])).
contract_provenance_page('c147_2022_main_00185','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00186','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c147_2022_main_00186','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',186,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_147_2022',186,pages([21])).
contract_provenance('c147_2022_main_00186','doc_ocs_147_2022',paragraphs([186])).
contract_provenance_page('c147_2022_main_00186','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00187','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c147_2022_main_00187','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',187,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_147_2022',187,pages([21])).
contract_provenance('c147_2022_main_00187','doc_ocs_147_2022',paragraphs([187])).
contract_provenance_page('c147_2022_main_00187','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00188','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c147_2022_main_00188','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',188,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_147_2022',188,pages([21])).
contract_provenance('c147_2022_main_00188','doc_ocs_147_2022',paragraphs([188])).
contract_provenance_page('c147_2022_main_00188','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00189','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c147_2022_main_00189','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',189,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_147_2022',189,pages([21])).
contract_provenance('c147_2022_main_00189','doc_ocs_147_2022',paragraphs([189])).
contract_provenance_page('c147_2022_main_00189','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00190','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c147_2022_main_00190','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',190,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_147_2022',190,pages([21])).
contract_provenance('c147_2022_main_00190','doc_ocs_147_2022',paragraphs([190])).
contract_provenance_page('c147_2022_main_00190','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00191','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c147_2022_main_00191','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',191,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_147_2022',191,pages([21])).
contract_provenance('c147_2022_main_00191','doc_ocs_147_2022',paragraphs([191])).
contract_provenance_page('c147_2022_main_00191','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00192','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c147_2022_main_00192','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',192,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_147_2022',192,pages([21])).
contract_provenance('c147_2022_main_00192','doc_ocs_147_2022',paragraphs([192])).
contract_provenance_page('c147_2022_main_00192','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00193','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c147_2022_main_00193','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',193,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_147_2022',193,pages([21])).
contract_provenance('c147_2022_main_00193','doc_ocs_147_2022',paragraphs([193])).
contract_provenance_page('c147_2022_main_00193','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00194','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c147_2022_main_00194','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',194,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_147_2022',194,pages([21])).
contract_provenance('c147_2022_main_00194','doc_ocs_147_2022',paragraphs([194])).
contract_provenance_page('c147_2022_main_00194','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00195','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c147_2022_main_00195','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',195,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_147_2022',195,pages([21])).
contract_provenance('c147_2022_main_00195','doc_ocs_147_2022',paragraphs([195])).
contract_provenance_page('c147_2022_main_00195','doc_ocs_147_2022',pages([21])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00196','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c147_2022_main_00196','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',196,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_147_2022',196,pages([22])).
contract_provenance('c147_2022_main_00196','doc_ocs_147_2022',paragraphs([196])).
contract_provenance_page('c147_2022_main_00196','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00197','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c147_2022_main_00197','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',197,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_147_2022',197,pages([22])).
contract_provenance('c147_2022_main_00197','doc_ocs_147_2022',paragraphs([197])).
contract_provenance_page('c147_2022_main_00197','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00198','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c147_2022_main_00198','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',198,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_147_2022',198,pages([22])).
contract_provenance('c147_2022_main_00198','doc_ocs_147_2022',paragraphs([198])).
contract_provenance_page('c147_2022_main_00198','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00199','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c147_2022_main_00199','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',199,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_147_2022',199,pages([22])).
contract_provenance('c147_2022_main_00199','doc_ocs_147_2022',paragraphs([199])).
contract_provenance_page('c147_2022_main_00199','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c147_2022_main_00200','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_147_2022',200,pages([22])).
contract_provenance('c147_2022_main_00200','doc_ocs_147_2022',paragraphs([200])).
contract_provenance_page('c147_2022_main_00200','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c147_2022_main_00201','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_147_2022',201,pages([22])).
contract_provenance('c147_2022_main_00201','doc_ocs_147_2022',paragraphs([201])).
contract_provenance_page('c147_2022_main_00201','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c147_2022_main_00202','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_147_2022',202,pages([22])).
contract_provenance('c147_2022_main_00202','doc_ocs_147_2022',paragraphs([202])).
contract_provenance_page('c147_2022_main_00202','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c147_2022_main_00203','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_147_2022',203,pages([22])).
contract_provenance('c147_2022_main_00203','doc_ocs_147_2022',paragraphs([203])).
contract_provenance_page('c147_2022_main_00203','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00204','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c147_2022_main_00204','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',204,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_147_2022',204,pages([22])).
contract_provenance('c147_2022_main_00204','doc_ocs_147_2022',paragraphs([204])).
contract_provenance_page('c147_2022_main_00204','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00205','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c147_2022_main_00205','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',205,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_147_2022',205,pages([22])).
contract_provenance('c147_2022_main_00205','doc_ocs_147_2022',paragraphs([205])).
contract_provenance_page('c147_2022_main_00205','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00206','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c147_2022_main_00206','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',206,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_147_2022',206,pages([22])).
contract_provenance('c147_2022_main_00206','doc_ocs_147_2022',paragraphs([206])).
contract_provenance_page('c147_2022_main_00206','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00207','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato').
clause_of('c147_2022_main_00207','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',207,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato').
contract_source_location('doc_ocs_147_2022',207,pages([22])).
contract_provenance('c147_2022_main_00207','doc_ocs_147_2022',paragraphs([207])).
contract_provenance_page('c147_2022_main_00207','doc_ocs_147_2022',pages([22])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00208','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c147_2022_main_00208','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',208,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_147_2022',208,pages([23])).
contract_provenance('c147_2022_main_00208','doc_ocs_147_2022',paragraphs([208])).
contract_provenance_page('c147_2022_main_00208','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00209','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c147_2022_main_00209','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',209,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_147_2022',209,pages([23])).
contract_provenance('c147_2022_main_00209','doc_ocs_147_2022',paragraphs([209])).
contract_provenance_page('c147_2022_main_00209','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00210','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c147_2022_main_00210','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',210,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_147_2022',210,pages([23])).
contract_provenance('c147_2022_main_00210','doc_ocs_147_2022',paragraphs([210])).
contract_provenance_page('c147_2022_main_00210','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00211','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c147_2022_main_00211','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',211,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_147_2022',211,pages([23])).
contract_provenance('c147_2022_main_00211','doc_ocs_147_2022',paragraphs([211])).
contract_provenance_page('c147_2022_main_00211','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00212','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c147_2022_main_00212','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',212,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_147_2022',212,pages([23])).
contract_provenance('c147_2022_main_00212','doc_ocs_147_2022',paragraphs([212])).
contract_provenance_page('c147_2022_main_00212','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00213','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c147_2022_main_00213','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',213,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_147_2022',213,pages([23])).
contract_provenance('c147_2022_main_00213','doc_ocs_147_2022',paragraphs([213])).
contract_provenance_page('c147_2022_main_00213','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00214','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c147_2022_main_00214','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',214,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_147_2022',214,pages([23])).
contract_provenance('c147_2022_main_00214','doc_ocs_147_2022',paragraphs([214])).
contract_provenance_page('c147_2022_main_00214','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00215','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c147_2022_main_00215','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',215,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_147_2022',215,pages([23])).
contract_provenance('c147_2022_main_00215','doc_ocs_147_2022',paragraphs([215])).
contract_provenance_page('c147_2022_main_00215','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00216','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c147_2022_main_00216','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',216,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_147_2022',216,pages([23])).
contract_provenance('c147_2022_main_00216','doc_ocs_147_2022',paragraphs([216])).
contract_provenance_page('c147_2022_main_00216','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00217','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato:').
clause_of('c147_2022_main_00217','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',217,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato:').
contract_source_location('doc_ocs_147_2022',217,pages([23])).
contract_provenance('c147_2022_main_00217','doc_ocs_147_2022',paragraphs([217])).
contract_provenance_page('c147_2022_main_00217','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00218','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c147_2022_main_00218','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',218,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_147_2022',218,pages([23])).
contract_provenance('c147_2022_main_00218','doc_ocs_147_2022',paragraphs([218])).
contract_provenance_page('c147_2022_main_00218','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00219','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c147_2022_main_00219','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',219,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_147_2022',219,pages([23])).
contract_provenance('c147_2022_main_00219','doc_ocs_147_2022',paragraphs([219])).
contract_provenance_page('c147_2022_main_00219','doc_ocs_147_2022',pages([23])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00220','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c147_2022_main_00220','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',220,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_147_2022',220,pages([24])).
contract_provenance('c147_2022_main_00220','doc_ocs_147_2022',paragraphs([220])).
contract_provenance_page('c147_2022_main_00220','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00221','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c147_2022_main_00221','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',221,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_147_2022',221,pages([24])).
contract_provenance('c147_2022_main_00221','doc_ocs_147_2022',paragraphs([221])).
contract_provenance_page('c147_2022_main_00221','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00222','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c147_2022_main_00222','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',222,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_147_2022',222,pages([24])).
contract_provenance('c147_2022_main_00222','doc_ocs_147_2022',paragraphs([222])).
contract_provenance_page('c147_2022_main_00222','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00223','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo.').
clause_of('c147_2022_main_00223','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',223,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo.').
contract_source_location('doc_ocs_147_2022',223,pages([24])).
contract_provenance('c147_2022_main_00223','doc_ocs_147_2022',paragraphs([223])).
contract_provenance_page('c147_2022_main_00223','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00224','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','FERNANDO Assinado de forma digital DIOGO MORENO Assinado de forma digital PASSERI por FERNANDO PASSERI por DIOGO MORENO LAVRADO:00486757765 PEREIRA PEREIRA LAVRADO:004867 Dados: 2022.07.01 GOMES:09278449 GOMES:09278449741 Dados: 2022.07.01 11:45:11 57765 15:03:13 -03''00'' _____________________________________________________________________ -03''00'' BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES WILLIAM Assinado de forma digital por WILLIAM Assinado de forma digital por MARIA DE MARIA DE SERGIO LUIZ DE SERGIO LUIZ DE JESUS:2744213 Dados: 2022.06.29 JESUS:27442136672 LIMA:00061578665 LIMA:00061578665 Dados: 2022.06.30 14:38:49 -03''00'' 6672 06:28:37 -03''00'' _____________________________________________________________________ ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
clause_of('c147_2022_main_00224','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',224,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','FERNANDO Assinado de forma digital DIOGO MORENO Assinado de forma digital PASSERI por FERNANDO PASSERI por DIOGO MORENO LAVRADO:00486757765 PEREIRA PEREIRA LAVRADO:004867 Dados: 2022.07.01 GOMES:09278449 GOMES:09278449741 Dados: 2022.07.01 11:45:11 57765 15:03:13 -03''00'' _____________________________________________________________________ -03''00'' BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES WILLIAM Assinado de forma digital por WILLIAM Assinado de forma digital por MARIA DE MARIA DE SERGIO LUIZ DE SERGIO LUIZ DE JESUS:2744213 Dados: 2022.06.29 JESUS:27442136672 LIMA:00061578665 LIMA:00061578665 Dados: 2022.06.30 14:38:49 -03''00'' 6672 06:28:37 -03''00'' _____________________________________________________________________ ALCTEL TELECOMUNICACOES E INFORMATICA LTDA').
contract_source_location('doc_ocs_147_2022',224,pages([24])).
contract_provenance('c147_2022_main_00224','doc_ocs_147_2022',paragraphs([224])).
contract_provenance_page('c147_2022_main_00224','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_main_00225','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: Assinado Digitalmente Dados: 2022.06.28 2022.07.01 Assinado digitalmente por Por Felipe Mello 13:45:05 -03''00'' 17:33:35 -03''00'' Bruno Calvão de Abreu _________________________________ _________________________________ Nome/CPF: Nome/CPF:').
clause_of('c147_2022_main_00225','contrato_ocs_147_2022').
contract_source_unit('doc_ocs_147_2022',225,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: Assinado Digitalmente Dados: 2022.06.28 2022.07.01 Assinado digitalmente por Por Felipe Mello 13:45:05 -03''00'' 17:33:35 -03''00'' Bruno Calvão de Abreu _________________________________ _________________________________ Nome/CPF: Nome/CPF:').
contract_source_location('doc_ocs_147_2022',225,pages([24])).
contract_provenance('c147_2022_main_00225','doc_ocs_147_2022',paragraphs([225])).
contract_provenance_page('c147_2022_main_00225','doc_ocs_147_2022',pages([24])).
contract_clause('contrato_ocs_147_2022','c147_2022_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c147_2022_et_00001','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_147_2022',1,'pagina_25').
et_source_location('et_ocs_147_2022',1,pages([25])).
et_specification('et_ocs_147_2022',1,'voip_sbc_recording_and_billing_services','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c147_2022_et_00001','et_ocs_147_2022',paragraphs([1])).
et_provenance_page('c147_2022_et_00001','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00001','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00002','Preambulo','1) OBJETO').
clause_of('c147_2022_et_00002','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',2,'1) OBJETO').
et_source_item('et_ocs_147_2022',2,'pagina_25').
et_source_location('et_ocs_147_2022',2,pages([25])).
et_specification('et_ocs_147_2022',2,'voip_sbc_recording_and_billing_services','documented_item','1) OBJETO').
et_provenance('c147_2022_et_00002','et_ocs_147_2022',paragraphs([2])).
et_provenance_page('c147_2022_et_00002','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00002','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00003','ET 1.1','1.1. Contratação de serviços complementares de telefonia VoIP para integração ao Microsoft Teams (componente da solução Microsoft 365), incluindo serviços de implantação e treinamento. 2) ESPECIFICAÇÃO DO OBJETO').
clause_of('c147_2022_et_00003','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',3,'1.1. Contratação de serviços complementares de telefonia VoIP para integração ao Microsoft Teams (componente da solução Microsoft 365), incluindo serviços de implantação e treinamento. 2) ESPECIFICAÇÃO DO OBJETO').
et_source_item('et_ocs_147_2022',3,'1.1').
et_source_location('et_ocs_147_2022',3,pages([25])).
et_specification('et_ocs_147_2022',3,'voip_sbc_recording_and_billing_services','documented_item','1.1. Contratação de serviços complementares de telefonia VoIP para integração ao Microsoft Teams (componente da solução Microsoft 365), incluindo serviços de implantação e treinamento. 2) ESPECIFICAÇÃO DO OBJETO').
et_provenance('c147_2022_et_00003','et_ocs_147_2022',paragraphs([3])).
et_provenance_page('c147_2022_et_00003','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00003','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00004','ET 2.1','2.1. O objeto é composto pelos serviços listados abaixo:').
clause_of('c147_2022_et_00004','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',4,'2.1. O objeto é composto pelos serviços listados abaixo:').
et_source_item('et_ocs_147_2022',4,'2.1').
et_source_location('et_ocs_147_2022',4,pages([25])).
et_specification('et_ocs_147_2022',4,'voip_sbc_recording_and_billing_services','documented_item','2.1. O objeto é composto pelos serviços listados abaixo:').
et_provenance('c147_2022_et_00004','et_ocs_147_2022',paragraphs([4])).
et_provenance_page('c147_2022_et_00004','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00004','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00005','ET 2.1.1','2.1.1. Session Border Controller (SBC).').
clause_of('c147_2022_et_00005','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',5,'2.1.1. Session Border Controller (SBC).').
et_source_item('et_ocs_147_2022',5,'2.1.1').
et_source_location('et_ocs_147_2022',5,pages([25])).
et_specification('et_ocs_147_2022',5,'voip_sbc_recording_and_billing_services','documented_item','2.1.1. Session Border Controller (SBC).').
et_provenance('c147_2022_et_00005','et_ocs_147_2022',paragraphs([5])).
et_provenance_page('c147_2022_et_00005','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00005','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00006','ET 2.1.2','2.1.2. Gravação.').
clause_of('c147_2022_et_00006','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',6,'2.1.2. Gravação.').
et_source_item('et_ocs_147_2022',6,'2.1.2').
et_source_location('et_ocs_147_2022',6,pages([25])).
et_specification('et_ocs_147_2022',6,'voip_sbc_recording_and_billing_services','documented_item','2.1.2. Gravação.').
et_provenance('c147_2022_et_00006','et_ocs_147_2022',paragraphs([6])).
et_provenance_page('c147_2022_et_00006','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00006','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00007','ET 2.1.3','2.1.3. Tarifação.').
clause_of('c147_2022_et_00007','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',7,'2.1.3. Tarifação.').
et_source_item('et_ocs_147_2022',7,'2.1.3').
et_source_location('et_ocs_147_2022',7,pages([25])).
et_specification('et_ocs_147_2022',7,'voip_sbc_recording_and_billing_services','documented_item','2.1.3. Tarifação.').
et_provenance('c147_2022_et_00007','et_ocs_147_2022',paragraphs([7])).
et_provenance_page('c147_2022_et_00007','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00007','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00008','ET 2.1.4','2.1.4. Implantação.').
clause_of('c147_2022_et_00008','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',8,'2.1.4. Implantação.').
et_source_item('et_ocs_147_2022',8,'2.1.4').
et_source_location('et_ocs_147_2022',8,pages([25])).
et_specification('et_ocs_147_2022',8,'voip_sbc_recording_and_billing_services','documented_item','2.1.4. Implantação.').
et_provenance('c147_2022_et_00008','et_ocs_147_2022',paragraphs([8])).
et_provenance_page('c147_2022_et_00008','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00008','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00009','ET 2.1.5','2.1.5. Treinamento.').
clause_of('c147_2022_et_00009','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',9,'2.1.5. Treinamento.').
et_source_item('et_ocs_147_2022',9,'2.1.5').
et_source_location('et_ocs_147_2022',9,pages([25])).
et_specification('et_ocs_147_2022',9,'voip_sbc_recording_and_billing_services','documented_item','2.1.5. Treinamento.').
et_provenance('c147_2022_et_00009','et_ocs_147_2022',paragraphs([9])).
et_provenance_page('c147_2022_et_00009','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00009','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00010','ET 2.2','2.2. REQUISITOS FUNCIONAIS').
clause_of('c147_2022_et_00010','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',10,'2.2. REQUISITOS FUNCIONAIS').
et_source_item('et_ocs_147_2022',10,'2.2').
et_source_location('et_ocs_147_2022',10,pages([25])).
et_specification('et_ocs_147_2022',10,'voip_sbc_recording_and_billing_services','documented_item','2.2. REQUISITOS FUNCIONAIS').
et_provenance('c147_2022_et_00010','et_ocs_147_2022',paragraphs([10])).
et_provenance_page('c147_2022_et_00010','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00010','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00011','ET 2.2.1','2.2.1. Informações do ambiente virtual do BNDES:').
clause_of('c147_2022_et_00011','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',11,'2.2.1. Informações do ambiente virtual do BNDES:').
et_source_item('et_ocs_147_2022',11,'2.2.1').
et_source_location('et_ocs_147_2022',11,pages([25])).
et_specification('et_ocs_147_2022',11,'voip_sbc_recording_and_billing_services','documented_item','2.2.1. Informações do ambiente virtual do BNDES:').
et_provenance('c147_2022_et_00011','et_ocs_147_2022',paragraphs([11])).
et_provenance_page('c147_2022_et_00011','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00011','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00012','ET 2.2.1.1','2.2.1.1. Todos os componentes virtuais da solução deverão:').
clause_of('c147_2022_et_00012','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',12,'2.2.1.1. Todos os componentes virtuais da solução deverão:').
et_source_item('et_ocs_147_2022',12,'2.2.1.1').
et_source_location('et_ocs_147_2022',12,pages([25])).
et_specification('et_ocs_147_2022',12,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.1. Todos os componentes virtuais da solução deverão:').
et_provenance('c147_2022_et_00012','et_ocs_147_2022',paragraphs([12])).
et_provenance_page('c147_2022_et_00012','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00012','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00013','ET 2.2.1.1.1','2.2.1.1.1. respeitar, individualmente, as características do ambiente de virtualização do BNDES.').
clause_of('c147_2022_et_00013','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',13,'2.2.1.1.1. respeitar, individualmente, as características do ambiente de virtualização do BNDES.').
et_source_item('et_ocs_147_2022',13,'2.2.1.1.1').
et_source_location('et_ocs_147_2022',13,pages([25])).
et_specification('et_ocs_147_2022',13,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.1.1. respeitar, individualmente, as características do ambiente de virtualização do BNDES.').
et_provenance('c147_2022_et_00013','et_ocs_147_2022',paragraphs([13])).
et_provenance_page('c147_2022_et_00013','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00013','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00014','ET 2.2.1.1.2','2.2.1.1.2. ser compatíveis com servidores de uso geral, com sistema de virtualização VMWare ESXi 6.5 e superior.').
clause_of('c147_2022_et_00014','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',14,'2.2.1.1.2. ser compatíveis com servidores de uso geral, com sistema de virtualização VMWare ESXi 6.5 e superior.').
et_source_item('et_ocs_147_2022',14,'2.2.1.1.2').
et_source_location('et_ocs_147_2022',14,pages([25])).
et_specification('et_ocs_147_2022',14,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.1.2. ser compatíveis com servidores de uso geral, com sistema de virtualização VMWare ESXi 6.5 e superior.').
et_provenance('c147_2022_et_00014','et_ocs_147_2022',paragraphs([14])).
et_provenance_page('c147_2022_et_00014','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00014','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00015','ET 2.2.1.1.3','2.2.1.1.3. vir acompanhado de todos os itens de software dimensionados para atender a capacidade e desempenho dimensionados em acordo com os requisitos destas especificações técnicas.').
clause_of('c147_2022_et_00015','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',15,'2.2.1.1.3. vir acompanhado de todos os itens de software dimensionados para atender a capacidade e desempenho dimensionados em acordo com os requisitos destas especificações técnicas.').
et_source_item('et_ocs_147_2022',15,'2.2.1.1.3').
et_source_location('et_ocs_147_2022',15,pages([25])).
et_specification('et_ocs_147_2022',15,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.1.3. vir acompanhado de todos os itens de software dimensionados para atender a capacidade e desempenho dimensionados em acordo com os requisitos destas especificações técnicas.').
et_provenance('c147_2022_et_00015','et_ocs_147_2022',paragraphs([15])).
et_provenance_page('c147_2022_et_00015','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00015','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00016','ET 2.2.1.2','2.2.1.2. O BNDES disponibilizará hosts virtuais para hospedagem dos componentes da solução, que deverá respeitar os seguintes limites de recurso:').
clause_of('c147_2022_et_00016','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',16,'2.2.1.2. O BNDES disponibilizará hosts virtuais para hospedagem dos componentes da solução, que deverá respeitar os seguintes limites de recurso:').
et_source_item('et_ocs_147_2022',16,'2.2.1.2').
et_source_location('et_ocs_147_2022',16,pages([25])).
et_specification('et_ocs_147_2022',16,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.2. O BNDES disponibilizará hosts virtuais para hospedagem dos componentes da solução, que deverá respeitar os seguintes limites de recurso:').
et_provenance('c147_2022_et_00016','et_ocs_147_2022',paragraphs([16])).
et_provenance_page('c147_2022_et_00016','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00016','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00017','ET 2.2.1.2.1','2.2.1.2.1. Datacenter Principal e Alternativo no Rio de Janeiro: • Processadores Lógicos: 24 vCPU • Memória: 200 GB • Armazenamento disponível: 4 TB').
clause_of('c147_2022_et_00017','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',17,'2.2.1.2.1. Datacenter Principal e Alternativo no Rio de Janeiro: • Processadores Lógicos: 24 vCPU • Memória: 200 GB • Armazenamento disponível: 4 TB').
et_source_item('et_ocs_147_2022',17,'2.2.1.2.1').
et_source_location('et_ocs_147_2022',17,pages([25])).
et_specification('et_ocs_147_2022',17,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.2.1. Datacenter Principal e Alternativo no Rio de Janeiro: • Processadores Lógicos: 24 vCPU • Memória: 200 GB • Armazenamento disponível: 4 TB').
et_provenance('c147_2022_et_00017','et_ocs_147_2022',paragraphs([17])).
et_provenance_page('c147_2022_et_00017','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00017','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00018','ET 2.2.1.2.2','2.2.1.2.2. Escritórios regionais (São Paulo, Brasília e Recife): • Processadores Lógicos: 4 vCPU • Memória: 20 GB • Armazenamento disponível: 100 GB').
clause_of('c147_2022_et_00018','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',18,'2.2.1.2.2. Escritórios regionais (São Paulo, Brasília e Recife): • Processadores Lógicos: 4 vCPU • Memória: 20 GB • Armazenamento disponível: 100 GB').
et_source_item('et_ocs_147_2022',18,'2.2.1.2.2').
et_source_location('et_ocs_147_2022',18,pages([25])).
et_specification('et_ocs_147_2022',18,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.2.2. Escritórios regionais (São Paulo, Brasília e Recife): • Processadores Lógicos: 4 vCPU • Memória: 20 GB • Armazenamento disponível: 100 GB').
et_provenance('c147_2022_et_00018','et_ocs_147_2022',paragraphs([18])).
et_provenance_page('c147_2022_et_00018','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_et_00018','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00019','ET 2.2.1.3','2.2.1.3. No Rio de Janeiro, a solução poderá ser movimentada entre os Datacenters a crité- rio do BNDES.').
clause_of('c147_2022_et_00019','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',19,'2.2.1.3. No Rio de Janeiro, a solução poderá ser movimentada entre os Datacenters a crité- rio do BNDES.').
et_source_item('et_ocs_147_2022',19,'2.2.1.3').
et_source_location('et_ocs_147_2022',19,pages([26])).
et_specification('et_ocs_147_2022',19,'voip_sbc_recording_and_billing_services','documented_item','2.2.1.3. No Rio de Janeiro, a solução poderá ser movimentada entre os Datacenters a crité- rio do BNDES.').
et_provenance('c147_2022_et_00019','et_ocs_147_2022',paragraphs([19])).
et_provenance_page('c147_2022_et_00019','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00019','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00020','ET 2.2.2','2.2.2. SERVIÇO SBC').
clause_of('c147_2022_et_00020','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',20,'2.2.2. SERVIÇO SBC').
et_source_item('et_ocs_147_2022',20,'2.2.2').
et_source_location('et_ocs_147_2022',20,pages([26])).
et_specification('et_ocs_147_2022',20,'voip_sbc_recording_and_billing_services','documented_item','2.2.2. SERVIÇO SBC').
et_provenance('c147_2022_et_00020','et_ocs_147_2022',paragraphs([20])).
et_provenance_page('c147_2022_et_00020','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00020','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00021','ET 2.2.2.1','2.2.2.1. O serviço SBC deverá implementar a integração e o roteamento entre:').
clause_of('c147_2022_et_00021','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',21,'2.2.2.1. O serviço SBC deverá implementar a integração e o roteamento entre:').
et_source_item('et_ocs_147_2022',21,'2.2.2.1').
et_source_location('et_ocs_147_2022',21,pages([26])).
et_specification('et_ocs_147_2022',21,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1. O serviço SBC deverá implementar a integração e o roteamento entre:').
et_provenance('c147_2022_et_00021','et_ocs_147_2022',paragraphs([21])).
et_provenance_page('c147_2022_et_00021','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00021','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00022','ET 2.2.2.1.1','2.2.2.1.1. os sistemas de telefonia corporativa on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
clause_of('c147_2022_et_00022','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',22,'2.2.2.1.1. os sistemas de telefonia corporativa on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
et_source_item('et_ocs_147_2022',22,'2.2.2.1.1').
et_source_location('et_ocs_147_2022',22,pages([26])).
et_specification('et_ocs_147_2022',22,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.1. os sistemas de telefonia corporativa on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
et_provenance('c147_2022_et_00022','et_ocs_147_2022',paragraphs([22])).
et_provenance_page('c147_2022_et_00022','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00022','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00023','ET 2.2.2.1.2','2.2.2.1.2. os entroncamentos com os links do STFC on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
clause_of('c147_2022_et_00023','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',23,'2.2.2.1.2. os entroncamentos com os links do STFC on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
et_source_item('et_ocs_147_2022',23,'2.2.2.1.2').
et_source_location('et_ocs_147_2022',23,pages([26])).
et_specification('et_ocs_147_2022',23,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.2. os entroncamentos com os links do STFC on-premises do BNDES, utilizando o protocolo SIP padrão RFC 3261.').
et_provenance('c147_2022_et_00023','et_ocs_147_2022',paragraphs([23])).
et_provenance_page('c147_2022_et_00023','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00023','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00024','ET 2.2.2.1.3','2.2.2.1.3. os ramais configurados no Phone System do Microsoft Teams, via Direct Routing, na nuvem.').
clause_of('c147_2022_et_00024','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',24,'2.2.2.1.3. os ramais configurados no Phone System do Microsoft Teams, via Direct Routing, na nuvem.').
et_source_item('et_ocs_147_2022',24,'2.2.2.1.3').
et_source_location('et_ocs_147_2022',24,pages([26])).
et_specification('et_ocs_147_2022',24,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.3. os ramais configurados no Phone System do Microsoft Teams, via Direct Routing, na nuvem.').
et_provenance('c147_2022_et_00024','et_ocs_147_2022',paragraphs([24])).
et_provenance_page('c147_2022_et_00024','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00024','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00025','ET 2.2.2.1.4','2.2.2.1.4. A implementação do serviço será feita por meio de cinco equipamentos SBC Direct Routing virtuais, que deverão ser instalados em ambiente virtualizado próprio do BNDES. Esse equipamento deverá: • ser homologado, certificado e listado oficialmente no site da Microsoft1 para as funções de Direct Routing. • suportar a funcionalidade de Media bypass2. • oferecer a funcionalidade de Local Media Optimization3. • suportar arquiteturas de instalação no ambiente de DMZ do BNDES. • suportar, no mínimo, transcodificação de mídia G.711a, G711u, G 729a, G.722. • gerar os bilhetes (CDRs - call detail record) de todas as chamadas que passarem por ele e permitir sua exportação para o serviço de tarifação. • encaminhar os logs do sistema via syslog para servidor de logs remoto. • dispor de ferramenta de depuração SIP que permita visualizar a troca de sinalização e mídia em tempo real com os demais elementos e dispositivos aos quais estiver conectado. • suportar a comunicação segura (cifrada) para sinalização por meio do protocolo TLS. • suportar a comunicação segura (cifrada) para a transmissão de mídia por meio do protocolo SRTP.').
clause_of('c147_2022_et_00025','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',25,'2.2.2.1.4. A implementação do serviço será feita por meio de cinco equipamentos SBC Direct Routing virtuais, que deverão ser instalados em ambiente virtualizado próprio do BNDES. Esse equipamento deverá: • ser homologado, certificado e listado oficialmente no site da Microsoft1 para as funções de Direct Routing. • suportar a funcionalidade de Media bypass2. • oferecer a funcionalidade de Local Media Optimization3. • suportar arquiteturas de instalação no ambiente de DMZ do BNDES. • suportar, no mínimo, transcodificação de mídia G.711a, G711u, G 729a, G.722. • gerar os bilhetes (CDRs - call detail record) de todas as chamadas que passarem por ele e permitir sua exportação para o serviço de tarifação. • encaminhar os logs do sistema via syslog para servidor de logs remoto. • dispor de ferramenta de depuração SIP que permita visualizar a troca de sinalização e mídia em tempo real com os demais elementos e dispositivos aos quais estiver conectado. • suportar a comunicação segura (cifrada) para sinalização por meio do protocolo TLS. • suportar a comunicação segura (cifrada) para a transmissão de mídia por meio do protocolo SRTP.').
et_source_item('et_ocs_147_2022',25,'2.2.2.1.4').
et_source_location('et_ocs_147_2022',25,pages([26])).
et_specification('et_ocs_147_2022',25,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.4. A implementação do serviço será feita por meio de cinco equipamentos SBC Direct Routing virtuais, que deverão ser instalados em ambiente virtualizado próprio do BNDES. Esse equipamento deverá: • ser homologado, certificado e listado oficialmente no site da Microsoft1 para as funções de Direct Routing. • suportar a funcionalidade de Media bypass2. • oferecer a funcionalidade de Local Media Optimization3. • suportar arquiteturas de instalação no ambiente de DMZ do BNDES. • suportar, no mínimo, transcodificação de mídia G.711a, G711u, G 729a, G.722. • gerar os bilhetes (CDRs - call detail record) de todas as chamadas que passarem por ele e permitir sua exportação para o serviço de tarifação. • encaminhar os logs do sistema via syslog para servidor de logs remoto. • dispor de ferramenta de depuração SIP que permita visualizar a troca de sinalização e mídia em tempo real com os demais elementos e dispositivos aos quais estiver conectado. • suportar a comunicação segura (cifrada) para sinalização por meio do protocolo TLS. • suportar a comunicação segura (cifrada) para a transmissão de mídia por meio do protocolo SRTP.').
et_provenance('c147_2022_et_00025','et_ocs_147_2022',paragraphs([25])).
et_provenance_page('c147_2022_et_00025','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00025','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00026','ET 2.2.2.1.5','2.2.2.1.5. O serviço será prestado no Rio de Janeiro e nos escritórios regionais do Banco, em Recife, Brasília e São Paulo.').
clause_of('c147_2022_et_00026','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',26,'2.2.2.1.5. O serviço será prestado no Rio de Janeiro e nos escritórios regionais do Banco, em Recife, Brasília e São Paulo.').
et_source_item('et_ocs_147_2022',26,'2.2.2.1.5').
et_source_location('et_ocs_147_2022',26,pages([26])).
et_specification('et_ocs_147_2022',26,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.5. O serviço será prestado no Rio de Janeiro e nos escritórios regionais do Banco, em Recife, Brasília e São Paulo.').
et_provenance('c147_2022_et_00026','et_ocs_147_2022',paragraphs([26])).
et_provenance_page('c147_2022_et_00026','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00026','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00027','ET 2.2.2.1.6','2.2.2.1.6. No Rio de Janeiro, haverá dois SBCs operando no regime de cluster ativo- passivo, um deles no Datacenter Principal e o outro no Datacenter Alternativo do https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers https://docs.microsoft.com/en-us/microsoftteams/direct-routing-plan-media-bypass https://docs.microsoft.com/en-us/microsoftteams/direct-routing-media-optimization').
clause_of('c147_2022_et_00027','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',27,'2.2.2.1.6. No Rio de Janeiro, haverá dois SBCs operando no regime de cluster ativo- passivo, um deles no Datacenter Principal e o outro no Datacenter Alternativo do https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers https://docs.microsoft.com/en-us/microsoftteams/direct-routing-plan-media-bypass https://docs.microsoft.com/en-us/microsoftteams/direct-routing-media-optimization').
et_source_item('et_ocs_147_2022',27,'2.2.2.1.6').
et_source_location('et_ocs_147_2022',27,pages([26])).
et_specification('et_ocs_147_2022',27,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.6. No Rio de Janeiro, haverá dois SBCs operando no regime de cluster ativo- passivo, um deles no Datacenter Principal e o outro no Datacenter Alternativo do https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers https://docs.microsoft.com/en-us/microsoftteams/direct-routing-plan-media-bypass https://docs.microsoft.com/en-us/microsoftteams/direct-routing-media-optimization').
et_provenance('c147_2022_et_00027','et_ocs_147_2022',paragraphs([27])).
et_provenance_page('c147_2022_et_00027','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_et_00027','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00028','ET 2.2.2.1.6','Banco. Cada um deles deverá ser dimensionado para suportar: • até 600 sessões simultâneas. • pelo menos 15 entroncamentos SIP.').
clause_of('c147_2022_et_00028','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',28,'Banco. Cada um deles deverá ser dimensionado para suportar: • até 600 sessões simultâneas. • pelo menos 15 entroncamentos SIP.').
et_source_item('et_ocs_147_2022',28,'pagina_27').
et_source_location('et_ocs_147_2022',28,pages([27])).
et_specification('et_ocs_147_2022',28,'voip_sbc_recording_and_billing_services','documented_item','Banco. Cada um deles deverá ser dimensionado para suportar: • até 600 sessões simultâneas. • pelo menos 15 entroncamentos SIP.').
et_provenance('c147_2022_et_00028','et_ocs_147_2022',paragraphs([28])).
et_provenance_page('c147_2022_et_00028','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00028','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00029','ET 2.2.2.1.7','2.2.2.1.7. Cada escritório regional deverá ter apenas um SBC com o seguinte dimensionamento: • até 30 sessões simultâneas. • pelo menos 2 entroncamentos SIP.').
clause_of('c147_2022_et_00029','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',29,'2.2.2.1.7. Cada escritório regional deverá ter apenas um SBC com o seguinte dimensionamento: • até 30 sessões simultâneas. • pelo menos 2 entroncamentos SIP.').
et_source_item('et_ocs_147_2022',29,'2.2.2.1.7').
et_source_location('et_ocs_147_2022',29,pages([27])).
et_specification('et_ocs_147_2022',29,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.7. Cada escritório regional deverá ter apenas um SBC com o seguinte dimensionamento: • até 30 sessões simultâneas. • pelo menos 2 entroncamentos SIP.').
et_provenance('c147_2022_et_00029','et_ocs_147_2022',paragraphs([29])).
et_provenance_page('c147_2022_et_00029','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00029','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00030','ET 2.2.2.1.8','2.2.2.1.8. Os quantitativos de sessões simultâneas de cada SBC poderão ser reduzidos ou aumentados a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
clause_of('c147_2022_et_00030','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',30,'2.2.2.1.8. Os quantitativos de sessões simultâneas de cada SBC poderão ser reduzidos ou aumentados a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_source_item('et_ocs_147_2022',30,'2.2.2.1.8').
et_source_location('et_ocs_147_2022',30,pages([27])).
et_specification('et_ocs_147_2022',30,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.8. Os quantitativos de sessões simultâneas de cada SBC poderão ser reduzidos ou aumentados a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_provenance('c147_2022_et_00030','et_ocs_147_2022',paragraphs([30])).
et_provenance_page('c147_2022_et_00030','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00030','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00031','ET 2.2.2.1.9','2.2.2.1.9. No Rio de Janeiro, o serviço também deverá incluir o registro de até 600 ramais SIP com funcionalidades padrão (RFC 3261) e permitir que eles realizem chamadas entre si e pelos entroncamentos SIP conectados ao SBC.').
clause_of('c147_2022_et_00031','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',31,'2.2.2.1.9. No Rio de Janeiro, o serviço também deverá incluir o registro de até 600 ramais SIP com funcionalidades padrão (RFC 3261) e permitir que eles realizem chamadas entre si e pelos entroncamentos SIP conectados ao SBC.').
et_source_item('et_ocs_147_2022',31,'2.2.2.1.9').
et_source_location('et_ocs_147_2022',31,pages([27])).
et_specification('et_ocs_147_2022',31,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.9. No Rio de Janeiro, o serviço também deverá incluir o registro de até 600 ramais SIP com funcionalidades padrão (RFC 3261) e permitir que eles realizem chamadas entre si e pelos entroncamentos SIP conectados ao SBC.').
et_provenance('c147_2022_et_00031','et_ocs_147_2022',paragraphs([31])).
et_provenance_page('c147_2022_et_00031','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00031','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00032','ET 2.2.2.1.10','2.2.2.1.10. Caso o equipamento SBC não seja capaz de prover estes recursos, será possível implementá-los em uma máquina virtual à parte, desde que os recursos utilizados com essa máquina não ultrapassem 4 vCPU, 8GB de RAM e 100 GB de espaço em disco.').
clause_of('c147_2022_et_00032','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',32,'2.2.2.1.10. Caso o equipamento SBC não seja capaz de prover estes recursos, será possível implementá-los em uma máquina virtual à parte, desde que os recursos utilizados com essa máquina não ultrapassem 4 vCPU, 8GB de RAM e 100 GB de espaço em disco.').
et_source_item('et_ocs_147_2022',32,'2.2.2.1.10').
et_source_location('et_ocs_147_2022',32,pages([27])).
et_specification('et_ocs_147_2022',32,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.10. Caso o equipamento SBC não seja capaz de prover estes recursos, será possível implementá-los em uma máquina virtual à parte, desde que os recursos utilizados com essa máquina não ultrapassem 4 vCPU, 8GB de RAM e 100 GB de espaço em disco.').
et_provenance('c147_2022_et_00032','et_ocs_147_2022',paragraphs([32])).
et_provenance_page('c147_2022_et_00032','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00032','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00033','ET 2.2.2.1.11','2.2.2.1.11. O CONTRATADO deve especificar, justificar e fornecer as configurações mínimas para as máquinas virtuais (CPU, RAM, HD e correlatos) capazes de suportar a quantidade de sessões contratadas e a transcodificação de mídia requisitada. A justificativa com dimensionamento dos recursos das máquinas virtuais deve utilizar memória de cálculo e referências à(s) página(s) de manual(is) do sistema ou documento(s) oficial(is) do fornecedor.').
clause_of('c147_2022_et_00033','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',33,'2.2.2.1.11. O CONTRATADO deve especificar, justificar e fornecer as configurações mínimas para as máquinas virtuais (CPU, RAM, HD e correlatos) capazes de suportar a quantidade de sessões contratadas e a transcodificação de mídia requisitada. A justificativa com dimensionamento dos recursos das máquinas virtuais deve utilizar memória de cálculo e referências à(s) página(s) de manual(is) do sistema ou documento(s) oficial(is) do fornecedor.').
et_source_item('et_ocs_147_2022',33,'2.2.2.1.11').
et_source_location('et_ocs_147_2022',33,pages([27])).
et_specification('et_ocs_147_2022',33,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.11. O CONTRATADO deve especificar, justificar e fornecer as configurações mínimas para as máquinas virtuais (CPU, RAM, HD e correlatos) capazes de suportar a quantidade de sessões contratadas e a transcodificação de mídia requisitada. A justificativa com dimensionamento dos recursos das máquinas virtuais deve utilizar memória de cálculo e referências à(s) página(s) de manual(is) do sistema ou documento(s) oficial(is) do fornecedor.').
et_provenance('c147_2022_et_00033','et_ocs_147_2022',paragraphs([33])).
et_provenance_page('c147_2022_et_00033','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00033','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00034','ET 2.2.2.1.12','2.2.2.1.12. Todos os certificados necessários ao funcionamento do serviço serão de responsabilidade do CONTRATADO.').
clause_of('c147_2022_et_00034','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',34,'2.2.2.1.12. Todos os certificados necessários ao funcionamento do serviço serão de responsabilidade do CONTRATADO.').
et_source_item('et_ocs_147_2022',34,'2.2.2.1.12').
et_source_location('et_ocs_147_2022',34,pages([27])).
et_specification('et_ocs_147_2022',34,'voip_sbc_recording_and_billing_services','documented_item','2.2.2.1.12. Todos os certificados necessários ao funcionamento do serviço serão de responsabilidade do CONTRATADO.').
et_provenance('c147_2022_et_00034','et_ocs_147_2022',paragraphs([34])).
et_provenance_page('c147_2022_et_00034','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00034','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00035','ET 2.2.3','2.2.3. GERENCIAMENTO DO SERVIÇO SBC:').
clause_of('c147_2022_et_00035','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',35,'2.2.3. GERENCIAMENTO DO SERVIÇO SBC:').
et_source_item('et_ocs_147_2022',35,'2.2.3').
et_source_location('et_ocs_147_2022',35,pages([27])).
et_specification('et_ocs_147_2022',35,'voip_sbc_recording_and_billing_services','documented_item','2.2.3. GERENCIAMENTO DO SERVIÇO SBC:').
et_provenance('c147_2022_et_00035','et_ocs_147_2022',paragraphs([35])).
et_provenance_page('c147_2022_et_00035','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00035','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00036','ET 2.2.3.1','2.2.3.1. O serviço SBC deve ter um sistema de gerenciamento centralizado para configura- ção, administração, monitoração de performance e de falhas de forma integrada.').
clause_of('c147_2022_et_00036','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',36,'2.2.3.1. O serviço SBC deve ter um sistema de gerenciamento centralizado para configura- ção, administração, monitoração de performance e de falhas de forma integrada.').
et_source_item('et_ocs_147_2022',36,'2.2.3.1').
et_source_location('et_ocs_147_2022',36,pages([27])).
et_specification('et_ocs_147_2022',36,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.1. O serviço SBC deve ter um sistema de gerenciamento centralizado para configura- ção, administração, monitoração de performance e de falhas de forma integrada.').
et_provenance('c147_2022_et_00036','et_ocs_147_2022',paragraphs([36])).
et_provenance_page('c147_2022_et_00036','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00036','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00037','ET 2.2.3.2','2.2.3.2. Deve prover uma interface web de administração (HTTPS obrigatório) com controle de acesso de usuário e integração LDAP.').
clause_of('c147_2022_et_00037','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',37,'2.2.3.2. Deve prover uma interface web de administração (HTTPS obrigatório) com controle de acesso de usuário e integração LDAP.').
et_source_item('et_ocs_147_2022',37,'2.2.3.2').
et_source_location('et_ocs_147_2022',37,pages([27])).
et_specification('et_ocs_147_2022',37,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.2. Deve prover uma interface web de administração (HTTPS obrigatório) com controle de acesso de usuário e integração LDAP.').
et_provenance('c147_2022_et_00037','et_ocs_147_2022',paragraphs([37])).
et_provenance_page('c147_2022_et_00037','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00037','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00038','ET 2.2.3.3','2.2.3.3. Deve ser implantado com mecanismo de gerência de falhas contemplando MIBs e envio de alarmes através de SNMP v2 ou v3 (traps).').
clause_of('c147_2022_et_00038','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',38,'2.2.3.3. Deve ser implantado com mecanismo de gerência de falhas contemplando MIBs e envio de alarmes através de SNMP v2 ou v3 (traps).').
et_source_item('et_ocs_147_2022',38,'2.2.3.3').
et_source_location('et_ocs_147_2022',38,pages([27])).
et_specification('et_ocs_147_2022',38,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.3. Deve ser implantado com mecanismo de gerência de falhas contemplando MIBs e envio de alarmes através de SNMP v2 ou v3 (traps).').
et_provenance('c147_2022_et_00038','et_ocs_147_2022',paragraphs([38])).
et_provenance_page('c147_2022_et_00038','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00038','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00039','ET 2.2.3.4','2.2.3.4. O sistema de gerenciamento deverá:').
clause_of('c147_2022_et_00039','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',39,'2.2.3.4. O sistema de gerenciamento deverá:').
et_source_item('et_ocs_147_2022',39,'2.2.3.4').
et_source_location('et_ocs_147_2022',39,pages([27])).
et_specification('et_ocs_147_2022',39,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.4. O sistema de gerenciamento deverá:').
et_provenance('c147_2022_et_00039','et_ocs_147_2022',paragraphs([39])).
et_provenance_page('c147_2022_et_00039','et_ocs_147_2022',pages([27])).
et_clause_scope('c147_2022_et_00039','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00040','ET 2.2.3.4.1','2.2.3.4.1. prover logs capazes de gerar trilhas de auditoria com dados sobre os eventos de autenticação de usuários e demais ações que alterem dados (inclusões, alterações, exclusões, etc.), discriminando a operação realizada e associando-a aos respectivos usuários e datas, e permitir seu encaminhamento, via syslog, para servidor de log remoto.').
clause_of('c147_2022_et_00040','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',40,'2.2.3.4.1. prover logs capazes de gerar trilhas de auditoria com dados sobre os eventos de autenticação de usuários e demais ações que alterem dados (inclusões, alterações, exclusões, etc.), discriminando a operação realizada e associando-a aos respectivos usuários e datas, e permitir seu encaminhamento, via syslog, para servidor de log remoto.').
et_source_item('et_ocs_147_2022',40,'2.2.3.4.1').
et_source_location('et_ocs_147_2022',40,pages([28])).
et_specification('et_ocs_147_2022',40,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.4.1. prover logs capazes de gerar trilhas de auditoria com dados sobre os eventos de autenticação de usuários e demais ações que alterem dados (inclusões, alterações, exclusões, etc.), discriminando a operação realizada e associando-a aos respectivos usuários e datas, e permitir seu encaminhamento, via syslog, para servidor de log remoto.').
et_provenance('c147_2022_et_00040','et_ocs_147_2022',paragraphs([40])).
et_provenance_page('c147_2022_et_00040','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00040','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00041','ET 2.2.3.4.2','2.2.3.4.2. provisionar a configuração de cada um dos elementos que gerenciam, bem como realizar operações de atualização, backup e restore.').
clause_of('c147_2022_et_00041','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',41,'2.2.3.4.2. provisionar a configuração de cada um dos elementos que gerenciam, bem como realizar operações de atualização, backup e restore.').
et_source_item('et_ocs_147_2022',41,'2.2.3.4.2').
et_source_location('et_ocs_147_2022',41,pages([28])).
et_specification('et_ocs_147_2022',41,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.4.2. provisionar a configuração de cada um dos elementos que gerenciam, bem como realizar operações de atualização, backup e restore.').
et_provenance('c147_2022_et_00041','et_ocs_147_2022',paragraphs([41])).
et_provenance_page('c147_2022_et_00041','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00041','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00042','ET 2.2.3.4.3','2.2.3.4.3. apresentar alarmes históricos e em tempo real, estatísticas e relatórios operacionais, inclusive com dados referentes à qualidade das chamadas.').
clause_of('c147_2022_et_00042','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',42,'2.2.3.4.3. apresentar alarmes históricos e em tempo real, estatísticas e relatórios operacionais, inclusive com dados referentes à qualidade das chamadas.').
et_source_item('et_ocs_147_2022',42,'2.2.3.4.3').
et_source_location('et_ocs_147_2022',42,pages([28])).
et_specification('et_ocs_147_2022',42,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.4.3. apresentar alarmes históricos e em tempo real, estatísticas e relatórios operacionais, inclusive com dados referentes à qualidade das chamadas.').
et_provenance('c147_2022_et_00042','et_ocs_147_2022',paragraphs([42])).
et_provenance_page('c147_2022_et_00042','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00042','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00043','ET 2.2.3.4.4','2.2.3.4.4. permitir o acompanhamento do uso das licenças de sessões simultâneas através de relatórios de utilização.').
clause_of('c147_2022_et_00043','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',43,'2.2.3.4.4. permitir o acompanhamento do uso das licenças de sessões simultâneas através de relatórios de utilização.').
et_source_item('et_ocs_147_2022',43,'2.2.3.4.4').
et_source_location('et_ocs_147_2022',43,pages([28])).
et_specification('et_ocs_147_2022',43,'voip_sbc_recording_and_billing_services','documented_item','2.2.3.4.4. permitir o acompanhamento do uso das licenças de sessões simultâneas através de relatórios de utilização.').
et_provenance('c147_2022_et_00043','et_ocs_147_2022',paragraphs([43])).
et_provenance_page('c147_2022_et_00043','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00043','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00044','ET 2.2.4','2.2.4. SERVIÇO DE GRAVAÇÃO').
clause_of('c147_2022_et_00044','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',44,'2.2.4. SERVIÇO DE GRAVAÇÃO').
et_source_item('et_ocs_147_2022',44,'2.2.4').
et_source_location('et_ocs_147_2022',44,pages([28])).
et_specification('et_ocs_147_2022',44,'voip_sbc_recording_and_billing_services','documented_item','2.2.4. SERVIÇO DE GRAVAÇÃO').
et_provenance('c147_2022_et_00044','et_ocs_147_2022',paragraphs([44])).
et_provenance_page('c147_2022_et_00044','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00044','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00045','ET 2.2.4.1','2.2.4.1. O serviço de gravação a ser implantado deverá ser homologado pela Microsoft4 para trabalhar de forma integrada ao Microsoft Teams (parte da solução Microsoft 365).').
clause_of('c147_2022_et_00045','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',45,'2.2.4.1. O serviço de gravação a ser implantado deverá ser homologado pela Microsoft4 para trabalhar de forma integrada ao Microsoft Teams (parte da solução Microsoft 365).').
et_source_item('et_ocs_147_2022',45,'2.2.4.1').
et_source_location('et_ocs_147_2022',45,pages([28])).
et_specification('et_ocs_147_2022',45,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.1. O serviço de gravação a ser implantado deverá ser homologado pela Microsoft4 para trabalhar de forma integrada ao Microsoft Teams (parte da solução Microsoft 365).').
et_provenance('c147_2022_et_00045','et_ocs_147_2022',paragraphs([45])).
et_provenance_page('c147_2022_et_00045','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00045','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00046','ET 2.2.4.2','2.2.4.2. O serviço deverá gravar todas as chamadas de voz dos usuários licenciados (gravação compliance). Caso a chamada não possa ser gravada por alguma razão, o sistema deverá impedir que a ligação seja realizada ou derrubar a chamada, caso ela já esteja em curso.').
clause_of('c147_2022_et_00046','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',46,'2.2.4.2. O serviço deverá gravar todas as chamadas de voz dos usuários licenciados (gravação compliance). Caso a chamada não possa ser gravada por alguma razão, o sistema deverá impedir que a ligação seja realizada ou derrubar a chamada, caso ela já esteja em curso.').
et_source_item('et_ocs_147_2022',46,'2.2.4.2').
et_source_location('et_ocs_147_2022',46,pages([28])).
et_specification('et_ocs_147_2022',46,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.2. O serviço deverá gravar todas as chamadas de voz dos usuários licenciados (gravação compliance). Caso a chamada não possa ser gravada por alguma razão, o sistema deverá impedir que a ligação seja realizada ou derrubar a chamada, caso ela já esteja em curso.').
et_provenance('c147_2022_et_00046','et_ocs_147_2022',paragraphs([46])).
et_provenance_page('c147_2022_et_00046','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00046','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00047','ET 2.2.4.3','2.2.4.3. Um appliance virtualizado ou máquina virtual configurada on-premises no Datacenter principal do Rio de Janeiro pelo CONTRATADO, conforme o disposto no item 2.2.1.1, fará a devida interação com o mecanismo de gravação (recorder - bot) na nuvem da Microsoft, armazenando os dados e os meta-dados das gravações realizadas em storage on-premises do BNDES, criptografando os respectivos arquivos.').
clause_of('c147_2022_et_00047','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',47,'2.2.4.3. Um appliance virtualizado ou máquina virtual configurada on-premises no Datacenter principal do Rio de Janeiro pelo CONTRATADO, conforme o disposto no item 2.2.1.1, fará a devida interação com o mecanismo de gravação (recorder - bot) na nuvem da Microsoft, armazenando os dados e os meta-dados das gravações realizadas em storage on-premises do BNDES, criptografando os respectivos arquivos.').
et_source_item('et_ocs_147_2022',47,'2.2.4.3').
et_source_location('et_ocs_147_2022',47,pages([28])).
et_specification('et_ocs_147_2022',47,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.3. Um appliance virtualizado ou máquina virtual configurada on-premises no Datacenter principal do Rio de Janeiro pelo CONTRATADO, conforme o disposto no item 2.2.1.1, fará a devida interação com o mecanismo de gravação (recorder - bot) na nuvem da Microsoft, armazenando os dados e os meta-dados das gravações realizadas em storage on-premises do BNDES, criptografando os respectivos arquivos.').
et_provenance('c147_2022_et_00047','et_ocs_147_2022',paragraphs([47])).
et_provenance_page('c147_2022_et_00047','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00047','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00048','ET 2.2.4.4','2.2.4.4. A solução deve prover uma interface de administração integrada ao Microsoft Teams via powerapp ou uma interface via web (HTTPS obrigatório) com controle de acesso de usuário, que permita:').
clause_of('c147_2022_et_00048','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',48,'2.2.4.4. A solução deve prover uma interface de administração integrada ao Microsoft Teams via powerapp ou uma interface via web (HTTPS obrigatório) com controle de acesso de usuário, que permita:').
et_source_item('et_ocs_147_2022',48,'2.2.4.4').
et_source_location('et_ocs_147_2022',48,pages([28])).
et_specification('et_ocs_147_2022',48,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4. A solução deve prover uma interface de administração integrada ao Microsoft Teams via powerapp ou uma interface via web (HTTPS obrigatório) com controle de acesso de usuário, que permita:').
et_provenance('c147_2022_et_00048','et_ocs_147_2022',paragraphs([48])).
et_provenance_page('c147_2022_et_00048','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00048','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00049','ET 2.2.4.4.1','2.2.4.4.1. a configuração, administração, monitoração de performance e de falhas do sistema.').
clause_of('c147_2022_et_00049','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',49,'2.2.4.4.1. a configuração, administração, monitoração de performance e de falhas do sistema.').
et_source_item('et_ocs_147_2022',49,'2.2.4.4.1').
et_source_location('et_ocs_147_2022',49,pages([28])).
et_specification('et_ocs_147_2022',49,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.1. a configuração, administração, monitoração de performance e de falhas do sistema.').
et_provenance('c147_2022_et_00049','et_ocs_147_2022',paragraphs([49])).
et_provenance_page('c147_2022_et_00049','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00049','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00050','ET 2.2.4.4.2','2.2.4.4.2. a exportação das gravações nos formatos .wav e .mp3.').
clause_of('c147_2022_et_00050','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',50,'2.2.4.4.2. a exportação das gravações nos formatos .wav e .mp3.').
et_source_item('et_ocs_147_2022',50,'2.2.4.4.2').
et_source_location('et_ocs_147_2022',50,pages([28])).
et_specification('et_ocs_147_2022',50,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.2. a exportação das gravações nos formatos .wav e .mp3.').
et_provenance('c147_2022_et_00050','et_ocs_147_2022',paragraphs([50])).
et_provenance_page('c147_2022_et_00050','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00050','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00051','ET 2.2.4.4.3','2.2.4.4.3. a busca de determinada gravação pelos seus respectivos metadados, utilizando identificadores ou dados específicos, tais como o identificador único da chamada no Teams, o usuário que fez a chamada, o número chamador, o número destino, a data da chamada, etc.').
clause_of('c147_2022_et_00051','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',51,'2.2.4.4.3. a busca de determinada gravação pelos seus respectivos metadados, utilizando identificadores ou dados específicos, tais como o identificador único da chamada no Teams, o usuário que fez a chamada, o número chamador, o número destino, a data da chamada, etc.').
et_source_item('et_ocs_147_2022',51,'2.2.4.4.3').
et_source_location('et_ocs_147_2022',51,pages([28])).
et_specification('et_ocs_147_2022',51,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.3. a busca de determinada gravação pelos seus respectivos metadados, utilizando identificadores ou dados específicos, tais como o identificador único da chamada no Teams, o usuário que fez a chamada, o número chamador, o número destino, a data da chamada, etc.').
et_provenance('c147_2022_et_00051','et_ocs_147_2022',paragraphs([51])).
et_provenance_page('c147_2022_et_00051','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00051','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00052','ET 2.2.4.4.4','2.2.4.4.4. o acompanhamento do número dos usuários-alvo e das sessões https://docs.microsoft.com/en-us/microsoftteams/teams-recording-policy#compliance-recording-for-teams- certification-programs').
clause_of('c147_2022_et_00052','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',52,'2.2.4.4.4. o acompanhamento do número dos usuários-alvo e das sessões https://docs.microsoft.com/en-us/microsoftteams/teams-recording-policy#compliance-recording-for-teams- certification-programs').
et_source_item('et_ocs_147_2022',52,'2.2.4.4.4').
et_source_location('et_ocs_147_2022',52,pages([28])).
et_specification('et_ocs_147_2022',52,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.4. o acompanhamento do número dos usuários-alvo e das sessões https://docs.microsoft.com/en-us/microsoftteams/teams-recording-policy#compliance-recording-for-teams- certification-programs').
et_provenance('c147_2022_et_00052','et_ocs_147_2022',paragraphs([52])).
et_provenance_page('c147_2022_et_00052','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_et_00052','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00053','ET 2.2.4.4.4','simultâneas de gravação através de relatórios de utilização.').
clause_of('c147_2022_et_00053','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',53,'simultâneas de gravação através de relatórios de utilização.').
et_source_item('et_ocs_147_2022',53,'pagina_29').
et_source_location('et_ocs_147_2022',53,pages([29])).
et_specification('et_ocs_147_2022',53,'voip_sbc_recording_and_billing_services','documented_item','simultâneas de gravação através de relatórios de utilização.').
et_provenance('c147_2022_et_00053','et_ocs_147_2022',paragraphs([53])).
et_provenance_page('c147_2022_et_00053','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00053','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00054','ET 2.2.4.4.5','2.2.4.4.5. a visualização do histórico de todos os acessos e atividades por usuário.').
clause_of('c147_2022_et_00054','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',54,'2.2.4.4.5. a visualização do histórico de todos os acessos e atividades por usuário.').
et_source_item('et_ocs_147_2022',54,'2.2.4.4.5').
et_source_location('et_ocs_147_2022',54,pages([29])).
et_specification('et_ocs_147_2022',54,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.5. a visualização do histórico de todos os acessos e atividades por usuário.').
et_provenance('c147_2022_et_00054','et_ocs_147_2022',paragraphs([54])).
et_provenance_page('c147_2022_et_00054','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00054','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00055','ET 2.2.4.4.6','2.2.4.4.6. a verificação de consistência e consolidação das bases de dados e arquivos de áudio no armazenamento dos dados gravados, inclusive da criptografia das informações.').
clause_of('c147_2022_et_00055','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',55,'2.2.4.4.6. a verificação de consistência e consolidação das bases de dados e arquivos de áudio no armazenamento dos dados gravados, inclusive da criptografia das informações.').
et_source_item('et_ocs_147_2022',55,'2.2.4.4.6').
et_source_location('et_ocs_147_2022',55,pages([29])).
et_specification('et_ocs_147_2022',55,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.4.6. a verificação de consistência e consolidação das bases de dados e arquivos de áudio no armazenamento dos dados gravados, inclusive da criptografia das informações.').
et_provenance('c147_2022_et_00055','et_ocs_147_2022',paragraphs([55])).
et_provenance_page('c147_2022_et_00055','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00055','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00056','ET 2.2.4.5','2.2.4.5. O serviço deverá ser implantado e licenciado para gravar até 140 usuários.').
clause_of('c147_2022_et_00056','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',56,'2.2.4.5. O serviço deverá ser implantado e licenciado para gravar até 140 usuários.').
et_source_item('et_ocs_147_2022',56,'2.2.4.5').
et_source_location('et_ocs_147_2022',56,pages([29])).
et_specification('et_ocs_147_2022',56,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.5. O serviço deverá ser implantado e licenciado para gravar até 140 usuários.').
et_provenance('c147_2022_et_00056','et_ocs_147_2022',paragraphs([56])).
et_provenance_page('c147_2022_et_00056','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00056','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00057','ET 2.2.4.6','2.2.4.6. O acesso às gravações deverá ser permitido apenas aos usuários previamente cadastrados no sistema para sua administração.').
clause_of('c147_2022_et_00057','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',57,'2.2.4.6. O acesso às gravações deverá ser permitido apenas aos usuários previamente cadastrados no sistema para sua administração.').
et_source_item('et_ocs_147_2022',57,'2.2.4.6').
et_source_location('et_ocs_147_2022',57,pages([29])).
et_specification('et_ocs_147_2022',57,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.6. O acesso às gravações deverá ser permitido apenas aos usuários previamente cadastrados no sistema para sua administração.').
et_provenance('c147_2022_et_00057','et_ocs_147_2022',paragraphs([57])).
et_provenance_page('c147_2022_et_00057','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00057','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00058','ET 2.2.4.7','2.2.4.7. O sistema deve garantir que o BNDES possa acessar e reproduzir as gravações sem nenhum tipo de restrição tecnológica proprietária após o final do contrato.').
clause_of('c147_2022_et_00058','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',58,'2.2.4.7. O sistema deve garantir que o BNDES possa acessar e reproduzir as gravações sem nenhum tipo de restrição tecnológica proprietária após o final do contrato.').
et_source_item('et_ocs_147_2022',58,'2.2.4.7').
et_source_location('et_ocs_147_2022',58,pages([29])).
et_specification('et_ocs_147_2022',58,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.7. O sistema deve garantir que o BNDES possa acessar e reproduzir as gravações sem nenhum tipo de restrição tecnológica proprietária após o final do contrato.').
et_provenance('c147_2022_et_00058','et_ocs_147_2022',paragraphs([58])).
et_provenance_page('c147_2022_et_00058','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00058','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00059','ET 2.2.4.8','2.2.4.8. O quantitativo de ramais a serem gravados poderá ser reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
clause_of('c147_2022_et_00059','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',59,'2.2.4.8. O quantitativo de ramais a serem gravados poderá ser reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_source_item('et_ocs_147_2022',59,'2.2.4.8').
et_source_location('et_ocs_147_2022',59,pages([29])).
et_specification('et_ocs_147_2022',59,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.8. O quantitativo de ramais a serem gravados poderá ser reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_provenance('c147_2022_et_00059','et_ocs_147_2022',paragraphs([59])).
et_provenance_page('c147_2022_et_00059','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00059','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00060','ET 2.2.4.9','2.2.4.9. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto.').
clause_of('c147_2022_et_00060','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',60,'2.2.4.9. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto.').
et_source_item('et_ocs_147_2022',60,'2.2.4.9').
et_source_location('et_ocs_147_2022',60,pages([29])).
et_specification('et_ocs_147_2022',60,'voip_sbc_recording_and_billing_services','documented_item','2.2.4.9. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto.').
et_provenance('c147_2022_et_00060','et_ocs_147_2022',paragraphs([60])).
et_provenance_page('c147_2022_et_00060','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00060','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00061','ET 2.2.5','2.2.5. SERVIÇO DE TARIFAÇÃO').
clause_of('c147_2022_et_00061','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',61,'2.2.5. SERVIÇO DE TARIFAÇÃO').
et_source_item('et_ocs_147_2022',61,'2.2.5').
et_source_location('et_ocs_147_2022',61,pages([29])).
et_specification('et_ocs_147_2022',61,'voip_sbc_recording_and_billing_services','documented_item','2.2.5. SERVIÇO DE TARIFAÇÃO').
et_provenance('c147_2022_et_00061','et_ocs_147_2022',paragraphs([61])).
et_provenance_page('c147_2022_et_00061','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00061','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00062','ET 2.2.5.1','2.2.5.1. O serviço estará disponível 24 (vinte e quatro) horas por dia e 7 (sete) dias por se- mana, devendo o CONTRATADO notificar o BNDES sobre quaisquer manutenções progra- madas ou emergenciais que sejam necessárias.').
clause_of('c147_2022_et_00062','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',62,'2.2.5.1. O serviço estará disponível 24 (vinte e quatro) horas por dia e 7 (sete) dias por se- mana, devendo o CONTRATADO notificar o BNDES sobre quaisquer manutenções progra- madas ou emergenciais que sejam necessárias.').
et_source_item('et_ocs_147_2022',62,'2.2.5.1').
et_source_location('et_ocs_147_2022',62,pages([29])).
et_specification('et_ocs_147_2022',62,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.1. O serviço estará disponível 24 (vinte e quatro) horas por dia e 7 (sete) dias por se- mana, devendo o CONTRATADO notificar o BNDES sobre quaisquer manutenções progra- madas ou emergenciais que sejam necessárias.').
et_provenance('c147_2022_et_00062','et_ocs_147_2022',paragraphs([62])).
et_provenance_page('c147_2022_et_00062','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00062','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00063','ET 2.2.5.2','2.2.5.2. Este serviço funcionará a partir de appliance virtualizado ou máquina virtual on- premises, a ser instalada no Datacenter principal do Rio de Janeiro - conforme o disposto no item 2.2.1.1 – e configurada pelo CONTRATADO, devendo ser licenciada para atender até 4100 ramais.').
clause_of('c147_2022_et_00063','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',63,'2.2.5.2. Este serviço funcionará a partir de appliance virtualizado ou máquina virtual on- premises, a ser instalada no Datacenter principal do Rio de Janeiro - conforme o disposto no item 2.2.1.1 – e configurada pelo CONTRATADO, devendo ser licenciada para atender até 4100 ramais.').
et_source_item('et_ocs_147_2022',63,'2.2.5.2').
et_source_location('et_ocs_147_2022',63,pages([29])).
et_specification('et_ocs_147_2022',63,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.2. Este serviço funcionará a partir de appliance virtualizado ou máquina virtual on- premises, a ser instalada no Datacenter principal do Rio de Janeiro - conforme o disposto no item 2.2.1.1 – e configurada pelo CONTRATADO, devendo ser licenciada para atender até 4100 ramais.').
et_provenance('c147_2022_et_00063','et_ocs_147_2022',paragraphs([63])).
et_provenance_page('c147_2022_et_00063','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00063','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00064','ET 2.2.5.3','2.2.5.3. a solução deve permitir integração com bancos de dados relacional comuns de mer- cado, inclusive Mysql, SQL Server e Oracle.').
clause_of('c147_2022_et_00064','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',64,'2.2.5.3. a solução deve permitir integração com bancos de dados relacional comuns de mer- cado, inclusive Mysql, SQL Server e Oracle.').
et_source_item('et_ocs_147_2022',64,'2.2.5.3').
et_source_location('et_ocs_147_2022',64,pages([29])).
et_specification('et_ocs_147_2022',64,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.3. a solução deve permitir integração com bancos de dados relacional comuns de mer- cado, inclusive Mysql, SQL Server e Oracle.').
et_provenance('c147_2022_et_00064','et_ocs_147_2022',paragraphs([64])).
et_provenance_page('c147_2022_et_00064','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00064','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00065','ET 2.2.5.4','2.2.5.4. O serviço será acessado via web (https obrigatoriamente), com informações de usu- ário e senha, integradas ao AD do BNDES. Haverá perfis diferenciados de acesso ao siste- ma de gestão, tais como administrador, gestor, usuário comum, etc.').
clause_of('c147_2022_et_00065','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',65,'2.2.5.4. O serviço será acessado via web (https obrigatoriamente), com informações de usu- ário e senha, integradas ao AD do BNDES. Haverá perfis diferenciados de acesso ao siste- ma de gestão, tais como administrador, gestor, usuário comum, etc.').
et_source_item('et_ocs_147_2022',65,'2.2.5.4').
et_source_location('et_ocs_147_2022',65,pages([29])).
et_specification('et_ocs_147_2022',65,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.4. O serviço será acessado via web (https obrigatoriamente), com informações de usu- ário e senha, integradas ao AD do BNDES. Haverá perfis diferenciados de acesso ao siste- ma de gestão, tais como administrador, gestor, usuário comum, etc.').
et_provenance('c147_2022_et_00065','et_ocs_147_2022',paragraphs([65])).
et_provenance_page('c147_2022_et_00065','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00065','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00066','ET 2.2.5.5','2.2.5.5. a interface web deverá ser adequada ao padrão visual da CONTRATANTE (logo, imagens, etc).').
clause_of('c147_2022_et_00066','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',66,'2.2.5.5. a interface web deverá ser adequada ao padrão visual da CONTRATANTE (logo, imagens, etc).').
et_source_item('et_ocs_147_2022',66,'2.2.5.5').
et_source_location('et_ocs_147_2022',66,pages([29])).
et_specification('et_ocs_147_2022',66,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.5. a interface web deverá ser adequada ao padrão visual da CONTRATANTE (logo, imagens, etc).').
et_provenance('c147_2022_et_00066','et_ocs_147_2022',paragraphs([66])).
et_provenance_page('c147_2022_et_00066','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00066','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00067','ET 2.2.5.6','2.2.5.6. O serviço deverá cadastrar e atualizar as seguintes informações:').
clause_of('c147_2022_et_00067','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',67,'2.2.5.6. O serviço deverá cadastrar e atualizar as seguintes informações:').
et_source_item('et_ocs_147_2022',67,'2.2.5.6').
et_source_location('et_ocs_147_2022',67,pages([29])).
et_specification('et_ocs_147_2022',67,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.6. O serviço deverá cadastrar e atualizar as seguintes informações:').
et_provenance('c147_2022_et_00067','et_ocs_147_2022',paragraphs([67])).
et_provenance_page('c147_2022_et_00067','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00067','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00068','ET 2.2.5.6.1','2.2.5.6.1. a estrutura organizacional do BNDES, seus funcionários e os prestadores de serviços terceirizados que forem usuários do serviço de telefonia do Banco, de').
clause_of('c147_2022_et_00068','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',68,'2.2.5.6.1. a estrutura organizacional do BNDES, seus funcionários e os prestadores de serviços terceirizados que forem usuários do serviço de telefonia do Banco, de').
et_source_item('et_ocs_147_2022',68,'2.2.5.6.1').
et_source_location('et_ocs_147_2022',68,pages([29])).
et_specification('et_ocs_147_2022',68,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.6.1. a estrutura organizacional do BNDES, seus funcionários e os prestadores de serviços terceirizados que forem usuários do serviço de telefonia do Banco, de').
et_provenance('c147_2022_et_00068','et_ocs_147_2022',paragraphs([68])).
et_provenance_page('c147_2022_et_00068','et_ocs_147_2022',pages([29])).
et_clause_scope('c147_2022_et_00068','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00069','ET 2.2.5.6.1','forma a permitir a correta apropriação das despesas aos respectivos centros de custo.').
clause_of('c147_2022_et_00069','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',69,'forma a permitir a correta apropriação das despesas aos respectivos centros de custo.').
et_source_item('et_ocs_147_2022',69,'pagina_30').
et_source_location('et_ocs_147_2022',69,pages([30])).
et_specification('et_ocs_147_2022',69,'voip_sbc_recording_and_billing_services','documented_item','forma a permitir a correta apropriação das despesas aos respectivos centros de custo.').
et_provenance('c147_2022_et_00069','et_ocs_147_2022',paragraphs([69])).
et_provenance_page('c147_2022_et_00069','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00069','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00070','ET 2.2.5.6.2','2.2.5.6.2. as operadoras de STFC utilizadas pelo BNDES e os respectivos contratos de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada.').
clause_of('c147_2022_et_00070','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',70,'2.2.5.6.2. as operadoras de STFC utilizadas pelo BNDES e os respectivos contratos de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada.').
et_source_item('et_ocs_147_2022',70,'2.2.5.6.2').
et_source_location('et_ocs_147_2022',70,pages([30])).
et_specification('et_ocs_147_2022',70,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.6.2. as operadoras de STFC utilizadas pelo BNDES e os respectivos contratos de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada.').
et_provenance('c147_2022_et_00070','et_ocs_147_2022',paragraphs([70])).
et_provenance_page('c147_2022_et_00070','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00070','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00071','ET 2.2.5.6.3','2.2.5.6.3. as tarifas especiais para ligações 0300, 0900 ou outras baseadas em números e padrões de discagem pré-determinados.').
clause_of('c147_2022_et_00071','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',71,'2.2.5.6.3. as tarifas especiais para ligações 0300, 0900 ou outras baseadas em números e padrões de discagem pré-determinados.').
et_source_item('et_ocs_147_2022',71,'2.2.5.6.3').
et_source_location('et_ocs_147_2022',71,pages([30])).
et_specification('et_ocs_147_2022',71,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.6.3. as tarifas especiais para ligações 0300, 0900 ou outras baseadas em números e padrões de discagem pré-determinados.').
et_provenance('c147_2022_et_00071','et_ocs_147_2022',paragraphs([71])).
et_provenance_page('c147_2022_et_00071','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00071','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00072','ET 2.2.5.7','2.2.5.7. Este serviço deve ser plenamente capaz de coletar e processar bilhetes de chamadas telefônicas que contenham, minimamente, os seguintes dados: • identificador do número e nome do originador (callerid). • identificador do número de destino. • data e hora de início. • data e hora de atendimento. • data e hora de fim. • duração. • status (atendimento, não atendimento, número ocupado, etc).').
clause_of('c147_2022_et_00072','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',72,'2.2.5.7. Este serviço deve ser plenamente capaz de coletar e processar bilhetes de chamadas telefônicas que contenham, minimamente, os seguintes dados: • identificador do número e nome do originador (callerid). • identificador do número de destino. • data e hora de início. • data e hora de atendimento. • data e hora de fim. • duração. • status (atendimento, não atendimento, número ocupado, etc).').
et_source_item('et_ocs_147_2022',72,'2.2.5.7').
et_source_location('et_ocs_147_2022',72,pages([30])).
et_specification('et_ocs_147_2022',72,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.7. Este serviço deve ser plenamente capaz de coletar e processar bilhetes de chamadas telefônicas que contenham, minimamente, os seguintes dados: • identificador do número e nome do originador (callerid). • identificador do número de destino. • data e hora de início. • data e hora de atendimento. • data e hora de fim. • duração. • status (atendimento, não atendimento, número ocupado, etc).').
et_provenance('c147_2022_et_00072','et_ocs_147_2022',paragraphs([72])).
et_provenance_page('c147_2022_et_00072','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00072','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00073','ET 2.2.5.8','2.2.5.8. O serviço realizará a busca por quaisquer ligações envolvendo um determinado número telefônico, interno ou externo, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número.').
clause_of('c147_2022_et_00073','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',73,'2.2.5.8. O serviço realizará a busca por quaisquer ligações envolvendo um determinado número telefônico, interno ou externo, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número.').
et_source_item('et_ocs_147_2022',73,'2.2.5.8').
et_source_location('et_ocs_147_2022',73,pages([30])).
et_specification('et_ocs_147_2022',73,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.8. O serviço realizará a busca por quaisquer ligações envolvendo um determinado número telefônico, interno ou externo, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número.').
et_provenance('c147_2022_et_00073','et_ocs_147_2022',paragraphs([73])).
et_provenance_page('c147_2022_et_00073','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00073','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00074','ET 2.2.5.9','2.2.5.9. O serviço funcionará de forma integrada ao serviço SBC, processando seus bilhetes e armazenando-os em banco de dados relacional do BNDES.').
clause_of('c147_2022_et_00074','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',74,'2.2.5.9. O serviço funcionará de forma integrada ao serviço SBC, processando seus bilhetes e armazenando-os em banco de dados relacional do BNDES.').
et_source_item('et_ocs_147_2022',74,'2.2.5.9').
et_source_location('et_ocs_147_2022',74,pages([30])).
et_specification('et_ocs_147_2022',74,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.9. O serviço funcionará de forma integrada ao serviço SBC, processando seus bilhetes e armazenando-os em banco de dados relacional do BNDES.').
et_provenance('c147_2022_et_00074','et_ocs_147_2022',paragraphs([74])).
et_provenance_page('c147_2022_et_00074','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00074','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00075','ET 2.2.5.10','2.2.5.10. Além da integração mencionada no item anterior, o serviço processará também qualquer arquivo .csv referente a bilhetes gerados por outros sistemas de telefonia usados pelo BNDES - desde que contenham os dados especificados no item 2.2.5.7 - tarifando as respectivas chamadas, e apresentando seus dados em formato de relatório.').
clause_of('c147_2022_et_00075','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',75,'2.2.5.10. Além da integração mencionada no item anterior, o serviço processará também qualquer arquivo .csv referente a bilhetes gerados por outros sistemas de telefonia usados pelo BNDES - desde que contenham os dados especificados no item 2.2.5.7 - tarifando as respectivas chamadas, e apresentando seus dados em formato de relatório.').
et_source_item('et_ocs_147_2022',75,'2.2.5.10').
et_source_location('et_ocs_147_2022',75,pages([30])).
et_specification('et_ocs_147_2022',75,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.10. Além da integração mencionada no item anterior, o serviço processará também qualquer arquivo .csv referente a bilhetes gerados por outros sistemas de telefonia usados pelo BNDES - desde que contenham os dados especificados no item 2.2.5.7 - tarifando as respectivas chamadas, e apresentando seus dados em formato de relatório.').
et_provenance('c147_2022_et_00075','et_ocs_147_2022',paragraphs([75])).
et_provenance_page('c147_2022_et_00075','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00075','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00076','ET 2.2.5.11','2.2.5.11. Em relação à tarifação propriamente dita, o serviço:').
clause_of('c147_2022_et_00076','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',76,'2.2.5.11. Em relação à tarifação propriamente dita, o serviço:').
et_source_item('et_ocs_147_2022',76,'2.2.5.11').
et_source_location('et_ocs_147_2022',76,pages([30])).
et_specification('et_ocs_147_2022',76,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.11. Em relação à tarifação propriamente dita, o serviço:').
et_provenance('c147_2022_et_00076','et_ocs_147_2022',paragraphs([76])).
et_provenance_page('c147_2022_et_00076','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00076','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00077','ET 2.2.5.11.1','2.2.5.11.1. levará em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
clause_of('c147_2022_et_00077','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',77,'2.2.5.11.1. levará em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
et_source_item('et_ocs_147_2022',77,'2.2.5.11.1').
et_source_location('et_ocs_147_2022',77,pages([30])).
et_specification('et_ocs_147_2022',77,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.11.1. levará em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
et_provenance('c147_2022_et_00077','et_ocs_147_2022',paragraphs([77])).
et_provenance_page('c147_2022_et_00077','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00077','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00078','ET 2.2.5.11.2','2.2.5.11.2. realizará a conciliação de contas das operadoras telefônicas contratadas pelo BNDES, importando-as em formato .XLS, .csv, com layout FEBRABAN V3 já pré-definidos, permitindo também a criação de layouts personalizados de importação. Nesse sentido, caberá ao CONTRATADO: • a identificação de eventuais inconsistências de contas telefônicas das operadoras nos processos de auditoria e conciliação.').
clause_of('c147_2022_et_00078','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',78,'2.2.5.11.2. realizará a conciliação de contas das operadoras telefônicas contratadas pelo BNDES, importando-as em formato .XLS, .csv, com layout FEBRABAN V3 já pré-definidos, permitindo também a criação de layouts personalizados de importação. Nesse sentido, caberá ao CONTRATADO: • a identificação de eventuais inconsistências de contas telefônicas das operadoras nos processos de auditoria e conciliação.').
et_source_item('et_ocs_147_2022',78,'2.2.5.11.2').
et_source_location('et_ocs_147_2022',78,pages([30])).
et_specification('et_ocs_147_2022',78,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.11.2. realizará a conciliação de contas das operadoras telefônicas contratadas pelo BNDES, importando-as em formato .XLS, .csv, com layout FEBRABAN V3 já pré-definidos, permitindo também a criação de layouts personalizados de importação. Nesse sentido, caberá ao CONTRATADO: • a identificação de eventuais inconsistências de contas telefônicas das operadoras nos processos de auditoria e conciliação.').
et_provenance('c147_2022_et_00078','et_ocs_147_2022',paragraphs([78])).
et_provenance_page('c147_2022_et_00078','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_et_00078','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00079','ET 2.2.5.11.2','• a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia.').
clause_of('c147_2022_et_00079','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',79,'• a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia.').
et_source_item('et_ocs_147_2022',79,'pagina_31').
et_source_location('et_ocs_147_2022',79,pages([31])).
et_specification('et_ocs_147_2022',79,'voip_sbc_recording_and_billing_services','documented_item','• a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia.').
et_provenance('c147_2022_et_00079','et_ocs_147_2022',paragraphs([79])).
et_provenance_page('c147_2022_et_00079','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00079','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00080','ET 2.2.5.12','2.2.5.12. O sistema deverá gerar relatórios flexíveis e personalizáveis de todas as chamadas feitas e recebidas, identificando usuários, centro de custos, números (origem e destino), data e hora (início e fim), duração, rota e operadora utilizada, tarifa aplicada e custo total da chamada.').
clause_of('c147_2022_et_00080','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',80,'2.2.5.12. O sistema deverá gerar relatórios flexíveis e personalizáveis de todas as chamadas feitas e recebidas, identificando usuários, centro de custos, números (origem e destino), data e hora (início e fim), duração, rota e operadora utilizada, tarifa aplicada e custo total da chamada.').
et_source_item('et_ocs_147_2022',80,'2.2.5.12').
et_source_location('et_ocs_147_2022',80,pages([31])).
et_specification('et_ocs_147_2022',80,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.12. O sistema deverá gerar relatórios flexíveis e personalizáveis de todas as chamadas feitas e recebidas, identificando usuários, centro de custos, números (origem e destino), data e hora (início e fim), duração, rota e operadora utilizada, tarifa aplicada e custo total da chamada.').
et_provenance('c147_2022_et_00080','et_ocs_147_2022',paragraphs([80])).
et_provenance_page('c147_2022_et_00080','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00080','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00081','ET 2.2.5.12.1','2.2.5.12.1. Haverá, no mínimo, os seguintes tipos de relatórios: • “Conciliação de Contas”, que mostrará a relação de contas importadas para um dado período e os seus resultados de processamento, indicando valores conciliados e criticados. • “Conta telefônica”, que indicará as chamadas feitas e recebidas, agrupadas por tipo de chamada, ramal individual, centros de custo, central e operadoras. • “Evolução de gastos”, que irá comparar os gastos da telefonia mês a mês, do ano corrente com o ano anterior. • “Fluxo de Ligações”, que irá fornecer um panorama da utilização dos recursos telefônicos do BNDES, informando o fluxo das ligações saintes, entrantes e internas por duração, custo e quantidade de ligações em cada dia no decorrer de um mês, ou de cada hora no decorrer de um dia. • “Cálculo de tráfego”, que mostrará a utilização dos troncos disponíveis em cada rota, determinando o tráfego em Erlang na hora de maior movimento (HMM) do dia.').
clause_of('c147_2022_et_00081','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',81,'2.2.5.12.1. Haverá, no mínimo, os seguintes tipos de relatórios: • “Conciliação de Contas”, que mostrará a relação de contas importadas para um dado período e os seus resultados de processamento, indicando valores conciliados e criticados. • “Conta telefônica”, que indicará as chamadas feitas e recebidas, agrupadas por tipo de chamada, ramal individual, centros de custo, central e operadoras. • “Evolução de gastos”, que irá comparar os gastos da telefonia mês a mês, do ano corrente com o ano anterior. • “Fluxo de Ligações”, que irá fornecer um panorama da utilização dos recursos telefônicos do BNDES, informando o fluxo das ligações saintes, entrantes e internas por duração, custo e quantidade de ligações em cada dia no decorrer de um mês, ou de cada hora no decorrer de um dia. • “Cálculo de tráfego”, que mostrará a utilização dos troncos disponíveis em cada rota, determinando o tráfego em Erlang na hora de maior movimento (HMM) do dia.').
et_source_item('et_ocs_147_2022',81,'2.2.5.12.1').
et_source_location('et_ocs_147_2022',81,pages([31])).
et_specification('et_ocs_147_2022',81,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.12.1. Haverá, no mínimo, os seguintes tipos de relatórios: • “Conciliação de Contas”, que mostrará a relação de contas importadas para um dado período e os seus resultados de processamento, indicando valores conciliados e criticados. • “Conta telefônica”, que indicará as chamadas feitas e recebidas, agrupadas por tipo de chamada, ramal individual, centros de custo, central e operadoras. • “Evolução de gastos”, que irá comparar os gastos da telefonia mês a mês, do ano corrente com o ano anterior. • “Fluxo de Ligações”, que irá fornecer um panorama da utilização dos recursos telefônicos do BNDES, informando o fluxo das ligações saintes, entrantes e internas por duração, custo e quantidade de ligações em cada dia no decorrer de um mês, ou de cada hora no decorrer de um dia. • “Cálculo de tráfego”, que mostrará a utilização dos troncos disponíveis em cada rota, determinando o tráfego em Erlang na hora de maior movimento (HMM) do dia.').
et_provenance('c147_2022_et_00081','et_ocs_147_2022',paragraphs([81])).
et_provenance_page('c147_2022_et_00081','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00081','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00082','ET 2.2.5.12.2','2.2.5.12.2. Todos os relatórios devem estar disponíveis via web, com controle de acesso de acordo com o perfil de usuário, permitindo a exportação dos relatórios em formato CSV e PDF.').
clause_of('c147_2022_et_00082','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',82,'2.2.5.12.2. Todos os relatórios devem estar disponíveis via web, com controle de acesso de acordo com o perfil de usuário, permitindo a exportação dos relatórios em formato CSV e PDF.').
et_source_item('et_ocs_147_2022',82,'2.2.5.12.2').
et_source_location('et_ocs_147_2022',82,pages([31])).
et_specification('et_ocs_147_2022',82,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.12.2. Todos os relatórios devem estar disponíveis via web, com controle de acesso de acordo com o perfil de usuário, permitindo a exportação dos relatórios em formato CSV e PDF.').
et_provenance('c147_2022_et_00082','et_ocs_147_2022',paragraphs([82])).
et_provenance_page('c147_2022_et_00082','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00082','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00083','ET 2.2.5.12.3','2.2.5.12.3. O sistema permitirá o agendamento da emissão automática de relatórios periódicos, da exportação dos dados das ligações e do fechamento da tarifação. Esses relatórios ficarão disponíveis em um portal web e serão enviados por email para os usuários.').
clause_of('c147_2022_et_00083','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',83,'2.2.5.12.3. O sistema permitirá o agendamento da emissão automática de relatórios periódicos, da exportação dos dados das ligações e do fechamento da tarifação. Esses relatórios ficarão disponíveis em um portal web e serão enviados por email para os usuários.').
et_source_item('et_ocs_147_2022',83,'2.2.5.12.3').
et_source_location('et_ocs_147_2022',83,pages([31])).
et_specification('et_ocs_147_2022',83,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.12.3. O sistema permitirá o agendamento da emissão automática de relatórios periódicos, da exportação dos dados das ligações e do fechamento da tarifação. Esses relatórios ficarão disponíveis em um portal web e serão enviados por email para os usuários.').
et_provenance('c147_2022_et_00083','et_ocs_147_2022',paragraphs([83])).
et_provenance_page('c147_2022_et_00083','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00083','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00084','ET 2.2.5.12.4','2.2.5.12.4. Será permitido o acompanhamento: • por cada usuário, dos relatórios de chamadas de seus respectivos ramais. • pelos gestores cadastrados, dos relatórios de chamadas dos funcionários, departamentos e centros de custo a eles subordinados.').
clause_of('c147_2022_et_00084','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',84,'2.2.5.12.4. Será permitido o acompanhamento: • por cada usuário, dos relatórios de chamadas de seus respectivos ramais. • pelos gestores cadastrados, dos relatórios de chamadas dos funcionários, departamentos e centros de custo a eles subordinados.').
et_source_item('et_ocs_147_2022',84,'2.2.5.12.4').
et_source_location('et_ocs_147_2022',84,pages([31])).
et_specification('et_ocs_147_2022',84,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.12.4. Será permitido o acompanhamento: • por cada usuário, dos relatórios de chamadas de seus respectivos ramais. • pelos gestores cadastrados, dos relatórios de chamadas dos funcionários, departamentos e centros de custo a eles subordinados.').
et_provenance('c147_2022_et_00084','et_ocs_147_2022',paragraphs([84])).
et_provenance_page('c147_2022_et_00084','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_et_00084','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00085','ET 2.2.5.13','2.2.5.13. O sistema deve garantir que o BNDES possa, após o fim do contrato:').
clause_of('c147_2022_et_00085','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',85,'2.2.5.13. O sistema deve garantir que o BNDES possa, após o fim do contrato:').
et_source_item('et_ocs_147_2022',85,'2.2.5.13').
et_source_location('et_ocs_147_2022',85,pages([32])).
et_specification('et_ocs_147_2022',85,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.13. O sistema deve garantir que o BNDES possa, após o fim do contrato:').
et_provenance('c147_2022_et_00085','et_ocs_147_2022',paragraphs([85])).
et_provenance_page('c147_2022_et_00085','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00085','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00086','ET 2.2.5.13.1','2.2.5.13.1. acessar as máquinas virtuais do serviço de tarifação e realizar consultas referentes à base de dados existente ao término do contrato.').
clause_of('c147_2022_et_00086','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',86,'2.2.5.13.1. acessar as máquinas virtuais do serviço de tarifação e realizar consultas referentes à base de dados existente ao término do contrato.').
et_source_item('et_ocs_147_2022',86,'2.2.5.13.1').
et_source_location('et_ocs_147_2022',86,pages([32])).
et_specification('et_ocs_147_2022',86,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.13.1. acessar as máquinas virtuais do serviço de tarifação e realizar consultas referentes à base de dados existente ao término do contrato.').
et_provenance('c147_2022_et_00086','et_ocs_147_2022',paragraphs([86])).
et_provenance_page('c147_2022_et_00086','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00086','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00087','ET 2.2.5.13.2','2.2.5.13.2. dispor de uma cópia dos bilhetes de todas as ligações processadas pelo serviço ao longo do contrato.').
clause_of('c147_2022_et_00087','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',87,'2.2.5.13.2. dispor de uma cópia dos bilhetes de todas as ligações processadas pelo serviço ao longo do contrato.').
et_source_item('et_ocs_147_2022',87,'2.2.5.13.2').
et_source_location('et_ocs_147_2022',87,pages([32])).
et_specification('et_ocs_147_2022',87,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.13.2. dispor de uma cópia dos bilhetes de todas as ligações processadas pelo serviço ao longo do contrato.').
et_provenance('c147_2022_et_00087','et_ocs_147_2022',paragraphs([87])).
et_provenance_page('c147_2022_et_00087','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00087','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00088','ET 2.2.5.14','2.2.5.14. O quantitativo de ramais a serem tarifados poderá ser rebalanceado, reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
clause_of('c147_2022_et_00088','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',88,'2.2.5.14. O quantitativo de ramais a serem tarifados poderá ser rebalanceado, reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_source_item('et_ocs_147_2022',88,'2.2.5.14').
et_source_location('et_ocs_147_2022',88,pages([32])).
et_specification('et_ocs_147_2022',88,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.14. O quantitativo de ramais a serem tarifados poderá ser rebalanceado, reduzido ou aumentado a qualquer tempo, mediante o aviso prévio do BNDES com um mês de antecedência.').
et_provenance('c147_2022_et_00088','et_ocs_147_2022',paragraphs([88])).
et_provenance_page('c147_2022_et_00088','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00088','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00089','ET 2.2.5.15','2.2.5.15. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto').
clause_of('c147_2022_et_00089','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',89,'2.2.5.15. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto').
et_source_item('et_ocs_147_2022',89,'2.2.5.15').
et_source_location('et_ocs_147_2022',89,pages([32])).
et_specification('et_ocs_147_2022',89,'voip_sbc_recording_and_billing_services','documented_item','2.2.5.15. O serviço deve permitir o encaminhamento de seus logs de funcionamento, via syslog, para servidor de log remoto').
et_provenance('c147_2022_et_00089','et_ocs_147_2022',paragraphs([89])).
et_provenance_page('c147_2022_et_00089','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00089','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00090','ET 2.3','2.3. REQUISITOS GERAIS DE SEGURANÇA').
clause_of('c147_2022_et_00090','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',90,'2.3. REQUISITOS GERAIS DE SEGURANÇA').
et_source_item('et_ocs_147_2022',90,'2.3').
et_source_location('et_ocs_147_2022',90,pages([32])).
et_specification('et_ocs_147_2022',90,'voip_sbc_recording_and_billing_services','documented_item','2.3. REQUISITOS GERAIS DE SEGURANÇA').
et_provenance('c147_2022_et_00090','et_ocs_147_2022',paragraphs([90])).
et_provenance_page('c147_2022_et_00090','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00090','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00091','ET 2.3.1','2.3.1. Além dos requisitos funcionais, o objeto deve cumprir todos os requisitos de segurança da informação listados abaixo:').
clause_of('c147_2022_et_00091','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',91,'2.3.1. Além dos requisitos funcionais, o objeto deve cumprir todos os requisitos de segurança da informação listados abaixo:').
et_source_item('et_ocs_147_2022',91,'2.3.1').
et_source_location('et_ocs_147_2022',91,pages([32])).
et_specification('et_ocs_147_2022',91,'voip_sbc_recording_and_billing_services','documented_item','2.3.1. Além dos requisitos funcionais, o objeto deve cumprir todos os requisitos de segurança da informação listados abaixo:').
et_provenance('c147_2022_et_00091','et_ocs_147_2022',paragraphs([91])).
et_provenance_page('c147_2022_et_00091','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00091','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00092','ET 2.3.1.1','2.3.1.1. O CONTRATADO é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
clause_of('c147_2022_et_00092','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',92,'2.3.1.1. O CONTRATADO é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
et_source_item('et_ocs_147_2022',92,'2.3.1.1').
et_source_location('et_ocs_147_2022',92,pages([32])).
et_specification('et_ocs_147_2022',92,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.1. O CONTRATADO é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
et_provenance('c147_2022_et_00092','et_ocs_147_2022',paragraphs([92])).
et_provenance_page('c147_2022_et_00092','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00092','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00093','ET 2.3.1.2','2.3.1.2. O CONTRATADO é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes do CONTRATADO.').
clause_of('c147_2022_et_00093','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',93,'2.3.1.2. O CONTRATADO é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes do CONTRATADO.').
et_source_item('et_ocs_147_2022',93,'2.3.1.2').
et_source_location('et_ocs_147_2022',93,pages([32])).
et_specification('et_ocs_147_2022',93,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.2. O CONTRATADO é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes do CONTRATADO.').
et_provenance('c147_2022_et_00093','et_ocs_147_2022',paragraphs([93])).
et_provenance_page('c147_2022_et_00093','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00093','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00094','ET 2.3.1.3','2.3.1.3. O CONTRATADO deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
clause_of('c147_2022_et_00094','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',94,'2.3.1.3. O CONTRATADO deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
et_source_item('et_ocs_147_2022',94,'2.3.1.3').
et_source_location('et_ocs_147_2022',94,pages([32])).
et_specification('et_ocs_147_2022',94,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.3. O CONTRATADO deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
et_provenance('c147_2022_et_00094','et_ocs_147_2022',paragraphs([94])).
et_provenance_page('c147_2022_et_00094','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00094','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00095','ET 2.3.1.4','2.3.1.4. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de terceiros utilizada pelo CONTRATADO.').
clause_of('c147_2022_et_00095','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',95,'2.3.1.4. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de terceiros utilizada pelo CONTRATADO.').
et_source_item('et_ocs_147_2022',95,'2.3.1.4').
et_source_location('et_ocs_147_2022',95,pages([32])).
et_specification('et_ocs_147_2022',95,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.4. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de terceiros utilizada pelo CONTRATADO.').
et_provenance('c147_2022_et_00095','et_ocs_147_2022',paragraphs([95])).
et_provenance_page('c147_2022_et_00095','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00095','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00096','ET 2.3.1.5','2.3.1.5. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de').
clause_of('c147_2022_et_00096','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',96,'2.3.1.5. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de').
et_source_item('et_ocs_147_2022',96,'2.3.1.5').
et_source_location('et_ocs_147_2022',96,pages([32])).
et_specification('et_ocs_147_2022',96,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.5. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de').
et_provenance('c147_2022_et_00096','et_ocs_147_2022',paragraphs([96])).
et_provenance_page('c147_2022_et_00096','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_et_00096','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00097','ET 2.3.1.5','terceiros utilizada pelo CONTRATADO a fim de permitir a migração para outros prestadores de serviço.').
clause_of('c147_2022_et_00097','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',97,'terceiros utilizada pelo CONTRATADO a fim de permitir a migração para outros prestadores de serviço.').
et_source_item('et_ocs_147_2022',97,'pagina_33').
et_source_location('et_ocs_147_2022',97,pages([33])).
et_specification('et_ocs_147_2022',97,'voip_sbc_recording_and_billing_services','documented_item','terceiros utilizada pelo CONTRATADO a fim de permitir a migração para outros prestadores de serviço.').
et_provenance('c147_2022_et_00097','et_ocs_147_2022',paragraphs([97])).
et_provenance_page('c147_2022_et_00097','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00097','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00098','ET 2.3.1.6','2.3.1.6. O CONTRATADO deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
clause_of('c147_2022_et_00098','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',98,'2.3.1.6. O CONTRATADO deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
et_source_item('et_ocs_147_2022',98,'2.3.1.6').
et_source_location('et_ocs_147_2022',98,pages([33])).
et_specification('et_ocs_147_2022',98,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.6. O CONTRATADO deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
et_provenance('c147_2022_et_00098','et_ocs_147_2022',paragraphs([98])).
et_provenance_page('c147_2022_et_00098','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00098','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00099','ET 2.3.1.7','2.3.1.7. O CONTRATADO deve viabilizar o acesso aos serviços por meio de HTTP sobre Tranport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
clause_of('c147_2022_et_00099','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',99,'2.3.1.7. O CONTRATADO deve viabilizar o acesso aos serviços por meio de HTTP sobre Tranport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
et_source_item('et_ocs_147_2022',99,'2.3.1.7').
et_source_location('et_ocs_147_2022',99,pages([33])).
et_specification('et_ocs_147_2022',99,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.7. O CONTRATADO deve viabilizar o acesso aos serviços por meio de HTTP sobre Tranport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
et_provenance('c147_2022_et_00099','et_ocs_147_2022',paragraphs([99])).
et_provenance_page('c147_2022_et_00099','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00099','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00100','ET 2.3.1.8','2.3.1.8. O CONTRATADO deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet.').
clause_of('c147_2022_et_00100','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',100,'2.3.1.8. O CONTRATADO deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet.').
et_source_item('et_ocs_147_2022',100,'2.3.1.8').
et_source_location('et_ocs_147_2022',100,pages([33])).
et_specification('et_ocs_147_2022',100,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.8. O CONTRATADO deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet.').
et_provenance('c147_2022_et_00100','et_ocs_147_2022',paragraphs([100])).
et_provenance_page('c147_2022_et_00100','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00100','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00101','ET 2.3.1.9','2.3.1.9. O CONTRATADO deve permitir a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
clause_of('c147_2022_et_00101','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',101,'2.3.1.9. O CONTRATADO deve permitir a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
et_source_item('et_ocs_147_2022',101,'2.3.1.9').
et_source_location('et_ocs_147_2022',101,pages([33])).
et_specification('et_ocs_147_2022',101,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.9. O CONTRATADO deve permitir a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
et_provenance('c147_2022_et_00101','et_ocs_147_2022',paragraphs([101])).
et_provenance_page('c147_2022_et_00101','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00101','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00102','ET 2.3.1.10','2.3.1.10. O CONTRATADO deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
clause_of('c147_2022_et_00102','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',102,'2.3.1.10. O CONTRATADO deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
et_source_item('et_ocs_147_2022',102,'2.3.1.10').
et_source_location('et_ocs_147_2022',102,pages([33])).
et_specification('et_ocs_147_2022',102,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.10. O CONTRATADO deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
et_provenance('c147_2022_et_00102','et_ocs_147_2022',paragraphs([102])).
et_provenance_page('c147_2022_et_00102','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00102','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00103','ET 2.3.1.11','2.3.1.11. O CONTRATADO deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
clause_of('c147_2022_et_00103','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',103,'2.3.1.11. O CONTRATADO deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
et_source_item('et_ocs_147_2022',103,'2.3.1.11').
et_source_location('et_ocs_147_2022',103,pages([33])).
et_specification('et_ocs_147_2022',103,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.11. O CONTRATADO deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
et_provenance('c147_2022_et_00103','et_ocs_147_2022',paragraphs([103])).
et_provenance_page('c147_2022_et_00103','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00103','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00104','ET 2.3.1.12','2.3.1.12. O CONTRATADO deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
clause_of('c147_2022_et_00104','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',104,'2.3.1.12. O CONTRATADO deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
et_source_item('et_ocs_147_2022',104,'2.3.1.12').
et_source_location('et_ocs_147_2022',104,pages([33])).
et_specification('et_ocs_147_2022',104,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.12. O CONTRATADO deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
et_provenance('c147_2022_et_00104','et_ocs_147_2022',paragraphs([104])).
et_provenance_page('c147_2022_et_00104','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00104','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00105','ET 2.3.1.13','2.3.1.13. O CONTRATADO deve armazenar os dados corporativos do BNDES (em repouso), quando em ambiente externo ao BNDES, com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
clause_of('c147_2022_et_00105','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',105,'2.3.1.13. O CONTRATADO deve armazenar os dados corporativos do BNDES (em repouso), quando em ambiente externo ao BNDES, com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
et_source_item('et_ocs_147_2022',105,'2.3.1.13').
et_source_location('et_ocs_147_2022',105,pages([33])).
et_specification('et_ocs_147_2022',105,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.13. O CONTRATADO deve armazenar os dados corporativos do BNDES (em repouso), quando em ambiente externo ao BNDES, com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
et_provenance('c147_2022_et_00105','et_ocs_147_2022',paragraphs([105])).
et_provenance_page('c147_2022_et_00105','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00105','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00106','ET 2.3.1.14','2.3.1.14. O CONTRATADO deve permitir, para todos os serviços que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
clause_of('c147_2022_et_00106','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',106,'2.3.1.14. O CONTRATADO deve permitir, para todos os serviços que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
et_source_item('et_ocs_147_2022',106,'2.3.1.14').
et_source_location('et_ocs_147_2022',106,pages([33])).
et_specification('et_ocs_147_2022',106,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.14. O CONTRATADO deve permitir, para todos os serviços que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
et_provenance('c147_2022_et_00106','et_ocs_147_2022',paragraphs([106])).
et_provenance_page('c147_2022_et_00106','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_et_00106','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00107','ET 2.3.1.15','2.3.1.15. O CONTRATADO deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
clause_of('c147_2022_et_00107','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',107,'2.3.1.15. O CONTRATADO deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_source_item('et_ocs_147_2022',107,'2.3.1.15').
et_source_location('et_ocs_147_2022',107,pages([34])).
et_specification('et_ocs_147_2022',107,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.15. O CONTRATADO deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_provenance('c147_2022_et_00107','et_ocs_147_2022',paragraphs([107])).
et_provenance_page('c147_2022_et_00107','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00107','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00108','ET 2.3.1.16','2.3.1.16. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, o CONTRATADO deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder do CONTRATADO; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
clause_of('c147_2022_et_00108','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',108,'2.3.1.16. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, o CONTRATADO deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder do CONTRATADO; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
et_source_item('et_ocs_147_2022',108,'2.3.1.16').
et_source_location('et_ocs_147_2022',108,pages([34])).
et_specification('et_ocs_147_2022',108,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.16. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, o CONTRATADO deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder do CONTRATADO; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
et_provenance('c147_2022_et_00108','et_ocs_147_2022',paragraphs([108])).
et_provenance_page('c147_2022_et_00108','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00108','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00109','ET 2.3.1.17','2.3.1.17. O CONTRATADO deve dispor de processo(s) de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
clause_of('c147_2022_et_00109','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',109,'2.3.1.17. O CONTRATADO deve dispor de processo(s) de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
et_source_item('et_ocs_147_2022',109,'2.3.1.17').
et_source_location('et_ocs_147_2022',109,pages([34])).
et_specification('et_ocs_147_2022',109,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.17. O CONTRATADO deve dispor de processo(s) de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
et_provenance('c147_2022_et_00109','et_ocs_147_2022',paragraphs([109])).
et_provenance_page('c147_2022_et_00109','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00109','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00110','ET 2.3.1.18','2.3.1.18. O CONTRATADO deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
clause_of('c147_2022_et_00110','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',110,'2.3.1.18. O CONTRATADO deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
et_source_item('et_ocs_147_2022',110,'2.3.1.18').
et_source_location('et_ocs_147_2022',110,pages([34])).
et_specification('et_ocs_147_2022',110,'voip_sbc_recording_and_billing_services','documented_item','2.3.1.18. O CONTRATADO deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
et_provenance('c147_2022_et_00110','et_ocs_147_2022',paragraphs([110])).
et_provenance_page('c147_2022_et_00110','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00110','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00111','ET 2.4','2.4. SERVIÇO DE TREINAMENTO').
clause_of('c147_2022_et_00111','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',111,'2.4. SERVIÇO DE TREINAMENTO').
et_source_item('et_ocs_147_2022',111,'2.4').
et_source_location('et_ocs_147_2022',111,pages([34])).
et_specification('et_ocs_147_2022',111,'voip_sbc_recording_and_billing_services','documented_item','2.4. SERVIÇO DE TREINAMENTO').
et_provenance('c147_2022_et_00111','et_ocs_147_2022',paragraphs([111])).
et_provenance_page('c147_2022_et_00111','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00111','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00112','ET 2.4.1','2.4.1. O CONTRATADO deverá prestar treinamento na solução contratada para uma turma de até 8 (oito) participantes.').
clause_of('c147_2022_et_00112','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',112,'2.4.1. O CONTRATADO deverá prestar treinamento na solução contratada para uma turma de até 8 (oito) participantes.').
et_source_item('et_ocs_147_2022',112,'2.4.1').
et_source_location('et_ocs_147_2022',112,pages([34])).
et_specification('et_ocs_147_2022',112,'voip_sbc_recording_and_billing_services','documented_item','2.4.1. O CONTRATADO deverá prestar treinamento na solução contratada para uma turma de até 8 (oito) participantes.').
et_provenance('c147_2022_et_00112','et_ocs_147_2022',paragraphs([112])).
et_provenance_page('c147_2022_et_00112','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00112','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00113','ET 2.4.2','2.4.2. A carga horária mínima do treinamento é de 20 (vinte) horas.').
clause_of('c147_2022_et_00113','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',113,'2.4.2. A carga horária mínima do treinamento é de 20 (vinte) horas.').
et_source_item('et_ocs_147_2022',113,'2.4.2').
et_source_location('et_ocs_147_2022',113,pages([34])).
et_specification('et_ocs_147_2022',113,'voip_sbc_recording_and_billing_services','documented_item','2.4.2. A carga horária mínima do treinamento é de 20 (vinte) horas.').
et_provenance('c147_2022_et_00113','et_ocs_147_2022',paragraphs([113])).
et_provenance_page('c147_2022_et_00113','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00113','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00114','ET 2.4.3','2.4.3. O treinamento será ministrado online. Toda a infraestrutura de acesso remoto, laboratório e materiais didáticos necessários para o treinamento são de responsabilidade do CONTRATADO, não cabendo ao BNDES nenhum custo extra com esses ambientes de treinamento ou materiais didáticos.').
clause_of('c147_2022_et_00114','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',114,'2.4.3. O treinamento será ministrado online. Toda a infraestrutura de acesso remoto, laboratório e materiais didáticos necessários para o treinamento são de responsabilidade do CONTRATADO, não cabendo ao BNDES nenhum custo extra com esses ambientes de treinamento ou materiais didáticos.').
et_source_item('et_ocs_147_2022',114,'2.4.3').
et_source_location('et_ocs_147_2022',114,pages([34])).
et_specification('et_ocs_147_2022',114,'voip_sbc_recording_and_billing_services','documented_item','2.4.3. O treinamento será ministrado online. Toda a infraestrutura de acesso remoto, laboratório e materiais didáticos necessários para o treinamento são de responsabilidade do CONTRATADO, não cabendo ao BNDES nenhum custo extra com esses ambientes de treinamento ou materiais didáticos.').
et_provenance('c147_2022_et_00114','et_ocs_147_2022',paragraphs([114])).
et_provenance_page('c147_2022_et_00114','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00114','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00115','ET 2.4.4','2.4.4. A definição do horário em que ocorrerá o treinamento será acordada entre o BNDES e o CONTRATADO, sendo que deverão ocorrer obrigatoriamente em dias úteis, no horário').
clause_of('c147_2022_et_00115','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',115,'2.4.4. A definição do horário em que ocorrerá o treinamento será acordada entre o BNDES e o CONTRATADO, sendo que deverão ocorrer obrigatoriamente em dias úteis, no horário').
et_source_item('et_ocs_147_2022',115,'2.4.4').
et_source_location('et_ocs_147_2022',115,pages([34])).
et_specification('et_ocs_147_2022',115,'voip_sbc_recording_and_billing_services','documented_item','2.4.4. A definição do horário em que ocorrerá o treinamento será acordada entre o BNDES e o CONTRATADO, sendo que deverão ocorrer obrigatoriamente em dias úteis, no horário').
et_provenance('c147_2022_et_00115','et_ocs_147_2022',paragraphs([115])).
et_provenance_page('c147_2022_et_00115','et_ocs_147_2022',pages([34])).
et_clause_scope('c147_2022_et_00115','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00116','ET 2.4.4','compreendido entre 9h e 20h, com cada aula diária tendo a duração máxima de 4 (quatro) horas.').
clause_of('c147_2022_et_00116','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',116,'compreendido entre 9h e 20h, com cada aula diária tendo a duração máxima de 4 (quatro) horas.').
et_source_item('et_ocs_147_2022',116,'pagina_35').
et_source_location('et_ocs_147_2022',116,pages([35])).
et_specification('et_ocs_147_2022',116,'voip_sbc_recording_and_billing_services','documented_item','compreendido entre 9h e 20h, com cada aula diária tendo a duração máxima de 4 (quatro) horas.').
et_provenance('c147_2022_et_00116','et_ocs_147_2022',paragraphs([116])).
et_provenance_page('c147_2022_et_00116','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00116','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00117','ET 2.4.5','2.4.5. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
clause_of('c147_2022_et_00117','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',117,'2.4.5. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
et_source_item('et_ocs_147_2022',117,'2.4.5').
et_source_location('et_ocs_147_2022',117,pages([35])).
et_specification('et_ocs_147_2022',117,'voip_sbc_recording_and_billing_services','documented_item','2.4.5. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
et_provenance('c147_2022_et_00117','et_ocs_147_2022',paragraphs([117])).
et_provenance_page('c147_2022_et_00117','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00117','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00118','ET 2.4.6','2.4.6. A solicitação de treinamento será enviada pelo Gestor do contrato através de e-mail.').
clause_of('c147_2022_et_00118','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',118,'2.4.6. A solicitação de treinamento será enviada pelo Gestor do contrato através de e-mail.').
et_source_item('et_ocs_147_2022',118,'2.4.6').
et_source_location('et_ocs_147_2022',118,pages([35])).
et_specification('et_ocs_147_2022',118,'voip_sbc_recording_and_billing_services','documented_item','2.4.6. A solicitação de treinamento será enviada pelo Gestor do contrato através de e-mail.').
et_provenance('c147_2022_et_00118','et_ocs_147_2022',paragraphs([118])).
et_provenance_page('c147_2022_et_00118','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00118','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00119','ET 2.4.7','2.4.7. O CONTRATADO deverá submeter ao BNDES em até 5 (cinco) dias úteis, contados a partir da Solicitação do Treinamento, os seguintes itens: • Cronograma de execução do serviço de treinamento. • A ementa e o material didático do treinamento para análise e aprovação do BNDES. • Relação dos profissionais que irão ministrar o o treinamento, com a comprovação documental aludida no item 2.4.5;. • Descrição completa do ambiente de treinamento e formas de acesso.').
clause_of('c147_2022_et_00119','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',119,'2.4.7. O CONTRATADO deverá submeter ao BNDES em até 5 (cinco) dias úteis, contados a partir da Solicitação do Treinamento, os seguintes itens: • Cronograma de execução do serviço de treinamento. • A ementa e o material didático do treinamento para análise e aprovação do BNDES. • Relação dos profissionais que irão ministrar o o treinamento, com a comprovação documental aludida no item 2.4.5;. • Descrição completa do ambiente de treinamento e formas de acesso.').
et_source_item('et_ocs_147_2022',119,'2.4.7').
et_source_location('et_ocs_147_2022',119,pages([35])).
et_specification('et_ocs_147_2022',119,'voip_sbc_recording_and_billing_services','documented_item','2.4.7. O CONTRATADO deverá submeter ao BNDES em até 5 (cinco) dias úteis, contados a partir da Solicitação do Treinamento, os seguintes itens: • Cronograma de execução do serviço de treinamento. • A ementa e o material didático do treinamento para análise e aprovação do BNDES. • Relação dos profissionais que irão ministrar o o treinamento, com a comprovação documental aludida no item 2.4.5;. • Descrição completa do ambiente de treinamento e formas de acesso.').
et_provenance('c147_2022_et_00119','et_ocs_147_2022',paragraphs([119])).
et_provenance_page('c147_2022_et_00119','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00119','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00120','ET 2.4.8','2.4.8. O ambiente computacional do treinamento deverá ser distinto do ambiente computacional em implantação. Caberá ao CONTRATADO instalar e configurar este ambiente computacional exclusivamente para o treinamento.').
clause_of('c147_2022_et_00120','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',120,'2.4.8. O ambiente computacional do treinamento deverá ser distinto do ambiente computacional em implantação. Caberá ao CONTRATADO instalar e configurar este ambiente computacional exclusivamente para o treinamento.').
et_source_item('et_ocs_147_2022',120,'2.4.8').
et_source_location('et_ocs_147_2022',120,pages([35])).
et_specification('et_ocs_147_2022',120,'voip_sbc_recording_and_billing_services','documented_item','2.4.8. O ambiente computacional do treinamento deverá ser distinto do ambiente computacional em implantação. Caberá ao CONTRATADO instalar e configurar este ambiente computacional exclusivamente para o treinamento.').
et_provenance('c147_2022_et_00120','et_ocs_147_2022',paragraphs([120])).
et_provenance_page('c147_2022_et_00120','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00120','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00121','ET 2.4.9','2.4.9. O CONTRATADO deverá fornecer material didático oficial dos fabricantes das soluções associadas aos respectivos serviços, em português ou inglês, somente em mídia digital.').
clause_of('c147_2022_et_00121','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',121,'2.4.9. O CONTRATADO deverá fornecer material didático oficial dos fabricantes das soluções associadas aos respectivos serviços, em português ou inglês, somente em mídia digital.').
et_source_item('et_ocs_147_2022',121,'2.4.9').
et_source_location('et_ocs_147_2022',121,pages([35])).
et_specification('et_ocs_147_2022',121,'voip_sbc_recording_and_billing_services','documented_item','2.4.9. O CONTRATADO deverá fornecer material didático oficial dos fabricantes das soluções associadas aos respectivos serviços, em português ou inglês, somente em mídia digital.').
et_provenance('c147_2022_et_00121','et_ocs_147_2022',paragraphs([121])).
et_provenance_page('c147_2022_et_00121','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00121','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00122','ET 2.4.10','2.4.10. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, o CONTRATADO deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c147_2022_et_00122','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',122,'2.4.10. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, o CONTRATADO deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_147_2022',122,'2.4.10').
et_source_location('et_ocs_147_2022',122,pages([35])).
et_specification('et_ocs_147_2022',122,'voip_sbc_recording_and_billing_services','documented_item','2.4.10. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, o CONTRATADO deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c147_2022_et_00122','et_ocs_147_2022',paragraphs([122])).
et_provenance_page('c147_2022_et_00122','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00122','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00123','ET 2.4.11','2.4.11. O conteúdo deverá abranger parte teórica e prática, dando uma visão geral dos procedimentos de operação, configuração, manutenção, monitoração e depuração de falhas, e contemplando também os seguintes tópicos específicos:').
clause_of('c147_2022_et_00123','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',123,'2.4.11. O conteúdo deverá abranger parte teórica e prática, dando uma visão geral dos procedimentos de operação, configuração, manutenção, monitoração e depuração de falhas, e contemplando também os seguintes tópicos específicos:').
et_source_item('et_ocs_147_2022',123,'2.4.11').
et_source_location('et_ocs_147_2022',123,pages([35])).
et_specification('et_ocs_147_2022',123,'voip_sbc_recording_and_billing_services','documented_item','2.4.11. O conteúdo deverá abranger parte teórica e prática, dando uma visão geral dos procedimentos de operação, configuração, manutenção, monitoração e depuração de falhas, e contemplando também os seguintes tópicos específicos:').
et_provenance('c147_2022_et_00123','et_ocs_147_2022',paragraphs([123])).
et_provenance_page('c147_2022_et_00123','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00123','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00124','ET 2.4.11.1','2.4.11.1. Serviço SBC • Funcionamento básico da interconexão SBC direct routing x ambiente Microsoft Teams. • Funcionamento básico da interconexão SBC direct routing x sistemas de telefonia corporativa do BNDES.').
clause_of('c147_2022_et_00124','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',124,'2.4.11.1. Serviço SBC • Funcionamento básico da interconexão SBC direct routing x ambiente Microsoft Teams. • Funcionamento básico da interconexão SBC direct routing x sistemas de telefonia corporativa do BNDES.').
et_source_item('et_ocs_147_2022',124,'2.4.11.1').
et_source_location('et_ocs_147_2022',124,pages([35])).
et_specification('et_ocs_147_2022',124,'voip_sbc_recording_and_billing_services','documented_item','2.4.11.1. Serviço SBC • Funcionamento básico da interconexão SBC direct routing x ambiente Microsoft Teams. • Funcionamento básico da interconexão SBC direct routing x sistemas de telefonia corporativa do BNDES.').
et_provenance('c147_2022_et_00124','et_ocs_147_2022',paragraphs([124])).
et_provenance_page('c147_2022_et_00124','et_ocs_147_2022',pages([35])).
et_clause_scope('c147_2022_et_00124','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00125','ET 2.4.11.1','• Funcionamento básico da interconexão SBC direct routing x links de telefonia da rede pública contratados pelo BNDES. • Funcionamento, configuração e provisionamento dos dispositivos SIP padrão. • Integração com o AD do BNDES. • Gerenciamento de usuários e seus respectivos privilégios. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de gerência. • Exportação e backup dos CDRs. • Apresentação e elaboração dos relatórios disponíveis.').
clause_of('c147_2022_et_00125','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',125,'• Funcionamento básico da interconexão SBC direct routing x links de telefonia da rede pública contratados pelo BNDES. • Funcionamento, configuração e provisionamento dos dispositivos SIP padrão. • Integração com o AD do BNDES. • Gerenciamento de usuários e seus respectivos privilégios. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de gerência. • Exportação e backup dos CDRs. • Apresentação e elaboração dos relatórios disponíveis.').
et_source_item('et_ocs_147_2022',125,'pagina_36').
et_source_location('et_ocs_147_2022',125,pages([36])).
et_specification('et_ocs_147_2022',125,'voip_sbc_recording_and_billing_services','documented_item','• Funcionamento básico da interconexão SBC direct routing x links de telefonia da rede pública contratados pelo BNDES. • Funcionamento, configuração e provisionamento dos dispositivos SIP padrão. • Integração com o AD do BNDES. • Gerenciamento de usuários e seus respectivos privilégios. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de gerência. • Exportação e backup dos CDRs. • Apresentação e elaboração dos relatórios disponíveis.').
et_provenance('c147_2022_et_00125','et_ocs_147_2022',paragraphs([125])).
et_provenance_page('c147_2022_et_00125','et_ocs_147_2022',pages([36])).
et_clause_scope('c147_2022_et_00125','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00126','ET 2.4.11.2','2.4.11.2. Gravação • Funcionamento básico da interconexão gravação x ambiente Microsoft Teams. • Controle de uso das licenças de gravação. • Exportação e backup das gravações. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Sistema de gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
clause_of('c147_2022_et_00126','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',126,'2.4.11.2. Gravação • Funcionamento básico da interconexão gravação x ambiente Microsoft Teams. • Controle de uso das licenças de gravação. • Exportação e backup das gravações. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Sistema de gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
et_source_item('et_ocs_147_2022',126,'2.4.11.2').
et_source_location('et_ocs_147_2022',126,pages([36])).
et_specification('et_ocs_147_2022',126,'voip_sbc_recording_and_billing_services','documented_item','2.4.11.2. Gravação • Funcionamento básico da interconexão gravação x ambiente Microsoft Teams. • Controle de uso das licenças de gravação. • Exportação e backup das gravações. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Sistema de gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
et_provenance('c147_2022_et_00126','et_ocs_147_2022',paragraphs([126])).
et_provenance_page('c147_2022_et_00126','et_ocs_147_2022',pages([36])).
et_clause_scope('c147_2022_et_00126','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00127','ET 2.4.11.3','2.4.11.3. Tarifação • Funcionamento básico da interconexão SBC x Tarifador. • Integração com o AD do BNDES. • Importação da estrutura organizacional do BNDES, seus centros de custo e os respectivos usuários. • Conciliação de contas de operadoras de telefonia. • Importação e backup dos bilhetes. • Armazenamento de dados no banco de dados relacional do BNDES. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de Gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
clause_of('c147_2022_et_00127','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',127,'2.4.11.3. Tarifação • Funcionamento básico da interconexão SBC x Tarifador. • Integração com o AD do BNDES. • Importação da estrutura organizacional do BNDES, seus centros de custo e os respectivos usuários. • Conciliação de contas de operadoras de telefonia. • Importação e backup dos bilhetes. • Armazenamento de dados no banco de dados relacional do BNDES. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de Gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
et_source_item('et_ocs_147_2022',127,'2.4.11.3').
et_source_location('et_ocs_147_2022',127,pages([36])).
et_specification('et_ocs_147_2022',127,'voip_sbc_recording_and_billing_services','documented_item','2.4.11.3. Tarifação • Funcionamento básico da interconexão SBC x Tarifador. • Integração com o AD do BNDES. • Importação da estrutura organizacional do BNDES, seus centros de custo e os respectivos usuários. • Conciliação de contas de operadoras de telefonia. • Importação e backup dos bilhetes. • Armazenamento de dados no banco de dados relacional do BNDES. • Configuração geral do serviço. • Operação, manutenção e monitoração do serviço. • Controle de uso das licenças contratadas. • Sistema de Gerência. • Elaboração de relatórios através do sistema de gerenciamento.').
et_provenance('c147_2022_et_00127','et_ocs_147_2022',paragraphs([127])).
et_provenance_page('c147_2022_et_00127','et_ocs_147_2022',pages([36])).
et_clause_scope('c147_2022_et_00127','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00128','ET 2.4.11.4','2.4.11.4. É permitido ao CONTRATADO subcontratar o serviço de treinamento.').
clause_of('c147_2022_et_00128','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',128,'2.4.11.4. É permitido ao CONTRATADO subcontratar o serviço de treinamento.').
et_source_item('et_ocs_147_2022',128,'2.4.11.4').
et_source_location('et_ocs_147_2022',128,pages([36])).
et_specification('et_ocs_147_2022',128,'voip_sbc_recording_and_billing_services','documented_item','2.4.11.4. É permitido ao CONTRATADO subcontratar o serviço de treinamento.').
et_provenance('c147_2022_et_00128','et_ocs_147_2022',paragraphs([128])).
et_provenance_page('c147_2022_et_00128','et_ocs_147_2022',pages([36])).
et_clause_scope('c147_2022_et_00128','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00129','ET 2.4.11.5','2.4.11.5. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
clause_of('c147_2022_et_00129','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',129,'2.4.11.5. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
et_source_item('et_ocs_147_2022',129,'2.4.11.5').
et_source_location('et_ocs_147_2022',129,pages([37])).
et_specification('et_ocs_147_2022',129,'voip_sbc_recording_and_billing_services','documented_item','2.4.11.5. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
et_provenance('c147_2022_et_00129','et_ocs_147_2022',paragraphs([129])).
et_provenance_page('c147_2022_et_00129','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00129','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00130','ET 2.5','2.5. SERVIÇO DE IMPLANTAÇÃO').
clause_of('c147_2022_et_00130','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',130,'2.5. SERVIÇO DE IMPLANTAÇÃO').
et_source_item('et_ocs_147_2022',130,'2.5').
et_source_location('et_ocs_147_2022',130,pages([37])).
et_specification('et_ocs_147_2022',130,'voip_sbc_recording_and_billing_services','documented_item','2.5. SERVIÇO DE IMPLANTAÇÃO').
et_provenance('c147_2022_et_00130','et_ocs_147_2022',paragraphs([130])).
et_provenance_page('c147_2022_et_00130','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00130','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00131','ET 2.5.1','2.5.1. O serviço de implantação é constituído da efetiva configuração e instalação do serviço, além das etapas de teste de funcionalidades e operação assistida.').
clause_of('c147_2022_et_00131','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',131,'2.5.1. O serviço de implantação é constituído da efetiva configuração e instalação do serviço, além das etapas de teste de funcionalidades e operação assistida.').
et_source_item('et_ocs_147_2022',131,'2.5.1').
et_source_location('et_ocs_147_2022',131,pages([37])).
et_specification('et_ocs_147_2022',131,'voip_sbc_recording_and_billing_services','documented_item','2.5.1. O serviço de implantação é constituído da efetiva configuração e instalação do serviço, além das etapas de teste de funcionalidades e operação assistida.').
et_provenance('c147_2022_et_00131','et_ocs_147_2022',paragraphs([131])).
et_provenance_page('c147_2022_et_00131','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00131','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00132','ET 2.5.2','2.5.2. O CONTRATADO deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Implantação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações que serão implantadas. Esse documento deverá considerar os requisitos técnicos especificados neste documento e conter, no mínimo, a descrição das configurações recomendadas para a solução contratada.').
clause_of('c147_2022_et_00132','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',132,'2.5.2. O CONTRATADO deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Implantação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações que serão implantadas. Esse documento deverá considerar os requisitos técnicos especificados neste documento e conter, no mínimo, a descrição das configurações recomendadas para a solução contratada.').
et_source_item('et_ocs_147_2022',132,'2.5.2').
et_source_location('et_ocs_147_2022',132,pages([37])).
et_specification('et_ocs_147_2022',132,'voip_sbc_recording_and_billing_services','documented_item','2.5.2. O CONTRATADO deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Implantação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações que serão implantadas. Esse documento deverá considerar os requisitos técnicos especificados neste documento e conter, no mínimo, a descrição das configurações recomendadas para a solução contratada.').
et_provenance('c147_2022_et_00132','et_ocs_147_2022',paragraphs([132])).
et_provenance_page('c147_2022_et_00132','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00132','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00133','ET 2.5.3','2.5.3. A Implantação deverá ser realizada por pessoal técnico especializado fornecido pelo CONTRATADO e deverá ser realizada em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
clause_of('c147_2022_et_00133','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',133,'2.5.3. A Implantação deverá ser realizada por pessoal técnico especializado fornecido pelo CONTRATADO e deverá ser realizada em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_source_item('et_ocs_147_2022',133,'2.5.3').
et_source_location('et_ocs_147_2022',133,pages([37])).
et_specification('et_ocs_147_2022',133,'voip_sbc_recording_and_billing_services','documented_item','2.5.3. A Implantação deverá ser realizada por pessoal técnico especializado fornecido pelo CONTRATADO e deverá ser realizada em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_provenance('c147_2022_et_00133','et_ocs_147_2022',paragraphs([133])).
et_provenance_page('c147_2022_et_00133','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00133','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00134','ET 2.5.4','2.5.4. Todo o processo de Implantação deverá ser acompanhado por técnicos do BNDES e o CONTRATADO deverá repassar conhecimentos dos componentes da solução contratada durante a implantação.').
clause_of('c147_2022_et_00134','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',134,'2.5.4. Todo o processo de Implantação deverá ser acompanhado por técnicos do BNDES e o CONTRATADO deverá repassar conhecimentos dos componentes da solução contratada durante a implantação.').
et_source_item('et_ocs_147_2022',134,'2.5.4').
et_source_location('et_ocs_147_2022',134,pages([37])).
et_specification('et_ocs_147_2022',134,'voip_sbc_recording_and_billing_services','documented_item','2.5.4. Todo o processo de Implantação deverá ser acompanhado por técnicos do BNDES e o CONTRATADO deverá repassar conhecimentos dos componentes da solução contratada durante a implantação.').
et_provenance('c147_2022_et_00134','et_ocs_147_2022',paragraphs([134])).
et_provenance_page('c147_2022_et_00134','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00134','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00135','ET 2.5.5','2.5.5. O CONTRATADO deverá realizar todas as configurações planejadas para a solução contratada de forma a implantar a solução com todas as funcionalidades especificadas neste documento e de acordo com a arquitetura planejada junto com a equipe do BNDES no Plano de Implantação.').
clause_of('c147_2022_et_00135','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',135,'2.5.5. O CONTRATADO deverá realizar todas as configurações planejadas para a solução contratada de forma a implantar a solução com todas as funcionalidades especificadas neste documento e de acordo com a arquitetura planejada junto com a equipe do BNDES no Plano de Implantação.').
et_source_item('et_ocs_147_2022',135,'2.5.5').
et_source_location('et_ocs_147_2022',135,pages([37])).
et_specification('et_ocs_147_2022',135,'voip_sbc_recording_and_billing_services','documented_item','2.5.5. O CONTRATADO deverá realizar todas as configurações planejadas para a solução contratada de forma a implantar a solução com todas as funcionalidades especificadas neste documento e de acordo com a arquitetura planejada junto com a equipe do BNDES no Plano de Implantação.').
et_provenance('c147_2022_et_00135','et_ocs_147_2022',paragraphs([135])).
et_provenance_page('c147_2022_et_00135','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00135','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00136','ET 2.5.6','2.5.6. Serão concedidos aos profissionais do CONTRATADO somente os privilégios estritamente necessários para a prestação dos serviços na infraestrutura de TI do BNDES.').
clause_of('c147_2022_et_00136','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',136,'2.5.6. Serão concedidos aos profissionais do CONTRATADO somente os privilégios estritamente necessários para a prestação dos serviços na infraestrutura de TI do BNDES.').
et_source_item('et_ocs_147_2022',136,'2.5.6').
et_source_location('et_ocs_147_2022',136,pages([37])).
et_specification('et_ocs_147_2022',136,'voip_sbc_recording_and_billing_services','documented_item','2.5.6. Serão concedidos aos profissionais do CONTRATADO somente os privilégios estritamente necessários para a prestação dos serviços na infraestrutura de TI do BNDES.').
et_provenance('c147_2022_et_00136','et_ocs_147_2022',paragraphs([136])).
et_provenance_page('c147_2022_et_00136','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00136','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00137','ET 2.5.6.1','2.5.6.1. Nos casos em que não for possível manter a confidencialidade das informações, o BNDES pode optar por não conceder acesso, sendo as operações de implantação executadas por técnicos do BNDES, sob orientação do CONTRATADO.').
clause_of('c147_2022_et_00137','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',137,'2.5.6.1. Nos casos em que não for possível manter a confidencialidade das informações, o BNDES pode optar por não conceder acesso, sendo as operações de implantação executadas por técnicos do BNDES, sob orientação do CONTRATADO.').
et_source_item('et_ocs_147_2022',137,'2.5.6.1').
et_source_location('et_ocs_147_2022',137,pages([37])).
et_specification('et_ocs_147_2022',137,'voip_sbc_recording_and_billing_services','documented_item','2.5.6.1. Nos casos em que não for possível manter a confidencialidade das informações, o BNDES pode optar por não conceder acesso, sendo as operações de implantação executadas por técnicos do BNDES, sob orientação do CONTRATADO.').
et_provenance('c147_2022_et_00137','et_ocs_147_2022',paragraphs([137])).
et_provenance_page('c147_2022_et_00137','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_et_00137','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00138','ET 2.5.7','2.5.7. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes.').
clause_of('c147_2022_et_00138','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',138,'2.5.7. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes.').
et_source_item('et_ocs_147_2022',138,'2.5.7').
et_source_location('et_ocs_147_2022',138,pages([38])).
et_specification('et_ocs_147_2022',138,'voip_sbc_recording_and_billing_services','documented_item','2.5.7. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes.').
et_provenance('c147_2022_et_00138','et_ocs_147_2022',paragraphs([138])).
et_provenance_page('c147_2022_et_00138','et_ocs_147_2022',pages([38])).
et_clause_scope('c147_2022_et_00138','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00139','ET 2.5.8','2.5.8. Os erros e problemas da solução contratada que ocorrerem durante sua implantação deverão ser tratados e resolvidos pelo CONTRATADO.').
clause_of('c147_2022_et_00139','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',139,'2.5.8. Os erros e problemas da solução contratada que ocorrerem durante sua implantação deverão ser tratados e resolvidos pelo CONTRATADO.').
et_source_item('et_ocs_147_2022',139,'2.5.8').
et_source_location('et_ocs_147_2022',139,pages([38])).
et_specification('et_ocs_147_2022',139,'voip_sbc_recording_and_billing_services','documented_item','2.5.8. Os erros e problemas da solução contratada que ocorrerem durante sua implantação deverão ser tratados e resolvidos pelo CONTRATADO.').
et_provenance('c147_2022_et_00139','et_ocs_147_2022',paragraphs([139])).
et_provenance_page('c147_2022_et_00139','et_ocs_147_2022',pages([38])).
et_clause_scope('c147_2022_et_00139','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00140','ET 2.5.9','2.5.9. A seguir são descritos os principais pontos que devem ser cobertos pelo Plano de Implantação..').
clause_of('c147_2022_et_00140','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',140,'2.5.9. A seguir são descritos os principais pontos que devem ser cobertos pelo Plano de Implantação..').
et_source_item('et_ocs_147_2022',140,'2.5.9').
et_source_location('et_ocs_147_2022',140,pages([38])).
et_specification('et_ocs_147_2022',140,'voip_sbc_recording_and_billing_services','documented_item','2.5.9. A seguir são descritos os principais pontos que devem ser cobertos pelo Plano de Implantação..').
et_provenance('c147_2022_et_00140','et_ocs_147_2022',paragraphs([140])).
et_provenance_page('c147_2022_et_00140','et_ocs_147_2022',pages([38])).
et_clause_scope('c147_2022_et_00140','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00141','ET 2.5.9.1','2.5.9.1. em relação ao serviço SBC, a configuração: • dos entroncamentos SIP de todas as entidades com as quais o SBC se comunicará por esse protocolo, dentre as quais a rede de telefonia pública. • dos roteamentos necessários no Teams e no SBC para que seja possível a comunicação entre os usuários Teams e as entidades SIP que entroncam com o SBC. • do armazenamento dos bilhetes (CDR) e o envio destes para o serviço de tarifação. • de políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • do envio de traps SNMP. • do envio dos logs dos elementos constituintes do serviço para servidor de logs remoto do BNDES. • do provisionamento e registro de aparelhos SIP padrão a partir dos nomes de usuários e números de ramais fornecidos pelo BNDES, realizando ou recebendo chamadas internas e externas.').
clause_of('c147_2022_et_00141','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',141,'2.5.9.1. em relação ao serviço SBC, a configuração: • dos entroncamentos SIP de todas as entidades com as quais o SBC se comunicará por esse protocolo, dentre as quais a rede de telefonia pública. • dos roteamentos necessários no Teams e no SBC para que seja possível a comunicação entre os usuários Teams e as entidades SIP que entroncam com o SBC. • do armazenamento dos bilhetes (CDR) e o envio destes para o serviço de tarifação. • de políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • do envio de traps SNMP. • do envio dos logs dos elementos constituintes do serviço para servidor de logs remoto do BNDES. • do provisionamento e registro de aparelhos SIP padrão a partir dos nomes de usuários e números de ramais fornecidos pelo BNDES, realizando ou recebendo chamadas internas e externas.').
et_source_item('et_ocs_147_2022',141,'2.5.9.1').
et_source_location('et_ocs_147_2022',141,pages([38])).
et_specification('et_ocs_147_2022',141,'voip_sbc_recording_and_billing_services','documented_item','2.5.9.1. em relação ao serviço SBC, a configuração: • dos entroncamentos SIP de todas as entidades com as quais o SBC se comunicará por esse protocolo, dentre as quais a rede de telefonia pública. • dos roteamentos necessários no Teams e no SBC para que seja possível a comunicação entre os usuários Teams e as entidades SIP que entroncam com o SBC. • do armazenamento dos bilhetes (CDR) e o envio destes para o serviço de tarifação. • de políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • do envio de traps SNMP. • do envio dos logs dos elementos constituintes do serviço para servidor de logs remoto do BNDES. • do provisionamento e registro de aparelhos SIP padrão a partir dos nomes de usuários e números de ramais fornecidos pelo BNDES, realizando ou recebendo chamadas internas e externas.').
et_provenance('c147_2022_et_00141','et_ocs_147_2022',paragraphs([141])).
et_provenance_page('c147_2022_et_00141','et_ocs_147_2022',pages([38])).
et_clause_scope('c147_2022_et_00141','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00142','ET 2.5.9.2','2.5.9.2. em relação ao serviço de gravação, configurar: • a integração com o Teams e a respectiva interface de gerência. • a comunicação entre a máquina virtual on-premises e o sistema de gravação na nuvem. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • políticas e procedimentos para ativar um perfil de usuário licenciado TEAMS para gravação compulsória(compliance). • o armazenamento das gravações on-premises em arquivos criptografados. • o mecanismo de exportação das gravações em formatos padrão de mercado. • a geração dos logs do sistema e o seu respectivo envio a servidor de logs remoto do BNDES. • o envio de traps SNMP.').
clause_of('c147_2022_et_00142','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',142,'2.5.9.2. em relação ao serviço de gravação, configurar: • a integração com o Teams e a respectiva interface de gerência. • a comunicação entre a máquina virtual on-premises e o sistema de gravação na nuvem. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • políticas e procedimentos para ativar um perfil de usuário licenciado TEAMS para gravação compulsória(compliance). • o armazenamento das gravações on-premises em arquivos criptografados. • o mecanismo de exportação das gravações em formatos padrão de mercado. • a geração dos logs do sistema e o seu respectivo envio a servidor de logs remoto do BNDES. • o envio de traps SNMP.').
et_source_item('et_ocs_147_2022',142,'2.5.9.2').
et_source_location('et_ocs_147_2022',142,pages([38])).
et_specification('et_ocs_147_2022',142,'voip_sbc_recording_and_billing_services','documented_item','2.5.9.2. em relação ao serviço de gravação, configurar: • a integração com o Teams e a respectiva interface de gerência. • a comunicação entre a máquina virtual on-premises e o sistema de gravação na nuvem. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • políticas e procedimentos para ativar um perfil de usuário licenciado TEAMS para gravação compulsória(compliance). • o armazenamento das gravações on-premises em arquivos criptografados. • o mecanismo de exportação das gravações em formatos padrão de mercado. • a geração dos logs do sistema e o seu respectivo envio a servidor de logs remoto do BNDES. • o envio de traps SNMP.').
et_provenance('c147_2022_et_00142','et_ocs_147_2022',paragraphs([142])).
et_provenance_page('c147_2022_et_00142','et_ocs_147_2022',pages([38])).
et_clause_scope('c147_2022_et_00142','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00143','ET 2.5.9.3','2.5.9.3. em relação ao serviço de tarifação, configurar: • o acesso à interface de gerência do sistema. • a importação dos dados da estrutura organizacional do BNDES, dos centros de custos e seus respectivos usuários. • a integração com o serviço SBC. • a importação dos bilhetes a serem processados. • a importação de contas telefônicas das operadoras. • procedimentos de auditoria e conciliação das contas telefônicas. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • o armazenamento dos dados no banco de dados relacional do BNDES. • a geração dos logs do sistema e seu envio para servidor específico do BNDES. • o envio de traps SNMP.').
clause_of('c147_2022_et_00143','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',143,'2.5.9.3. em relação ao serviço de tarifação, configurar: • o acesso à interface de gerência do sistema. • a importação dos dados da estrutura organizacional do BNDES, dos centros de custos e seus respectivos usuários. • a integração com o serviço SBC. • a importação dos bilhetes a serem processados. • a importação de contas telefônicas das operadoras. • procedimentos de auditoria e conciliação das contas telefônicas. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • o armazenamento dos dados no banco de dados relacional do BNDES. • a geração dos logs do sistema e seu envio para servidor específico do BNDES. • o envio de traps SNMP.').
et_source_item('et_ocs_147_2022',143,'2.5.9.3').
et_source_location('et_ocs_147_2022',143,pages([39])).
et_specification('et_ocs_147_2022',143,'voip_sbc_recording_and_billing_services','documented_item','2.5.9.3. em relação ao serviço de tarifação, configurar: • o acesso à interface de gerência do sistema. • a importação dos dados da estrutura organizacional do BNDES, dos centros de custos e seus respectivos usuários. • a integração com o serviço SBC. • a importação dos bilhetes a serem processados. • a importação de contas telefônicas das operadoras. • procedimentos de auditoria e conciliação das contas telefônicas. • políticas e procedimentos para validação dos usuários com acesso administrativo na solução. • o armazenamento dos dados no banco de dados relacional do BNDES. • a geração dos logs do sistema e seu envio para servidor específico do BNDES. • o envio de traps SNMP.').
et_provenance('c147_2022_et_00143','et_ocs_147_2022',paragraphs([143])).
et_provenance_page('c147_2022_et_00143','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00143','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00144','ET 2.5.10','2.5.10. Deverão ser disponibilizados pelo CONTRATADO ao final do Serviço de Implantação:').
clause_of('c147_2022_et_00144','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',144,'2.5.10. Deverão ser disponibilizados pelo CONTRATADO ao final do Serviço de Implantação:').
et_source_item('et_ocs_147_2022',144,'2.5.10').
et_source_location('et_ocs_147_2022',144,pages([39])).
et_specification('et_ocs_147_2022',144,'voip_sbc_recording_and_billing_services','documented_item','2.5.10. Deverão ser disponibilizados pelo CONTRATADO ao final do Serviço de Implantação:').
et_provenance('c147_2022_et_00144','et_ocs_147_2022',paragraphs([144])).
et_provenance_page('c147_2022_et_00144','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00144','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00145','ET 2.5.10.1','2.5.10.1. arquitetura (desenho), roteiros de implantação e de configuração de toda a solução SBC, gravação e tarifação.').
clause_of('c147_2022_et_00145','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',145,'2.5.10.1. arquitetura (desenho), roteiros de implantação e de configuração de toda a solução SBC, gravação e tarifação.').
et_source_item('et_ocs_147_2022',145,'2.5.10.1').
et_source_location('et_ocs_147_2022',145,pages([39])).
et_specification('et_ocs_147_2022',145,'voip_sbc_recording_and_billing_services','documented_item','2.5.10.1. arquitetura (desenho), roteiros de implantação e de configuração de toda a solução SBC, gravação e tarifação.').
et_provenance('c147_2022_et_00145','et_ocs_147_2022',paragraphs([145])).
et_provenance_page('c147_2022_et_00145','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00145','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00146','ET 2.5.10.2','2.5.10.2. guias, vídeo-aulas e boas práticas para tarefas do dia-a-dia que podem ser executadas pelo Service Desk do BNDES.').
clause_of('c147_2022_et_00146','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',146,'2.5.10.2. guias, vídeo-aulas e boas práticas para tarefas do dia-a-dia que podem ser executadas pelo Service Desk do BNDES.').
et_source_item('et_ocs_147_2022',146,'2.5.10.2').
et_source_location('et_ocs_147_2022',146,pages([39])).
et_specification('et_ocs_147_2022',146,'voip_sbc_recording_and_billing_services','documented_item','2.5.10.2. guias, vídeo-aulas e boas práticas para tarefas do dia-a-dia que podem ser executadas pelo Service Desk do BNDES.').
et_provenance('c147_2022_et_00146','et_ocs_147_2022',paragraphs([146])).
et_provenance_page('c147_2022_et_00146','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00146','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00147','ET 2.5.10.3','2.5.10.3. guias, vídeo-aulas e boas práticas para utilização dos serviços pelos seus respectivos usuários finais.').
clause_of('c147_2022_et_00147','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',147,'2.5.10.3. guias, vídeo-aulas e boas práticas para utilização dos serviços pelos seus respectivos usuários finais.').
et_source_item('et_ocs_147_2022',147,'2.5.10.3').
et_source_location('et_ocs_147_2022',147,pages([39])).
et_specification('et_ocs_147_2022',147,'voip_sbc_recording_and_billing_services','documented_item','2.5.10.3. guias, vídeo-aulas e boas práticas para utilização dos serviços pelos seus respectivos usuários finais.').
et_provenance('c147_2022_et_00147','et_ocs_147_2022',paragraphs([147])).
et_provenance_page('c147_2022_et_00147','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00147','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00148','ET 2.5.11','2.5.11. A entrega de toda a documentação acima é obrigatória para a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação da solução contratada.').
clause_of('c147_2022_et_00148','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',148,'2.5.11. A entrega de toda a documentação acima é obrigatória para a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação da solução contratada.').
et_source_item('et_ocs_147_2022',148,'2.5.11').
et_source_location('et_ocs_147_2022',148,pages([39])).
et_specification('et_ocs_147_2022',148,'voip_sbc_recording_and_billing_services','documented_item','2.5.11. A entrega de toda a documentação acima é obrigatória para a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação da solução contratada.').
et_provenance('c147_2022_et_00148','et_ocs_147_2022',paragraphs([148])).
et_provenance_page('c147_2022_et_00148','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00148','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00149','ET 2.5.12','2.5.12. Após a conclusão da etapa de instalação e configuração, o CONTRATADO deverá prestar Operação Assistida durante os 30 dias seguintes, auxiliando os técnicos do BNDES e principalmente o Service Desk do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados à solução contratada.').
clause_of('c147_2022_et_00149','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',149,'2.5.12. Após a conclusão da etapa de instalação e configuração, o CONTRATADO deverá prestar Operação Assistida durante os 30 dias seguintes, auxiliando os técnicos do BNDES e principalmente o Service Desk do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados à solução contratada.').
et_source_item('et_ocs_147_2022',149,'2.5.12').
et_source_location('et_ocs_147_2022',149,pages([39])).
et_specification('et_ocs_147_2022',149,'voip_sbc_recording_and_billing_services','documented_item','2.5.12. Após a conclusão da etapa de instalação e configuração, o CONTRATADO deverá prestar Operação Assistida durante os 30 dias seguintes, auxiliando os técnicos do BNDES e principalmente o Service Desk do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados à solução contratada.').
et_provenance('c147_2022_et_00149','et_ocs_147_2022',paragraphs([149])).
et_provenance_page('c147_2022_et_00149','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00149','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00150','ET 2.5.12.1','2.5.12.1. A Operação Assistida ocorrerá em dias úteis, das 10 horas às 19 horas, horário de Brasília.').
clause_of('c147_2022_et_00150','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',150,'2.5.12.1. A Operação Assistida ocorrerá em dias úteis, das 10 horas às 19 horas, horário de Brasília.').
et_source_item('et_ocs_147_2022',150,'2.5.12.1').
et_source_location('et_ocs_147_2022',150,pages([39])).
et_specification('et_ocs_147_2022',150,'voip_sbc_recording_and_billing_services','documented_item','2.5.12.1. A Operação Assistida ocorrerá em dias úteis, das 10 horas às 19 horas, horário de Brasília.').
et_provenance('c147_2022_et_00150','et_ocs_147_2022',paragraphs([150])).
et_provenance_page('c147_2022_et_00150','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00150','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00151','ET 2.5.12.2','2.5.12.2. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário. O CONTRATADO deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indicados durante esse').
clause_of('c147_2022_et_00151','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',151,'2.5.12.2. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário. O CONTRATADO deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indicados durante esse').
et_source_item('et_ocs_147_2022',151,'2.5.12.2').
et_source_location('et_ocs_147_2022',151,pages([39])).
et_specification('et_ocs_147_2022',151,'voip_sbc_recording_and_billing_services','documented_item','2.5.12.2. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário. O CONTRATADO deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indicados durante esse').
et_provenance('c147_2022_et_00151','et_ocs_147_2022',paragraphs([151])).
et_provenance_page('c147_2022_et_00151','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_et_00151','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00152','ET 2.5.12.2','período. O prazo para atendimento de solicitações durante o período de operação assistida é de 1 (um) dia útil.').
clause_of('c147_2022_et_00152','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',152,'período. O prazo para atendimento de solicitações durante o período de operação assistida é de 1 (um) dia útil.').
et_source_item('et_ocs_147_2022',152,'pagina_40').
et_source_location('et_ocs_147_2022',152,pages([40])).
et_specification('et_ocs_147_2022',152,'voip_sbc_recording_and_billing_services','documented_item','período. O prazo para atendimento de solicitações durante o período de operação assistida é de 1 (um) dia útil.').
et_provenance('c147_2022_et_00152','et_ocs_147_2022',paragraphs([152])).
et_provenance_page('c147_2022_et_00152','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00152','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00153','ET 2.5.12.3','2.5.12.3. Durante o período da Operação Assistida, o CONTRATADO deverá, a critério do BNDES, estar disponível presencialmente nas dependências do BNDES e no site de atendimento remoto do Service Desk do BNDES.').
clause_of('c147_2022_et_00153','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',153,'2.5.12.3. Durante o período da Operação Assistida, o CONTRATADO deverá, a critério do BNDES, estar disponível presencialmente nas dependências do BNDES e no site de atendimento remoto do Service Desk do BNDES.').
et_source_item('et_ocs_147_2022',153,'2.5.12.3').
et_source_location('et_ocs_147_2022',153,pages([40])).
et_specification('et_ocs_147_2022',153,'voip_sbc_recording_and_billing_services','documented_item','2.5.12.3. Durante o período da Operação Assistida, o CONTRATADO deverá, a critério do BNDES, estar disponível presencialmente nas dependências do BNDES e no site de atendimento remoto do Service Desk do BNDES.').
et_provenance('c147_2022_et_00153','et_ocs_147_2022',paragraphs([153])).
et_provenance_page('c147_2022_et_00153','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00153','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00154','ET 2.5.12.4','2.5.12.4. O Service Desk do BNDES poderá acionar o CONTRATADO sempre que os guias não forem suficientes para sanar dúvidas, requisições e/ou incidentes. Caberá ao CONTRATADO a atualização dos guias, procedimentos e documentações após cada uma destas ocorrências.').
clause_of('c147_2022_et_00154','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',154,'2.5.12.4. O Service Desk do BNDES poderá acionar o CONTRATADO sempre que os guias não forem suficientes para sanar dúvidas, requisições e/ou incidentes. Caberá ao CONTRATADO a atualização dos guias, procedimentos e documentações após cada uma destas ocorrências.').
et_source_item('et_ocs_147_2022',154,'2.5.12.4').
et_source_location('et_ocs_147_2022',154,pages([40])).
et_specification('et_ocs_147_2022',154,'voip_sbc_recording_and_billing_services','documented_item','2.5.12.4. O Service Desk do BNDES poderá acionar o CONTRATADO sempre que os guias não forem suficientes para sanar dúvidas, requisições e/ou incidentes. Caberá ao CONTRATADO a atualização dos guias, procedimentos e documentações após cada uma destas ocorrências.').
et_provenance('c147_2022_et_00154','et_ocs_147_2022',paragraphs([154])).
et_provenance_page('c147_2022_et_00154','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00154','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00155','ET 2.6','2.6. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c147_2022_et_00155','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',155,'2.6. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_147_2022',155,'2.6').
et_source_location('et_ocs_147_2022',155,pages([40])).
et_specification('et_ocs_147_2022',155,'voip_sbc_recording_and_billing_services','documented_item','2.6. SERVIÇO DE SUPORTE TÉCNICO').
et_provenance('c147_2022_et_00155','et_ocs_147_2022',paragraphs([155])).
et_provenance_page('c147_2022_et_00155','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00155','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00156','ET 2.6.1','2.6.1. A prestação do Serviço de Suporte Técnico:').
clause_of('c147_2022_et_00156','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',156,'2.6.1. A prestação do Serviço de Suporte Técnico:').
et_source_item('et_ocs_147_2022',156,'2.6.1').
et_source_location('et_ocs_147_2022',156,pages([40])).
et_specification('et_ocs_147_2022',156,'voip_sbc_recording_and_billing_services','documented_item','2.6.1. A prestação do Serviço de Suporte Técnico:').
et_provenance('c147_2022_et_00156','et_ocs_147_2022',paragraphs([156])).
et_provenance_page('c147_2022_et_00156','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00156','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00157','ET 2.6.1.1','2.6.1.1. deverá fazer parte da solução contratada na modalidade de subscrição de serviço e não caberá cobrança adicional por qualquer serviço dessa natureza.').
clause_of('c147_2022_et_00157','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',157,'2.6.1.1. deverá fazer parte da solução contratada na modalidade de subscrição de serviço e não caberá cobrança adicional por qualquer serviço dessa natureza.').
et_source_item('et_ocs_147_2022',157,'2.6.1.1').
et_source_location('et_ocs_147_2022',157,pages([40])).
et_specification('et_ocs_147_2022',157,'voip_sbc_recording_and_billing_services','documented_item','2.6.1.1. deverá fazer parte da solução contratada na modalidade de subscrição de serviço e não caberá cobrança adicional por qualquer serviço dessa natureza.').
et_provenance('c147_2022_et_00157','et_ocs_147_2022',paragraphs([157])).
et_provenance_page('c147_2022_et_00157','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00157','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00158','ET 2.6.1.2','2.6.1.2. abrangerá a manutenção, configuração e atualização de todos os componentes fornecidos como parte da solução contratada.').
clause_of('c147_2022_et_00158','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',158,'2.6.1.2. abrangerá a manutenção, configuração e atualização de todos os componentes fornecidos como parte da solução contratada.').
et_source_item('et_ocs_147_2022',158,'2.6.1.2').
et_source_location('et_ocs_147_2022',158,pages([40])).
et_specification('et_ocs_147_2022',158,'voip_sbc_recording_and_billing_services','documented_item','2.6.1.2. abrangerá a manutenção, configuração e atualização de todos os componentes fornecidos como parte da solução contratada.').
et_provenance('c147_2022_et_00158','et_ocs_147_2022',paragraphs([158])).
et_provenance_page('c147_2022_et_00158','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00158','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00159','ET 2.6.2','2.6.2. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante à tabela disposta no item 3.1.').
clause_of('c147_2022_et_00159','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',159,'2.6.2. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante à tabela disposta no item 3.1.').
et_source_item('et_ocs_147_2022',159,'2.6.2').
et_source_location('et_ocs_147_2022',159,pages([40])).
et_specification('et_ocs_147_2022',159,'voip_sbc_recording_and_billing_services','documented_item','2.6.2. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante à tabela disposta no item 3.1.').
et_provenance('c147_2022_et_00159','et_ocs_147_2022',paragraphs([159])).
et_provenance_page('c147_2022_et_00159','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00159','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00160','ET 2.6.3','2.6.3. São obrigações do CONTRATADO:').
clause_of('c147_2022_et_00160','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',160,'2.6.3. São obrigações do CONTRATADO:').
et_source_item('et_ocs_147_2022',160,'2.6.3').
et_source_location('et_ocs_147_2022',160,pages([40])).
et_specification('et_ocs_147_2022',160,'voip_sbc_recording_and_billing_services','documented_item','2.6.3. São obrigações do CONTRATADO:').
et_provenance('c147_2022_et_00160','et_ocs_147_2022',paragraphs([160])).
et_provenance_page('c147_2022_et_00160','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00160','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00161','ET 2.6.3.1','2.6.3.1. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES.').
clause_of('c147_2022_et_00161','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',161,'2.6.3.1. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES.').
et_source_item('et_ocs_147_2022',161,'2.6.3.1').
et_source_location('et_ocs_147_2022',161,pages([40])).
et_specification('et_ocs_147_2022',161,'voip_sbc_recording_and_billing_services','documented_item','2.6.3.1. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES.').
et_provenance('c147_2022_et_00161','et_ocs_147_2022',paragraphs([161])).
et_provenance_page('c147_2022_et_00161','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00161','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00162','ET 2.6.3.2','2.6.3.2. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente.').
clause_of('c147_2022_et_00162','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',162,'2.6.3.2. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente.').
et_source_item('et_ocs_147_2022',162,'2.6.3.2').
et_source_location('et_ocs_147_2022',162,pages([40])).
et_specification('et_ocs_147_2022',162,'voip_sbc_recording_and_billing_services','documented_item','2.6.3.2. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente.').
et_provenance('c147_2022_et_00162','et_ocs_147_2022',paragraphs([162])).
et_provenance_page('c147_2022_et_00162','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00162','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00163','ET 2.6.3.3','2.6.3.3. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento.').
clause_of('c147_2022_et_00163','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',163,'2.6.3.3. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento.').
et_source_item('et_ocs_147_2022',163,'2.6.3.3').
et_source_location('et_ocs_147_2022',163,pages([40])).
et_specification('et_ocs_147_2022',163,'voip_sbc_recording_and_billing_services','documented_item','2.6.3.3. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento.').
et_provenance('c147_2022_et_00163','et_ocs_147_2022',paragraphs([163])).
et_provenance_page('c147_2022_et_00163','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00163','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00164','ET 2.6.3.4','2.6.3.4. Criar ou modificar itens de configuração em qualquer um dos componentes integrantes dos serviços contratados.').
clause_of('c147_2022_et_00164','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',164,'2.6.3.4. Criar ou modificar itens de configuração em qualquer um dos componentes integrantes dos serviços contratados.').
et_source_item('et_ocs_147_2022',164,'2.6.3.4').
et_source_location('et_ocs_147_2022',164,pages([40])).
et_specification('et_ocs_147_2022',164,'voip_sbc_recording_and_billing_services','documented_item','2.6.3.4. Criar ou modificar itens de configuração em qualquer um dos componentes integrantes dos serviços contratados.').
et_provenance('c147_2022_et_00164','et_ocs_147_2022',paragraphs([164])).
et_provenance_page('c147_2022_et_00164','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00164','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00165','ET 2.6.3.5','2.6.3.5. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos nestes itens.').
clause_of('c147_2022_et_00165','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',165,'2.6.3.5. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos nestes itens.').
et_source_item('et_ocs_147_2022',165,'2.6.3.5').
et_source_location('et_ocs_147_2022',165,pages([40])).
et_specification('et_ocs_147_2022',165,'voip_sbc_recording_and_billing_services','documented_item','2.6.3.5. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos nestes itens.').
et_provenance('c147_2022_et_00165','et_ocs_147_2022',paragraphs([165])).
et_provenance_page('c147_2022_et_00165','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_et_00165','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00166','ET 2.6.4','2.6.4. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. O CONTRATADO terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela Fabricante do item da solução para realizar a comunicação. A comunicação em questão deverá:').
clause_of('c147_2022_et_00166','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',166,'2.6.4. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. O CONTRATADO terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela Fabricante do item da solução para realizar a comunicação. A comunicação em questão deverá:').
et_source_item('et_ocs_147_2022',166,'2.6.4').
et_source_location('et_ocs_147_2022',166,pages([41])).
et_specification('et_ocs_147_2022',166,'voip_sbc_recording_and_billing_services','documented_item','2.6.4. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. O CONTRATADO terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela Fabricante do item da solução para realizar a comunicação. A comunicação em questão deverá:').
et_provenance('c147_2022_et_00166','et_ocs_147_2022',paragraphs([166])).
et_provenance_page('c147_2022_et_00166','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00166','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00167','ET 2.6.4.1','2.6.4.1. ser feita através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e conterá o planejamento e as ações para mitigar ou eliminar a vulnerabilidade.').
clause_of('c147_2022_et_00167','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',167,'2.6.4.1. ser feita através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e conterá o planejamento e as ações para mitigar ou eliminar a vulnerabilidade.').
et_source_item('et_ocs_147_2022',167,'2.6.4.1').
et_source_location('et_ocs_147_2022',167,pages([41])).
et_specification('et_ocs_147_2022',167,'voip_sbc_recording_and_billing_services','documented_item','2.6.4.1. ser feita através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e conterá o planejamento e as ações para mitigar ou eliminar a vulnerabilidade.').
et_provenance('c147_2022_et_00167','et_ocs_147_2022',paragraphs([167])).
et_provenance_page('c147_2022_et_00167','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00167','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00168','ET 2.6.4.2','2.6.4.2. ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
clause_of('c147_2022_et_00168','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',168,'2.6.4.2. ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
et_source_item('et_ocs_147_2022',168,'2.6.4.2').
et_source_location('et_ocs_147_2022',168,pages([41])).
et_specification('et_ocs_147_2022',168,'voip_sbc_recording_and_billing_services','documented_item','2.6.4.2. ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
et_provenance('c147_2022_et_00168','et_ocs_147_2022',paragraphs([168])).
et_provenance_page('c147_2022_et_00168','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00168','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00169','ET 2.6.5','2.6.5. O CONTRATADO deverá atualizar os manuais e demais documentações sempre que forem lançadas novas versões, sem ônus adicional ao BNDES. Tais versões devem estar disponíveis para consulta do BNDES pela internet ou ser enviadas em formato digital.').
clause_of('c147_2022_et_00169','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',169,'2.6.5. O CONTRATADO deverá atualizar os manuais e demais documentações sempre que forem lançadas novas versões, sem ônus adicional ao BNDES. Tais versões devem estar disponíveis para consulta do BNDES pela internet ou ser enviadas em formato digital.').
et_source_item('et_ocs_147_2022',169,'2.6.5').
et_source_location('et_ocs_147_2022',169,pages([41])).
et_specification('et_ocs_147_2022',169,'voip_sbc_recording_and_billing_services','documented_item','2.6.5. O CONTRATADO deverá atualizar os manuais e demais documentações sempre que forem lançadas novas versões, sem ônus adicional ao BNDES. Tais versões devem estar disponíveis para consulta do BNDES pela internet ou ser enviadas em formato digital.').
et_provenance('c147_2022_et_00169','et_ocs_147_2022',paragraphs([169])).
et_provenance_page('c147_2022_et_00169','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00169','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00170','ET 2.6.6','2.6.6. O serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência, inclusive em feriados e fins de semana.').
clause_of('c147_2022_et_00170','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',170,'2.6.6. O serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_147_2022',170,'2.6.6').
et_source_location('et_ocs_147_2022',170,pages([41])).
et_specification('et_ocs_147_2022',170,'voip_sbc_recording_and_billing_services','documented_item','2.6.6. O serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de assistência, inclusive em feriados e fins de semana.').
et_provenance('c147_2022_et_00170','et_ocs_147_2022',paragraphs([170])).
et_provenance_page('c147_2022_et_00170','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00170','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00171','ET 2.6.7','2.6.7. O primeiro atendimento deverá ser feito em língua portuguesa.').
clause_of('c147_2022_et_00171','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',171,'2.6.7. O primeiro atendimento deverá ser feito em língua portuguesa.').
et_source_item('et_ocs_147_2022',171,'2.6.7').
et_source_location('et_ocs_147_2022',171,pages([41])).
et_specification('et_ocs_147_2022',171,'voip_sbc_recording_and_billing_services','documented_item','2.6.7. O primeiro atendimento deverá ser feito em língua portuguesa.').
et_provenance('c147_2022_et_00171','et_ocs_147_2022',paragraphs([171])).
et_provenance_page('c147_2022_et_00171','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00171','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00172','ET 2.6.8','2.6.8. Em incidentes de prioridade nível 0 (zero) ou nível 1 (um), conforme tabela disposta no item 3.1, o serviço de Suporte Técnico poderá ser presencial, caso assim seja demandado pelo gestor do contrato, através de e-mail, para o atendimento de suporte. Assim, o CONTRATADO deve estar ciente de que terá a obrigação de providenciar os meios necessários para um eventual deslocamento de um técnico às dependências do BNDES, na cidade do Rio de Janeiro, para a resolução de problemas presencialmente, se assim for demandado.').
clause_of('c147_2022_et_00172','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',172,'2.6.8. Em incidentes de prioridade nível 0 (zero) ou nível 1 (um), conforme tabela disposta no item 3.1, o serviço de Suporte Técnico poderá ser presencial, caso assim seja demandado pelo gestor do contrato, através de e-mail, para o atendimento de suporte. Assim, o CONTRATADO deve estar ciente de que terá a obrigação de providenciar os meios necessários para um eventual deslocamento de um técnico às dependências do BNDES, na cidade do Rio de Janeiro, para a resolução de problemas presencialmente, se assim for demandado.').
et_source_item('et_ocs_147_2022',172,'2.6.8').
et_source_location('et_ocs_147_2022',172,pages([41])).
et_specification('et_ocs_147_2022',172,'voip_sbc_recording_and_billing_services','documented_item','2.6.8. Em incidentes de prioridade nível 0 (zero) ou nível 1 (um), conforme tabela disposta no item 3.1, o serviço de Suporte Técnico poderá ser presencial, caso assim seja demandado pelo gestor do contrato, através de e-mail, para o atendimento de suporte. Assim, o CONTRATADO deve estar ciente de que terá a obrigação de providenciar os meios necessários para um eventual deslocamento de um técnico às dependências do BNDES, na cidade do Rio de Janeiro, para a resolução de problemas presencialmente, se assim for demandado.').
et_provenance('c147_2022_et_00172','et_ocs_147_2022',paragraphs([172])).
et_provenance_page('c147_2022_et_00172','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00172','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00173','ET 2.6.9','2.6.9. O CONTRATADO deverá fornecer roteiro com todos os dados necessários para abertura de chamados de suporte, que devem incluir um número telefônico tipo “0800” (tarifação reversa/chamadas franqueadas) - ou outro que permita ligação local a partir do Rio de Janeiro – e um endereço de email.').
clause_of('c147_2022_et_00173','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',173,'2.6.9. O CONTRATADO deverá fornecer roteiro com todos os dados necessários para abertura de chamados de suporte, que devem incluir um número telefônico tipo “0800” (tarifação reversa/chamadas franqueadas) - ou outro que permita ligação local a partir do Rio de Janeiro – e um endereço de email.').
et_source_item('et_ocs_147_2022',173,'2.6.9').
et_source_location('et_ocs_147_2022',173,pages([41])).
et_specification('et_ocs_147_2022',173,'voip_sbc_recording_and_billing_services','documented_item','2.6.9. O CONTRATADO deverá fornecer roteiro com todos os dados necessários para abertura de chamados de suporte, que devem incluir um número telefônico tipo “0800” (tarifação reversa/chamadas franqueadas) - ou outro que permita ligação local a partir do Rio de Janeiro – e um endereço de email.').
et_provenance('c147_2022_et_00173','et_ocs_147_2022',paragraphs([173])).
et_provenance_page('c147_2022_et_00173','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00173','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00174','ET 2.6.10','2.6.10. Todos os chamados abertos como parte desse serviço deverão ser registrados pelo CONTRATADO e enviados mensalmente ao BNDES em uma planilha onde conste, no mínimo: • Data e hora em que o problema ocorreu. • Data e hora da abertura do chamado. • Classificação da gravidade do problema. • Descrição do problema.').
clause_of('c147_2022_et_00174','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',174,'2.6.10. Todos os chamados abertos como parte desse serviço deverão ser registrados pelo CONTRATADO e enviados mensalmente ao BNDES em uma planilha onde conste, no mínimo: • Data e hora em que o problema ocorreu. • Data e hora da abertura do chamado. • Classificação da gravidade do problema. • Descrição do problema.').
et_source_item('et_ocs_147_2022',174,'2.6.10').
et_source_location('et_ocs_147_2022',174,pages([41])).
et_specification('et_ocs_147_2022',174,'voip_sbc_recording_and_billing_services','documented_item','2.6.10. Todos os chamados abertos como parte desse serviço deverão ser registrados pelo CONTRATADO e enviados mensalmente ao BNDES em uma planilha onde conste, no mínimo: • Data e hora em que o problema ocorreu. • Data e hora da abertura do chamado. • Classificação da gravidade do problema. • Descrição do problema.').
et_provenance('c147_2022_et_00174','et_ocs_147_2022',paragraphs([174])).
et_provenance_page('c147_2022_et_00174','et_ocs_147_2022',pages([41])).
et_clause_scope('c147_2022_et_00174','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00175','ET 2.6.10','• Data e hora da resolução do problema (fechamento do chamado).').
clause_of('c147_2022_et_00175','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',175,'• Data e hora da resolução do problema (fechamento do chamado).').
et_source_item('et_ocs_147_2022',175,'pagina_42').
et_source_location('et_ocs_147_2022',175,pages([42])).
et_specification('et_ocs_147_2022',175,'voip_sbc_recording_and_billing_services','documented_item','• Data e hora da resolução do problema (fechamento do chamado).').
et_provenance('c147_2022_et_00175','et_ocs_147_2022',paragraphs([175])).
et_provenance_page('c147_2022_et_00175','et_ocs_147_2022',pages([42])).
et_clause_scope('c147_2022_et_00175','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00176','ET 2.6.11','2.6.11. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar o CONTRATADO para retificar a planilha.').
clause_of('c147_2022_et_00176','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',176,'2.6.11. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar o CONTRATADO para retificar a planilha.').
et_source_item('et_ocs_147_2022',176,'2.6.11').
et_source_location('et_ocs_147_2022',176,pages([42])).
et_specification('et_ocs_147_2022',176,'voip_sbc_recording_and_billing_services','documented_item','2.6.11. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar o CONTRATADO para retificar a planilha.').
et_provenance('c147_2022_et_00176','et_ocs_147_2022',paragraphs([176])).
et_provenance_page('c147_2022_et_00176','et_ocs_147_2022',pages([42])).
et_clause_scope('c147_2022_et_00176','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00177','ET 2.6.12','2.6.12. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 3) NÍVEIS DE SERVIÇO').
clause_of('c147_2022_et_00177','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',177,'2.6.12. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 3) NÍVEIS DE SERVIÇO').
et_source_item('et_ocs_147_2022',177,'2.6.12').
et_source_location('et_ocs_147_2022',177,pages([42])).
et_specification('et_ocs_147_2022',177,'voip_sbc_recording_and_billing_services','documented_item','2.6.12. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 3) NÍVEIS DE SERVIÇO').
et_provenance('c147_2022_et_00177','et_ocs_147_2022',paragraphs([177])).
et_provenance_page('c147_2022_et_00177','et_ocs_147_2022',pages([42])).
et_clause_scope('c147_2022_et_00177','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00178','ET 3.1','3.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana. Prazo Sever Tipo de demanda Máximo de idade Resolução Falha crítica (ou risco iminente) da solução contratada, Nível Até 2 (duas) que prejudique a própria solução, ou de algum serviço 0 horas de produção, tais como: corridas. • Indisponibilidade (total ou parcial) ou desempenho excepcionalmente baixo de algum serviço de produção sem solução de contorno disponível. • dados críticos perdidos ou com significativo risco de perda, obrigando a recuperação via backup. • Interrupção severa das operações de negócio do BNDES. • Falha de segurança/vulnerabilidade com exploração ativa. Falha grave que comprometa tanto o funcionamento Nível ou desempenho da solução contratada, como algum Até 6 (seis) 1 serviço em produção sem, contudo, causar a horas interrupção total das operações. corridas. Alteração na configuração de equipamentos ou Nível serviços em geral, não relacionada a falhas. Até 2 (dois) 2 dias úteis. Geração de relatórios ou levantamentos históricos de informações sobre a prestação do serviço ou o Nível Até 5 funcionamento de determinado equipamento integrante 3 (cinco) dias da arquitetura do serviço; úteis. Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
clause_of('c147_2022_et_00178','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',178,'3.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana. Prazo Sever Tipo de demanda Máximo de idade Resolução Falha crítica (ou risco iminente) da solução contratada, Nível Até 2 (duas) que prejudique a própria solução, ou de algum serviço 0 horas de produção, tais como: corridas. • Indisponibilidade (total ou parcial) ou desempenho excepcionalmente baixo de algum serviço de produção sem solução de contorno disponível. • dados críticos perdidos ou com significativo risco de perda, obrigando a recuperação via backup. • Interrupção severa das operações de negócio do BNDES. • Falha de segurança/vulnerabilidade com exploração ativa. Falha grave que comprometa tanto o funcionamento Nível ou desempenho da solução contratada, como algum Até 6 (seis) 1 serviço em produção sem, contudo, causar a horas interrupção total das operações. corridas. Alteração na configuração de equipamentos ou Nível serviços em geral, não relacionada a falhas. Até 2 (dois) 2 dias úteis. Geração de relatórios ou levantamentos históricos de informações sobre a prestação do serviço ou o Nível Até 5 funcionamento de determinado equipamento integrante 3 (cinco) dias da arquitetura do serviço; úteis. Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
et_source_item('et_ocs_147_2022',178,'3.1').
et_source_location('et_ocs_147_2022',178,pages([42])).
et_specification('et_ocs_147_2022',178,'voip_sbc_recording_and_billing_services','documented_item','3.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana. Prazo Sever Tipo de demanda Máximo de idade Resolução Falha crítica (ou risco iminente) da solução contratada, Nível Até 2 (duas) que prejudique a própria solução, ou de algum serviço 0 horas de produção, tais como: corridas. • Indisponibilidade (total ou parcial) ou desempenho excepcionalmente baixo de algum serviço de produção sem solução de contorno disponível. • dados críticos perdidos ou com significativo risco de perda, obrigando a recuperação via backup. • Interrupção severa das operações de negócio do BNDES. • Falha de segurança/vulnerabilidade com exploração ativa. Falha grave que comprometa tanto o funcionamento Nível ou desempenho da solução contratada, como algum Até 6 (seis) 1 serviço em produção sem, contudo, causar a horas interrupção total das operações. corridas. Alteração na configuração de equipamentos ou Nível serviços em geral, não relacionada a falhas. Até 2 (dois) 2 dias úteis. Geração de relatórios ou levantamentos históricos de informações sobre a prestação do serviço ou o Nível Até 5 funcionamento de determinado equipamento integrante 3 (cinco) dias da arquitetura do serviço; úteis. Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
et_provenance('c147_2022_et_00178','et_ocs_147_2022',paragraphs([178])).
et_provenance_page('c147_2022_et_00178','et_ocs_147_2022',pages([42])).
et_clause_scope('c147_2022_et_00178','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00179','ET 3.2','3.2. Cada um dos níveis de severidade indicados no item anterior implica diferentes formas de atendimento.').
clause_of('c147_2022_et_00179','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',179,'3.2. Cada um dos níveis de severidade indicados no item anterior implica diferentes formas de atendimento.').
et_source_item('et_ocs_147_2022',179,'3.2').
et_source_location('et_ocs_147_2022',179,pages([43])).
et_specification('et_ocs_147_2022',179,'voip_sbc_recording_and_billing_services','documented_item','3.2. Cada um dos níveis de severidade indicados no item anterior implica diferentes formas de atendimento.').
et_provenance('c147_2022_et_00179','et_ocs_147_2022',paragraphs([179])).
et_provenance_page('c147_2022_et_00179','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00179','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00180','ET 3.2.1','3.2.1. Nos casos de chamados nível 0 (zero) ou nível 1 (um), o atendimento será on- premises (presencial) ou por acesso remoto - conforme item 3.4 - a critério do BNDES.').
clause_of('c147_2022_et_00180','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',180,'3.2.1. Nos casos de chamados nível 0 (zero) ou nível 1 (um), o atendimento será on- premises (presencial) ou por acesso remoto - conforme item 3.4 - a critério do BNDES.').
et_source_item('et_ocs_147_2022',180,'3.2.1').
et_source_location('et_ocs_147_2022',180,pages([43])).
et_specification('et_ocs_147_2022',180,'voip_sbc_recording_and_billing_services','documented_item','3.2.1. Nos casos de chamados nível 0 (zero) ou nível 1 (um), o atendimento será on- premises (presencial) ou por acesso remoto - conforme item 3.4 - a critério do BNDES.').
et_provenance('c147_2022_et_00180','et_ocs_147_2022',paragraphs([180])).
et_provenance_page('c147_2022_et_00180','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00180','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00181','ET 3.2.2','3.2.2. No caso de chamados nível 2 (dois), o atendimento será por acesso remoto, telefone ou email, a critério do BNDES.').
clause_of('c147_2022_et_00181','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',181,'3.2.2. No caso de chamados nível 2 (dois), o atendimento será por acesso remoto, telefone ou email, a critério do BNDES.').
et_source_item('et_ocs_147_2022',181,'3.2.2').
et_source_location('et_ocs_147_2022',181,pages([43])).
et_specification('et_ocs_147_2022',181,'voip_sbc_recording_and_billing_services','documented_item','3.2.2. No caso de chamados nível 2 (dois), o atendimento será por acesso remoto, telefone ou email, a critério do BNDES.').
et_provenance('c147_2022_et_00181','et_ocs_147_2022',paragraphs([181])).
et_provenance_page('c147_2022_et_00181','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00181','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00182','ET 3.2.3','3.2.3. No caso de chamados nível 3 (três), o atendimento poderá ser por e-mail.').
clause_of('c147_2022_et_00182','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',182,'3.2.3. No caso de chamados nível 3 (três), o atendimento poderá ser por e-mail.').
et_source_item('et_ocs_147_2022',182,'3.2.3').
et_source_location('et_ocs_147_2022',182,pages([43])).
et_specification('et_ocs_147_2022',182,'voip_sbc_recording_and_billing_services','documented_item','3.2.3. No caso de chamados nível 3 (três), o atendimento poderá ser por e-mail.').
et_provenance('c147_2022_et_00182','et_ocs_147_2022',paragraphs([182])).
et_provenance_page('c147_2022_et_00182','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00182','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00183','ET 3.3','3.3. Os prazos máximos estipulados no item 3.1 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c147_2022_et_00183','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',183,'3.3. Os prazos máximos estipulados no item 3.1 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_147_2022',183,'3.3').
et_source_location('et_ocs_147_2022',183,pages([43])).
et_specification('et_ocs_147_2022',183,'voip_sbc_recording_and_billing_services','documented_item','3.3. Os prazos máximos estipulados no item 3.1 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c147_2022_et_00183','et_ocs_147_2022',paragraphs([183])).
et_provenance_page('c147_2022_et_00183','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00183','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00184','ET 3.4','3.4. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto, para uma estação de trabalho do BNDES, com o acompanhamento de um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico de suporte do CONTRATADO para coleta de informações e aplicação de soluções.').
clause_of('c147_2022_et_00184','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',184,'3.4. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto, para uma estação de trabalho do BNDES, com o acompanhamento de um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico de suporte do CONTRATADO para coleta de informações e aplicação de soluções.').
et_source_item('et_ocs_147_2022',184,'3.4').
et_source_location('et_ocs_147_2022',184,pages([43])).
et_specification('et_ocs_147_2022',184,'voip_sbc_recording_and_billing_services','documented_item','3.4. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto, para uma estação de trabalho do BNDES, com o acompanhamento de um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico de suporte do CONTRATADO para coleta de informações e aplicação de soluções.').
et_provenance('c147_2022_et_00184','et_ocs_147_2022',paragraphs([184])).
et_provenance_page('c147_2022_et_00184','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00184','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00185','ET 3.5','3.5. O CONTRATADO deverá avisar o BNDES sobre qualquer evento de indisponibilidade (total ou parcial) programada com, no mínimo, 5 dias corridos de antecedência à janela de indisponibilidade programada.').
clause_of('c147_2022_et_00185','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',185,'3.5. O CONTRATADO deverá avisar o BNDES sobre qualquer evento de indisponibilidade (total ou parcial) programada com, no mínimo, 5 dias corridos de antecedência à janela de indisponibilidade programada.').
et_source_item('et_ocs_147_2022',185,'3.5').
et_source_location('et_ocs_147_2022',185,pages([43])).
et_specification('et_ocs_147_2022',185,'voip_sbc_recording_and_billing_services','documented_item','3.5. O CONTRATADO deverá avisar o BNDES sobre qualquer evento de indisponibilidade (total ou parcial) programada com, no mínimo, 5 dias corridos de antecedência à janela de indisponibilidade programada.').
et_provenance('c147_2022_et_00185','et_ocs_147_2022',paragraphs([185])).
et_provenance_page('c147_2022_et_00185','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00185','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00186','ET 3.6','3.6. O CONTRATADO deverá avisar o BNDES sobre qualquer descontinuidade (total ou parcial) do serviço com, no mínimo, 1 ano de antecedência.').
clause_of('c147_2022_et_00186','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',186,'3.6. O CONTRATADO deverá avisar o BNDES sobre qualquer descontinuidade (total ou parcial) do serviço com, no mínimo, 1 ano de antecedência.').
et_source_item('et_ocs_147_2022',186,'3.6').
et_source_location('et_ocs_147_2022',186,pages([43])).
et_specification('et_ocs_147_2022',186,'voip_sbc_recording_and_billing_services','documented_item','3.6. O CONTRATADO deverá avisar o BNDES sobre qualquer descontinuidade (total ou parcial) do serviço com, no mínimo, 1 ano de antecedência.').
et_provenance('c147_2022_et_00186','et_ocs_147_2022',paragraphs([186])).
et_provenance_page('c147_2022_et_00186','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00186','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00187','ET 3.6.1','3.6.1. Em caso de descontinuidade de um serviço que componha a solução e introdução de um novo serviço, o CONTRATADO deverá realizar previamente planos de migração, adaptação, implantação e operação assistida, mediante orientação e aprovação do BNDES. 4) PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
clause_of('c147_2022_et_00187','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',187,'3.6.1. Em caso de descontinuidade de um serviço que componha a solução e introdução de um novo serviço, o CONTRATADO deverá realizar previamente planos de migração, adaptação, implantação e operação assistida, mediante orientação e aprovação do BNDES. 4) PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_source_item('et_ocs_147_2022',187,'3.6.1').
et_source_location('et_ocs_147_2022',187,pages([43])).
et_specification('et_ocs_147_2022',187,'voip_sbc_recording_and_billing_services','documented_item','3.6.1. Em caso de descontinuidade de um serviço que componha a solução e introdução de um novo serviço, o CONTRATADO deverá realizar previamente planos de migração, adaptação, implantação e operação assistida, mediante orientação e aprovação do BNDES. 4) PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_provenance('c147_2022_et_00187','et_ocs_147_2022',paragraphs([187])).
et_provenance_page('c147_2022_et_00187','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00187','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00188','ET 4.1','4.1. O contrato terá vigência de 12 (doze) meses, a contar da data de sua assinatura, com possibilidade de prorrogação até o limite de 60 (sessenta) meses.').
clause_of('c147_2022_et_00188','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',188,'4.1. O contrato terá vigência de 12 (doze) meses, a contar da data de sua assinatura, com possibilidade de prorrogação até o limite de 60 (sessenta) meses.').
et_source_item('et_ocs_147_2022',188,'4.1').
et_source_location('et_ocs_147_2022',188,pages([43])).
et_specification('et_ocs_147_2022',188,'voip_sbc_recording_and_billing_services','documented_item','4.1. O contrato terá vigência de 12 (doze) meses, a contar da data de sua assinatura, com possibilidade de prorrogação até o limite de 60 (sessenta) meses.').
et_provenance('c147_2022_et_00188','et_ocs_147_2022',paragraphs([188])).
et_provenance_page('c147_2022_et_00188','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00188','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00189','ET 4.2','4.2. O CONTRATADO deverá executar, em até 5 (cinco) dias úteis a partir da data de Assinatura do contrato, as seguintes atividades:').
clause_of('c147_2022_et_00189','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',189,'4.2. O CONTRATADO deverá executar, em até 5 (cinco) dias úteis a partir da data de Assinatura do contrato, as seguintes atividades:').
et_source_item('et_ocs_147_2022',189,'4.2').
et_source_location('et_ocs_147_2022',189,pages([43])).
et_specification('et_ocs_147_2022',189,'voip_sbc_recording_and_billing_services','documented_item','4.2. O CONTRATADO deverá executar, em até 5 (cinco) dias úteis a partir da data de Assinatura do contrato, as seguintes atividades:').
et_provenance('c147_2022_et_00189','et_ocs_147_2022',paragraphs([189])).
et_provenance_page('c147_2022_et_00189','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_et_00189','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00190','ET 4.2.1','4.2.1. Realizar a Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
clause_of('c147_2022_et_00190','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',190,'4.2.1. Realizar a Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
et_source_item('et_ocs_147_2022',190,'4.2.1').
et_source_location('et_ocs_147_2022',190,pages([44])).
et_specification('et_ocs_147_2022',190,'voip_sbc_recording_and_billing_services','documented_item','4.2.1. Realizar a Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
et_provenance('c147_2022_et_00190','et_ocs_147_2022',paragraphs([190])).
et_provenance_page('c147_2022_et_00190','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00190','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00191','ET 4.2.2','4.2.2. Entregar comprovação de vínculo dos profissionais que atuarão no projeto como (i) Gerente de Projeto: responsável pelo gerenciamento e planejamento das atividades de entrega, treinamento e Implantação da solução contratada por parte do CONTRATADO e (ii) Gerente Técnico: responsável pela coordenação técnica da execução dos serviços de treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui certificação ou treinamento Microsoft para os serviços SBC e Gravação.').
clause_of('c147_2022_et_00191','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',191,'4.2.2. Entregar comprovação de vínculo dos profissionais que atuarão no projeto como (i) Gerente de Projeto: responsável pelo gerenciamento e planejamento das atividades de entrega, treinamento e Implantação da solução contratada por parte do CONTRATADO e (ii) Gerente Técnico: responsável pela coordenação técnica da execução dos serviços de treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui certificação ou treinamento Microsoft para os serviços SBC e Gravação.').
et_source_item('et_ocs_147_2022',191,'4.2.2').
et_source_location('et_ocs_147_2022',191,pages([44])).
et_specification('et_ocs_147_2022',191,'voip_sbc_recording_and_billing_services','documented_item','4.2.2. Entregar comprovação de vínculo dos profissionais que atuarão no projeto como (i) Gerente de Projeto: responsável pelo gerenciamento e planejamento das atividades de entrega, treinamento e Implantação da solução contratada por parte do CONTRATADO e (ii) Gerente Técnico: responsável pela coordenação técnica da execução dos serviços de treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui certificação ou treinamento Microsoft para os serviços SBC e Gravação.').
et_provenance('c147_2022_et_00191','et_ocs_147_2022',paragraphs([191])).
et_provenance_page('c147_2022_et_00191','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00191','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00192','ET 4.2.3','4.2.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais do CONTRATADO e pelos profissionais a serem alocados no BNDES, conforme modelos constantes no Edital.').
clause_of('c147_2022_et_00192','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',192,'4.2.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais do CONTRATADO e pelos profissionais a serem alocados no BNDES, conforme modelos constantes no Edital.').
et_source_item('et_ocs_147_2022',192,'4.2.3').
et_source_location('et_ocs_147_2022',192,pages([44])).
et_specification('et_ocs_147_2022',192,'voip_sbc_recording_and_billing_services','documented_item','4.2.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais do CONTRATADO e pelos profissionais a serem alocados no BNDES, conforme modelos constantes no Edital.').
et_provenance('c147_2022_et_00192','et_ocs_147_2022',paragraphs([192])).
et_provenance_page('c147_2022_et_00192','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00192','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00193','ET 4.3','4.3. O CONTRATADO terá 15 (quinze) dias corridos para apresentar o Plano de Implantação a partir da data de Assinatura do contrato.').
clause_of('c147_2022_et_00193','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',193,'4.3. O CONTRATADO terá 15 (quinze) dias corridos para apresentar o Plano de Implantação a partir da data de Assinatura do contrato.').
et_source_item('et_ocs_147_2022',193,'4.3').
et_source_location('et_ocs_147_2022',193,pages([44])).
et_specification('et_ocs_147_2022',193,'voip_sbc_recording_and_billing_services','documented_item','4.3. O CONTRATADO terá 15 (quinze) dias corridos para apresentar o Plano de Implantação a partir da data de Assinatura do contrato.').
et_provenance('c147_2022_et_00193','et_ocs_147_2022',paragraphs([193])).
et_provenance_page('c147_2022_et_00193','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00193','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00194','ET 4.3.1','4.3.1. Em até 10 (dez) dias corridos da aprovação do Plano de Implantação, o CONTRATADO deverá entregar documentação em meio eletrônico que comprove a contratação das licenças de uso dos serviços por subscrição junto aos respectivos fabricantes, em nome do BNDES.').
clause_of('c147_2022_et_00194','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',194,'4.3.1. Em até 10 (dez) dias corridos da aprovação do Plano de Implantação, o CONTRATADO deverá entregar documentação em meio eletrônico que comprove a contratação das licenças de uso dos serviços por subscrição junto aos respectivos fabricantes, em nome do BNDES.').
et_source_item('et_ocs_147_2022',194,'4.3.1').
et_source_location('et_ocs_147_2022',194,pages([44])).
et_specification('et_ocs_147_2022',194,'voip_sbc_recording_and_billing_services','documented_item','4.3.1. Em até 10 (dez) dias corridos da aprovação do Plano de Implantação, o CONTRATADO deverá entregar documentação em meio eletrônico que comprove a contratação das licenças de uso dos serviços por subscrição junto aos respectivos fabricantes, em nome do BNDES.').
et_provenance('c147_2022_et_00194','et_ocs_147_2022',paragraphs([194])).
et_provenance_page('c147_2022_et_00194','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00194','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00195','ET 4.4','4.4. O CONTRATADO deverá concluir o serviço de instalação e configuração da solução contratada em até 60 (sessenta) dias corridos, contados a partir da data de Assinatura do contrato.').
clause_of('c147_2022_et_00195','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',195,'4.4. O CONTRATADO deverá concluir o serviço de instalação e configuração da solução contratada em até 60 (sessenta) dias corridos, contados a partir da data de Assinatura do contrato.').
et_source_item('et_ocs_147_2022',195,'4.4').
et_source_location('et_ocs_147_2022',195,pages([44])).
et_specification('et_ocs_147_2022',195,'voip_sbc_recording_and_billing_services','documented_item','4.4. O CONTRATADO deverá concluir o serviço de instalação e configuração da solução contratada em até 60 (sessenta) dias corridos, contados a partir da data de Assinatura do contrato.').
et_provenance('c147_2022_et_00195','et_ocs_147_2022',paragraphs([195])).
et_provenance_page('c147_2022_et_00195','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00195','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00196','ET 4.5','4.5. Após a instalação e configuração completa da solução contratada, serão realizados os Testes de Funcionalidades e a Operação Assistida.').
clause_of('c147_2022_et_00196','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',196,'4.5. Após a instalação e configuração completa da solução contratada, serão realizados os Testes de Funcionalidades e a Operação Assistida.').
et_source_item('et_ocs_147_2022',196,'4.5').
et_source_location('et_ocs_147_2022',196,pages([44])).
et_specification('et_ocs_147_2022',196,'voip_sbc_recording_and_billing_services','documented_item','4.5. Após a instalação e configuração completa da solução contratada, serão realizados os Testes de Funcionalidades e a Operação Assistida.').
et_provenance('c147_2022_et_00196','et_ocs_147_2022',paragraphs([196])).
et_provenance_page('c147_2022_et_00196','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00196','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00197','ET 4.5.1','4.5.1. Os testes serão guiados pelas tabelas de Testes de Funcionalidades dos Serviços SBC, Gravação e Tarifação, Anexo I desta Especificação Técnica. A tabela contém os principais serviços e funcionalidades da solução contratada a serem testados.').
clause_of('c147_2022_et_00197','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',197,'4.5.1. Os testes serão guiados pelas tabelas de Testes de Funcionalidades dos Serviços SBC, Gravação e Tarifação, Anexo I desta Especificação Técnica. A tabela contém os principais serviços e funcionalidades da solução contratada a serem testados.').
et_source_item('et_ocs_147_2022',197,'4.5.1').
et_source_location('et_ocs_147_2022',197,pages([44])).
et_specification('et_ocs_147_2022',197,'voip_sbc_recording_and_billing_services','documented_item','4.5.1. Os testes serão guiados pelas tabelas de Testes de Funcionalidades dos Serviços SBC, Gravação e Tarifação, Anexo I desta Especificação Técnica. A tabela contém os principais serviços e funcionalidades da solução contratada a serem testados.').
et_provenance('c147_2022_et_00197','et_ocs_147_2022',paragraphs([197])).
et_provenance_page('c147_2022_et_00197','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00197','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00198','ET 4.5.2','4.5.2. Os Testes de Funcionalidades deverão ser realizados em até 15 dias corridos a partir da data de conclusão da instalação e configuração, comunicada formalmente ao BNDES pelo CONTRATADO através de e-mail para o Gestor do contrato.').
clause_of('c147_2022_et_00198','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',198,'4.5.2. Os Testes de Funcionalidades deverão ser realizados em até 15 dias corridos a partir da data de conclusão da instalação e configuração, comunicada formalmente ao BNDES pelo CONTRATADO através de e-mail para o Gestor do contrato.').
et_source_item('et_ocs_147_2022',198,'4.5.2').
et_source_location('et_ocs_147_2022',198,pages([44])).
et_specification('et_ocs_147_2022',198,'voip_sbc_recording_and_billing_services','documented_item','4.5.2. Os Testes de Funcionalidades deverão ser realizados em até 15 dias corridos a partir da data de conclusão da instalação e configuração, comunicada formalmente ao BNDES pelo CONTRATADO através de e-mail para o Gestor do contrato.').
et_provenance('c147_2022_et_00198','et_ocs_147_2022',paragraphs([198])).
et_provenance_page('c147_2022_et_00198','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00198','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00199','ET 4.5.3','4.5.3. Os Testes de Funcionalidades serão conduzidos pela equipe técnica do BNDES com acompanhamento técnico do CONTRATADO.').
clause_of('c147_2022_et_00199','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',199,'4.5.3. Os Testes de Funcionalidades serão conduzidos pela equipe técnica do BNDES com acompanhamento técnico do CONTRATADO.').
et_source_item('et_ocs_147_2022',199,'4.5.3').
et_source_location('et_ocs_147_2022',199,pages([44])).
et_specification('et_ocs_147_2022',199,'voip_sbc_recording_and_billing_services','documented_item','4.5.3. Os Testes de Funcionalidades serão conduzidos pela equipe técnica do BNDES com acompanhamento técnico do CONTRATADO.').
et_provenance('c147_2022_et_00199','et_ocs_147_2022',paragraphs([199])).
et_provenance_page('c147_2022_et_00199','et_ocs_147_2022',pages([44])).
et_clause_scope('c147_2022_et_00199','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00200','ET 4.5.4','4.5.4. Durante o período de Testes de Funcionalidades, o CONTRATADO deverá solucionar quaisquer problemas detectados pela equipe técnica do BNDES, referentes às funcionalidades implantadas pela solução contratada.').
clause_of('c147_2022_et_00200','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',200,'4.5.4. Durante o período de Testes de Funcionalidades, o CONTRATADO deverá solucionar quaisquer problemas detectados pela equipe técnica do BNDES, referentes às funcionalidades implantadas pela solução contratada.').
et_source_item('et_ocs_147_2022',200,'4.5.4').
et_source_location('et_ocs_147_2022',200,pages([45])).
et_specification('et_ocs_147_2022',200,'voip_sbc_recording_and_billing_services','documented_item','4.5.4. Durante o período de Testes de Funcionalidades, o CONTRATADO deverá solucionar quaisquer problemas detectados pela equipe técnica do BNDES, referentes às funcionalidades implantadas pela solução contratada.').
et_provenance('c147_2022_et_00200','et_ocs_147_2022',paragraphs([200])).
et_provenance_page('c147_2022_et_00200','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00200','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00201','ET 4.6','4.6. À critério da gestão do contrato, os prazos do serviço de implantação poderão ser estendidos pelo Gestor do contrato, desde que devidamente justificados pelo CONTRATADO.').
clause_of('c147_2022_et_00201','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',201,'4.6. À critério da gestão do contrato, os prazos do serviço de implantação poderão ser estendidos pelo Gestor do contrato, desde que devidamente justificados pelo CONTRATADO.').
et_source_item('et_ocs_147_2022',201,'4.6').
et_source_location('et_ocs_147_2022',201,pages([45])).
et_specification('et_ocs_147_2022',201,'voip_sbc_recording_and_billing_services','documented_item','4.6. À critério da gestão do contrato, os prazos do serviço de implantação poderão ser estendidos pelo Gestor do contrato, desde que devidamente justificados pelo CONTRATADO.').
et_provenance('c147_2022_et_00201','et_ocs_147_2022',paragraphs([201])).
et_provenance_page('c147_2022_et_00201','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00201','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00202','ET 4.7','4.7. A etapa de configuração e instalação será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
clause_of('c147_2022_et_00202','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',202,'4.7. A etapa de configuração e instalação será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
et_source_item('et_ocs_147_2022',202,'4.7').
et_source_location('et_ocs_147_2022',202,pages([45])).
et_specification('et_ocs_147_2022',202,'voip_sbc_recording_and_billing_services','documented_item','4.7. A etapa de configuração e instalação será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
et_provenance('c147_2022_et_00202','et_ocs_147_2022',paragraphs([202])).
et_provenance_page('c147_2022_et_00202','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00202','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00203','ET 4.8','4.8. A equipe técnica do BNDES terá autonomia para decidir testar outros itens fora da tabela ou aprofundar os testes de algum item específico que precise ser melhor avaliado, documentando todos os resultados na tabela.').
clause_of('c147_2022_et_00203','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',203,'4.8. A equipe técnica do BNDES terá autonomia para decidir testar outros itens fora da tabela ou aprofundar os testes de algum item específico que precise ser melhor avaliado, documentando todos os resultados na tabela.').
et_source_item('et_ocs_147_2022',203,'4.8').
et_source_location('et_ocs_147_2022',203,pages([45])).
et_specification('et_ocs_147_2022',203,'voip_sbc_recording_and_billing_services','documented_item','4.8. A equipe técnica do BNDES terá autonomia para decidir testar outros itens fora da tabela ou aprofundar os testes de algum item específico que precise ser melhor avaliado, documentando todos os resultados na tabela.').
et_provenance('c147_2022_et_00203','et_ocs_147_2022',paragraphs([203])).
et_provenance_page('c147_2022_et_00203','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00203','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00204','ET 4.9','4.9. A Operação Assistida ocorrerá durante 30 dias corridos, após o término da etapa de configuração e instalação, conforme item 2.5.12.2.').
clause_of('c147_2022_et_00204','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',204,'4.9. A Operação Assistida ocorrerá durante 30 dias corridos, após o término da etapa de configuração e instalação, conforme item 2.5.12.2.').
et_source_item('et_ocs_147_2022',204,'4.9').
et_source_location('et_ocs_147_2022',204,pages([45])).
et_specification('et_ocs_147_2022',204,'voip_sbc_recording_and_billing_services','documented_item','4.9. A Operação Assistida ocorrerá durante 30 dias corridos, após o término da etapa de configuração e instalação, conforme item 2.5.12.2.').
et_provenance('c147_2022_et_00204','et_ocs_147_2022',paragraphs([204])).
et_provenance_page('c147_2022_et_00204','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00204','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00205','ET 4.10','4.10. A etapa de Operação Assistida será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
clause_of('c147_2022_et_00205','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',205,'4.10. A etapa de Operação Assistida será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
et_source_item('et_ocs_147_2022',205,'4.10').
et_source_location('et_ocs_147_2022',205,pages([45])).
et_specification('et_ocs_147_2022',205,'voip_sbc_recording_and_billing_services','documented_item','4.10. A etapa de Operação Assistida será considerada concluída após comunicação do CONTRATADO e aprovação do Gestor do contrato.').
et_provenance('c147_2022_et_00205','et_ocs_147_2022',paragraphs([205])).
et_provenance_page('c147_2022_et_00205','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00205','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00206','ET 4.11','4.11. Após a conclusão da Operação Assistida, será emitido em até 5 (cinco) dias úteis o Termo de Recebimento dos Serviços SBC, Gravação e Tarifação.').
clause_of('c147_2022_et_00206','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',206,'4.11. Após a conclusão da Operação Assistida, será emitido em até 5 (cinco) dias úteis o Termo de Recebimento dos Serviços SBC, Gravação e Tarifação.').
et_source_item('et_ocs_147_2022',206,'4.11').
et_source_location('et_ocs_147_2022',206,pages([45])).
et_specification('et_ocs_147_2022',206,'voip_sbc_recording_and_billing_services','documented_item','4.11. Após a conclusão da Operação Assistida, será emitido em até 5 (cinco) dias úteis o Termo de Recebimento dos Serviços SBC, Gravação e Tarifação.').
et_provenance('c147_2022_et_00206','et_ocs_147_2022',paragraphs([206])).
et_provenance_page('c147_2022_et_00206','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00206','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00207','ET 4.11.1','4.11.1. A emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação constitui condição indispensável para o pagamento do respectivo valor ofertado.').
clause_of('c147_2022_et_00207','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',207,'4.11.1. A emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação constitui condição indispensável para o pagamento do respectivo valor ofertado.').
et_source_item('et_ocs_147_2022',207,'4.11.1').
et_source_location('et_ocs_147_2022',207,pages([45])).
et_specification('et_ocs_147_2022',207,'voip_sbc_recording_and_billing_services','documented_item','4.11.1. A emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação constitui condição indispensável para o pagamento do respectivo valor ofertado.').
et_provenance('c147_2022_et_00207','et_ocs_147_2022',paragraphs([207])).
et_provenance_page('c147_2022_et_00207','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00207','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00208','ET 4.12','4.12. O CONTRATADO deverá concluir a prestação do Serviço de Treinamento da solução contratada, conforme detalhado na especificação do objeto, em até 45 (quarenta e cinco) dias corridos, contados a partir da data de Assinatura do contrato. O prazo para conclusão poderá ser estendido pelo gestor do contrato, desde que seja devidamente justificado pelo CONTRATADO e aceito pelo Gestor do contrato.').
clause_of('c147_2022_et_00208','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',208,'4.12. O CONTRATADO deverá concluir a prestação do Serviço de Treinamento da solução contratada, conforme detalhado na especificação do objeto, em até 45 (quarenta e cinco) dias corridos, contados a partir da data de Assinatura do contrato. O prazo para conclusão poderá ser estendido pelo gestor do contrato, desde que seja devidamente justificado pelo CONTRATADO e aceito pelo Gestor do contrato.').
et_source_item('et_ocs_147_2022',208,'4.12').
et_source_location('et_ocs_147_2022',208,pages([45])).
et_specification('et_ocs_147_2022',208,'voip_sbc_recording_and_billing_services','documented_item','4.12. O CONTRATADO deverá concluir a prestação do Serviço de Treinamento da solução contratada, conforme detalhado na especificação do objeto, em até 45 (quarenta e cinco) dias corridos, contados a partir da data de Assinatura do contrato. O prazo para conclusão poderá ser estendido pelo gestor do contrato, desde que seja devidamente justificado pelo CONTRATADO e aceito pelo Gestor do contrato.').
et_provenance('c147_2022_et_00208','et_ocs_147_2022',paragraphs([208])).
et_provenance_page('c147_2022_et_00208','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00208','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00209','ET 4.13','4.13. Após o último dia de aula do treinamento, a equipe técnica do BNDES irá avaliar o treinamento através de perguntas com respostas possíveis de 0 a 10. Caso o treinamento seja aprovado (média 7 ou superior), o BNDES emitirá o Termo de Recebimento do Serviço de Treinamento em até 5 (cinco) dias úteis.').
clause_of('c147_2022_et_00209','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',209,'4.13. Após o último dia de aula do treinamento, a equipe técnica do BNDES irá avaliar o treinamento através de perguntas com respostas possíveis de 0 a 10. Caso o treinamento seja aprovado (média 7 ou superior), o BNDES emitirá o Termo de Recebimento do Serviço de Treinamento em até 5 (cinco) dias úteis.').
et_source_item('et_ocs_147_2022',209,'4.13').
et_source_location('et_ocs_147_2022',209,pages([45])).
et_specification('et_ocs_147_2022',209,'voip_sbc_recording_and_billing_services','documented_item','4.13. Após o último dia de aula do treinamento, a equipe técnica do BNDES irá avaliar o treinamento através de perguntas com respostas possíveis de 0 a 10. Caso o treinamento seja aprovado (média 7 ou superior), o BNDES emitirá o Termo de Recebimento do Serviço de Treinamento em até 5 (cinco) dias úteis.').
et_provenance('c147_2022_et_00209','et_ocs_147_2022',paragraphs([209])).
et_provenance_page('c147_2022_et_00209','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00209','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00210','ET 4.13.1','4.13.1. Caso o treinamento não seja aprovado, deverá ser analisada a causa da reprovação e ajustado o treinamento, que deverá ser repetido pelo CONTRATADO, sem qualquer custo adicional ao BNDES.').
clause_of('c147_2022_et_00210','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',210,'4.13.1. Caso o treinamento não seja aprovado, deverá ser analisada a causa da reprovação e ajustado o treinamento, que deverá ser repetido pelo CONTRATADO, sem qualquer custo adicional ao BNDES.').
et_source_item('et_ocs_147_2022',210,'4.13.1').
et_source_location('et_ocs_147_2022',210,pages([45])).
et_specification('et_ocs_147_2022',210,'voip_sbc_recording_and_billing_services','documented_item','4.13.1. Caso o treinamento não seja aprovado, deverá ser analisada a causa da reprovação e ajustado o treinamento, que deverá ser repetido pelo CONTRATADO, sem qualquer custo adicional ao BNDES.').
et_provenance('c147_2022_et_00210','et_ocs_147_2022',paragraphs([210])).
et_provenance_page('c147_2022_et_00210','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00210','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00211','ET 4.13.2','4.13.2. A emissão do Termo de Recebimento do Serviço de Treinamento constitui condição indispensável para o pagamento do respectivo valor ofertado.').
clause_of('c147_2022_et_00211','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',211,'4.13.2. A emissão do Termo de Recebimento do Serviço de Treinamento constitui condição indispensável para o pagamento do respectivo valor ofertado.').
et_source_item('et_ocs_147_2022',211,'4.13.2').
et_source_location('et_ocs_147_2022',211,pages([45])).
et_specification('et_ocs_147_2022',211,'voip_sbc_recording_and_billing_services','documented_item','4.13.2. A emissão do Termo de Recebimento do Serviço de Treinamento constitui condição indispensável para o pagamento do respectivo valor ofertado.').
et_provenance('c147_2022_et_00211','et_ocs_147_2022',paragraphs([211])).
et_provenance_page('c147_2022_et_00211','et_ocs_147_2022',pages([45])).
et_clause_scope('c147_2022_et_00211','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00212','ET 4.14','4.14. O CONTRATADO deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos no projeto por outro profissional, por motivo de ausência de qualquer natureza. A substituição não resultará em adiamento dos prazos definidos para conclusão dos serviços. 5) RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
clause_of('c147_2022_et_00212','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',212,'4.14. O CONTRATADO deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos no projeto por outro profissional, por motivo de ausência de qualquer natureza. A substituição não resultará em adiamento dos prazos definidos para conclusão dos serviços. 5) RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_147_2022',212,'4.14').
et_source_location('et_ocs_147_2022',212,pages([46])).
et_specification('et_ocs_147_2022',212,'voip_sbc_recording_and_billing_services','documented_item','4.14. O CONTRATADO deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos no projeto por outro profissional, por motivo de ausência de qualquer natureza. A substituição não resultará em adiamento dos prazos definidos para conclusão dos serviços. 5) RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
et_provenance('c147_2022_et_00212','et_ocs_147_2022',paragraphs([212])).
et_provenance_page('c147_2022_et_00212','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00212','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00213','ET 5.1','5.1. O BNDES efetuará o recebimento do objeto do Contrato, por intermédio da Comissão de Recebimento designada para tal finalidade.').
clause_of('c147_2022_et_00213','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',213,'5.1. O BNDES efetuará o recebimento do objeto do Contrato, por intermédio da Comissão de Recebimento designada para tal finalidade.').
et_source_item('et_ocs_147_2022',213,'5.1').
et_source_location('et_ocs_147_2022',213,pages([46])).
et_specification('et_ocs_147_2022',213,'voip_sbc_recording_and_billing_services','documented_item','5.1. O BNDES efetuará o recebimento do objeto do Contrato, por intermédio da Comissão de Recebimento designada para tal finalidade.').
et_provenance('c147_2022_et_00213','et_ocs_147_2022',paragraphs([213])).
et_provenance_page('c147_2022_et_00213','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00213','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00214','ET 5.2','5.2. O início do pagamento mensal será devido após a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e o atendimento às condições previstas em contrato.').
clause_of('c147_2022_et_00214','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',214,'5.2. O início do pagamento mensal será devido após a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e o atendimento às condições previstas em contrato.').
et_source_item('et_ocs_147_2022',214,'5.2').
et_source_location('et_ocs_147_2022',214,pages([46])).
et_specification('et_ocs_147_2022',214,'voip_sbc_recording_and_billing_services','documented_item','5.2. O início do pagamento mensal será devido após a emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e o atendimento às condições previstas em contrato.').
et_provenance('c147_2022_et_00214','et_ocs_147_2022',paragraphs([214])).
et_provenance_page('c147_2022_et_00214','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00214','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00215','ET 5.3','5.3. Os pagamentos dos valores referentes ao Serviço de Treinamento serão devidos a partir da emissão do Termo de Recebimento do Serviço de Treinamento e do atendimento às condições previstas em contrato.').
clause_of('c147_2022_et_00215','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',215,'5.3. Os pagamentos dos valores referentes ao Serviço de Treinamento serão devidos a partir da emissão do Termo de Recebimento do Serviço de Treinamento e do atendimento às condições previstas em contrato.').
et_source_item('et_ocs_147_2022',215,'5.3').
et_source_location('et_ocs_147_2022',215,pages([46])).
et_specification('et_ocs_147_2022',215,'voip_sbc_recording_and_billing_services','documented_item','5.3. Os pagamentos dos valores referentes ao Serviço de Treinamento serão devidos a partir da emissão do Termo de Recebimento do Serviço de Treinamento e do atendimento às condições previstas em contrato.').
et_provenance('c147_2022_et_00215','et_ocs_147_2022',paragraphs([215])).
et_provenance_page('c147_2022_et_00215','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00215','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00216','ET 5.4','5.4. Os pagamentos dos valores referentes ao Serviço de Implantação serão devidos a partir da emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e do atendimento às condições previstas em contrato.').
clause_of('c147_2022_et_00216','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',216,'5.4. Os pagamentos dos valores referentes ao Serviço de Implantação serão devidos a partir da emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e do atendimento às condições previstas em contrato.').
et_source_item('et_ocs_147_2022',216,'5.4').
et_source_location('et_ocs_147_2022',216,pages([46])).
et_specification('et_ocs_147_2022',216,'voip_sbc_recording_and_billing_services','documented_item','5.4. Os pagamentos dos valores referentes ao Serviço de Implantação serão devidos a partir da emissão do Termo de Recebimento dos Serviços SBC, Gravação e Tarifação e do atendimento às condições previstas em contrato.').
et_provenance('c147_2022_et_00216','et_ocs_147_2022',paragraphs([216])).
et_provenance_page('c147_2022_et_00216','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00216','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00217','ET 5.5','5.5. O BNDES efetuará o pagamento referente ao objeto contratado, a cada entrega, observados os limites e condições previstos no Contrato e o desempenho apurado de acordo com os níveis de serviços fixados.').
clause_of('c147_2022_et_00217','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',217,'5.5. O BNDES efetuará o pagamento referente ao objeto contratado, a cada entrega, observados os limites e condições previstos no Contrato e o desempenho apurado de acordo com os níveis de serviços fixados.').
et_source_item('et_ocs_147_2022',217,'5.5').
et_source_location('et_ocs_147_2022',217,pages([46])).
et_specification('et_ocs_147_2022',217,'voip_sbc_recording_and_billing_services','documented_item','5.5. O BNDES efetuará o pagamento referente ao objeto contratado, a cada entrega, observados os limites e condições previstos no Contrato e o desempenho apurado de acordo com os níveis de serviços fixados.').
et_provenance('c147_2022_et_00217','et_ocs_147_2022',paragraphs([217])).
et_provenance_page('c147_2022_et_00217','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00217','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00218','ET 5.6','5.6. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO.').
clause_of('c147_2022_et_00218','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',218,'5.6. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO.').
et_source_item('et_ocs_147_2022',218,'5.6').
et_source_location('et_ocs_147_2022',218,pages([46])).
et_specification('et_ocs_147_2022',218,'voip_sbc_recording_and_billing_services','documented_item','5.6. Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO.').
et_provenance('c147_2022_et_00218','et_ocs_147_2022',paragraphs([218])).
et_provenance_page('c147_2022_et_00218','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00218','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00219','ET 5.7','5.7. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a ajustes de pagamento, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 6) CRONOGRAMA DIAS (corridos) 1 5 1 1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 9 9 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 Assinatura do contrato Reunião').
clause_of('c147_2022_et_00219','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',219,'5.7. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a ajustes de pagamento, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 6) CRONOGRAMA DIAS (corridos) 1 5 1 1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 9 9 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 Assinatura do contrato Reunião').
et_source_item('et_ocs_147_2022',219,'5.7').
et_source_location('et_ocs_147_2022',219,pages([46])).
et_specification('et_ocs_147_2022',219,'voip_sbc_recording_and_billing_services','documented_item','5.7. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a ajustes de pagamento, multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 6) CRONOGRAMA DIAS (corridos) 1 5 1 1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 9 9 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 0 5 Assinatura do contrato Reunião').
et_provenance('c147_2022_et_00219','et_ocs_147_2022',paragraphs([219])).
et_provenance_page('c147_2022_et_00219','et_ocs_147_2022',pages([46])).
et_clause_scope('c147_2022_et_00219','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00220','ET 5.7','inicial Plano de Implantação Comprovaç ão licenças Treinament o Instalação e configração Operação Assistida Testes Funcionalid ades').
clause_of('c147_2022_et_00220','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',220,'inicial Plano de Implantação Comprovaç ão licenças Treinament o Instalação e configração Operação Assistida Testes Funcionalid ades').
et_source_item('et_ocs_147_2022',220,'pagina_47').
et_source_location('et_ocs_147_2022',220,pages([47])).
et_specification('et_ocs_147_2022',220,'voip_sbc_recording_and_billing_services','documented_item','inicial Plano de Implantação Comprovaç ão licenças Treinament o Instalação e configração Operação Assistida Testes Funcionalid ades').
et_provenance('c147_2022_et_00220','et_ocs_147_2022',paragraphs([220])).
et_provenance_page('c147_2022_et_00220','et_ocs_147_2022',pages([47])).
et_clause_scope('c147_2022_et_00220','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00221','ET 5.7','7) VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c147_2022_et_00221','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',221,'7) VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_147_2022',221,'pagina_47').
et_source_location('et_ocs_147_2022',221,pages([47])).
et_specification('et_ocs_147_2022',221,'voip_sbc_recording_and_billing_services','documented_item','7) VALOR ESTIMADO DA CONTRATAÇÃO').
et_provenance('c147_2022_et_00221','et_ocs_147_2022',paragraphs([221])).
et_provenance_page('c147_2022_et_00221','et_ocs_147_2022',pages([47])).
et_clause_scope('c147_2022_et_00221','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00222','ET 7.1','7.1. O valor máximo estimado da licitação é de R$ 959.368,00 (novecentos e cinquenta e nove mil e trezentos e sessenta e oito reais), observados os seguintes preços unitários máximos: A. Subscrição dos serviços SBC, gravação e tarifação Quan Valor Unitário Item tida- Valor Mensal (*) Mensal de Serviço SBC – licencia- Até mento por subscrição para R$ 71,28 R$ 42.770,00 sessões simultâneas (A1) Serviço SBC - licencia- Até mento por subscrição para R$ 6,87 R$ 4.120,00 registros SIP (A2) Gravação – licenciamento Até por subscrição para usuá- R$ 139,74 R$ 19.564,00 rios usuário Teams (A3) Tarifação – licenciamento Até por subscrição para usuá- R$ 0,36 R$ 1.460,00 rios (A4) Valor total por 12 meses das licenças de uso por subscrição, atualização e suporte da solução (A) (A1 + A2 + A3 + A4)*12 R$ 814.968,00 B. Serviço de treinamento dos serviços SBC, gravação e tarifação Valor total do Serviço de Treinamento (B)').
clause_of('c147_2022_et_00222','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',222,'7.1. O valor máximo estimado da licitação é de R$ 959.368,00 (novecentos e cinquenta e nove mil e trezentos e sessenta e oito reais), observados os seguintes preços unitários máximos: A. Subscrição dos serviços SBC, gravação e tarifação Quan Valor Unitário Item tida- Valor Mensal (*) Mensal de Serviço SBC – licencia- Até mento por subscrição para R$ 71,28 R$ 42.770,00 sessões simultâneas (A1) Serviço SBC - licencia- Até mento por subscrição para R$ 6,87 R$ 4.120,00 registros SIP (A2) Gravação – licenciamento Até por subscrição para usuá- R$ 139,74 R$ 19.564,00 rios usuário Teams (A3) Tarifação – licenciamento Até por subscrição para usuá- R$ 0,36 R$ 1.460,00 rios (A4) Valor total por 12 meses das licenças de uso por subscrição, atualização e suporte da solução (A) (A1 + A2 + A3 + A4)*12 R$ 814.968,00 B. Serviço de treinamento dos serviços SBC, gravação e tarifação Valor total do Serviço de Treinamento (B)').
et_source_item('et_ocs_147_2022',222,'7.1').
et_source_location('et_ocs_147_2022',222,pages([47])).
et_specification('et_ocs_147_2022',222,'voip_sbc_recording_and_billing_services','documented_item','7.1. O valor máximo estimado da licitação é de R$ 959.368,00 (novecentos e cinquenta e nove mil e trezentos e sessenta e oito reais), observados os seguintes preços unitários máximos: A. Subscrição dos serviços SBC, gravação e tarifação Quan Valor Unitário Item tida- Valor Mensal (*) Mensal de Serviço SBC – licencia- Até mento por subscrição para R$ 71,28 R$ 42.770,00 sessões simultâneas (A1) Serviço SBC - licencia- Até mento por subscrição para R$ 6,87 R$ 4.120,00 registros SIP (A2) Gravação – licenciamento Até por subscrição para usuá- R$ 139,74 R$ 19.564,00 rios usuário Teams (A3) Tarifação – licenciamento Até por subscrição para usuá- R$ 0,36 R$ 1.460,00 rios (A4) Valor total por 12 meses das licenças de uso por subscrição, atualização e suporte da solução (A) (A1 + A2 + A3 + A4)*12 R$ 814.968,00 B. Serviço de treinamento dos serviços SBC, gravação e tarifação Valor total do Serviço de Treinamento (B)').
et_provenance('c147_2022_et_00222','et_ocs_147_2022',paragraphs([222])).
et_provenance_page('c147_2022_et_00222','et_ocs_147_2022',pages([47])).
et_clause_scope('c147_2022_et_00222','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00223','ET 7.1','R$ 48.168,00 C. Serviço de implantação dos serviços SBC, gravação e tarifação Valor total do Serviço de Implantação (C) R$ 96.232,00').
clause_of('c147_2022_et_00223','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',223,'R$ 48.168,00 C. Serviço de implantação dos serviços SBC, gravação e tarifação Valor total do Serviço de Implantação (C) R$ 96.232,00').
et_source_item('et_ocs_147_2022',223,'pagina_48').
et_source_location('et_ocs_147_2022',223,pages([48])).
et_specification('et_ocs_147_2022',223,'voip_sbc_recording_and_billing_services','documented_item','R$ 48.168,00 C. Serviço de implantação dos serviços SBC, gravação e tarifação Valor total do Serviço de Implantação (C) R$ 96.232,00').
et_provenance('c147_2022_et_00223','et_ocs_147_2022',paragraphs([223])).
et_provenance_page('c147_2022_et_00223','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00223','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00224','ET 7.1','Valor Global da Proposta (A + B + C) R$ 959.368,00').
clause_of('c147_2022_et_00224','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',224,'Valor Global da Proposta (A + B + C) R$ 959.368,00').
et_source_item('et_ocs_147_2022',224,'pagina_48').
et_source_location('et_ocs_147_2022',224,pages([48])).
et_specification('et_ocs_147_2022',224,'voip_sbc_recording_and_billing_services','documented_item','Valor Global da Proposta (A + B + C) R$ 959.368,00').
et_provenance('c147_2022_et_00224','et_ocs_147_2022',paragraphs([224])).
et_provenance_page('c147_2022_et_00224','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00224','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00225','ET 7.1','8) DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
clause_of('c147_2022_et_00225','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',225,'8) DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
et_source_item('et_ocs_147_2022',225,'pagina_48').
et_source_location('et_ocs_147_2022',225,pages([48])).
et_specification('et_ocs_147_2022',225,'voip_sbc_recording_and_billing_services','documented_item','8) DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
et_provenance('c147_2022_et_00225','et_ocs_147_2022',paragraphs([225])).
et_provenance_page('c147_2022_et_00225','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00225','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00226','ET 8.1','8.1. O Licitante, quando convocado, deverá apresentar planilha(s) de preços que indique(m) os valores unitários, totais, globais do objeto licitado, conforme modelo disponibilizado pelo BNDES.').
clause_of('c147_2022_et_00226','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',226,'8.1. O Licitante, quando convocado, deverá apresentar planilha(s) de preços que indique(m) os valores unitários, totais, globais do objeto licitado, conforme modelo disponibilizado pelo BNDES.').
et_source_item('et_ocs_147_2022',226,'8.1').
et_source_location('et_ocs_147_2022',226,pages([48])).
et_specification('et_ocs_147_2022',226,'voip_sbc_recording_and_billing_services','documented_item','8.1. O Licitante, quando convocado, deverá apresentar planilha(s) de preços que indique(m) os valores unitários, totais, globais do objeto licitado, conforme modelo disponibilizado pelo BNDES.').
et_provenance('c147_2022_et_00226','et_ocs_147_2022',paragraphs([226])).
et_provenance_page('c147_2022_et_00226','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00226','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00227','ET 8.2','8.2. As descrições constantes na(s) planilha(s) de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
clause_of('c147_2022_et_00227','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',227,'8.2. As descrições constantes na(s) planilha(s) de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_source_item('et_ocs_147_2022',227,'8.2').
et_source_location('et_ocs_147_2022',227,pages([48])).
et_specification('et_ocs_147_2022',227,'voip_sbc_recording_and_billing_services','documented_item','8.2. As descrições constantes na(s) planilha(s) de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_provenance('c147_2022_et_00227','et_ocs_147_2022',paragraphs([227])).
et_provenance_page('c147_2022_et_00227','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00227','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00228','ET 8.3','8.3. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos: a) Planilha de preços (conforme modelo do Anexo II do Edital); b) Declaração do licitante informando que a solução ofertada atende a todos os requisitos técnicos descritos na especificação técnica; e c) Descrição detalhada com nome do produto/solução, códigos do fabricante, modelo de licenciamento e quantidades ofertados. 9) DOCUMENTOS DE HABILITAÇÃO').
clause_of('c147_2022_et_00228','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',228,'8.3. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos: a) Planilha de preços (conforme modelo do Anexo II do Edital); b) Declaração do licitante informando que a solução ofertada atende a todos os requisitos técnicos descritos na especificação técnica; e c) Descrição detalhada com nome do produto/solução, códigos do fabricante, modelo de licenciamento e quantidades ofertados. 9) DOCUMENTOS DE HABILITAÇÃO').
et_source_item('et_ocs_147_2022',228,'8.3').
et_source_location('et_ocs_147_2022',228,pages([48])).
et_specification('et_ocs_147_2022',228,'voip_sbc_recording_and_billing_services','documented_item','8.3. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos: a) Planilha de preços (conforme modelo do Anexo II do Edital); b) Declaração do licitante informando que a solução ofertada atende a todos os requisitos técnicos descritos na especificação técnica; e c) Descrição detalhada com nome do produto/solução, códigos do fabricante, modelo de licenciamento e quantidades ofertados. 9) DOCUMENTOS DE HABILITAÇÃO').
et_provenance('c147_2022_et_00228','et_ocs_147_2022',paragraphs([228])).
et_provenance_page('c147_2022_et_00228','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00228','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00229','ET 9.1','9.1. Para a comprovação da possibilidade de contratação de licenças de uso e da contratação de obrigações os Licitantes deverão apresentar os documentos indicados no Edital.').
clause_of('c147_2022_et_00229','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',229,'9.1. Para a comprovação da possibilidade de contratação de licenças de uso e da contratação de obrigações os Licitantes deverão apresentar os documentos indicados no Edital.').
et_source_item('et_ocs_147_2022',229,'9.1').
et_source_location('et_ocs_147_2022',229,pages([48])).
et_specification('et_ocs_147_2022',229,'voip_sbc_recording_and_billing_services','documented_item','9.1. Para a comprovação da possibilidade de contratação de licenças de uso e da contratação de obrigações os Licitantes deverão apresentar os documentos indicados no Edital.').
et_provenance('c147_2022_et_00229','et_ocs_147_2022',paragraphs([229])).
et_provenance_page('c147_2022_et_00229','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00229','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00230','ET 9.2','9.2. Em relação à qualificação econômico-financeira, será necessário apresentar: a) certidão negativa de feitos de falência ou recuperação judicial, expedida pelo cartório distribuidor da sede do Licitante; e b) balanço patrimonial e demonstrações contábeis referentes ao último exercício social, comprovando índices de Liquidez Geral (LG), Liquidez Corrente (LC), e Solvência Geral (SG) superiores a 1 (um).').
clause_of('c147_2022_et_00230','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',230,'9.2. Em relação à qualificação econômico-financeira, será necessário apresentar: a) certidão negativa de feitos de falência ou recuperação judicial, expedida pelo cartório distribuidor da sede do Licitante; e b) balanço patrimonial e demonstrações contábeis referentes ao último exercício social, comprovando índices de Liquidez Geral (LG), Liquidez Corrente (LC), e Solvência Geral (SG) superiores a 1 (um).').
et_source_item('et_ocs_147_2022',230,'9.2').
et_source_location('et_ocs_147_2022',230,pages([48])).
et_specification('et_ocs_147_2022',230,'voip_sbc_recording_and_billing_services','documented_item','9.2. Em relação à qualificação econômico-financeira, será necessário apresentar: a) certidão negativa de feitos de falência ou recuperação judicial, expedida pelo cartório distribuidor da sede do Licitante; e b) balanço patrimonial e demonstrações contábeis referentes ao último exercício social, comprovando índices de Liquidez Geral (LG), Liquidez Corrente (LC), e Solvência Geral (SG) superiores a 1 (um).').
et_provenance('c147_2022_et_00230','et_ocs_147_2022',paragraphs([230])).
et_provenance_page('c147_2022_et_00230','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00230','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00231','ET 9.3','9.3. Para a comprovação da qualificação técnica deverão ser observados os seguintes pontos:').
clause_of('c147_2022_et_00231','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',231,'9.3. Para a comprovação da qualificação técnica deverão ser observados os seguintes pontos:').
et_source_item('et_ocs_147_2022',231,'9.3').
et_source_location('et_ocs_147_2022',231,pages([48])).
et_specification('et_ocs_147_2022',231,'voip_sbc_recording_and_billing_services','documented_item','9.3. Para a comprovação da qualificação técnica deverão ser observados os seguintes pontos:').
et_provenance('c147_2022_et_00231','et_ocs_147_2022',paragraphs([231])).
et_provenance_page('c147_2022_et_00231','et_ocs_147_2022',pages([48])).
et_clause_scope('c147_2022_et_00231','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00232','ET 9.3','a) será exigido do licitante atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o Licitante executou ou executa objeto da mesma natureza ou similar ao da presente licitação, em um ambiente com, no mínimo, 400 usuários. b) considera-se objeto da mesma natureza ou similar ao da presente licitação, o fornecimento:').
clause_of('c147_2022_et_00232','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',232,'a) será exigido do licitante atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o Licitante executou ou executa objeto da mesma natureza ou similar ao da presente licitação, em um ambiente com, no mínimo, 400 usuários. b) considera-se objeto da mesma natureza ou similar ao da presente licitação, o fornecimento:').
et_source_item('et_ocs_147_2022',232,'pagina_49').
et_source_location('et_ocs_147_2022',232,pages([49])).
et_specification('et_ocs_147_2022',232,'voip_sbc_recording_and_billing_services','documented_item','a) será exigido do licitante atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o Licitante executou ou executa objeto da mesma natureza ou similar ao da presente licitação, em um ambiente com, no mínimo, 400 usuários. b) considera-se objeto da mesma natureza ou similar ao da presente licitação, o fornecimento:').
et_provenance('c147_2022_et_00232','et_ocs_147_2022',paragraphs([232])).
et_provenance_page('c147_2022_et_00232','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00232','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00233','ET 1','1. de licenças dos serviços SBC e gravação').
clause_of('c147_2022_et_00233','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',233,'1. de licenças dos serviços SBC e gravação').
et_source_item('et_ocs_147_2022',233,'1').
et_source_location('et_ocs_147_2022',233,pages([49])).
et_specification('et_ocs_147_2022',233,'voip_sbc_recording_and_billing_services','documented_item','1. de licenças dos serviços SBC e gravação').
et_provenance('c147_2022_et_00233','et_ocs_147_2022',paragraphs([233])).
et_provenance_page('c147_2022_et_00233','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00233','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00234','ET 2','2. do serviço de implantação c) as informações mínimas que não estejam expressamente indicadas no(s) atestado(s) apresentado(s) pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao(s) atestado(s) . d) Não serão aceitos somatório de atestados. 10) EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c147_2022_et_00234','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',234,'2. do serviço de implantação c) as informações mínimas que não estejam expressamente indicadas no(s) atestado(s) apresentado(s) pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao(s) atestado(s) . d) Não serão aceitos somatório de atestados. 10) EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_147_2022',234,'2').
et_source_location('et_ocs_147_2022',234,pages([49])).
et_specification('et_ocs_147_2022',234,'voip_sbc_recording_and_billing_services','documented_item','2. do serviço de implantação c) as informações mínimas que não estejam expressamente indicadas no(s) atestado(s) apresentado(s) pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao(s) atestado(s) . d) Não serão aceitos somatório de atestados. 10) EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_provenance('c147_2022_et_00234','et_ocs_147_2022',paragraphs([234])).
et_provenance_page('c147_2022_et_00234','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00234','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00235','ET 10.1','10.1. O Contrato poderá ser reajustado anualmente somente se ultrapassar os 12 meses iniciais.').
clause_of('c147_2022_et_00235','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',235,'10.1. O Contrato poderá ser reajustado anualmente somente se ultrapassar os 12 meses iniciais.').
et_source_item('et_ocs_147_2022',235,'10.1').
et_source_location('et_ocs_147_2022',235,pages([49])).
et_specification('et_ocs_147_2022',235,'voip_sbc_recording_and_billing_services','documented_item','10.1. O Contrato poderá ser reajustado anualmente somente se ultrapassar os 12 meses iniciais.').
et_provenance('c147_2022_et_00235','et_ocs_147_2022',paragraphs([235])).
et_provenance_page('c147_2022_et_00235','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00235','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00236','ET 10.2','10.2. Será incumbência da Contratada a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
clause_of('c147_2022_et_00236','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',236,'10.2. Será incumbência da Contratada a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
et_source_item('et_ocs_147_2022',236,'10.2').
et_source_location('et_ocs_147_2022',236,pages([49])).
et_specification('et_ocs_147_2022',236,'voip_sbc_recording_and_billing_services','documented_item','10.2. Será incumbência da Contratada a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
et_provenance('c147_2022_et_00236','et_ocs_147_2022',paragraphs([236])).
et_provenance_page('c147_2022_et_00236','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00236','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00237','ET 10.3','10.3. Caso o BNDES identifique que os preços praticados pelo mercado são inferiores aos do contrato, poderá convocar a Contratada a renegociar os preços').
clause_of('c147_2022_et_00237','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',237,'10.3. Caso o BNDES identifique que os preços praticados pelo mercado são inferiores aos do contrato, poderá convocar a Contratada a renegociar os preços').
et_source_item('et_ocs_147_2022',237,'10.3').
et_source_location('et_ocs_147_2022',237,pages([49])).
et_specification('et_ocs_147_2022',237,'voip_sbc_recording_and_billing_services','documented_item','10.3. Caso o BNDES identifique que os preços praticados pelo mercado são inferiores aos do contrato, poderá convocar a Contratada a renegociar os preços').
et_provenance('c147_2022_et_00237','et_ocs_147_2022',paragraphs([237])).
et_provenance_page('c147_2022_et_00237','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00237','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00238','ET 10.4','10.4. Foi eleito o Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 11) GARANTIA CONTRATUAL').
clause_of('c147_2022_et_00238','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',238,'10.4. Foi eleito o Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 11) GARANTIA CONTRATUAL').
et_source_item('et_ocs_147_2022',238,'10.4').
et_source_location('et_ocs_147_2022',238,pages([49])).
et_specification('et_ocs_147_2022',238,'voip_sbc_recording_and_billing_services','documented_item','10.4. Foi eleito o Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 11) GARANTIA CONTRATUAL').
et_provenance('c147_2022_et_00238','et_ocs_147_2022',paragraphs([238])).
et_provenance_page('c147_2022_et_00238','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00238','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00239','ET 11.1','11.1. O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação pelo BNDES, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 12) AJUSTES DE PAGAMENTO').
clause_of('c147_2022_et_00239','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',239,'11.1. O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação pelo BNDES, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 12) AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_147_2022',239,'11.1').
et_source_location('et_ocs_147_2022',239,pages([49])).
et_specification('et_ocs_147_2022',239,'voip_sbc_recording_and_billing_services','documented_item','11.1. O CONTRATADO deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da convocação pelo BNDES, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 12) AJUSTES DE PAGAMENTO').
et_provenance('c147_2022_et_00239','et_ocs_147_2022',paragraphs([239])).
et_provenance_page('c147_2022_et_00239','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00239','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00240','ET 12.1','12.1. Na hipótese de o CONTRATADO descumprir os prazos estipulados para a prestação dos Serviços de Implantação e Treinamento, ficará sujeito a ajuste de pagamento de:').
clause_of('c147_2022_et_00240','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',240,'12.1. Na hipótese de o CONTRATADO descumprir os prazos estipulados para a prestação dos Serviços de Implantação e Treinamento, ficará sujeito a ajuste de pagamento de:').
et_source_item('et_ocs_147_2022',240,'12.1').
et_source_location('et_ocs_147_2022',240,pages([49])).
et_specification('et_ocs_147_2022',240,'voip_sbc_recording_and_billing_services','documented_item','12.1. Na hipótese de o CONTRATADO descumprir os prazos estipulados para a prestação dos Serviços de Implantação e Treinamento, ficará sujeito a ajuste de pagamento de:').
et_provenance('c147_2022_et_00240','et_ocs_147_2022',paragraphs([240])).
et_provenance_page('c147_2022_et_00240','et_ocs_147_2022',pages([49])).
et_clause_scope('c147_2022_et_00240','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00241','ET 12.1.1','12.1.1. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Treinamento, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 2.4.7 e 4.12 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Treinamento, limitado a 30% (trinta por cento) do valor total do Serviço de Treinamento.').
clause_of('c147_2022_et_00241','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',241,'12.1.1. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Treinamento, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 2.4.7 e 4.12 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Treinamento, limitado a 30% (trinta por cento) do valor total do Serviço de Treinamento.').
et_source_item('et_ocs_147_2022',241,'12.1.1').
et_source_location('et_ocs_147_2022',241,pages([50])).
et_specification('et_ocs_147_2022',241,'voip_sbc_recording_and_billing_services','documented_item','12.1.1. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Treinamento, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 2.4.7 e 4.12 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Treinamento, limitado a 30% (trinta por cento) do valor total do Serviço de Treinamento.').
et_provenance('c147_2022_et_00241','et_ocs_147_2022',paragraphs([241])).
et_provenance_page('c147_2022_et_00241','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00241','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00242','ET 12.1.2','12.1.2. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Implantação, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 4.3, 4.3.1, 4.3 e 4.5.2 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Implantação, limitado a 30% (trinta por cento) do valor total do Serviço de Implantação.').
clause_of('c147_2022_et_00242','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',242,'12.1.2. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Implantação, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 4.3, 4.3.1, 4.3 e 4.5.2 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Implantação, limitado a 30% (trinta por cento) do valor total do Serviço de Implantação.').
et_source_item('et_ocs_147_2022',242,'12.1.2').
et_source_location('et_ocs_147_2022',242,pages([50])).
et_specification('et_ocs_147_2022',242,'voip_sbc_recording_and_billing_services','documented_item','12.1.2. 0,5% (zero vírgula cinco por cento), por dia de atraso, para prestação dos Serviços de Implantação, em relação ao(s) prazo(s) previsto(s) no(s) item(ns) 4.3, 4.3.1, 4.3 e 4.5.2 das Especificações Técnicas, incidente sobre o valor total pago pelo Serviço de Implantação, limitado a 30% (trinta por cento) do valor total do Serviço de Implantação.').
et_provenance('c147_2022_et_00242','et_ocs_147_2022',paragraphs([242])).
et_provenance_page('c147_2022_et_00242','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00242','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00243','ET 12.2','12.2. Na hipótese de o CONTRATADO deixar de garantir os prazos máximos para a resolução de chamados, previstos no item 3.1, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto na fatura mensal, referente ao licenciamento por subscrição, conforme os percentuais definidos a seguir: Severidade Percentual de ajuste Nível 0 de 5% (cinco por cento) por hora de atraso Nível 1 de 2,5% (dois e meio por cento) por hora de atraso Nível 2 de 2% (dois por cento) por dia de atraso Nível 3 de 1% (um por cento) por dia de atraso').
clause_of('c147_2022_et_00243','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',243,'12.2. Na hipótese de o CONTRATADO deixar de garantir os prazos máximos para a resolução de chamados, previstos no item 3.1, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto na fatura mensal, referente ao licenciamento por subscrição, conforme os percentuais definidos a seguir: Severidade Percentual de ajuste Nível 0 de 5% (cinco por cento) por hora de atraso Nível 1 de 2,5% (dois e meio por cento) por hora de atraso Nível 2 de 2% (dois por cento) por dia de atraso Nível 3 de 1% (um por cento) por dia de atraso').
et_source_item('et_ocs_147_2022',243,'12.2').
et_source_location('et_ocs_147_2022',243,pages([50])).
et_specification('et_ocs_147_2022',243,'voip_sbc_recording_and_billing_services','documented_item','12.2. Na hipótese de o CONTRATADO deixar de garantir os prazos máximos para a resolução de chamados, previstos no item 3.1, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto na fatura mensal, referente ao licenciamento por subscrição, conforme os percentuais definidos a seguir: Severidade Percentual de ajuste Nível 0 de 5% (cinco por cento) por hora de atraso Nível 1 de 2,5% (dois e meio por cento) por hora de atraso Nível 2 de 2% (dois por cento) por dia de atraso Nível 3 de 1% (um por cento) por dia de atraso').
et_provenance('c147_2022_et_00243','et_ocs_147_2022',paragraphs([243])).
et_provenance_page('c147_2022_et_00243','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00243','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00244','ET 12.2.1','12.2.1. Os percentuais de desconto estipulados na tabela acima serão aplicados, conforme o caso, por hora (ou fração de hora) ou dia útil excedente ao respectivo prazo máximo de resolução conforme indicado no item 3.1. Tais descontos serão aplicados sobre o valor da fatura mensal referente às licenças de uso por subscrição.').
clause_of('c147_2022_et_00244','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',244,'12.2.1. Os percentuais de desconto estipulados na tabela acima serão aplicados, conforme o caso, por hora (ou fração de hora) ou dia útil excedente ao respectivo prazo máximo de resolução conforme indicado no item 3.1. Tais descontos serão aplicados sobre o valor da fatura mensal referente às licenças de uso por subscrição.').
et_source_item('et_ocs_147_2022',244,'12.2.1').
et_source_location('et_ocs_147_2022',244,pages([50])).
et_specification('et_ocs_147_2022',244,'voip_sbc_recording_and_billing_services','documented_item','12.2.1. Os percentuais de desconto estipulados na tabela acima serão aplicados, conforme o caso, por hora (ou fração de hora) ou dia útil excedente ao respectivo prazo máximo de resolução conforme indicado no item 3.1. Tais descontos serão aplicados sobre o valor da fatura mensal referente às licenças de uso por subscrição.').
et_provenance('c147_2022_et_00244','et_ocs_147_2022',paragraphs([244])).
et_provenance_page('c147_2022_et_00244','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00244','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00245','ET 12.2.2','12.2.2. Para todos os chamados, em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
clause_of('c147_2022_et_00245','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',245,'12.2.2. Para todos os chamados, em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_item('et_ocs_147_2022',245,'12.2.2').
et_source_location('et_ocs_147_2022',245,pages([50])).
et_specification('et_ocs_147_2022',245,'voip_sbc_recording_and_billing_services','documented_item','12.2.2. Para todos os chamados, em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_provenance('c147_2022_et_00245','et_ocs_147_2022',paragraphs([245])).
et_provenance_page('c147_2022_et_00245','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00245','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00246','ET 12.2.3','12.2.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c147_2022_et_00246','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',246,'12.2.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_147_2022',246,'12.2.3').
et_source_location('et_ocs_147_2022',246,pages([50])).
et_specification('et_ocs_147_2022',246,'voip_sbc_recording_and_billing_services','documented_item','12.2.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c147_2022_et_00246','et_ocs_147_2022',paragraphs([246])).
et_provenance_page('c147_2022_et_00246','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00246','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00247','ET 12.2.4','12.2.4. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior ou em fatura subsequente àquela da ocorrência de violação dos níveis.').
clause_of('c147_2022_et_00247','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',247,'12.2.4. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior ou em fatura subsequente àquela da ocorrência de violação dos níveis.').
et_source_item('et_ocs_147_2022',247,'12.2.4').
et_source_location('et_ocs_147_2022',247,pages([50])).
et_specification('et_ocs_147_2022',247,'voip_sbc_recording_and_billing_services','documented_item','12.2.4. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior ou em fatura subsequente àquela da ocorrência de violação dos níveis.').
et_provenance('c147_2022_et_00247','et_ocs_147_2022',paragraphs([247])).
et_provenance_page('c147_2022_et_00247','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00247','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00248','ET 12.2.5','12.2.5. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) de seu valor. Ultrapassado este limite, o CONTRATADO fica sujeito à aplicação das penalidades descritas no item 13.1.').
clause_of('c147_2022_et_00248','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',248,'12.2.5. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) de seu valor. Ultrapassado este limite, o CONTRATADO fica sujeito à aplicação das penalidades descritas no item 13.1.').
et_source_item('et_ocs_147_2022',248,'12.2.5').
et_source_location('et_ocs_147_2022',248,pages([50])).
et_specification('et_ocs_147_2022',248,'voip_sbc_recording_and_billing_services','documented_item','12.2.5. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) de seu valor. Ultrapassado este limite, o CONTRATADO fica sujeito à aplicação das penalidades descritas no item 13.1.').
et_provenance('c147_2022_et_00248','et_ocs_147_2022',paragraphs([248])).
et_provenance_page('c147_2022_et_00248','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00248','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00249','ET 12.3','12.3. Na hipótese de o CONTRATADO deixar de cumprir os prazos estipulados nos itens 2.6.4, 3.5 e 3.6, ficará sujeito a ajuste de pagamento de 1% (um por cento), por dia de atraso, sobre o valor da fatura mensal correspondente.').
clause_of('c147_2022_et_00249','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',249,'12.3. Na hipótese de o CONTRATADO deixar de cumprir os prazos estipulados nos itens 2.6.4, 3.5 e 3.6, ficará sujeito a ajuste de pagamento de 1% (um por cento), por dia de atraso, sobre o valor da fatura mensal correspondente.').
et_source_item('et_ocs_147_2022',249,'12.3').
et_source_location('et_ocs_147_2022',249,pages([50])).
et_specification('et_ocs_147_2022',249,'voip_sbc_recording_and_billing_services','documented_item','12.3. Na hipótese de o CONTRATADO deixar de cumprir os prazos estipulados nos itens 2.6.4, 3.5 e 3.6, ficará sujeito a ajuste de pagamento de 1% (um por cento), por dia de atraso, sobre o valor da fatura mensal correspondente.').
et_provenance('c147_2022_et_00249','et_ocs_147_2022',paragraphs([249])).
et_provenance_page('c147_2022_et_00249','et_ocs_147_2022',pages([50])).
et_clause_scope('c147_2022_et_00249','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00250','ET 12.4','12.4. A aplicação dos descontos acima referidos não excluirá eventual aplicação das penalidades previstas no item 13.1 deste documento, caso sejam ultrapassados os limites descritos nos itens 12.1.1, 12.1.2 e 12.2.5, depois de instaurado o devido Procedimento Administrativo Punitivo. 13) PENALIDADES').
clause_of('c147_2022_et_00250','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',250,'12.4. A aplicação dos descontos acima referidos não excluirá eventual aplicação das penalidades previstas no item 13.1 deste documento, caso sejam ultrapassados os limites descritos nos itens 12.1.1, 12.1.2 e 12.2.5, depois de instaurado o devido Procedimento Administrativo Punitivo. 13) PENALIDADES').
et_source_item('et_ocs_147_2022',250,'12.4').
et_source_location('et_ocs_147_2022',250,pages([51])).
et_specification('et_ocs_147_2022',250,'voip_sbc_recording_and_billing_services','documented_item','12.4. A aplicação dos descontos acima referidos não excluirá eventual aplicação das penalidades previstas no item 13.1 deste documento, caso sejam ultrapassados os limites descritos nos itens 12.1.1, 12.1.2 e 12.2.5, depois de instaurado o devido Procedimento Administrativo Punitivo. 13) PENALIDADES').
et_provenance('c147_2022_et_00250','et_ocs_147_2022',paragraphs([250])).
et_provenance_page('c147_2022_et_00250','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00250','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00251','ET 13.1','13.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: a) Advertência. b) Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração. c) suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. d) o total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual. 14) OBRIGAÇÕES ESPECIAIS DO CONTRATADO').
clause_of('c147_2022_et_00251','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',251,'13.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: a) Advertência. b) Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração. c) suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. d) o total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual. 14) OBRIGAÇÕES ESPECIAIS DO CONTRATADO').
et_source_item('et_ocs_147_2022',251,'13.1').
et_source_location('et_ocs_147_2022',251,pages([51])).
et_specification('et_ocs_147_2022',251,'voip_sbc_recording_and_billing_services','documented_item','13.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: a) Advertência. b) Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração. c) suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. d) o total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual. 14) OBRIGAÇÕES ESPECIAIS DO CONTRATADO').
et_provenance('c147_2022_et_00251','et_ocs_147_2022',paragraphs([251])).
et_provenance_page('c147_2022_et_00251','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00251','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00252','ET 14.1','14.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constituem obrigações do CONTRATADO:').
clause_of('c147_2022_et_00252','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',252,'14.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constituem obrigações do CONTRATADO:').
et_source_item('et_ocs_147_2022',252,'14.1').
et_source_location('et_ocs_147_2022',252,pages([51])).
et_specification('et_ocs_147_2022',252,'voip_sbc_recording_and_billing_services','documented_item','14.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constituem obrigações do CONTRATADO:').
et_provenance('c147_2022_et_00252','et_ocs_147_2022',paragraphs([252])).
et_provenance_page('c147_2022_et_00252','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00252','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00253','ET 14.1.1','14.1.1. Indicar um profissional para a função de PREPOSTO DO CONTRATADO, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c147_2022_et_00253','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',253,'14.1.1. Indicar um profissional para a função de PREPOSTO DO CONTRATADO, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_147_2022',253,'14.1.1').
et_source_location('et_ocs_147_2022',253,pages([51])).
et_specification('et_ocs_147_2022',253,'voip_sbc_recording_and_billing_services','documented_item','14.1.1. Indicar um profissional para a função de PREPOSTO DO CONTRATADO, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c147_2022_et_00253','et_ocs_147_2022',paragraphs([253])).
et_provenance_page('c147_2022_et_00253','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00253','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00254','ET 14.1.2','14.1.2. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade.').
clause_of('c147_2022_et_00254','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',254,'14.1.2. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade.').
et_source_item('et_ocs_147_2022',254,'14.1.2').
et_source_location('et_ocs_147_2022',254,pages([51])).
et_specification('et_ocs_147_2022',254,'voip_sbc_recording_and_billing_services','documented_item','14.1.2. Se comunicar com o BNDES sempre através do Gestor do Contrato e sua equipe técnica, seja por e-mail, telefone ou outro meio de comunicação previamente combinados entre o Gestor do contrato e o Preposto do CONTRATADO na Reunião de Abertura do Projeto. Tentativas de comunicação por meio de outros e-mails e telefones do sistema BNDES não irão eximir o CONTRATADO de qualquer prazo ou penalidade.').
et_provenance('c147_2022_et_00254','et_ocs_147_2022',paragraphs([254])).
et_provenance_page('c147_2022_et_00254','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00254','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00255','ET 14.1.3','14.1.3. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of('c147_2022_et_00255','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',255,'14.1.3. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_item('et_ocs_147_2022',255,'14.1.3').
et_source_location('et_ocs_147_2022',255,pages([51])).
et_specification('et_ocs_147_2022',255,'voip_sbc_recording_and_billing_services','documented_item','14.1.3. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_provenance('c147_2022_et_00255','et_ocs_147_2022',paragraphs([255])).
et_provenance_page('c147_2022_et_00255','et_ocs_147_2022',pages([51])).
et_clause_scope('c147_2022_et_00255','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00256','ET 14.1.4','14.1.4. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of('c147_2022_et_00256','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',256,'14.1.4. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_147_2022',256,'14.1.4').
et_source_location('et_ocs_147_2022',256,pages([52])).
et_specification('et_ocs_147_2022',256,'voip_sbc_recording_and_billing_services','documented_item','14.1.4. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_provenance('c147_2022_et_00256','et_ocs_147_2022',paragraphs([256])).
et_provenance_page('c147_2022_et_00256','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00256','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00257','ET 14.1.5','14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), assinado por seus representantes legais.').
clause_of('c147_2022_et_00257','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',257,'14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), assinado por seus representantes legais.').
et_source_item('et_ocs_147_2022',257,'14.1.5').
et_source_location('et_ocs_147_2022',257,pages([52])).
et_specification('et_ocs_147_2022',257,'voip_sbc_recording_and_billing_services','documented_item','14.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), assinado por seus representantes legais.').
et_provenance('c147_2022_et_00257','et_ocs_147_2022',paragraphs([257])).
et_provenance_page('c147_2022_et_00257','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00257','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00258','ET 14.1.6','14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), assinado pelos profissionais.').
clause_of('c147_2022_et_00258','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',258,'14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), assinado pelos profissionais.').
et_source_item('et_ocs_147_2022',258,'14.1.6').
et_source_location('et_ocs_147_2022',258,pages([52])).
et_specification('et_ocs_147_2022',258,'voip_sbc_recording_and_billing_services','documented_item','14.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), assinado pelos profissionais.').
et_provenance('c147_2022_et_00258','et_ocs_147_2022',paragraphs([258])).
et_provenance_page('c147_2022_et_00258','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00258','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00259','ET 14.1.7','14.1.7. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade do CONTRATADO.').
clause_of('c147_2022_et_00259','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',259,'14.1.7. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade do CONTRATADO.').
et_source_item('et_ocs_147_2022',259,'14.1.7').
et_source_location('et_ocs_147_2022',259,pages([52])).
et_specification('et_ocs_147_2022',259,'voip_sbc_recording_and_billing_services','documented_item','14.1.7. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade do CONTRATADO.').
et_provenance('c147_2022_et_00259','et_ocs_147_2022',paragraphs([259])).
et_provenance_page('c147_2022_et_00259','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00259','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00260','ET 14.1.8','14.1.8. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
clause_of('c147_2022_et_00260','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',260,'14.1.8. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
et_source_item('et_ocs_147_2022',260,'14.1.8').
et_source_location('et_ocs_147_2022',260,pages([52])).
et_specification('et_ocs_147_2022',260,'voip_sbc_recording_and_billing_services','documented_item','14.1.8. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas na prestação dos serviços, não estando vedada a continuidade do contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
et_provenance('c147_2022_et_00260','et_ocs_147_2022',paragraphs([260])).
et_provenance_page('c147_2022_et_00260','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00260','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00261','ET 14.1.9','14.1.9. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c147_2022_et_00261','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',261,'14.1.9. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_item('et_ocs_147_2022',261,'14.1.9').
et_source_location('et_ocs_147_2022',261,pages([52])).
et_specification('et_ocs_147_2022',261,'voip_sbc_recording_and_billing_services','documented_item','14.1.9. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_provenance('c147_2022_et_00261','et_ocs_147_2022',paragraphs([261])).
et_provenance_page('c147_2022_et_00261','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00261','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00262','ET 14.1.10','14.1.10. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c147_2022_et_00262','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',262,'14.1.10. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_147_2022',262,'14.1.10').
et_source_location('et_ocs_147_2022',262,pages([52])).
et_specification('et_ocs_147_2022',262,'voip_sbc_recording_and_billing_services','documented_item','14.1.10. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_provenance('c147_2022_et_00262','et_ocs_147_2022',paragraphs([262])).
et_provenance_page('c147_2022_et_00262','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00262','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00263','ET 14.1.11','14.1.11. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados.').
clause_of('c147_2022_et_00263','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',263,'14.1.11. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados.').
et_source_item('et_ocs_147_2022',263,'14.1.11').
et_source_location('et_ocs_147_2022',263,pages([52])).
et_specification('et_ocs_147_2022',263,'voip_sbc_recording_and_billing_services','documented_item','14.1.11. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados.').
et_provenance('c147_2022_et_00263','et_ocs_147_2022',paragraphs([263])).
et_provenance_page('c147_2022_et_00263','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00263','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00264','ET 14.1.12','14.1.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido.').
clause_of('c147_2022_et_00264','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',264,'14.1.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido.').
et_source_item('et_ocs_147_2022',264,'14.1.12').
et_source_location('et_ocs_147_2022',264,pages([52])).
et_specification('et_ocs_147_2022',264,'voip_sbc_recording_and_billing_services','documented_item','14.1.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo aqui referido.').
et_provenance('c147_2022_et_00264','et_ocs_147_2022',paragraphs([264])).
et_provenance_page('c147_2022_et_00264','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00264','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00265','ET 14.1.13','14.1.13. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato.').
clause_of('c147_2022_et_00265','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',265,'14.1.13. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato.').
et_source_item('et_ocs_147_2022',265,'14.1.13').
et_source_location('et_ocs_147_2022',265,pages([52])).
et_specification('et_ocs_147_2022',265,'voip_sbc_recording_and_billing_services','documented_item','14.1.13. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do contrato.').
et_provenance('c147_2022_et_00265','et_ocs_147_2022',paragraphs([265])).
et_provenance_page('c147_2022_et_00265','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00265','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00266','ET 14.1.14','14.1.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem').
clause_of('c147_2022_et_00266','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',266,'14.1.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem').
et_source_item('et_ocs_147_2022',266,'14.1.14').
et_source_location('et_ocs_147_2022',266,pages([52])).
et_specification('et_ocs_147_2022',266,'voip_sbc_recording_and_billing_services','documented_item','14.1.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem').
et_provenance('c147_2022_et_00266','et_ocs_147_2022',paragraphs([266])).
et_provenance_page('c147_2022_et_00266','et_ocs_147_2022',pages([52])).
et_clause_scope('c147_2022_et_00266','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00267','ET 14.1.14','como a respeito da execução e resultados obtidos nesta prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of('c147_2022_et_00267','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',267,'como a respeito da execução e resultados obtidos nesta prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_item('et_ocs_147_2022',267,'pagina_53').
et_source_location('et_ocs_147_2022',267,pages([53])).
et_specification('et_ocs_147_2022',267,'voip_sbc_recording_and_billing_services','documented_item','como a respeito da execução e resultados obtidos nesta prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_provenance('c147_2022_et_00267','et_ocs_147_2022',paragraphs([267])).
et_provenance_page('c147_2022_et_00267','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00267','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00268','ET 14.1.15','14.1.15. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c147_2022_et_00268','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',268,'14.1.15. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_item('et_ocs_147_2022',268,'14.1.15').
et_source_location('et_ocs_147_2022',268,pages([53])).
et_specification('et_ocs_147_2022',268,'voip_sbc_recording_and_billing_services','documented_item','14.1.15. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_provenance('c147_2022_et_00268','et_ocs_147_2022',paragraphs([268])).
et_provenance_page('c147_2022_et_00268','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00268','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00269','ET 14.1.16','14.1.16. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c147_2022_et_00269','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',269,'14.1.16. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_item('et_ocs_147_2022',269,'14.1.16').
et_source_location('et_ocs_147_2022',269,pages([53])).
et_specification('et_ocs_147_2022',269,'voip_sbc_recording_and_billing_services','documented_item','14.1.16. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_provenance('c147_2022_et_00269','et_ocs_147_2022',paragraphs([269])).
et_provenance_page('c147_2022_et_00269','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00269','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00270','ET 14.1.17','14.1.17. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado.').
clause_of('c147_2022_et_00270','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',270,'14.1.17. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado.').
et_source_item('et_ocs_147_2022',270,'14.1.17').
et_source_location('et_ocs_147_2022',270,pages([53])).
et_specification('et_ocs_147_2022',270,'voip_sbc_recording_and_billing_services','documented_item','14.1.17. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos do subcontratado.').
et_provenance('c147_2022_et_00270','et_ocs_147_2022',paragraphs([270])).
et_provenance_page('c147_2022_et_00270','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00270','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00271','ET 14.1.18','14.1.18. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO.').
clause_of('c147_2022_et_00271','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',271,'14.1.18. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO.').
et_source_item('et_ocs_147_2022',271,'14.1.18').
et_source_location('et_ocs_147_2022',271,pages([53])).
et_specification('et_ocs_147_2022',271,'voip_sbc_recording_and_billing_services','documented_item','14.1.18. Repassar ao BNDES, durante a vigência do CONTRATO, todas as vantagens e descontos nos preços oferecidos no mercado, pelo CONTRATADO e pela Microsoft, para o plano de serviços utilizado como referência em sua proposta, sempre que esses forem mais vantajosos do que os constantes no instrumento contratual, exceto se comprovar que a concessão dessas vantagens implicaria comprometimento da equação econômico-financeira do CONTRATO.').
et_provenance('c147_2022_et_00271','et_ocs_147_2022',paragraphs([271])).
et_provenance_page('c147_2022_et_00271','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00271','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00272','ET 14.1.19','14.1.19. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
clause_of('c147_2022_et_00272','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',272,'14.1.19. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_source_item('et_ocs_147_2022',272,'14.1.19').
et_source_location('et_ocs_147_2022',272,pages([53])).
et_specification('et_ocs_147_2022',272,'voip_sbc_recording_and_billing_services','documented_item','14.1.19. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_provenance('c147_2022_et_00272','et_ocs_147_2022',paragraphs([272])).
et_provenance_page('c147_2022_et_00272','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00272','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00273','ET 14.1.20','14.1.20. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para o CONTRATADO após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade.').
clause_of('c147_2022_et_00273','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',273,'14.1.20. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para o CONTRATADO após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade.').
et_source_item('et_ocs_147_2022',273,'14.1.20').
et_source_location('et_ocs_147_2022',273,pages([53])).
et_specification('et_ocs_147_2022',273,'voip_sbc_recording_and_billing_services','documented_item','14.1.20. Cumprir e obedecer a Política Corporativa de Segurança da Informação (PCSI) do BNDES, cuja cópia será disponibilizada para o CONTRATADO após a assinatura do CONTRATO e dos devidos Termos de Confidencialidade.').
et_provenance('c147_2022_et_00273','et_ocs_147_2022',paragraphs([273])).
et_provenance_page('c147_2022_et_00273','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00273','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00274','ET 14.1.21','14.1.21. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços.').
clause_of('c147_2022_et_00274','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',274,'14.1.21. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços.').
et_source_item('et_ocs_147_2022',274,'14.1.21').
et_source_location('et_ocs_147_2022',274,pages([53])).
et_specification('et_ocs_147_2022',274,'voip_sbc_recording_and_billing_services','documented_item','14.1.21. Observar as normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado nas Minutas do Termo de Confidencialidade a ser assinado pelo representante legal do CONTRATADO e pelos profissionais a serem alocados, antes do início da prestação dos serviços.').
et_provenance('c147_2022_et_00274','et_ocs_147_2022',paragraphs([274])).
et_provenance_page('c147_2022_et_00274','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00274','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00275','ET 14.1.22','14.1.22. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
clause_of('c147_2022_et_00275','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',275,'14.1.22. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_source_item('et_ocs_147_2022',275,'14.1.22').
et_source_location('et_ocs_147_2022',275,pages([53])).
et_specification('et_ocs_147_2022',275,'voip_sbc_recording_and_billing_services','documented_item','14.1.22. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido.').
et_provenance('c147_2022_et_00275','et_ocs_147_2022',paragraphs([275])).
et_provenance_page('c147_2022_et_00275','et_ocs_147_2022',pages([53])).
et_clause_scope('c147_2022_et_00275','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00276','ET 14.1.23','14.1.23. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
clause_of('c147_2022_et_00276','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',276,'14.1.23. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_source_item('et_ocs_147_2022',276,'14.1.23').
et_source_location('et_ocs_147_2022',276,pages([54])).
et_specification('et_ocs_147_2022',276,'voip_sbc_recording_and_billing_services','documented_item','14.1.23. Devolver ao final do contrato recursos fornecidos pelo BNDES sob pena de indenização dos danificados ou perdidos.').
et_provenance('c147_2022_et_00276','et_ocs_147_2022',paragraphs([276])).
et_provenance_page('c147_2022_et_00276','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00276','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00277','ET 14.1.24','14.1.24. Manter durante a vigência do contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
clause_of('c147_2022_et_00277','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',277,'14.1.24. Manter durante a vigência do contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_147_2022',277,'14.1.24').
et_source_location('et_ocs_147_2022',277,pages([54])).
et_specification('et_ocs_147_2022',277,'voip_sbc_recording_and_billing_services','documented_item','14.1.24. Manter durante a vigência do contrato todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES.').
et_provenance('c147_2022_et_00277','et_ocs_147_2022',paragraphs([277])).
et_provenance_page('c147_2022_et_00277','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00277','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00278','ET 14.1.25','14.1.25. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of('c147_2022_et_00278','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',278,'14.1.25. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_item('et_ocs_147_2022',278,'14.1.25').
et_source_location('et_ocs_147_2022',278,pages([54])).
et_specification('et_ocs_147_2022',278,'voip_sbc_recording_and_billing_services','documented_item','14.1.25. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito do CONTRATADO a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_provenance('c147_2022_et_00278','et_ocs_147_2022',paragraphs([278])).
et_provenance_page('c147_2022_et_00278','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00278','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00279','ET 14.1.26','14.1.26. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO.').
clause_of('c147_2022_et_00279','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',279,'14.1.26. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO.').
et_source_item('et_ocs_147_2022',279,'14.1.26').
et_source_location('et_ocs_147_2022',279,pages([54])).
et_specification('et_ocs_147_2022',279,'voip_sbc_recording_and_billing_services','documented_item','14.1.26. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO.').
et_provenance('c147_2022_et_00279','et_ocs_147_2022',paragraphs([279])).
et_provenance_page('c147_2022_et_00279','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00279','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00280','ET 14.1.27','14.1.27. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c147_2022_et_00280','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',280,'14.1.27. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_item('et_ocs_147_2022',280,'14.1.27').
et_source_location('et_ocs_147_2022',280,pages([54])).
et_specification('et_ocs_147_2022',280,'voip_sbc_recording_and_billing_services','documented_item','14.1.27. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_provenance('c147_2022_et_00280','et_ocs_147_2022',paragraphs([280])).
et_provenance_page('c147_2022_et_00280','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00280','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00281','ET 14.1.28','14.1.28. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c147_2022_et_00281','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',281,'14.1.28. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_item('et_ocs_147_2022',281,'14.1.28').
et_source_location('et_ocs_147_2022',281,pages([54])).
et_specification('et_ocs_147_2022',281,'voip_sbc_recording_and_billing_services','documented_item','14.1.28. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os do subcontratado alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_provenance('c147_2022_et_00281','et_ocs_147_2022',paragraphs([281])).
et_provenance_page('c147_2022_et_00281','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00281','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00282','ET 14.1.29','14.1.29. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
clause_of('c147_2022_et_00282','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',282,'14.1.29. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_source_item('et_ocs_147_2022',282,'14.1.29').
et_source_location('et_ocs_147_2022',282,pages([54])).
et_specification('et_ocs_147_2022',282,'voip_sbc_recording_and_billing_services','documented_item','14.1.29. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_provenance('c147_2022_et_00282','et_ocs_147_2022',paragraphs([282])).
et_provenance_page('c147_2022_et_00282','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00282','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00283','ET 14.1.30','14.1.30. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c147_2022_et_00283','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',283,'14.1.30. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_147_2022',283,'14.1.30').
et_source_location('et_ocs_147_2022',283,pages([54])).
et_specification('et_ocs_147_2022',283,'voip_sbc_recording_and_billing_services','documented_item','14.1.30. Permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_provenance('c147_2022_et_00283','et_ocs_147_2022',paragraphs([283])).
et_provenance_page('c147_2022_et_00283','et_ocs_147_2022',pages([54])).
et_clause_scope('c147_2022_et_00283','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00284','ET 14.1.30','ANEXO I DAS ESPECIFICAÇÕES TÉCNICAS TABELAS DE TESTES DE FUNCIONALIDADES').
clause_of('c147_2022_et_00284','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',284,'ANEXO I DAS ESPECIFICAÇÕES TÉCNICAS TABELAS DE TESTES DE FUNCIONALIDADES').
et_source_item('et_ocs_147_2022',284,'pagina_55').
et_source_location('et_ocs_147_2022',284,pages([55])).
et_specification('et_ocs_147_2022',284,'voip_sbc_recording_and_billing_services','documented_item','ANEXO I DAS ESPECIFICAÇÕES TÉCNICAS TABELAS DE TESTES DE FUNCIONALIDADES').
et_provenance('c147_2022_et_00284','et_ocs_147_2022',paragraphs([284])).
et_provenance_page('c147_2022_et_00284','et_ocs_147_2022',pages([55])).
et_clause_scope('c147_2022_et_00284','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00285','ET 14.1.30','TABELA 1 - Serviço SBC Item de teste # Resultado 1 Provisionamento do SBC 2 Alta disponibilidade ativo-passivo 4 Chamadas internas e externas 5 Media bypass 6 Local Media Optimization 7 Transcodificação da mídia 8 Geração de bilhetes 9 Ferramenta de depuração SIP Alarmes históricos e em tempo real, estatísticas e 10 relatórios operacionais, dados referentes à qualidade das chamadas 11 Registro de uso das licenças de sessões simultâneas 12 Integração LDAP 13 Envio de alarmes SNMP v2/v3 (traps) 14 Geração de log 15 Dispositivos SIP - Provisionamento 16 Dispositivos SIP - Chamadas internas e externas 17 Dispositivos SIP - Transferências de chamadas 18 Dispositivos SIP - Conferência de até 3 participantes 19 Dispositivos SIP - Chamada em espera 7 Dispositivos SIP - Encaminhamento de chamadas Dispositivos SIP - Plano de discagem configurável, com privilégios a grupos específicos (DDD, DDI) Dispositivos SIP - Suporte aos protocolos G.711a, G711u, G 729a, G.722 15 Dispositivos SIP - Geração de bilhetes').
clause_of('c147_2022_et_00285','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',285,'TABELA 1 - Serviço SBC Item de teste # Resultado 1 Provisionamento do SBC 2 Alta disponibilidade ativo-passivo 4 Chamadas internas e externas 5 Media bypass 6 Local Media Optimization 7 Transcodificação da mídia 8 Geração de bilhetes 9 Ferramenta de depuração SIP Alarmes históricos e em tempo real, estatísticas e 10 relatórios operacionais, dados referentes à qualidade das chamadas 11 Registro de uso das licenças de sessões simultâneas 12 Integração LDAP 13 Envio de alarmes SNMP v2/v3 (traps) 14 Geração de log 15 Dispositivos SIP - Provisionamento 16 Dispositivos SIP - Chamadas internas e externas 17 Dispositivos SIP - Transferências de chamadas 18 Dispositivos SIP - Conferência de até 3 participantes 19 Dispositivos SIP - Chamada em espera 7 Dispositivos SIP - Encaminhamento de chamadas Dispositivos SIP - Plano de discagem configurável, com privilégios a grupos específicos (DDD, DDI) Dispositivos SIP - Suporte aos protocolos G.711a, G711u, G 729a, G.722 15 Dispositivos SIP - Geração de bilhetes').
et_source_item('et_ocs_147_2022',285,'pagina_55').
et_source_location('et_ocs_147_2022',285,pages([55])).
et_specification('et_ocs_147_2022',285,'voip_sbc_recording_and_billing_services','documented_item','TABELA 1 - Serviço SBC Item de teste # Resultado 1 Provisionamento do SBC 2 Alta disponibilidade ativo-passivo 4 Chamadas internas e externas 5 Media bypass 6 Local Media Optimization 7 Transcodificação da mídia 8 Geração de bilhetes 9 Ferramenta de depuração SIP Alarmes históricos e em tempo real, estatísticas e 10 relatórios operacionais, dados referentes à qualidade das chamadas 11 Registro de uso das licenças de sessões simultâneas 12 Integração LDAP 13 Envio de alarmes SNMP v2/v3 (traps) 14 Geração de log 15 Dispositivos SIP - Provisionamento 16 Dispositivos SIP - Chamadas internas e externas 17 Dispositivos SIP - Transferências de chamadas 18 Dispositivos SIP - Conferência de até 3 participantes 19 Dispositivos SIP - Chamada em espera 7 Dispositivos SIP - Encaminhamento de chamadas Dispositivos SIP - Plano de discagem configurável, com privilégios a grupos específicos (DDD, DDI) Dispositivos SIP - Suporte aos protocolos G.711a, G711u, G 729a, G.722 15 Dispositivos SIP - Geração de bilhetes').
et_provenance('c147_2022_et_00285','et_ocs_147_2022',paragraphs([285])).
et_provenance_page('c147_2022_et_00285','et_ocs_147_2022',pages([55])).
et_clause_scope('c147_2022_et_00285','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00286','ET 14.1.30','TABELA 2 - Serviço de Gravação').
clause_of('c147_2022_et_00286','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',286,'TABELA 2 - Serviço de Gravação').
et_source_item('et_ocs_147_2022',286,'pagina_55').
et_source_location('et_ocs_147_2022',286,pages([55])).
et_specification('et_ocs_147_2022',286,'voip_sbc_recording_and_billing_services','documented_item','TABELA 2 - Serviço de Gravação').
et_provenance('c147_2022_et_00286','et_ocs_147_2022',paragraphs([286])).
et_provenance_page('c147_2022_et_00286','et_ocs_147_2022',pages([55])).
et_clause_scope('c147_2022_et_00286','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00287','ET 14.1.30','# Item de teste Resultado 1 Acesso à gerência do sistema 2 Configuração de um perfil de gravação 3 Gravação de uma chamada 4 Busca e reprodução de uma gravação').
clause_of('c147_2022_et_00287','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',287,'# Item de teste Resultado 1 Acesso à gerência do sistema 2 Configuração de um perfil de gravação 3 Gravação de uma chamada 4 Busca e reprodução de uma gravação').
et_source_item('et_ocs_147_2022',287,'pagina_55').
et_source_location('et_ocs_147_2022',287,pages([55])).
et_specification('et_ocs_147_2022',287,'voip_sbc_recording_and_billing_services','documented_item','# Item de teste Resultado 1 Acesso à gerência do sistema 2 Configuração de um perfil de gravação 3 Gravação de uma chamada 4 Busca e reprodução de uma gravação').
et_provenance('c147_2022_et_00287','et_ocs_147_2022',paragraphs([287])).
et_provenance_page('c147_2022_et_00287','et_ocs_147_2022',pages([55])).
et_clause_scope('c147_2022_et_00287','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00288','ET 14.1.30','5 Verificação da integridade dos dados gravados 6 Exportação dos dados e meta-dados de uma gravação 7 Interrupção de chamada por problema na gravação').
clause_of('c147_2022_et_00288','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',288,'5 Verificação da integridade dos dados gravados 6 Exportação dos dados e meta-dados de uma gravação 7 Interrupção de chamada por problema na gravação').
et_source_item('et_ocs_147_2022',288,'pagina_56').
et_source_location('et_ocs_147_2022',288,pages([56])).
et_specification('et_ocs_147_2022',288,'voip_sbc_recording_and_billing_services','documented_item','5 Verificação da integridade dos dados gravados 6 Exportação dos dados e meta-dados de uma gravação 7 Interrupção de chamada por problema na gravação').
et_provenance('c147_2022_et_00288','et_ocs_147_2022',paragraphs([288])).
et_provenance_page('c147_2022_et_00288','et_ocs_147_2022',pages([56])).
et_clause_scope('c147_2022_et_00288','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00289','ET 14.1.30','TABELA 3 - Serviço de Tarifação').
clause_of('c147_2022_et_00289','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',289,'TABELA 3 - Serviço de Tarifação').
et_source_item('et_ocs_147_2022',289,'pagina_56').
et_source_location('et_ocs_147_2022',289,pages([56])).
et_specification('et_ocs_147_2022',289,'voip_sbc_recording_and_billing_services','documented_item','TABELA 3 - Serviço de Tarifação').
et_provenance('c147_2022_et_00289','et_ocs_147_2022',paragraphs([289])).
et_provenance_page('c147_2022_et_00289','et_ocs_147_2022',pages([56])).
et_clause_scope('c147_2022_et_00289','general').
contract_clause('contrato_ocs_147_2022','c147_2022_et_00290','ET 14.1.30','Num. Item de teste Resultado 1 Integração com AD do BNDES Carga e alteração de dados de organograma, centro de custo e usuários Cadastro das operadoras de STFC e suas respectivas tarifas 4 Coleta de bilhetes do serviço SBC 5 Coleta de bilhetes de terceiros 6 Busca pelo registro de uma chamada Importação de fatura/conta telefônica no formato Febraban Conciliação de fatura/conta telefônica no formato Febraban 8 Geração de relatórios 9 Armazenamento e backup dos bilhetes').
clause_of('c147_2022_et_00290','contrato_ocs_147_2022').
et_source_paragraph('et_ocs_147_2022',290,'Num. Item de teste Resultado 1 Integração com AD do BNDES Carga e alteração de dados de organograma, centro de custo e usuários Cadastro das operadoras de STFC e suas respectivas tarifas 4 Coleta de bilhetes do serviço SBC 5 Coleta de bilhetes de terceiros 6 Busca pelo registro de uma chamada Importação de fatura/conta telefônica no formato Febraban Conciliação de fatura/conta telefônica no formato Febraban 8 Geração de relatórios 9 Armazenamento e backup dos bilhetes').
et_source_item('et_ocs_147_2022',290,'pagina_56').
et_source_location('et_ocs_147_2022',290,pages([56])).
et_specification('et_ocs_147_2022',290,'voip_sbc_recording_and_billing_services','documented_item','Num. Item de teste Resultado 1 Integração com AD do BNDES Carga e alteração de dados de organograma, centro de custo e usuários Cadastro das operadoras de STFC e suas respectivas tarifas 4 Coleta de bilhetes do serviço SBC 5 Coleta de bilhetes de terceiros 6 Busca pelo registro de uma chamada Importação de fatura/conta telefônica no formato Febraban Conciliação de fatura/conta telefônica no formato Febraban 8 Geração de relatórios 9 Armazenamento e backup dos bilhetes').
et_provenance('c147_2022_et_00290','et_ocs_147_2022',paragraphs([290])).
et_provenance_page('c147_2022_et_00290','et_ocs_147_2022',pages([56])).
et_clause_scope('c147_2022_et_00290','general').
et_document('et_ocs_147_2022','Contrato_OCS_147_2022.pdf','71841bf5a8cef82d07a12aaa8e9869b5c7e13cb792fa1e9c6e8ec664996707be').
et_document_for_contract('et_ocs_147_2022','contrato_ocs_147_2022').
et_document_pdf_pages('et_ocs_147_2022',[25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56]).
et_document_link('et_ocs_147_2022','contrato_ocs_147_2022','c147_2022_main_00004').
annex_document_status('contrato_ocs_147_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_147_2022',2,'page_57',[57],'ANEXO II - PROPOSTA COMERCIAL (...) 57').
annex_source_unit('doc_ocs_147_2022',2,'page_58',[58],'CLIENTE: DATA: EDITAL: BNDES 25/05/2022 PREGAO ELETRONICO N& 017/2022 alctel SOLUCOES TECHOLOGICAS INTELIGENTES www.alctel.com.br comercial@alctel.com.br').
annex_source_unit('doc_ocs_147_2022',2,'page_59',[59],'Vv >< alctel Belo Horizonte, 25 de Maio de 2022. AO BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Ref.: _ Edital Prego eletrénico n° 017/2022 - BNDES Prezados Senhores, Em atendimento ao Edital do Pregdo Eletrénico n° 017/2022, apresentamos nossa proposta comercial, conforme segue: DADOS DA EMPRESA: Vv LICITANTE: Alctel Telecomunicacées e Informatica Ltda. Vv CNPJ/MF: 01.389.269/0001-74 - Insc. Estadual: 062.719.801-0082 Vv Inscrig&o Municipal: 0.127.370/001-2 Vv Enderego: Rua Alvarenga Peixoto, 1455 — Santo Agostinho — Belo Horizonte/MG CEP:30.180- 121. Y Telefone: (31) 3330-7000 — (31) 99845-5567 Vv Responsavel: Christiano Magesty/ Eliane Almeida Vv e-mail: christiano.castro@alctel.com.br; eliane.almeida@alctel.com.br Vv Dados bancarios: Banco: Itau - Agéncia: 0587 - Conta corrente: 30382-7 ¥ Site: www.alctel.com.br DADOS DOS REPRESENTANTES LEGAIS Sérgio Luiz de Lima William Maria de Jesus Nacionalidade: Brasileiro Nacionalidade: Brasileiro Estado civil: Casado Estado civil: Casado Profissdo: Técnico em Eletronica Profissdo: Técnico em Eletronica Funcdo na sociedade: Diretor CEO Executivo | Funcdo na sociedade: Diretor CFO Administrativo CPF: 000.615.786-65 CPF: 274.421.366-72 RG: 6.300.964-SSP/MG RG: M-1574.807-SSP/MG ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL Razao Social: Alctel Telecomunicagées e Informatica Ltda (FILIAL) Enderego: Rua José Teixeira, 711 — EDIF: LOURENCO; SALA: 201, Santa Lucia - Vitoria - ES— CEP: 29.056- 035 CNPJ/MF: 01.389.269/0002-55 Insc. Estadual: 083.004.270 55. Santo Agostinho, CEP 3 +55 (31) 3330-7000 alctel.com.br slo - ‘a, 290 la 1705 - Moema - CEP: 04.029-200 Atuacao em todo territorio nacional.').
annex_source_unit('doc_ocs_147_2022',2,'page_60',[60],'alctel Razao Social: Alctel Telecomunicacgées e Informatica Ltda (MATRIZ) Enderego: Rua Alvarenga Peixoto, 1455 — Santo Agostinho — Belo Horizonte/MG CEP:30.180-121. CNPJ/MF: 01.389.269/0001-74 - Insc. Estadual: 062.719.801-0082 DESCRICAO DO OBJETO OFERTADO: contratacdo de servicos de telefonia complementares ao Microsoft 365, incluindo servicos de implantacdo e treinamento. A. Subscrigao dos Servicos SBC, Gravacao e Tarifacao Item Quantidade Valor Unitario Mensal Valor Mensal Servico SBC > licenciamento por subscrigao ‘Até 600 RS 41,97 RS 25.182,00 para sess6es simultaneas (A1) Servigo SBC - licenciamento por subscrigado A para registros SIP (A2) Até 600 R$ 4,05 RS 2.430,00 Gravagao - licenciamento por subscrigdo para ‘Até 140 RS 8229 | RS 11.520,60 usuarios usuario Teams (A3) Tarifagao _~ licenciamento por subscrigao ‘Até 4100 RS o21 | Rs 861,00 para usuarios (A4) Valor total por 12 meses das licen¢as de uso por subscricao, atualizagao e suporte da solucao (A) (AL +A2+A3 + A4)*12 R$479.923,20 (Oitocentos e quinze, cento e cinquenta e cinco reais e vinte centavos) B. _Servico de treinamento dos Servigos SBC, Gravacao e Tarifacao Valor total do Servico de Treinamento (B) R$10.077,67 C. _Servico de implantacao dos Servicos SBC, Gravacao e Tarifacao Valor total do Servigo de Implantagao (C) R$9.999,13 Valor Global da Proposta (A + B + C) R$500.000,00 Valor Global da Proposta por extenso Quinhentos mil reais A Alctel Telecomunicagée e Informatica Ltda, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigdes de execucgdo do objeto, propondo sua execuc¢do pelo valor global de R$ 500.000,00 (Quinhentos mil reais) observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n2 01/2019, baseada no Acérdao n& 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atencao a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, a Alctel Telecomunicacées e Informatica Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30 +55 (31) 3330-7000 alctel.com.br Sao Paulo - Av. |birapuera, -S Moema - CEP: 04.029-200 Atuacao em todo territério nacional.').
annex_source_unit('doc_ocs_147_2022',2,'page_61',[61],'Vv >K f< alctel Descricéo detalhada_ com nome do _produto/solucdo, cédigos do fabricante, modelo de licenciamento e quantidades ofertados Mediant VE Software Session Border Controller (SBC) https://www.audiocodes.com/media/13155/mediant-software-cloud-virtual-server-session-border- controller-sbc-datasheet.pdf Licenciamento OPEX 01 MSW/HIGH/R 01 SW/OVOC/MSW/HIGH/R 610 SW/SBC/10S/610-990/R 18 SW/SBC/10T/10-250/R 60 SW/SBC/10R/260-990/R 03 MSW/LOW 03 SW/OVOC/MSW/LOW 09 SW/SBC/10S/10-250 One Voice Operations Center (OVOC) https://www.audiocodes.com/media/11736/audiocodes-one-voice-operations-center.pdf Licenciamento OPEX 01 OVOC/VMW 01 SW/QOE/BASE 61 SW/OVOC/10S/610-990 SmartTAP 360° Live - Enterprise Interactions Recording & Capturing Solution https://www.audiocodes.com/media/15121/audiocodes-smarttap-360-enterprise-interactions- recording-and-capturing-solution.pdf Licenciamento OPEX 01 SW/SMTP/BASEPACK 40 SW/SMTP/REC/1 01 SW/SMTP/REC/100 40 SW/SMTP/USER/AU/1 Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30180: +55 (31) 3330-7000 alctel.com.br E 2 Atuacao em todo territorio nacional.').
annex_source_unit('doc_ocs_147_2022',2,'page_62',[62],'f< alctel 01 SW/SMTP/USER/AU/100 01 SW/OVOC/SMARTTAP Tarifador Integra Info https://www.integrainfo.net/ Licenciamento OPEX 4100 Tarrif-Opx AAlctel declara que a solucdo ofertada atende a todos os requisitos técnicos descritos na especificagao técnica. DECLARAMOS AINDA QUE ESTAMOS CIENTE E DE ACORDO COM TODAS AS CLAUSULAS DO EDITAL. Atenciosamente, Mara \\\\e” ALCTELT! ELECOMUNICACOES E INFORMA William Maria de Jesus Sérgio Luiz a Sécio Administrador Sdécio Admipstrador Belo Horizonte - Rua Alvarenga Peixoto, 1455. - Santo Agostinho. CEP 30180: +55 (31) 3330-7000 alctel.com.br E 2 Atuacao em todo territorio nacional.').
annex_document_status('contrato_ocs_147_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_147_2022',3,'page_63',[63],'ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de parte dos Diligência da Atraso na execução serviços das empresa do objeto contratual plataformas, contratada na Contratada por culpa da aplicação de execução Contratada. penalidades e contratual. contingenciam ento do suporte por equipe interna do BNDES. Período sem cobertura de suporte e Fatos retardadores atualização de ou impeditivos da parte dos execução do serviços das Contrato próprios plataformas, Planejamento Contratada do risco ordinário aplicação de empresarial. da atividade penalidades e empresarial ou da contingenciam execução. ento do suporte por Risco Atinente ao equipe interna Tempo da do BNDES. Execução Período sem cobertura de suporte e atualização de Cumprimento Atraso na execução parte dos pelo BNDES das do objeto contratual serviços das atividades BNDES. por culpa do plataformas e necessárias a BNDES. contingenciam regular execução ento do contratual. suporte por equipe interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais Aumento do como fatos do Revisão de custo do BNDES. príncipe, caso preço. serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente 63').
annex_source_unit('doc_ocs_147_2022',3,'page_64',[64],'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da Aumento ou atividade diminuição do Planejamento Contratada. empresarial, bem lucro da tributário. como por erro da Contratada. Contratada na avaliação da Risco da hipótese de Atividade incidência tributária. Empresarial Aumento ou Variação da diminuição do Reajuste previsto Contratada. inflação. custo do pelo ICTI. serviço. Aumento ou diminuição do Instrumentos Variação da taxa de financeiros de custo do Contratada. câmbio. proteção cambial produto e/ou (hedge). do serviço. 64').
annex_source_unit('doc_ocs_147_2022',3,'page_65',[65],'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Problemas ou impossibilidad Abertura de Indisponibilidade chamados de e de uso do total ou parcial do suporte e serviço serviço na aplicação de Contratada. impactando os penalidades infraestrutura da processos de previstas em contratada trabalho do contrato BNDES. Problemas ou impossibilidad Monitoração da Indisponibilidade e de uso do infraestrutura e total ou parcial do serviço links de internet serviço na BNDES. impactando os usados para infraestrutura do acesso ao Risco Técnico processos de BNDES serviço e/ou trabalho do Operacional BNDES. Possibilidade Comunicação de período com sem cobertura, antecedência cobrança de mínima valores estipulada nas Descontinuidade indevidos ao Especificações definitiva total ou BNDES Técnicas do Contratada. parcial do serviço (descontinuida Edital. Supressão de parcial) e de valor de contratação de cobrança ao serviço e BNDES referente migração de aos serviços descontinuados. dados. Geração de custos Ressarcimento, Responsabilização trabalhistas pela Contratada, do BNDES por e/ou ou retenção de verbas trabalhistas previdenciário pagamento e Riscos e previdenciárias s para o compensação Trabalhista e dos profissionais da BNDES, além Contratada com valores a Previdenciário Contratada de eventuais esta devidos, da alocados na honorários quantia execução do objeto advocatícios, multas e despendida pelo contratual. verbas BNDES. sucumbenciais Responsabilização do BNDES por Ressarcimento, recolhimento pelo indevido Contratado, ou em valor menor ou Débito ou retenção de Risco Tributário e maior que o crédito pagamento e Fiscal (não necessário, ou tributário Contratada compensação com tributário). ainda ou fiscal (não valores a este de ausência de tributário). devidos, da quantia recolhimento, despendida pelo quando BNDES. devido, sem que haja culpa do BNDES. 65').
annex_source_unit('doc_ocs_147_2022',3,'page_66',[66],'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração superveniente de alíquotas dos Aumento do Risco Tributário Reequilíbrio tributos incidentes valor total do BNDES. e Fiscal contratual. sobre a prestação contrato. dos serviços objeto do contrato. 66').
annex_document_status('contrato_ocs_147_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_147_2022',4,'page_67',[67],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA., com sede em Rua Alvarenga Peixoto, n. 1.455, Bairro Santo Agostinho, Belo Horizonte, CEP: 30.180-126, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0001- 74, com filial localizada na Rua José Teixeira, nº 711 – Edifício Lourenço, Sala nº 201, Santa Lucia, Vitória, Espírito Santo, CEP: 29.056-035, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.389.269/0002-55, através de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como:').
annex_source_unit('doc_ocs_147_2022',4,'page_68',[68],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste,').
annex_source_unit('doc_ocs_147_2022',4,'page_69',[69],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
annex_source_unit('doc_ocs_147_2022',4,'page_70',[70],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato. DE ACORDO, WILLIAM Assinado de forma SERGIO LUIZ DE Assinado de forma digital por SERGIO LUIZ DE digital por WILLIAM MARIA DE MARIA DE LIMA:00061578 LIMA:00061578665 JESUS:2744213 JESUS:27442136672 Dados: 2022.06.30 14:41:54 6672 Dados: 2022.06.29 665 -03''00'' ______________________________ 06:30:11 -03''00'' RESPONSÁVEL ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA.').
annex_document_status('contrato_ocs_147_2022',5,'template_only').
annex_source_unit('doc_ocs_147_2022',5,'page_71',[71],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 71').
annex_source_unit('doc_ocs_147_2022',5,'page_72',[72],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 72').
annex_source_unit('doc_ocs_147_2022',5,'page_73',[73],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2022. RESPONSÁVEL 73').
annex_document_status('contrato_ocs_147_2022',6,'template_only').
annex_source_unit('doc_ocs_147_2022',6,'page_74',[74],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO VI - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ______________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA. para a prestação de parcela(s) dos serviços do Contrato OCS nº 0147/2022 (SRM 4400005072) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; 74').
annex_source_unit('doc_ocs_147_2022',6,'page_75',[75],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0147/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0147/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0147/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0147/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua 75').
annex_source_unit('doc_ocs_147_2022',6,'page_76',[76],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALCTEL TELECOMUNICAÇÕES E INFORMATICA LTDA. e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0147/2022. De Acordo, Local _________________, ___ de __________ de ___. Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 76').
document_unit_parent('c147_2022_norm_0001','c147_2022_main_00004').
contract_provenance('c147_2022_norm_0001','doc_ocs_147_2022',paragraphs([4])).
contract_provenance_page('c147_2022_norm_0001','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de telefonia complementares ao Microsoft 365, incluindo serviços de implantação e treinamento, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c147_2022_norm_0001','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0001','duty_to_act','c147_2022_provider','perform_contracted_service','none','general').
contract_action_target('c147_2022_norm_0001','perform_contracted_service','voip_sbc_recording_and_billing_services').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c147_2022_lm_0001','duty_to_act').
instance_of('c147_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0001','c147_2022_norm_0001').
legal_moment_bearer('c147_2022_lm_0001','c147_2022_provider').
legal_moment_action('c147_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c147_2022_lm_0001','none').
legal_moment_part_of_agreement('c147_2022_lm_0001','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0001','duty_to_act','c147_2022_provider','perform_contracted_service').
document_unit_parent('c147_2022_norm_0002','c147_2022_main_00158').
contract_provenance('c147_2022_norm_0002','doc_ocs_147_2022',paragraphs([158])).
contract_provenance_page('c147_2022_norm_0002','doc_ocs_147_2022',pages([18])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c147_2022_norm_0002','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0002','right_to_action','c147_2022_customer','audit_contract_execution','none','general').
contract_action_target('c147_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c147_2022_lm_0002','right_to_action').
instance_of('c147_2022_lm_0002','sc_entitlement').
legal_moment_source('c147_2022_lm_0002','c147_2022_norm_0002').
legal_moment_bearer('c147_2022_lm_0002','c147_2022_customer').
legal_moment_action('c147_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c147_2022_lm_0002','none').
legal_moment_part_of_agreement('c147_2022_lm_0002','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0002','right_to_action','c147_2022_customer','audit_contract_execution').
document_unit_parent('c147_2022_norm_0003','c147_2022_main_00131').
contract_provenance('c147_2022_norm_0003','doc_ocs_147_2022',paragraphs([131])).
contract_provenance_page('c147_2022_norm_0003','doc_ocs_147_2022',pages([15])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c147_2022_norm_0003','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0003','duty_to_act','c147_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c147_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c147_2022_lm_0003','duty_to_act').
instance_of('c147_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0003','c147_2022_norm_0003').
legal_moment_bearer('c147_2022_lm_0003','c147_2022_provider').
legal_moment_action('c147_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c147_2022_lm_0003','none').
legal_moment_part_of_agreement('c147_2022_lm_0003','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0003','duty_to_act','c147_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c147_2022_norm_0004','c147_2022_main_00112').
contract_provenance('c147_2022_norm_0004','doc_ocs_147_2022',paragraphs([112])).
contract_provenance_page('c147_2022_norm_0004','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c147_2022_norm_0004','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0004','duty_to_act','c147_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c147_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c147_2022_lm_0004','duty_to_act').
instance_of('c147_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0004','c147_2022_norm_0004').
legal_moment_bearer('c147_2022_lm_0004','c147_2022_provider').
legal_moment_action('c147_2022_lm_0004','return_customer_resources').
legal_moment_condition('c147_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c147_2022_lm_0004','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0005','c147_2022_main_00112').
contract_provenance('c147_2022_norm_0005','doc_ocs_147_2022',paragraphs([112])).
contract_provenance_page('c147_2022_norm_0005','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c147_2022_norm_0005','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0005','duty_to_act','c147_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c147_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c147_2022_lm_0005','duty_to_act').
instance_of('c147_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0005','c147_2022_norm_0005').
legal_moment_bearer('c147_2022_lm_0005','c147_2022_provider').
legal_moment_action('c147_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c147_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c147_2022_lm_0005','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0006','c147_2022_main_00112').
contract_provenance('c147_2022_norm_0006','doc_ocs_147_2022',paragraphs([112])).
contract_provenance_page('c147_2022_norm_0006','doc_ocs_147_2022',pages([13])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c147_2022_norm_0006','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0006','duty_to_act','c147_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c147_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c147_2022_lm_0006','duty_to_act').
instance_of('c147_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0006','c147_2022_norm_0006').
legal_moment_bearer('c147_2022_lm_0006','c147_2022_provider').
legal_moment_action('c147_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c147_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c147_2022_lm_0006','contrato_ocs_147_2022').
annex_source_unit('doc_ocs_147_2022',4,'clausula_primeira',[67],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_147_2022',4,'clausula_primeira','c147_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c147_2022_norm_0007','doc_ocs_147_2022',4,'clausula_primeira',[67]).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº OCS nº 0147/2022 (SRM 4400005072), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c147_2022_norm_0007','contrato_ocs_147_2022').
annex_legal_relation('c147_2022_norm_0007','duty_to_act','c147_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c147_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c147_2022_lm_0007','duty_to_act').
instance_of('c147_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0007','c147_2022_norm_0007').
legal_moment_bearer('c147_2022_lm_0007','c147_2022_provider').
legal_moment_action('c147_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c147_2022_lm_0007','none').
legal_moment_part_of_agreement('c147_2022_lm_0007','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0007','duty_to_act','c147_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c147_2022_norm_0008','c147_2022_main_00004').
contract_provenance('c147_2022_norm_0008','doc_ocs_147_2022',paragraphs([4])).
contract_provenance_page('c147_2022_norm_0008','doc_ocs_147_2022',pages([1])).
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0008','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de telefonia complementares ao Microsoft 365, incluindo serviços de implantação e treinamento, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c147_2022_norm_0008','contrato_ocs_147_2022').
contract_legal_relation('c147_2022_norm_0008','duty_to_act','c147_2022_provider','provide_telecommunication_services','none','general').
contract_action_target('c147_2022_norm_0008','provide_telecommunication_services','contracted_telecommunication_services').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
instance_of('c147_2022_lm_0008','duty_to_act').
instance_of('c147_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0008','c147_2022_norm_0008').
legal_moment_bearer('c147_2022_lm_0008','c147_2022_provider').
legal_moment_action('c147_2022_lm_0008','provide_telecommunication_services').
legal_moment_condition('c147_2022_lm_0008','none').
legal_moment_part_of_agreement('c147_2022_lm_0008','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0008','duty_to_act','c147_2022_provider','provide_telecommunication_services').
document_unit_parent('c147_2022_norm_0009','c147_2022_et_00016').
et_provenance('c147_2022_norm_0009','et_ocs_147_2022',paragraphs([16])).
et_provenance_page('c147_2022_norm_0009','et_ocs_147_2022',pages([25])).
et_clause_scope('c147_2022_norm_0009','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0009','ET 2.2.1.2','2.2.1.2. O BNDES disponibilizará hosts virtuais para hospedagem dos componentes da solução, que deverá respeitar os seguintes limites de recurso:').
clause_of('c147_2022_norm_0009','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0009','duty_to_act','c147_2022_customer','provide_virtual_hosts_for_solution','none','general').
et_action_target('c147_2022_norm_0009','provide_virtual_hosts_for_solution','customer_virtual_infrastructure').
action_type('provide_virtual_hosts_for_solution').
action_label('provide_virtual_hosts_for_solution','provide virtual hosts for solution').
instance_of('c147_2022_lm_0009','duty_to_act').
instance_of('c147_2022_lm_0009','sc_burden_or_lack').
legal_moment_source('c147_2022_lm_0009','c147_2022_norm_0009').
legal_moment_bearer('c147_2022_lm_0009','c147_2022_customer').
legal_moment_action('c147_2022_lm_0009','provide_virtual_hosts_for_solution').
legal_moment_condition('c147_2022_lm_0009','none').
legal_moment_part_of_agreement('c147_2022_lm_0009','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0009','duty_to_act','c147_2022_customer','provide_virtual_hosts_for_solution').
document_unit_parent('c147_2022_norm_0010','c147_2022_et_00021').
et_provenance('c147_2022_norm_0010','et_ocs_147_2022',paragraphs([21])).
et_provenance_page('c147_2022_norm_0010','et_ocs_147_2022',pages([26])).
et_clause_scope('c147_2022_norm_0010','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0010','ET 2.2.2.1','2.2.2.1. O serviço SBC deverá implementar a integração e o roteamento entre:').
clause_of('c147_2022_norm_0010','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0010','duty_to_act','c147_2022_provider','implement_sbc_integration_and_routing','none','general').
et_action_target('c147_2022_norm_0010','implement_sbc_integration_and_routing','customer_voip_sbc').
action_type('implement_sbc_integration_and_routing').
action_label('implement_sbc_integration_and_routing','implement sbc integration and routing').
instance_of('c147_2022_lm_0010','duty_to_act').
instance_of('c147_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0010','c147_2022_norm_0010').
legal_moment_bearer('c147_2022_lm_0010','c147_2022_provider').
legal_moment_action('c147_2022_lm_0010','implement_sbc_integration_and_routing').
legal_moment_condition('c147_2022_lm_0010','none').
legal_moment_part_of_agreement('c147_2022_lm_0010','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0010','duty_to_act','c147_2022_provider','implement_sbc_integration_and_routing').
document_unit_parent('c147_2022_norm_0011','c147_2022_et_00047').
et_provenance('c147_2022_norm_0011','et_ocs_147_2022',paragraphs([47])).
et_provenance_page('c147_2022_norm_0011','et_ocs_147_2022',pages([28])).
et_clause_scope('c147_2022_norm_0011','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0011','ET 2.2.4.3','2.2.4.3. Um appliance virtualizado ou máquina virtual configurada on-premises no Datacenter principal do Rio de Janeiro pelo CONTRATADO, conforme o disposto no item 2.2.1.1, fará a devida interação com o mecanismo de gravação (recorder - bot) na nuvem da Microsoft, armazenando os dados e os meta-dados das gravações realizadas em storage on-premises do BNDES, criptografando os respectivos arquivos.').
clause_of('c147_2022_norm_0011','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0011','duty_to_act','c147_2022_provider','configure_on_premises_voice_recording_appliance','none','general').
et_action_target('c147_2022_norm_0011','configure_on_premises_voice_recording_appliance','customer_voice_recording_solution').
action_type('configure_on_premises_voice_recording_appliance').
action_label('configure_on_premises_voice_recording_appliance','configure on premises voice recording appliance').
instance_of('c147_2022_lm_0011','duty_to_act').
instance_of('c147_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0011','c147_2022_norm_0011').
legal_moment_bearer('c147_2022_lm_0011','c147_2022_provider').
legal_moment_action('c147_2022_lm_0011','configure_on_premises_voice_recording_appliance').
legal_moment_condition('c147_2022_lm_0011','none').
legal_moment_part_of_agreement('c147_2022_lm_0011','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0011','duty_to_act','c147_2022_provider','configure_on_premises_voice_recording_appliance').
document_unit_parent('c147_2022_norm_0012','c147_2022_et_00078').
et_provenance('c147_2022_norm_0012','et_ocs_147_2022',paragraphs([78])).
et_provenance_page('c147_2022_norm_0012','et_ocs_147_2022',pages([30])).
et_clause_scope('c147_2022_norm_0012','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0012','ET 2.2.5.11.2','2.2.5.11.2. realizará a conciliação de contas das operadoras telefônicas contratadas pelo BNDES, importando-as em formato .XLS, .csv, com layout FEBRABAN V3 já pré-definidos, permitindo também a criação de layouts personalizados de importação. Nesse sentido, caberá ao CONTRATADO: • a identificação de eventuais inconsistências de contas telefônicas das operadoras nos processos de auditoria e conciliação.').
clause_of('c147_2022_norm_0012','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0012','duty_to_act','c147_2022_provider','reconcile_telephone_operator_accounts','none','general').
et_action_target('c147_2022_norm_0012','reconcile_telephone_operator_accounts','customer_telephone_accounts').
action_type('reconcile_telephone_operator_accounts').
action_label('reconcile_telephone_operator_accounts','reconcile telephone operator accounts').
instance_of('c147_2022_lm_0012','duty_to_act').
instance_of('c147_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0012','c147_2022_norm_0012').
legal_moment_bearer('c147_2022_lm_0012','c147_2022_provider').
legal_moment_action('c147_2022_lm_0012','reconcile_telephone_operator_accounts').
legal_moment_condition('c147_2022_lm_0012','none').
legal_moment_part_of_agreement('c147_2022_lm_0012','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0012','duty_to_act','c147_2022_provider','reconcile_telephone_operator_accounts').
document_unit_parent('c147_2022_norm_0013','c147_2022_et_00079').
et_provenance('c147_2022_norm_0013','et_ocs_147_2022',paragraphs([79])).
et_provenance_page('c147_2022_norm_0013','et_ocs_147_2022',pages([31])).
et_clause_scope('c147_2022_norm_0013','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0013','ET 2.2.5.11.2','• a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia.').
clause_of('c147_2022_norm_0013','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0013','duty_to_act','c147_2022_provider','provide_service_usage_records','none','general').
et_action_target('c147_2022_norm_0013','provide_service_usage_records','service_usage_records').
action_type('provide_service_usage_records').
action_label('provide_service_usage_records','provide service usage records').
instance_of('c147_2022_lm_0013','duty_to_act').
instance_of('c147_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0013','c147_2022_norm_0013').
legal_moment_bearer('c147_2022_lm_0013','c147_2022_provider').
legal_moment_action('c147_2022_lm_0013','provide_service_usage_records').
legal_moment_condition('c147_2022_lm_0013','none').
legal_moment_part_of_agreement('c147_2022_lm_0013','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0013','duty_to_act','c147_2022_provider','provide_service_usage_records').
document_unit_parent('c147_2022_norm_0014','c147_2022_et_00094').
et_provenance('c147_2022_norm_0014','et_ocs_147_2022',paragraphs([94])).
et_provenance_page('c147_2022_norm_0014','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_norm_0014','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0014','ET 2.3.1.3','2.3.1.3. O CONTRATADO deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
clause_of('c147_2022_norm_0014','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0014','duty_to_act','c147_2022_provider','use_only_domestic_it_infrastructure_for_information_storage_and_processing','none','general').
et_action_target('c147_2022_norm_0014','use_only_domestic_it_infrastructure_for_information_storage_and_processing','customer_information').
action_type('use_only_domestic_it_infrastructure_for_information_storage_and_processing').
action_label('use_only_domestic_it_infrastructure_for_information_storage_and_processing','use only domestic it infrastructure for information storage and processing').
instance_of('c147_2022_lm_0014','duty_to_act').
instance_of('c147_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0014','c147_2022_norm_0014').
legal_moment_bearer('c147_2022_lm_0014','c147_2022_provider').
legal_moment_action('c147_2022_lm_0014','use_only_domestic_it_infrastructure_for_information_storage_and_processing').
legal_moment_condition('c147_2022_lm_0014','none').
legal_moment_part_of_agreement('c147_2022_lm_0014','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0014','duty_to_act','c147_2022_provider','use_only_domestic_it_infrastructure_for_information_storage_and_processing').
document_unit_parent('c147_2022_norm_0015','c147_2022_et_00095').
et_provenance('c147_2022_norm_0015','et_ocs_147_2022',paragraphs([95])).
et_provenance_page('c147_2022_norm_0015','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_norm_0015','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0015','ET 2.3.1.4','2.3.1.4. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de terceiros utilizada pelo CONTRATADO.').
clause_of('c147_2022_norm_0015','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0015','duty_to_act','c147_2022_provider','irreversibly_remove_stored_information','upon_customer_request','general').
et_action_target('c147_2022_norm_0015','irreversibly_remove_stored_information','customer_information').
action_type('irreversibly_remove_stored_information').
action_label('irreversibly_remove_stored_information','irreversibly remove stored information').
instance_of('c147_2022_lm_0015','duty_to_act').
instance_of('c147_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0015','c147_2022_norm_0015').
legal_moment_bearer('c147_2022_lm_0015','c147_2022_provider').
legal_moment_action('c147_2022_lm_0015','irreversibly_remove_stored_information').
legal_moment_condition('c147_2022_lm_0015','upon_customer_request').
legal_moment_part_of_agreement('c147_2022_lm_0015','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0016','c147_2022_et_00096').
et_provenance('c147_2022_norm_0016','et_ocs_147_2022',paragraphs([96])).
et_provenance_page('c147_2022_norm_0016','et_ocs_147_2022',pages([32])).
et_clause_scope('c147_2022_norm_0016','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0016','ET 2.3.1.5','2.3.1.5. O CONTRATADO deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura do CONTRATADO ou na infraestrutura de').
clause_of('c147_2022_norm_0016','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0016','duty_to_act','c147_2022_provider','export_stored_information','upon_customer_request','general').
et_action_target('c147_2022_norm_0016','export_stored_information','customer_information').
action_type('export_stored_information').
action_label('export_stored_information','export stored information').
instance_of('c147_2022_lm_0016','duty_to_act').
instance_of('c147_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0016','c147_2022_norm_0016').
legal_moment_bearer('c147_2022_lm_0016','c147_2022_provider').
legal_moment_action('c147_2022_lm_0016','export_stored_information').
legal_moment_condition('c147_2022_lm_0016','upon_customer_request').
legal_moment_part_of_agreement('c147_2022_lm_0016','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0017','c147_2022_et_00102').
et_provenance('c147_2022_norm_0017','et_ocs_147_2022',paragraphs([102])).
et_provenance_page('c147_2022_norm_0017','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_norm_0017','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0017','ET 2.3.1.10','2.3.1.10. O CONTRATADO deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
clause_of('c147_2022_norm_0017','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0017','duty_to_act','c147_2022_provider','enable_access_audit_record_preservation','none','general').
et_action_target('c147_2022_norm_0017','enable_access_audit_record_preservation','customer_platform_access_logs').
action_type('enable_access_audit_record_preservation').
action_label('enable_access_audit_record_preservation','enable access audit record preservation').
instance_of('c147_2022_lm_0017','duty_to_act').
instance_of('c147_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0017','c147_2022_norm_0017').
legal_moment_bearer('c147_2022_lm_0017','c147_2022_provider').
legal_moment_action('c147_2022_lm_0017','enable_access_audit_record_preservation').
legal_moment_condition('c147_2022_lm_0017','none').
legal_moment_part_of_agreement('c147_2022_lm_0017','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0017','duty_to_act','c147_2022_provider','enable_access_audit_record_preservation').
document_unit_parent('c147_2022_norm_0018','c147_2022_et_00105').
et_provenance('c147_2022_norm_0018','et_ocs_147_2022',paragraphs([105])).
et_provenance_page('c147_2022_norm_0018','et_ocs_147_2022',pages([33])).
et_clause_scope('c147_2022_norm_0018','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0018','ET 2.3.1.13','2.3.1.13. O CONTRATADO deve armazenar os dados corporativos do BNDES (em repouso), quando em ambiente externo ao BNDES, com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
clause_of('c147_2022_norm_0018','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0018','duty_to_act','c147_2022_provider','encrypt_corporate_data_at_rest','if_external_to_bndes_environment','general').
et_action_target('c147_2022_norm_0018','encrypt_corporate_data_at_rest','customer_corporate_data').
action_type('encrypt_corporate_data_at_rest').
action_label('encrypt_corporate_data_at_rest','encrypt corporate data at rest').
instance_of('c147_2022_lm_0018','duty_to_act').
instance_of('c147_2022_lm_0018','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0018','c147_2022_norm_0018').
legal_moment_bearer('c147_2022_lm_0018','c147_2022_provider').
legal_moment_action('c147_2022_lm_0018','encrypt_corporate_data_at_rest').
legal_moment_condition('c147_2022_lm_0018','if_external_to_bndes_environment').
legal_moment_part_of_agreement('c147_2022_lm_0018','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0019','c147_2022_et_00128').
et_provenance('c147_2022_norm_0019','et_ocs_147_2022',paragraphs([128])).
et_provenance_page('c147_2022_norm_0019','et_ocs_147_2022',pages([36])).
et_clause_scope('c147_2022_norm_0019','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0019','ET 2.4.11.4','2.4.11.4. É permitido ao CONTRATADO subcontratar o serviço de treinamento.').
clause_of('c147_2022_norm_0019','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0019','permission_to_act','c147_2022_provider','subcontract_training','none','general').
et_action_target('c147_2022_norm_0019','subcontract_training','contracted_training').
action_type('subcontract_training').
action_label('subcontract_training','subcontract training').
instance_of('c147_2022_lm_0019','permission_to_act').
instance_of('c147_2022_lm_0019','hsp_entitlement').
legal_moment_source('c147_2022_lm_0019','c147_2022_norm_0019').
legal_moment_bearer('c147_2022_lm_0019','c147_2022_provider').
legal_moment_action('c147_2022_lm_0019','subcontract_training').
legal_moment_condition('c147_2022_lm_0019','none').
legal_moment_part_of_agreement('c147_2022_lm_0019','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0019','permission_to_act','c147_2022_provider','subcontract_training').
document_unit_parent('c147_2022_norm_0020','c147_2022_et_00135').
et_provenance('c147_2022_norm_0020','et_ocs_147_2022',paragraphs([135])).
et_provenance_page('c147_2022_norm_0020','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_norm_0020','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0020','ET 2.5.5','2.5.5. O CONTRATADO deverá realizar todas as configurações planejadas para a solução contratada de forma a implantar a solução com todas as funcionalidades especificadas neste documento e de acordo com a arquitetura planejada junto com a equipe do BNDES no Plano de Implantação.').
clause_of('c147_2022_norm_0020','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0020','duty_to_act','c147_2022_provider','configure_all_planned_voip_components','none','general').
et_action_target('c147_2022_norm_0020','configure_all_planned_voip_components','customer_voip_solution').
action_type('configure_all_planned_voip_components').
action_label('configure_all_planned_voip_components','configure all planned voip components').
instance_of('c147_2022_lm_0020','duty_to_act').
instance_of('c147_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0020','c147_2022_norm_0020').
legal_moment_bearer('c147_2022_lm_0020','c147_2022_provider').
legal_moment_action('c147_2022_lm_0020','configure_all_planned_voip_components').
legal_moment_condition('c147_2022_lm_0020','none').
legal_moment_part_of_agreement('c147_2022_lm_0020','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0020','duty_to_act','c147_2022_provider','configure_all_planned_voip_components').
document_unit_parent('c147_2022_norm_0021','c147_2022_et_00136').
document_unit_parent('c147_2022_norm_0021','c147_2022_et_00137').
et_provenance('c147_2022_norm_0021','et_ocs_147_2022',paragraphs([136,137])).
et_provenance_page('c147_2022_norm_0021','et_ocs_147_2022',pages([37])).
et_clause_scope('c147_2022_norm_0021','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0021','ET 2.5.6 / ET 2.5.6.1','2.5.6. Serão concedidos aos profissionais do CONTRATADO somente os privilégios estritamente necessários para a prestação dos serviços na infraestrutura de TI do BNDES. 2.5.6.1. Nos casos em que não for possível manter a confidencialidade das informações, o BNDES pode optar por não conceder acesso, sendo as operações de implantação executadas por técnicos do BNDES, sob orientação do CONTRATADO.').
clause_of('c147_2022_norm_0021','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0021','permission_to_act','c147_2022_provider','receive_strictly_necessary_privileges','unless_customer_withholds_access_to_preserve_confidentiality','general').
et_action_target('c147_2022_norm_0021','receive_strictly_necessary_privileges','customer_it_infrastructure').
action_type('receive_strictly_necessary_privileges').
action_label('receive_strictly_necessary_privileges','receive strictly necessary privileges').
instance_of('c147_2022_lm_0021','permission_to_act').
instance_of('c147_2022_lm_0021','hsp_entitlement').
legal_moment_source('c147_2022_lm_0021','c147_2022_norm_0021').
legal_moment_bearer('c147_2022_lm_0021','c147_2022_provider').
legal_moment_action('c147_2022_lm_0021','receive_strictly_necessary_privileges').
legal_moment_condition('c147_2022_lm_0021','unless_customer_withholds_access_to_preserve_confidentiality').
legal_moment_part_of_agreement('c147_2022_lm_0021','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0022','c147_2022_et_00149').
et_provenance('c147_2022_norm_0022','et_ocs_147_2022',paragraphs([149])).
et_provenance_page('c147_2022_norm_0022','et_ocs_147_2022',pages([39])).
et_clause_scope('c147_2022_norm_0022','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0022','ET 2.5.12','2.5.12. Após a conclusão da etapa de instalação e configuração, o CONTRATADO deverá prestar Operação Assistida durante os 30 dias seguintes, auxiliando os técnicos do BNDES e principalmente o Service Desk do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados à solução contratada.').
clause_of('c147_2022_norm_0022','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0022','duty_to_act','c147_2022_provider','provide_assisted_operation_support','after_installation_and_configuration','general').
et_action_target('c147_2022_norm_0022','provide_assisted_operation_support','customer_voip_solution').
action_type('provide_assisted_operation_support').
action_label('provide_assisted_operation_support','provide assisted operation support').
instance_of('c147_2022_lm_0022','duty_to_act').
instance_of('c147_2022_lm_0022','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0022','c147_2022_norm_0022').
legal_moment_bearer('c147_2022_lm_0022','c147_2022_provider').
legal_moment_action('c147_2022_lm_0022','provide_assisted_operation_support').
legal_moment_condition('c147_2022_lm_0022','after_installation_and_configuration').
legal_moment_part_of_agreement('c147_2022_lm_0022','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0023','c147_2022_et_00153').
et_provenance('c147_2022_norm_0023','et_ocs_147_2022',paragraphs([153])).
et_provenance_page('c147_2022_norm_0023','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_norm_0023','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0023','ET 2.5.12.3','2.5.12.3. Durante o período da Operação Assistida, o CONTRATADO deverá, a critério do BNDES, estar disponível presencialmente nas dependências do BNDES e no site de atendimento remoto do Service Desk do BNDES.').
clause_of('c147_2022_norm_0023','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0023','duty_to_act','c147_2022_provider','make_technician_available_for_on_site_support','if_customer_requests_during_assisted_operation','general').
et_action_target('c147_2022_norm_0023','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c147_2022_lm_0023','duty_to_act').
instance_of('c147_2022_lm_0023','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0023','c147_2022_norm_0023').
legal_moment_bearer('c147_2022_lm_0023','c147_2022_provider').
legal_moment_action('c147_2022_lm_0023','make_technician_available_for_on_site_support').
legal_moment_condition('c147_2022_lm_0023','if_customer_requests_during_assisted_operation').
legal_moment_part_of_agreement('c147_2022_lm_0023','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0024','c147_2022_et_00158').
et_provenance('c147_2022_norm_0024','et_ocs_147_2022',paragraphs([158])).
et_provenance_page('c147_2022_norm_0024','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_norm_0024','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0024','ET 2.6.1.2','2.6.1.2. abrangerá a manutenção, configuração e atualização de todos os componentes fornecidos como parte da solução contratada.').
clause_of('c147_2022_norm_0024','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0024','duty_to_act','c147_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c147_2022_norm_0024','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c147_2022_lm_0024','duty_to_act').
instance_of('c147_2022_lm_0024','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0024','c147_2022_norm_0024').
legal_moment_bearer('c147_2022_lm_0024','c147_2022_provider').
legal_moment_action('c147_2022_lm_0024','provide_software_updates_and_support').
legal_moment_condition('c147_2022_lm_0024','none').
legal_moment_part_of_agreement('c147_2022_lm_0024','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0024','duty_to_act','c147_2022_provider','provide_software_updates_and_support').
document_unit_parent('c147_2022_norm_0025','c147_2022_et_00163').
et_provenance('c147_2022_norm_0025','et_ocs_147_2022',paragraphs([163])).
et_provenance_page('c147_2022_norm_0025','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_norm_0025','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0025','ET 2.6.3.3','2.6.3.3. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento.').
clause_of('c147_2022_norm_0025','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0025','duty_to_act','c147_2022_provider','provide_technical_support','none','general').
et_action_target('c147_2022_norm_0025','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c147_2022_lm_0025','duty_to_act').
instance_of('c147_2022_lm_0025','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0025','c147_2022_norm_0025').
legal_moment_bearer('c147_2022_lm_0025','c147_2022_provider').
legal_moment_action('c147_2022_lm_0025','provide_technical_support').
legal_moment_condition('c147_2022_lm_0025','none').
legal_moment_part_of_agreement('c147_2022_lm_0025','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0025','duty_to_act','c147_2022_provider','provide_technical_support').
document_unit_parent('c147_2022_norm_0026','c147_2022_et_00164').
et_provenance('c147_2022_norm_0026','et_ocs_147_2022',paragraphs([164])).
et_provenance_page('c147_2022_norm_0026','et_ocs_147_2022',pages([40])).
et_clause_scope('c147_2022_norm_0026','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0026','ET 2.6.3.4','2.6.3.4. Criar ou modificar itens de configuração em qualquer um dos componentes integrantes dos serviços contratados.').
clause_of('c147_2022_norm_0026','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0026','duty_to_act','c147_2022_provider','create_or_modify_voip_configuration_items','none','general').
et_action_target('c147_2022_norm_0026','create_or_modify_voip_configuration_items','customer_voip_solution').
action_type('create_or_modify_voip_configuration_items').
action_label('create_or_modify_voip_configuration_items','create or modify voip configuration items').
instance_of('c147_2022_lm_0026','duty_to_act').
instance_of('c147_2022_lm_0026','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0026','c147_2022_norm_0026').
legal_moment_bearer('c147_2022_lm_0026','c147_2022_provider').
legal_moment_action('c147_2022_lm_0026','create_or_modify_voip_configuration_items').
legal_moment_condition('c147_2022_lm_0026','none').
legal_moment_part_of_agreement('c147_2022_lm_0026','contrato_ocs_147_2022').
legal_relation_instance('c147_2022_norm_0026','duty_to_act','c147_2022_provider','create_or_modify_voip_configuration_items').
document_unit_parent('c147_2022_norm_0027','c147_2022_et_00184').
et_provenance('c147_2022_norm_0027','et_ocs_147_2022',paragraphs([184])).
et_provenance_page('c147_2022_norm_0027','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_norm_0027','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0027','ET 3.4','3.4. Será permitido acesso remoto a partir de redes externas ao BNDES para a prestação de suporte técnico. Porém, o acesso deve ser feito através de ferramenta de acesso remoto, para uma estação de trabalho do BNDES, com o acompanhamento de um técnico do BNDES e em modo passivo (apenas visualizando a tela da estação de trabalho). O técnico do BNDES atuará conforme instruções do técnico de suporte do CONTRATADO para coleta de informações e aplicação de soluções.').
clause_of('c147_2022_norm_0027','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0027','permission_to_act','c147_2022_provider','access_customer_workstation_remotely_in_passive_mode','if_accompanied_by_customer_technician','general').
et_action_target('c147_2022_norm_0027','access_customer_workstation_remotely_in_passive_mode','customer_workstation').
action_type('access_customer_workstation_remotely_in_passive_mode').
action_label('access_customer_workstation_remotely_in_passive_mode','access customer workstation remotely in passive mode').
instance_of('c147_2022_lm_0027','permission_to_act').
instance_of('c147_2022_lm_0027','hsp_entitlement').
legal_moment_source('c147_2022_lm_0027','c147_2022_norm_0027').
legal_moment_bearer('c147_2022_lm_0027','c147_2022_provider').
legal_moment_action('c147_2022_lm_0027','access_customer_workstation_remotely_in_passive_mode').
legal_moment_condition('c147_2022_lm_0027','if_accompanied_by_customer_technician').
legal_moment_part_of_agreement('c147_2022_lm_0027','contrato_ocs_147_2022').
document_unit_parent('c147_2022_norm_0028','c147_2022_et_00185').
et_provenance('c147_2022_norm_0028','et_ocs_147_2022',paragraphs([185])).
et_provenance_page('c147_2022_norm_0028','et_ocs_147_2022',pages([43])).
et_clause_scope('c147_2022_norm_0028','general').
contract_clause('contrato_ocs_147_2022','c147_2022_norm_0028','ET 3.5','3.5. O CONTRATADO deverá avisar o BNDES sobre qualquer evento de indisponibilidade (total ou parcial) programada com, no mínimo, 5 dias corridos de antecedência à janela de indisponibilidade programada.').
clause_of('c147_2022_norm_0028','contrato_ocs_147_2022').
et_legal_relation('c147_2022_norm_0028','duty_to_act','c147_2022_provider','notify_customer_of_scheduled_unavailability','if_scheduled_unavailability','general').
et_action_target('c147_2022_norm_0028','notify_customer_of_scheduled_unavailability','customer_voip_solution').
action_type('notify_customer_of_scheduled_unavailability').
action_label('notify_customer_of_scheduled_unavailability','notify customer of scheduled unavailability').
instance_of('c147_2022_lm_0028','duty_to_act').
instance_of('c147_2022_lm_0028','hsp_burden_or_lack').
legal_moment_source('c147_2022_lm_0028','c147_2022_norm_0028').
legal_moment_bearer('c147_2022_lm_0028','c147_2022_provider').
legal_moment_action('c147_2022_lm_0028','notify_customer_of_scheduled_unavailability').
legal_moment_condition('c147_2022_lm_0028','if_scheduled_unavailability').
legal_moment_part_of_agreement('c147_2022_lm_0028','contrato_ocs_147_2022').
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura de suporte e atualização de parte dos serviços das plataformas, aplicação de penalidades e contingenciam ento do suporte por equipe interna do BNDES.','Diligência da empresa contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_147_2022_001','doc_ocs_147_2022',63,107).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura de suporte e atualização de parte dos serviços das plataformas, aplicação de penalidades e contingenciam ento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_147_2022_002','doc_ocs_147_2022',63,108).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura de suporte e atualização de parte dos serviços das plataformas e contingenciam ento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES.').
contract_risk_allocation_source('risk_147_2022_003','doc_ocs_147_2022',63,112).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('risk_147_2022_004','doc_ocs_147_2022',64,108).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_005','Risco da Atividade Empresarial','Variação da inflação.','Aumento ou diminuição do custo do serviço.','Reajuste previsto pelo ICTI.','Contratada.').
contract_risk_allocation_source('risk_147_2022_005','doc_ocs_147_2022',64,111).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_006','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('risk_147_2022_006','doc_ocs_147_2022',64,113).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_007','Risco Técnico e/ou Operacional','Indisponibilidade total ou parcial do serviço na infraestrutura da contratada','Problemas ou impossibilidad e de uso do serviço impactando os processos de trabalho do BNDES.','Abertura de chamados de suporte e aplicação de penalidades previstas em contrato','Contratada.').
contract_risk_allocation_source('risk_147_2022_007','doc_ocs_147_2022',65,107).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_008','Risco Técnico e/ou Operacional','Indisponibilidade total ou parcial do serviço na infraestrutura do BNDES','Problemas ou impossibilidad e de uso do serviço impactando os processos de trabalho do BNDES.','Monitoração da infraestrutura e links de internet usados para acesso ao serviço','BNDES.').
contract_risk_allocation_source('risk_147_2022_008','doc_ocs_147_2022',65,108).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_009','Risco Técnico e/ou Operacional','Descontinuidade definitiva total ou parcial do serviço','Possibilidade de período sem cobertura, cobrança de valores indevidos ao BNDES (descontinuida de parcial) e contratação de serviço e migração de dados.','Comunicação com antecedência mínima estipulada nas Especificações Técnicas do Edital. Supressão de valor de cobrança ao BNDES referente aos serviços descontinuados.','Contratada.').
contract_risk_allocation_source('risk_147_2022_009','doc_ocs_147_2022',65,112).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_010','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciário s para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_147_2022_010','doc_ocs_147_2022',65,113).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_011','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_147_2022_011','doc_ocs_147_2022',65,118).
contract_risk_allocation('contrato_ocs_147_2022','risk_147_2022_012','Risco Tributário e Fiscal','Majoração superveniente de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('risk_147_2022_012','doc_ocs_147_2022',66,107).
